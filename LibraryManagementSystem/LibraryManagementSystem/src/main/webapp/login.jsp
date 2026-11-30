<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Library Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="login-page">
<main class="login-card">
    <div class="brand-icon">📚</div>
    <h1>Library Management</h1>
    <p class="muted">Sign in to manage your library</p>
    <% if ("1".equals(request.getParameter("error"))) { %>
        <div class="alert error">Invalid username or password.</div>
    <% } %>
    <form action="login" method="post">
        <label>Username</label>
        <input type="text" name="username" required autocomplete="username">
        <label>Password</label>
        <input type="password" name="password" required autocomplete="current-password">
        <button class="btn primary full" type="submit">Sign in</button>
    </form>
    <p class="hint">Initial account is created using AdminSeed.java. See README.</p>
</main>
</body>
</html>
