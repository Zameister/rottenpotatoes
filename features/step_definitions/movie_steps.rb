Given('I am on the RottenPotatoes home page') do
  visit movies_path
end

Then('I should see {string}') do |text|
  assert page.has_content?(text), "Expected page to have content '#{text}'"
end

When('I follow {string}') do |link|
  click_link link
end

When('I fill in {string} with {string}') do |field, value|
  fill_in field, with: value
end

When('I select {string} from {string}') do |value, field|
  select value, from: field
end

When('I press {string}') do |button|
  click_button button
end

Then('I should be on the RottenPotatoes home page') do
  assert_equal movies_path, current_path
end

Then('I should be on the Create New Movie page') do
  assert_equal new_movie_path, current_path
end

Then('I should see {string} before {string}') do |first, second|
  first_pos  = page.body.index(first)
  second_pos = page.body.index(second)
  assert first_pos < second_pos,
    "Expected '#{first}' to appear before '#{second}' but it didn't"
end

# Declarative steps
Given('the following movies exist:') do |table|
  table.hashes.each do |row|
    Movie.create!(title: row['title'], rating: row['rating'])
  end
end

When('I visit the home page sorted by title') do
  visit movies_path(sort: 'title')
end

Then('{string} should appear before {string}') do |first, second|
  first_pos  = page.body.index(first)
  second_pos = page.body.index(second)
  assert first_pos < second_pos,
    "Expected '#{first}' to appear before '#{second}' but it didn't"
end
