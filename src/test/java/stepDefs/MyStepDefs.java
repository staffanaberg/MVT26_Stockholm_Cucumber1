package stepDefs;

import io.cucumber.java.After;
import io.cucumber.java.Before;
import io.cucumber.java.PendingException;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.Test;
import todo.TodoList;

import static org.junit.Assert.*;

public class MyStepDefs {

    private TodoList todoList;

    @Before
    public void setup() {
        System.out.println("Nu är vi i setup!");
    }

    @After
    public void tearDown() {
        System.out.println("Nu är vi i tear down");
        System.out.println();
    }

    @Given("I have a todo list")
    public void i_have_a_todo_list() {
        System.out.println("Nu skapar jag min Todolist");
        todoList = new TodoList();
    }
    @When("I add a task {string}")
    public void i_add_a_task(String description) {
        System.out.println("Added task: " +description);
        todoList.addTask(description);
    }
    @Then("the description is {string}")
    public void the_description_is(String expected) {
        String actual = todoList.getList();
        assertEquals(expected, actual);
    }

    @Then("I have {int} tasks in my list")
    public void iHaveTasksInMyList(int expected) {
        int actual = todoList.getNbrOfTasks();
        assertEquals(expected, actual);
    }

    @When("I mark task {int} as completed")
    public void iMarkTaskAsCompleted(int index) {
        todoList.completeTask(index-1);
    }

    @Then("I have {int} task completed")
    public void iHaveTaskCompleted(int expected) {
        int actual = todoList.getNbrOfFinishedTasks();
        assertEquals(expected, actual);
    }

    @When("I remove task {int}")
    public void iRemoveTask(int index) {
        todoList.removeTask(index -1);
    }

    @Then("the list shall be finished")
    public void theListShallBeFinished() {
        assertTrue(todoList.isListFinished());
    }

    @Then("the list shall not be finished")
    public void theListShallNotBeFinished() {
        assertFalse(todoList.isListFinished());
    }
}
