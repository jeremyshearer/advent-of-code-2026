# filename = "test.txt"
filename = "input.txt"

module Waypoints
  RED = "r"
  TRACK = "roygbv"
end

class Robot
  def initialize(program)
    @position = 0
    @current_waypoint = Waypoints::RED
    @program = program.chars
    @distance_traveled = 0
  end

  def run_program
    @program.each do |waypoint|
      move(waypoint)
    end
  end

  def move(waypoint)
    puts "waypoint: #{waypoint}"
    next_index = Waypoints::TRACK.index(waypoint)
    puts "next_index: #{next_index}"
    new_distance = next_index - @position
    if next_index <= @position
      new_distance += Waypoints::TRACK.length
    end
    puts "traveling #{new_distance} to #{waypoint} at #{next_index}"
    @distance_traveled += new_distance
    @position = next_index
  end

  def to_s
    puts "traveled #{@distance_traveled}, current_waypoint: #{@current_waypoint}, position: #{@position}"
  end
end

program = File.readlines(File.join(__dir__, filename), chomp: true).first
puts program.inspect
robot = Robot.new(program)
robot.run_program
puts robot
