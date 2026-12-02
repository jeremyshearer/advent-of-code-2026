# filename = "test.txt"
filename = "input.txt"
puts File.readlines(File.join(__dir__, filename), chomp: true)
         .map(&:to_i)
         .tally
         .max_by(3, &:last)
         .map(&:first)
         .inject(:*)
