class ContactList
  def initialize
    @contacts = []
  end

  def add_contact(name, phone)
    return false if search_contact(name)
    @contacts << { name: name, phone: phone}
    true
  end

  def list_contacts
    return ["No contacts found."] if @contacts.empty?

    @contacts.map.with_index do |contact, index|
      "#{index + 1}. #{contact[:name]} - #{contact[:phone]}"
    end
  end

  def search_contact(name)
    @contacts.find { |contact| normalize(contact[:name]) == normalize(name) }
  end

  def delete_contact(name)
    before = @contacts.size
    @contacts.reject! { |contact| normalize(contact[:name]) == normalize(name) }
    after = @contacts.size
    before != after
  end

  private
  
  def normalize(name)
    name.strip.downcase
  end
end

class Input
  def self.get_number(prompt)
    loop do
      begin
        print "#{prompt}"
        option = gets&.chomp&.strip
        return Integer(option)
      rescue ArgumentError, TypeError
        puts "Invalid option! Please enter a number."
      end
    end
  end

  def self.get_string(prompt)
    loop do
      print "#{prompt}"
      name = gets&.chomp
      return name unless name.nil? || name.strip.empty?
      puts "Input cannot be empty! Please try again."
    end
  end
end


def clear_screen
  system("clear") || system("cls")
end

contact_list = ContactList.new

loop do
  clear_screen

  puts "Welcome to the Contact List!"
  puts "1. Add Contact"
  puts "2. List Contacts"
  puts "3. Search Contact"
  puts "4. Delete Contact"
  puts "5. Exit"

  option = Input.get_number("Choose an option: ")

  case option
  when 1
    name = Input.get_string("Enter contact name: ")
    phone = Input.get_string("Enter contact phone: ")
    if contact_list.add_contact(name, phone)
      puts "Contact added successfully!"
    else
      puts "Contact already exists!"
    end
    print "Press Enter to continue..."
    gets
  when 2
    puts "Contact List:"
    contact_list.list_contacts.each { |line| puts line }
    print "Press Enter to continue..."
    gets
  when 3
    name = Input.get_string("Enter contact name to search: ")
    contact = contact_list.search_contact(name)
    if contact
      puts "Contact found: #{contact[:name]} - #{contact[:phone]}"
    else
      puts "Contact not found."
    end
    print "Press Enter to continue..."
    gets
  when 4
    name = Input.get_string("Enter contact name to delete: ")
    if contact_list.delete_contact(name)
      puts "Contact deleted successfully!"
    else
      puts "Contact not found."
    end
    print "Press Enter to continue..."
    gets
  when 5
    puts "Goodbye!"
    break
  else
    puts "Invalid option! Please choose a number between 1 and 5."
    sleep 2
  end
end