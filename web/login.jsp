<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Sign In — EventFlow</title>
  <style>
    /* Your specified color palette */
    :root{
      --bg: #0f1220;
      --card: #121426;
      --muted: #aeb6d9;
      --text: #e6e8f2;
      --accent1: #ff6b6b;
      --accent2: #ffd166;
      --glass: rgba(255,255,255,0.03);
      --radius: 12px;
      --gap: 14px;
      --max: 1180px;

      /* Extended palette for form elements */
      --bg-deep: color-mix(in oklab, var(--bg), black 8%);
      --input-bg: rgba(255,255,255,0.02);
      --border: rgba(255,255,255,0.08);
      --border-focus: rgba(255,255,255,0.15);
      --shadow: 0 8px 32px rgba(15, 18, 32, 0.4), inset 0 1px 0 rgba(255,255,255,0.02);
    }

    * { box-sizing: border-box }
    
    body{
      margin: 0;
      min-height: 100vh;
      font-family: Inter, ui-sans-serif, system-ui, Segoe UI, Roboto, Arial;
      color: var(--text);
      background:
        radial-gradient(1400px 800px at 20% -20%, rgba(255, 107, 107, 0.08), transparent 70%),
        radial-gradient(1200px 600px at 80% 120%, rgba(255, 209, 102, 0.06), transparent 70%),
        linear-gradient(180deg, var(--bg) 0%, var(--bg-deep) 100%);
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
      -webkit-font-smoothing: antialiased;
    }

    .login-container{
      background: var(--card);
      border: 1px solid var(--glass);
      border-radius: var(--radius);
      padding: 48px 40px;
      width: 100%;
      max-width: 400px;
      box-shadow: var(--shadow);
      position: relative;
      overflow: hidden;
    }

    .login-container::before{
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 2px;
      background: linear-gradient(90deg, transparent, var(--accent1), var(--accent2), transparent);
      opacity: 0.6;
    }

    .brand-section{
      text-align: center;
      margin-bottom: 40px;
    }

    .brand-logo{
      width: 48px;
      height: 48px;
      border-radius: 12px;
      background: linear-gradient(135deg, var(--accent1), var(--accent2));
      display: inline-grid;
      place-items: center;
      font-weight: 900;
      color: #0a0d15;
      letter-spacing: 0.5px;
      font-size: 20px;
      margin-bottom: 16px;
      box-shadow: 0 4px 16px rgba(255, 107, 107, 0.25);
    }

    .brand-title{
      font-size: 28px;
      font-weight: 800;
      color: var(--text);
      margin: 0 0 6px;
      letter-spacing: 0.3px;
    }

    .brand-subtitle{
      font-size: 14px;
      color: var(--muted);
      margin: 0;
    }

    .form-group{
      margin-bottom: 24px;
    }

    .form-label{
      display: block;
      margin-bottom: 8px;
      font-size: 13px;
      font-weight: 600;
      color: var(--text);
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }

    .form-input{
      width: 100%;
      padding: 16px 18px;
      border: 1px solid var(--border);
      border-radius: 10px;
      background: var(--input-bg);
      color: var(--text);
      font-size: 15px;
      font-family: inherit;
      transition: all 0.2s ease;
    }

    .form-input:focus{
      outline: none;
      border-color: var(--border-focus);
      background: color-mix(in oklab, var(--input-bg), white 2%);
      box-shadow: 0 0 0 3px rgba(255, 209, 102, 0.1);
    }

    .form-input::placeholder{
      color: var(--muted);
      opacity: 0.7;
    }

    .form-options{
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 32px;
      font-size: 13px;
    }

    .remember-me{
      display: flex;
      align-items: center;
      gap: 8px;
      color: var(--muted);
    }

    .remember-me input[type="checkbox"]{
      width: 16px;
      height: 16px;
      border: 1px solid var(--border);
      border-radius: 4px;
      background: var(--input-bg);
      cursor: pointer;
    }

    .forgot-password{
      color: var(--accent2);
      text-decoration: none;
      font-weight: 500;
      transition: color 0.2s ease;
    }

    .forgot-password:hover{
      color: var(--accent1);
    }

    .login-submit{
      width: 100%;
      padding: 16px;
      border: none;
      border-radius: 10px;
      background: linear-gradient(90deg, var(--accent1), var(--accent2));
      color: #0a0d15;
      font-size: 15px;
      font-weight: 700;
      font-family: inherit;
      cursor: pointer;
      transition: all 0.2s ease;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      box-shadow: 0 4px 16px rgba(255, 107, 107, 0.3);
      margin-bottom: 24px;
    }

    .login-submit:hover{
      transform: translateY(-2px);
      box-shadow: 0 6px 20px rgba(255, 107, 107, 0.4);
    }

    .login-submit:active{
      transform: translateY(0);
    }

    .divider{
      display: flex;
      align-items: center;
      margin: 24px 0;
      color: var(--muted);
      font-size: 13px;
    }

    .divider::before,
    .divider::after{
      content: '';
      flex: 1;
      height: 1px;
      background: var(--glass);
    }

    .divider span{
      padding: 0 16px;
    }

    .social-login{
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
      margin-bottom: 24px;
    }

    .social-btn{
      padding: 12px;
      border: 1px solid var(--border);
      border-radius: 8px;
      background: var(--input-bg);
      color: var(--text);
      text-decoration: none;
      text-align: center;
      font-size: 13px;
      font-weight: 500;
      transition: all 0.2s ease;
    }

    .social-btn:hover{
      border-color: var(--border-focus);
      background: color-mix(in oklab, var(--input-bg), white 2%);
    }

    .form-footer{
      text-align: center;
      padding-top: 20px;
      border-top: 1px solid var(--glass);
    }

    .form-footer p{
      margin: 0;
      font-size: 13px;
      color: var(--muted);
    }

    .form-footer a{
      color: var(--accent2);
      text-decoration: none;
      font-weight: 600;
      transition: color 0.2s ease;
    }

    .form-footer a:hover{
      color: var(--accent1);
    }

    @media (max-width: 480px){
      .login-container{
        padding: 32px 24px;
        margin: 0 10px;
      }
      
      .brand-title{
        font-size: 24px;
      }

      .social-login{
        grid-template-columns: 1fr;
      }
    }

    /* Loading state animation */
    .loading{
      pointer-events: none;
      opacity: 0.7;
    }

    .loading::after{
      content: '';
      position: absolute;
      width: 16px;
      height: 16px;
      margin: auto;
      border: 2px solid transparent;
      border-top-color: #0a0d15;
      border-radius: 50%;
      animation: spin 1s linear infinite;
    }

    @keyframes spin {
      0% { transform: rotate(0deg); }
      100% { transform: rotate(360deg); }
    }
  </style>
</head>
<body>
  <div class="login-container">
    <div class="brand-section">
      <div class="brand-logo">EF</div>
      <h1 class="brand-title">Welcome Back</h1>
      <p class="brand-subtitle">Sign in to your EventFlow account</p>
    </div>

    <form action="login" method="post" id="loginForm">
      <div class="form-group">
        <label class="form-label" for="username">Username</label>
        <input 
          type="text" 
          id="username"
          name="username" 
          class="form-input"
          placeholder="Enter your username"
          required
          autocomplete="username"
        />
      </div>

      <div class="form-group">
        <label class="form-label" for="password">Password</label>
        <input 
          type="password" 
          id="password"
          name="password" 
          class="form-input"
          placeholder="Enter your password"
          required
          autocomplete="current-password"
        />
      </div>

      <div class="form-options">
        <label class="remember-me">
          <input type="checkbox" name="remember" id="remember">
          <span>Remember me</span>
        </label>
        <a href="/forgot-password" class="forgot-password">Forgot password?</a>
      </div>

      <button type="submit" class="login-submit" id="submitBtn">
        Sign In
      </button>
    </form>

    <div class="divider">
      <span>or continue with</span>
    </div>

    <div class="social-login">
      <a href="/auth/google" class="social-btn">Google</a>
      <a href="/auth/github" class="social-btn">GitHub</a>
    </div>

    <div class="form-footer">
      <p>Don't have an account? <a href="/register">Create one here</a></p>
    </div>
  </div>

  <script>
    // Enhanced form submission with loading state
    document.getElementById('loginForm').addEventListener('submit', function(e) {
      const submitBtn = document.getElementById('submitBtn');
      submitBtn.classList.add('loading');
      submitBtn.textContent = 'Signing In...';
      
      // Remove loading state if form submission fails (after timeout)
      setTimeout(() => {
        submitBtn.classList.remove('loading');
        submitBtn.textContent = 'Sign In';
      }, 5000);
    });

    // Add enter key support for better UX
    document.addEventListener('keypress', function(e) {
      if (e.key === 'Enter') {
        document.getElementById('loginForm').dispatchEvent(new Event('submit'));
      }
    });
  </script>
</body>
</html>
