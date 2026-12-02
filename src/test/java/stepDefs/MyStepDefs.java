package stepDefs;

import io.cucumber.java.PendingException;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.Test;
import todo.TodoList;

import static org.junit.Assert.assertEquals;

public class MyStepDefs {

    private TodoList todoList;



    @Given("I have a todo list")
    public void i_have_a_todo_list() {
        todoList = new TodoList();
    }
    @When("I add a task {string}")
    public void i_add_a_task(String description) {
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
    public void iMarkTaskAsCompleted(int arg0) {

    }
}
