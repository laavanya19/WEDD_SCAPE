<%@ page import="util.FakeDB,model.*" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>User Dashboard — EventFlow</title>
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

      /* Extended palette */
      --bg-deep: color-mix(in oklab, var(--bg), black 8%);
      --surface: rgba(255,255,255,0.02);
      --border: rgba(255,255,255,0.08);
      --success: #4ade80;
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
      -webkit-font-smoothing: antialiased;
    }

    .container{ max-width: var(--max); margin: 0 auto; padding: 20px }

    /* Header */
    .header{
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 16px 0 32px;
      border-bottom: 1px solid var(--glass);
      margin-bottom: 32px;
    }

    .brand{
      display: flex;
      gap: 12px;
      align-items: center;
    }

    .logo{
      width: 40px;
      height: 40px;
      border-radius: 8px;
      background: linear-gradient(135deg, var(--accent1), var(--accent2));
      display: grid;
      place-items: center;
      font-weight: 900;
      color: #0a0d15;
      letter-spacing: 0.5px;
      font-size: 16px;
    }

    .brand-info h1{
      margin: 0;
      font-size: 24px;
      font-weight: 800;
      color: var(--text);
    }

    .brand-info p{
      margin: 0;
      font-size: 13px;
      color: var(--muted);
    }

    .user-info{
      text-align: right;
    }

    .user-info h2{
      margin: 0 0 4px;
      font-size: 18px;
      font-weight: 700;
      color: var(--text);
    }

    .user-info p{
      margin: 0;
      font-size: 12px;
      color: var(--muted);
    }

    /* Dashboard Grid */
    .dashboard-grid{
      display: grid;
      grid-template-columns: 1fr 2fr;
      gap: 24px;
    }

    @media (max-width: 940px){
      .dashboard-grid{
        grid-template-columns: 1fr;
      }
    }

    /* Cards */
    .section-card{
      background: var(--card);
      border: 1px solid var(--glass);
      border-radius: var(--radius);
      padding: 24px;
      box-shadow: var(--shadow);
      position: relative;
      overflow: hidden;
    }

    .section-card::before{
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 2px;
      background: linear-gradient(90deg, transparent, var(--accent1), var(--accent2), transparent);
      opacity: 0.4;
    }

    .section-title{
      margin: 0 0 20px;
      font-size: 18px;
      font-weight: 700;
      color: var(--text);
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .section-title .icon{
      width: 20px;
      height: 20px;
      border-radius: 4px;
      background: linear-gradient(45deg, var(--accent1), var(--accent2));
      display: grid;
      place-items: center;
      font-size: 10px;
      color: #0a0d15;
      font-weight: 900;
    }

    /* Vendor List */
    .vendor-list{
      display: grid;
      gap: 12px;
    }

    .vendor-item{
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 16px;
      transition: all 0.2s ease;
      cursor: pointer;
    }

    .vendor-item:hover{
      background: color-mix(in oklab, var(--surface), white 2%);
      border-color: color-mix(in oklab, var(--border), white 50%);
      transform: translateY(-1px);
    }

    .vendor-header{
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 8px;
    }

    .vendor-name{
      font-weight: 700;
      font-size: 15px;
      color: var(--text);
      margin: 0;
    }

    .vendor-price{
      background: linear-gradient(90deg, var(--accent1), var(--accent2));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
      font-weight: 800;
      font-size: 14px;
    }

    .vendor-type{
      display: inline-block;
      padding: 4px 8px;
      background: rgba(255, 209, 102, 0.1);
      border: 1px solid rgba(255, 209, 102, 0.3);
      border-radius: 999px;
      font-size: 11px;
      color: var(--accent2);
      font-weight: 500;
      text-transform: uppercase;
      letter-spacing: 0.3px;
    }

    .vendor-actions{
      margin-top: 12px;
      display: flex;
      gap: 8px;
    }

    .btn{
      padding: 6px 12px;
      border-radius: 6px;
      border: 1px solid var(--border);
      background: var(--surface);
      color: var(--text);
      font-size: 12px;
      font-weight: 500;
      cursor: pointer;
      transition: all 0.2s ease;
      text-decoration: none;
    }

    .btn:hover{
      background: color-mix(in oklab, var(--surface), white 4%);
      border-color: color-mix(in oklab, var(--border), white 50%);
    }

    .btn-primary{
      background: linear-gradient(90deg, var(--accent1), var(--accent2));
      border: none;
      color: #0a0d15;
      font-weight: 700;
    }

    .btn-primary:hover{
      filter: brightness(1.05);
      transform: translateY(-1px);
    }

    /* Events List */
    .events-list{
      display: grid;
      gap: 16px;
    }

    .event-item{
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 20px;
      position: relative;
      transition: all 0.2s ease;
    }

    .event-item:hover{
      background: color-mix(in oklab, var(--surface), white 2%);
      border-color: color-mix(in oklab, var(--border), white 50%);
      transform: translateY(-1px);
    }

    .event-item::before{
      content: '';
      position: absolute;
      left: 0; top: 0; bottom: 0;
      width: 3px;
      background: linear-gradient(180deg, var(--accent1), var(--accent2));
      border-radius: 0 2px 2px 0;
    }

    .event-summary{
      font-weight: 600;
      font-size: 16px;
      color: var(--text);
      margin: 0 0 8px;
      line-height: 1.4;
    }

    .event-meta{
      display: flex;
      gap: 12px;
      align-items: center;
      font-size: 12px;
      color: var(--muted);
    }

    .event-status{
      padding: 3px 8px;
      background: rgba(74, 222, 128, 0.1);
      border: 1px solid rgba(74, 222, 128, 0.3);
      border-radius: 999px;
      color: var(--success);
      font-weight: 500;
      text-transform: uppercase;
      letter-spacing: 0.2px;
    }

    .event-status.planning{
      background: rgba(255, 209, 102, 0.1);
      border-color: rgba(255, 209, 102, 0.3);
      color: var(--accent2);
    }

    .event-status.completed{
      background: rgba(255, 107, 107, 0.1);
      border-color: rgba(255, 107, 107, 0.3);
      color: var(--accent1);
    }

    .event-actions{
      margin-top: 12px;
      display: flex;
      gap: 8px;
    }

    /* Quick Actions */
    .quick-actions{
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
      margin-top: 24px;
    }

    .action-btn{
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 16px;
      text-align: center;
      text-decoration: none;
      color: var(--text);
      transition: all 0.2s ease;
    }

    .action-btn:hover{
      background: color-mix(in oklab, var(--surface), white 2%);
      border-color: color-mix(in oklab, var(--border), white 50%);
      transform: translateY(-2px);
    }

    .action-btn h4{
      margin: 0 0 4px;
      font-size: 14px;
      font-weight: 700;
    }

    .action-btn p{
      margin: 0;
      font-size: 12px;
      color: var(--muted);
    }
  </style>
</head>
<body>
  <div class="container">
    <!-- Header -->
    <header class="header">
      <div class="brand">
        <div class="logo">EF</div>
        <div class="brand-info">
          <h1>EventFlow</h1>
          <p>Your Event Planning Hub</p>
        </div>
      </div>
      <div class="user-info">
        <h2>Welcome back, Priya!</h2>
        <p>Ready to plan amazing events?</p>
      </div>
    </header>

    <!-- Main Dashboard -->
    <main class="dashboard-grid">
      <!-- Available Vendors Section -->
      <aside class="section-card">
        <h2 class="section-title">
          <span class="icon">V</span>
          Available Vendors
        </h2>
        
        <div class="vendor-list">
          <!-- Sample Vendor Data -->
          <div class="vendor-item">
            <div class="vendor-header">
              <h3 class="vendor-name">Elegant Captures Studio</h3>
              <span class="vendor-price">₹45,000</span>
            </div>
            <span class="vendor-type">Wedding Photography</span>
            <div class="vendor-actions">
              <a href="#" class="btn">View Portfolio</a>
              <a href="#" class="btn btn-primary">Book Now</a>
            </div>
          </div>

          <div class="vendor-item">
            <div class="vendor-header">
              <h3 class="vendor-name">Royal Feast Catering</h3>
              <span class="vendor-price">₹850/plate</span>
            </div>
            <span class="vendor-type">Premium Catering</span>
            <div class="vendor-actions">
              <a href="#" class="btn">View Menu</a>
              <a href="#" class="btn btn-primary">Book Now</a>
            </div>
          </div>

          <div class="vendor-item">
            <div class="vendor-header">
              <h3 class="vendor-name">Melodic Nights DJ</h3>
              <span class="vendor-price">₹25,000</span>
            </div>
            <span class="vendor-type">Entertainment</span>
            <div class="vendor-actions">
              <a href="#" class="btn">Sample Tracks</a>
              <a href="#" class="btn btn-primary">Book Now</a>
            </div>
          </div>

          <div class="vendor-item">
            <div class="vendor-header">
              <h3 class="vendor-name">Bloom & Bliss Decor</h3>
              <span class="vendor-price">₹75,000</span>
            </div>
            <span class="vendor-type">Event Decoration</span>
            <div class="vendor-actions">
              <a href="#" class="btn">View Gallery</a>
              <a href="#" class="btn btn-primary">Book Now</a>
            </div>
          </div>

          <div class="vendor-item">
            <div class="vendor-header">
              <h3 class="vendor-name">Crimson Rose Venue</h3>
              <span class="vendor-price">₹1,20,000</span>
            </div>
            <span class="vendor-type">Wedding Venue</span>
            <div class="vendor-actions">
              <a href="#" class="btn">Virtual Tour</a>
              <a href="#" class="btn btn-primary">Book Now</a>
            </div>
          </div>
        </div>

        <div class="quick-actions">
          <a href="/browse-vendors" class="action-btn">
            <h4>Browse All</h4>
            <p>View complete vendor directory</p>
          </a>
          <a href="/add-vendor" class="action-btn">
            <h4>Add Vendor</h4>
            <p>Become a service provider</p>
          </a>
        </div>
      </aside>

      <!-- Your Events Section -->
      <section class="section-card">
        <h2 class="section-title">
          <span class="icon">E</span>
          Your Events
        </h2>

        <div class="events-list">
          <!-- Sample Event Data -->
          <div class="event-item">
            <h3 class="event-summary">Arjun & Meera Wedding Celebration</h3>
            <div class="event-meta">
              <span class="event-status">Active</span>
              <span>•</span>
              <span>December 15, 2025</span>
              <span>•</span>
              <span>450 guests</span>
            </div>
            <div class="event-actions">
              <a href="#" class="btn">Edit Event</a>
              <a href="#" class="btn">Manage Vendors</a>
              <a href="#" class="btn btn-primary">View Details</a>
            </div>
          </div>

          <div class="event-item">
            <h3 class="event-summary">Tech Corp Annual Gala 2025</h3>
            <div class="event-meta">
              <span class="event-status planning">Planning</span>
              <span>•</span>
              <span>March 22, 2026</span>
              <span>•</span>
              <span>300 guests</span>
            </div>
            <div class="event-actions">
              <a href="#" class="btn">Edit Event</a>
              <a href="#" class="btn">Manage Vendors</a>
              <a href="#" class="btn btn-primary">View Details</a>
            </div>
          </div>

          <div class="event-item">
            <h3 class="event-summary">Priya's 25th Birthday Bash</h3>
            <div class="event-meta">
              <span class="event-status completed">Completed</span>
              <span>•</span>
              <span>August 10, 2025</span>
              <span>•</span>
              <span>85 guests</span>
            </div>
            <div class="event-actions">
              <a href="#" class="btn">View Photos</a>
              <a href="#" class="btn">Feedback</a>
              <a href="#" class="btn btn-primary">View Details</a>
            </div>
          </div>

          <div class="event-item">
            <h3 class="event-summary">Startup Launch Event</h3>
            <div class="event-meta">
              <span class="event-status planning">Planning</span>
              <span>•</span>
              <span>January 18, 2026</span>
              <span>•</span>
              <span>200 guests</span>
            </div>
            <div class="event-actions">
              <a href="#" class="btn">Edit Event</a>
              <a href="#" class="btn">Manage Vendors</a>
              <a href="#" class="btn btn-primary">View Details</a>
            </div>
          </div>

          <div class="event-item">
            <h3 class="event-summary">Family Reunion & Celebration</h3>
            <div class="event-meta">
              <span class="event-status">Active</span>
              <span>•</span>
              <span>November 30, 2025</span>
              <span>•</span>
              <span>120 guests</span>
            </div>
            <div class="event-actions">
              <a href="#" class="btn">Edit Event</a>
              <a href="#" class="btn">Manage Vendors</a>
              <a href="#" class="btn btn-primary">View Details</a>
            </div>
          </div>
        </div>

        <div class="quick-actions">
          <a href="/create-event" class="action-btn">
            <h4>Create Event</h4>
            <p>Start planning your next celebration</p>
          </a>
          <a href="/event-templates" class="action-btn">
            <h4>Use Template</h4>
            <p>Get started with pre-made plans</p>
          </a>
        </div>
      </section>
    </main>
  </div>

  <script>
    // Add subtle interactions
    document.querySelectorAll('.vendor-item, .event-item').forEach(item => {
      item.addEventListener('click', function(e) {
        if(!e.target.closest('a, button')) {
          console.log('Item clicked:', this);
        }
      });
    });

    // Animate cards on load
    document.addEventListener('DOMContentLoaded', function() {
      const cards = document.querySelectorAll('.section-card');
      cards.forEach((card, index) => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        setTimeout(() => {
          card.style.transition = 'all 0.5s ease';
          card.style.opacity = '1';
          card.style.transform = 'translateY(0)';
        }, index * 100);
      });
    });
  </script>
</body>
</html>
