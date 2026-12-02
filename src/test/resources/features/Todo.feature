Feature: Todo List

  Scenario: Add to list
    Given I have a todo list
    When I add a task "handla mat"
    Then the description is "1. [ ] handla mat"

  Scenario: Add two tasks to list
    Given I have a todo list
    Given I add a task "laga mat"
    When I add a task "ta ut soporna"
    Then I have 2 tasks in my list

  Scenario: Add two tasks to list
    Given I have a todo list
    Given I add a task "laga mat"
    Given I add a task "städa kaninburen"
    Given I add a task "slänga återvinningen"
    Given I add a task "rengöra toaletterna"
    When I add a task "ta ut soporna"
    Then I have 5 tasks in my list

  Scenario: Mark completed task
    Given I have a todo list
    Given I add a task "köpa julklappar"
    When I mark task 1 as completed
    Then the description is "1. [X] köpa julklappar"
