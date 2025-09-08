from flask import Flask, render_template, request, redirect, url_for

app = Flask(__name__)

# This is a simple in-memory list that acts as our "database"
todos = [{"task": "Learn Docker", "done": True},
         {"task": "Learn Terraform", "done": False},
         {"task": "Build a full CI/CD pipeline", "done": False}]

@app.route('/')
def index():
    # This function reads the 'todos' list and displays it on the main page.
    return render_template('index.html', todos=todos)

@app.route('/add', methods=['POST'])
def add():
    # This function handles the creation of a new task.
    todo_item = request.form.get('todo-item')
    if todo_item:
        todos.append({"task": todo_item, "done": False})
    return redirect(url_for('index'))

@app.route('/update/<int:index>')
def update(index):
    # This function handles toggling the completion status of a task.
    if 0 <= index < len(todos):
        todos[index]['done'] = not todos[index]['done']
    return redirect(url_for('index'))

@app.route('/delete/<int:index>')
def delete(index):
    # This function handles deleting a task.
    if 0 <= index < len(todos):
        del todos[index]
    return redirect(url_for('index'))

if __name__ == '__main__':
    # This makes the app run on port 5000 and accessible from your network.
    app.run(host='0.0.0.0', port=5000, debug=False)