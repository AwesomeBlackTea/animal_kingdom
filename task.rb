# frozen_string_literal: true

require 'csv'

class Animal
  attr_reader :species, :age, :sex

  def initialize(row)
    @species = row['animal species']
    @age = row['age'].to_i
    @sex = row['sex']
  end

  def greetings
    puts "Hello, I'm a #{species}, I'm #{sex} and I'm #{age} years old."
  end

  class Scope
    include Enumerable

    attr_reader :collection

    def initialize(collection)
      @collection = collection
    end

    def each(&block) = collection.each(&block)

    # Species
    def monkeys = species('monkey')
    def squirrels = species('squirrel')

    def species(value)
      Scope.new(collection.select { |animal| animal.species == value })
    end

    # Age
    def age_less_than(age) = filter_by_age(age, '<')
    def age_less_or_equal(age) = filter_by_age(age, '<=')
    def age_greater_than(age) = filter_by_age(age, '>')
    def age_greater_or_equal(age) = filter_by_age(age, '>=')
    def age_equal_to(age) = filter_by_age(age, '=')

    def filter_by_age(value, filter)
      Scope.new(
        case filter
        when '<'
          collection.select { |animal| animal.age < value }
        when '<='
          collection.select { |animal| animal.age <= value }
        when '>'
          collection.select { |animal| animal.age > value }
        when '>='
          collection.select { |animal| animal.age >= value }
        when '='
          collection.select { |animal| animal.age == value }
        else
          collection
        end
      )
    end

    # Sex
    def males = sex('male')
    def females = sex('female')

    def sex(value)
      Scope.new(collection.select { |animal| animal.sex == value })
    end

    # Greetings
    def greetings = each(&:greetings)
  end

  class << self
    def data
      @data ||= CSV.read(File.join(__dir__, 'data/animals.csv'), headers: true).map do |row|
        Animal.new(row)
      end
    end

    def all = Scope.new(data)

    # Species
    def monkeys = all.monkeys
    def squirrels = all.squirrels

    # Age
    def age_less_than(age) = all.age_less_than(age)
    def age_less_or_equal(age) = all.age_less_or_equal(age)
    def age_greater_than(age) = all.age_greater_than(age)
    def age_greater_or_equal(age) = all.age_greater_or_equal(age)
    def age_equal_to(age) = all.age_equal_to(age)

    # Sex
    def males = all.males
    def females = all.females

    # Greetings
    def greetings = all.greetings
  end
end

Animal.monkeys.age_less_than(5).males.greetings
# Animal.all.greetings
# Animal.squirrels.age_greater_than(1).females.greetings
