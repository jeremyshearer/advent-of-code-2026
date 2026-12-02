# filename = "test.txt"
filename = "input.txt"

module Waypoints
  TRACK = "roygbv"
end

class Waypoint
  def initialize(color)
    @color = color
  end

  def -(other)
    delta = position - other.position
    if delta <= 0
      delta + Waypoints::TRACK.length
    else
      delta
    end
  end

  def position
    Waypoints::TRACK.index(@color)
  end
end

class Robot
  def initialize(program)
    @current_waypoint = Waypoint.new("r")
    @program = program.chars.map { |c| Waypoint.new(c) }
    @distance_traveled = 0
    @longest_program = []
  end

  def run_program
    until @program.empty?
      next_waypoint, next_index = @program.each_with_index.max_by do |waypoint, index|
        waypoint - @current_waypoint
      end
      @program.delete_at(next_index)
      @longest_program << next_waypoint
      move(next_waypoint)
    end
  end

  def move(destination)
    @distance_traveled += destination - @current_waypoint
    @current_waypoint = destination
  end

  def to_s
    "traveled #{@distance_traveled}, current_waypoint: #{@current_waypoint}, track: #{@program}, longest: #{@longest_program}"
  end
end

program = File.readlines(File.join(__dir__, filename), chomp: true).first
puts program.inspect
robot = Robot.new(program)
robot.run_program
puts robot
