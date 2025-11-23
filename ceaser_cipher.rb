#const
ABC_ARRAY = ('a'..'z').to_a


# shifting the string:
# - parse the string to array of chars
# - map to array of hashes with char, is_char and is_capital
# - map the hashes array:
# --- if not char, keep unchanged
# --- if char, make lowercase and shift using shift_char
# --- if capital, capitalize the result
def shift_string(str,shift) 
  
  char_array=str.split("")
  
  char_hash_array = char_array.map do |char|
    {character:char,
      is_char: (ABC_ARRAY.include?(char.downcase)),
      is_lower: (char==char.downcase)}
  end
  
  shifted_char_array = char_hash_array.map do |hash|
    if hash[:is_char] == false
      hash[:character]
    else
      lowercase_shifted_char=shift_char(hash[:character].downcase,shift)
      if hash[:is_lower]
        lowercase_shifted_char
      else
        lowercase_shifted_char.upcase
      end
    end
  end

  shifted_char_array.join
end


# 
def shift_char(char,shift)
  index_of_char=ABC_ARRAY.index(char)
  shifted_index=(index_of_char+shift) % ABC_ARRAY.length
  res = ABC_ARRAY[shifted_index]
end


# Run the code
# 
#print "Enter a string:"
#str = gets.chomp
str = "What a string!"

#print "Enter a shift:"
# shift = gets.chomp.to_i
shift=5

res = shift_string(str,shift)
puts "Shifted string is \"#{res}\""