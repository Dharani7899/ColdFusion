
<!DOCTYPE html>
<html>
<head>
    <title>User Login</title>
</head>
<body>

    <h2>Login to Your Account</h2>

    <form action="checkLogin.cfm" method="POST">

        <label>Email:</label>
        <input type="email"
               name="email"
               placeholder="Enter your email"
               required>

        <br><br>

        <label>Password:</label>
        <input type="password"
               name="password"
               placeholder="Enter your password"
               required>

        <br><br>

        <button type="submit">Login</button>

    </form>

    <p>Don't have an account?
        <a href="register.cfm">Sign Up</a>
    </p>

</body>
</html>
