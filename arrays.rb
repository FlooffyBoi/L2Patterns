#v3 
def is_global_max?(arr, index)
  max = arr[index]
  arr.each do |x|
    if(max<x)
      return false
    end
  end
  return true
end

def local_minimum?(arr,index)
  min = arr[index]
  arr.each do |x|
    if(min>x)
      return false
    end
  end
  return true
end

def shift_left_1(arr)
  new_arr = arr.dup
  new_arr.each_index do |i|
    new_arr[i]=arr[i+1]
    if(i==arr.length-1)
      new_arr[i]=arr[0]
    end
  end
  return new_arr
end

def even_odd_index_elements(arr)
  even_arr = []
  odd_arr = []
  arr.each_index do |i|
    if (i%2==0)
      even_arr.push(arr[i])
    else
      odd_arr.push(arr[i])
    end
  end
  new_arr = even_arr.concat(odd_arr)
  return new_arr
end

def frequency_lists(list)
  l1 = list.uniq
  l2 = Array.new(l1.length){|i| 0}
  list.each do |v|
    val_index = l1.find_index(v)
    l2[val_index]+=1
  end
  return [l1,l2]
end
