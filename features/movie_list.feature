Feature: View movie list

  Scenario: View movie list after adding 2 movies and sort alphabetically (Imperative)
    Given I am on the RottenPotatoes home page
    When I follow "Add new movie"
    Then I should be on the Create New Movie page
    When I fill in "Title" with "Zorro"
    And I select "PG" from "Rating"
    And I press "Save Changes"
    Then I should be on the RottenPotatoes home page
    When I follow "Add new movie"
    Then I should be on the Create New Movie page
    When I fill in "Title" with "Apocalypse Now"
    And I select "R" from "Rating"
    And I press "Save Changes"
    Then I should be on the RottenPotatoes home page
    When I follow "Movie Title"
    Then I should see "Apocalypse Now" before "Zorro"

  Scenario: View movie list sorted alphabetically after adding 2 movies (Declarative)
    Given the following movies exist:
      | title          | rating |
      | Zorro          | PG     |
      | Apocalypse Now | R      |
    When I visit the home page sorted by title
    Then "Apocalypse Now" should appear before "Zorro"
