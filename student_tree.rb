require_relative "student.rb"
class BinaryStudentTree
  attr_reader :node,:left,:right
  def initialize(node)
    @node = node
    @left = nil
    @right = nil
  end
  
  public
  def push_student(child)
    child_full_name = (child.surname+child.name+child.middle_name).downcase
    node_full_name = (@node.surname+@node.name+@node.middle_name).downcase
    if((child_full_name.casecmp(node_full_name))<0)
      if(@left==nil)
        @left = BinaryStudentTree.new(child)
      else
        @left.push_student(child)
      end
    else
      if(@right==nil)
        @right=BinaryStudentTree.new(child)
      else
        @right.push_student(child)
      end
    end
  end

  def push_num(child)
    if(child<@node)
      if(@left==nil)
        @left = BinaryStudentTree.new(child)
      else
        @left.push_num(child)
      end
    else
      if(@right==nil)
        @right=BinaryStudentTree.new(child)
      else
        @right.push_num(child)
      end
    end
  end

  def self.from_student_collection(col)
    root = BinaryStudentTree.new(col[0])
    col.shift
    for i in col
      root.push_student(i)
    end
    return root
  end
def self.from_numbers_collection(col)
  root = BinaryStudentTree.new(col[0])
  col.shift
  for i in col
    root.push_num(i)
  end
  return root
end

  def print_node_student
    if(@left==nil)
      left = "NONE"
    else
      left = @left.print_node_student
    end
    if(@right==nil)
      right = "NONE"
    else
      right = @right.print_node_student
    end
    return "{#{node.id}: L=#{left}, R=#{right}}"
  end

  def print_node_num
    if(@left==nil)
      left = "NONE"
    else
      left = @left.print_node_num
    end
    if(@right==nil)
      right = "NONE"
    else
      right = @right.print_node_num
    end
    return "{#{node}: L=#{left}, R=#{right}}"
  end

  def self.test_students
    st1 = Student.new(surname:"Ivanov",name:"Ivan",middle_name:"Ivanovich")
    st2 = Student.new(surname:"Kharisov",name:"Timur",middle_name:"Rinatovich")
    st3 = Student.new(surname:"Schneider", name:"Hanz")
    st4 = Student.new(surname:"Borisov", name:"Nikita")
    col = [st1,st2,st3,st4]
    col.each{|i| puts i.to_s}
    root = BinaryStudentTree.from_student_collection([st1,st2,st3,st4])
    puts root.print_node_student
  end

  def self.test_numbers
    nums = [6,4,2,7,8]
    root = BinaryStudentTree.from_numbers_collection(nums)
    enum = [5,3,9] # Подмешанный Enumerable (не понятна задача?)
    enum.each{ |x|
      root.push_num(x)
    }
    puts root.print_node_num
  end
end
