Feature: The product store service back-end
    As a Product Store Owner
    I need a RESTful catalog service
    So that I can keep track of all my products

Background:
    Given the following products

        | name       | description      | price   | available | category   |
        | Hat        | A red baseball   | 19.99   | True      | CLOTHS     |
        | Shoes      | Running shoes    | 59.99   | True      | CLOTHS     |
        | Hammer     | Claw hammer      | 12.50   | True      | TOOLS      |
        | Blender    | Kitchen blender  | 45.00   | False     | HOUSEWARES |
        | Apple      | Fresh red apple  | 1.50    | True      | FOOD       |

Scenario: The server is running
    When I visit the "Home Page"
    Then I should see "Product Demo RESTful Service" in the title
    And I should not see "404 Not Found"

# Task 6a: BDD Scenario for READING a Product
Scenario: Read a Product
    When I visit the "Home Page"
    And I set the "Name" to "Hat"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Hat" in the "Name" field
    And I should see "A red baseball" in the "Description" field
    And I should see "19.99" in the "Price" field
    And I should see "True" in the "Available" dropdown
    And I should see "CLOTHS" in the "Category" dropdown

# Task 6b: BDD Scenario for UPDATING a Product
Scenario: Update a Product
    When I visit the "Home Page"
    And I set the "Name" to "Hat"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Hat" in the "Name" field
    When I change "Name" to "Cap"
    And I press the "Update" button
    Then I should see the message "Success"
    When I copy the "Id" field
    And I press the "Clear" button
    And I paste the "Id" field
    And I press the "Retrieve" button
    Then I should see the message "Success"
    And I should see "Cap" in the "Name" field
    When I press the "Clear" button
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Cap" in the results
    And I should not see "Hat" in the results

# Task 6c: BDD Scenario for DELETING a Product
Scenario: Delete a Product
    When I visit the "Home Page"
    And I set the "Name" to "Hat"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Hat" in the "Name" field
    When I copy the "Id" field
    And I press the "Clear" button
    And I paste the "Id" field
    And I press the "Delete" button
    Then I should see the message "Product has been Deleted!"
    When I press the "Clear" button
    And I press the "Search" button
    Then I should see the message "Success"
    And I should not see "Hat" in the results

# Task 6d: BDD Scenario for LISTING ALL PRODUCTS
Scenario: List all Products
    When I visit the "Home Page"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Hat" in the results
    And I should see "Shoes" in the results
    And I should see "Hammer" in the results
    And I should see "Blender" in the results
    And I should see "Apple" in the results

# Task 6e: BDD Scenario for Searching a Product based on Category
Scenario: Search by Category
    When I visit the "Home Page"
    And I select "CLOTHS" in the "Category" dropdown
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Hat" in the results
    And I should see "Shoes" in the results
    And I should not see "Hammer" in the results
    And I should not see "Blender" in the results
    And I should not see "Apple" in the results

# Task 6f: BDD Scenario for Searching a Product based on Availability
Scenario: Search by Availability
    When I visit the "Home Page"
    And I select "True" in the "Available" dropdown
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Hat" in the results
    And I should see "Shoes" in the results
    And I should see "Hammer" in the results
    And I should see "Apple" in the results
    And I should not see "Blender" in the results

# Task 6g: BDD Scenario for Searching a Product based on Name
Scenario: Search by Name
    When I visit the "Home Page"
    And I set the "Name" to "Hammer"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Hammer" in the results
    And I should not see "Hat" in the results
    And I should not see "Shoes" in the results
    And I should not see "Blender" in the results
    And I should not see "Apple" in the results
