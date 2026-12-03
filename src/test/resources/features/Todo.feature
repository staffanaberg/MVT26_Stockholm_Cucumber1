Feature: Todo List

  Background:
    Given I have a todo list

  Scenario: Add to list
    When I add a task "handla mat"
    Then the description is "1. [ ] handla mat"

  Scenario: Add two tasks to list
    Given I add a task "laga mat"
    When I add a task "ta ut soporna"
    Then I have 2 tasks in my list

  Scenario: Add five tasks to list
    Given I add a task "laga mat"
    Given I add a task "städa kaninburen"
    Given I add a task "slänga återvinningen"
    Given I add a task "rengöra toaletterna"
    When I add a task "ta ut soporna"
    Then I have 5 tasks in my list

  Scenario: Mark completed task
    Given I add a task "köpa julklappar"
    When I mark task 1 as completed
    Then the description is "1. [X] köpa julklappar"

  Scenario: Count completed task
    Given I add a task "läsa regler till ett brädspel"
    When I mark task 1 as completed
    Then I have 1 task completed

  Scenario: Count completed task
    Given I add a task "läsa regler till ett brädspel"
    Given I add a task "Putsa fönster"
    Given I add a task "Leka kurragömma"
    Given I mark task 1 as completed
    When I mark task 3 as completed
    Then I have 2 task completed

    Scenario: Remove task
      Given I add a task "Putsa fönster"
      Given I add a task "Leka kurragömma"
      When I remove task 1
      Then I have 1 tasks in my list

  Scenario: Ta bort en klar uppgift
    Given I add a task "Putsa fönster"
    Given I add a task "Leka kurragömma"
    Given I mark task 1 as completed
    When I remove task 1
    Then I have 1 tasks in my list
    Then I have 0 task completed

  Scenario: Count completed task errors
    Given I add a task "läsa regler till ett brädspel"
    Given I add a task "Putsa fönster"
    Given I add a task "Leka kurragömma"
    Given I mark task 4 as completed
    When I mark task 3 as completed
    When I mark task 3 as completed
    Then I have 1 task completed

    Scenario: Is list finished
      Given I add a task "läsa regler till ett brädspel"
      Given I add a task "Putsa fönster"
      Given I add a task "Leka kurragömma"
      Given I mark task 1 as completed
      Given I mark task 2 as completed
      When I mark task 3 as completed
      Then the list shall be finished

  Scenario: Is list finished
    Given I add a task "läsa regler till ett brädspel"
    Given I add a task "Putsa fönster"
    Given I add a task "Leka kurragömma"
    Given I mark task 1 as completed
    Given I mark task 2 as completed
    When I mark task 3 as completed
    Given I add a task "Leka kurragömma igen"
    Then the list shall not be finished

  Scenario: Is list finished
    Given I add a task "läsa regler till ett brädspel"
    Given I add a task "Putsa fönster"
    Given I add a task "Leka kurragömma"
    Given I mark task 1 as completed
    Given I mark task 2 as completed
    When I remove task 3
    Then the list shall be finished

  Scenario: Add 3 task remove the second
    Given I add a task "tväta bilen"
    Given I add a task "duscha"
    When I add a task "ta ut soporna"
    When I remove task 2
    Then the description is
    """1. [ ] tväta bilen
  2. [ ] ta ut soporna"""
