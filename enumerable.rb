#v3
# count, group_by, partition, take_while, min, filter_map
class ArrayProcessor
  attr_accessor :arr
  public
  def initialize(arr)
    @arr = arr
  end
  def count
    matched = 0
    for i in 0..@arr.length
      if(yield(arr[i]))
        matched+=1
      end
    end
    return matched
  end
  def self.count_test
    proc = ArrayProcessor.new([0,2,2,2])
    count = proc.count{|x| x==2}
    return count == 3
  end
  
  def group_by
    hash = {}
    for item in @arr
      ret = yield(item)
      if(hash[ret]==nil)
        hash[ret]=[]
      end
      hash[ret].push(item)
    end
    return hash
  end
  def self.group_by_test
    target = {0=>[1],1=>[2,3]}
    arr = [1,2,3]
    proc = ArrayProcessor.new(arr)
    result = proc.group_by{|x| 
      if(x<2)
        0
      else
        1
      end
    }
    return target==result
  end

  def partition
    true_vals=[]
    false_vals=[]
    for item in @arr
      ret = yield(item)
      if(ret)
        true_vals.push(item)
      else
        false_vals.push(item)
      end
    end
    return [true_vals,false_vals]
  end
  def self.partition_test
    target = [[0,2],[1,3]]
    arr = [0,1,2,3]
    proc = ArrayProcessor.new(arr)
    result = proc.partition{ |x|
      x%2==0
    }
    return result == target
  end

  def take_while
    result = []
    i=0
    ret = yield(@arr[0])
    if(ret)
      while ret && i<@arr.length
        result.push(@arr[i])
        i+=1
        ret = yield(@arr[i])
      end
    end
    return result
  end
  def self.take_while_test
    target = [0,1,2]
    arr = 0..3
    proc = ArrayProcessor.new(arr)
    result = proc.take_while{ |x|
      x<3
    }
    return target==result
  end

  def min
    min = @arr[0]
    for item in @arr
      ret = yield(item,min)
      if ret<0
        min=item
      end
    end
    return min
  end
  def self.min_test
    target = 4
    arr = [8,4,13,7]
    proc = ArrayProcessor.new(arr)
    result = proc.min{|a,b|
      if a<b
        ret = -1
      end
      if a==b
        ret = 0
      end
      if a>b
        ret = 1
      end
      ret
    }
    return target==result
  end

  def filter_map
    filtered = []
    for item in @arr
      if(yield(item))
          filtered.push(item)
      end
    end
    return filtered
  end
  def self.filter_map_test
    target = [2,4,6]
    arr = 1..7
    proc = ArrayProcessor.new(arr)
    result = proc.filter_map{|x| x%2==0}
    return target == result
  end
end
