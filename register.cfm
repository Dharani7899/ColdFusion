
<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background-color: white;
            padding: 30px;
            width: 350px;
            border-radius: 10px;
        }

        h2 {
            text-align: center;
        }

        label {
            display: block;
            margin-top: 15px;
        }

        input {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background-color: #2563eb;
            color: white;
            border: none;
            cursor: pointer;
        }

        .login-link {
            text-align: center;
            margin-top: 15px;
        }
    </style>
</head>

<body>

    <div class="container">

        <h2>Create Account</h2>

        <form action="saveUser.cfm" method="POST">

            <label>Full Name</label>
            <input type="text"
                   name="fullName"
                   placeholder="Enter your full name"
                   maxlength="100"
                   autocomplete="name"
                   required>

            <label>Email Address</label>
            <input type="email"
                   name="email"
                   placeholder="Enter your email"
                   maxlength="255"
                   autocomplete="email"
                   required>

            <label>Password</label>
            <input type="password"
                   name="password"
                   placeholder="Enter password"
                   minlength="12"
                   autocomplete="new-password"
                   required>

            <label>Confirm Password</label>
            <input type="password"
                   name="confirmPassword"
                   placeholder="Confirm password"
                   minlength="12"
                   autocomplete="new-password"
                   required>
                   <br>
                   <br>
                   <input type="reset">

            <button type="submit">Sign Up</button>

        </form>

        <div class="login-link">
            Already have an account?
            <a href="login.cfm">Login</a>
        </div>

    </div>

</body>
</html>
