<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Register — EventFlow</title>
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

    .form-container{
      background: var(--card);
      border: 1px solid var(--glass);
      border-radius: var(--radius);
      padding: 40px;
      width: 100%;
      max-width: 420px;
      box-shadow: var(--shadow);
      position: relative;
      overflow: hidden;
    }

    .form-container::before{
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 2px;
      background: linear-gradient(90deg, transparent, var(--accent1), var(--accent2), transparent);
      opacity: 0.6;
    }

    .form-header{
      text-align: center;
      margin-bottom: 32px;
    }

    .form-header h2{
      margin: 0 0 8px;
      font-size: 28px;
      font-weight: 800;
      color: var(--text);
      letter-spacing: 0.3px;
    }

    .form-header p{
      margin: 0;
      color: var(--muted);
      font-size: 14px;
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

    .form-input, .form-select{
      width: 100%;
      padding: 14px 16px;
      border: 1px solid var(--border);
      border-radius: 10px;
      background: var(--input-bg);
      color: var(--text);
      font-size: 15px;
      font-family: inherit;
      transition: all 0.2s ease;
    }

    .form-input:focus, .form-select:focus{
      outline: none;
      border-color: var(--border-focus);
      background: color-mix(in oklab, var(--input-bg), white 2%);
      box-shadow: 0 0 0 3px rgba(255, 209, 102, 0.1);
    }

    .form-input::placeholder{
      color: var(--muted);
      opacity: 0.7;
    }

    .form-select{
      cursor: pointer;
    }

    .form-select option{
      background: var(--card);
      color: var(--text);
      padding: 10px;
    }

    .form-submit{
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
    }

    .form-submit:hover{
      transform: translateY(-2px);
      box-shadow: 0 6px 20px rgba(255, 107, 107, 0.4);
    }

    .form-submit:active{
      transform: translateY(0);
    }

    .form-footer{
      margin-top: 24px;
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

    /* Role selector styling */
    .role-options{
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
      margin-top: 8px;
    }

    .role-option{
      position: relative;
    }

    .role-option input[type="radio"]{
      position: absolute;
      opacity: 0;
      width: 0;
      height: 0;
    }

    .role-option label{
      display: block;
      padding: 12px 16px;
      border: 1px solid var(--border);
      border-radius: 8px;
      background: var(--input-bg);
      color: var(--text);
      text-align: center;
      cursor: pointer;
      transition: all 0.2s ease;
      font-size: 14px;
      font-weight: 500;
    }

    .role-option input[type="radio"]:checked + label{
      border-color: var(--accent2);
      background: rgba(255, 209, 102, 0.08);
      color: var(--accent2);
    }

    .role-option label:hover{
      border-color: var(--border-focus);
      background: color-mix(in oklab, var(--input-bg), white 2%);
    }

    @media (max-width: 480px){
      .form-container{
        padding: 24px;
        margin: 0 10px;
      }
      
      .form-header h2{
        font-size: 24px;
      }
    }
  </style>
</head>
<body>
  <div class="form-container">
    <div class="form-header">
      <h2>Create Account</h2>
      <p>Join EventFlow and start planning amazing events</p>
    </div>

    <form action="register" method="post">
      <div class="form-group">
        <label class="form-label" for="username">Username</label>
        <input 
          type="text" 
          id="username"
          name="username" 
          class="form-input"
          placeholder="Enter your username"
          required
        />
      </div>

      <div class="form-group">
        <label class="form-label" for="password">Password</label>
        <input 
          type="password" 
          id="password"
          name="password" 
          class="form-input"
          placeholder="Create a strong password"
          required
        />
      </div>

      <div class="form-group">
        <label class="form-label">Account Type</label>
        <div class="role-options">
          <div class="role-option">
            <input type="radio" id="user" name="role" value="user" checked>
            <label for="user">Event Planner</label>
          </div>
          <div class="role-option">
            <input type="radio" id="vendor" name="role" value="vendor">
            <label for="vendor">Service Vendor</label>
          </div>
        </div>
      </div>

      <button type="submit" class="form-submit">Create Account</button>
    </form>

    <div class="form-footer">
      <p>Already have an account? <a href="/login">Sign in here</a></p>
    </div>
  </div>
</body>
</html>
