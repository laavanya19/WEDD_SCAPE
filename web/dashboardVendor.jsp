<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Vendor Dashboard — WeddScape</title>

  <!-- Minimal, self-contained styling so this JSP renders well standalone.
       Move styles to a CSS file in production. -->
  <style>
    :root{
      --bg:#0f1220; --card:#121426; --muted:#aeb6d9; --text:#e6e8f2;
      --accent1:#ff6b6b; --accent2:#ffd166; --glass:rgba(255,255,255,0.03);
      --radius:12px; --gap:14px; --max:1180px;
    }
    *{box-sizing:border-box}
    body{margin:0;font-family:Inter,system-ui,Segoe UI,Roboto,Arial;background:
      linear-gradient(180deg,#0d0f1a 0%, #0f1220 100%);color:var(--text);-webkit-font-smoothing:antialiased;}
    .container{max-width:var(--max);margin:0 auto;padding:20px}
    .nav{display:flex;align-items:center;justify-content:space-between;padding:12px 0}
    .brand{display:flex;gap:12px;align-items:center}
    .logo{width:40px;height:40px;border-radius:8px;background:linear-gradient(90deg,var(--accent1),var(--accent2));display:grid;place-items:center;font-weight:800;color:#081023}
    .nav-links{display:flex;gap:12px;align-items:center;color:var(--muted)}
    .cta{padding:8px 12px;border-radius:10px;background:linear-gradient(90deg,var(--accent1),var(--accent2));color:#081023;font-weight:700}
    .grid{display:grid;grid-template-columns:320px 1fr;gap:20px}
    @media (max-width:920px){.grid{grid-template-columns:1fr;}}
    /* left column */
    .panel{background:var(--card);border-radius:var(--radius);padding:16px;border:1px solid var(--glass)}
    .vendor-profile{display:flex;gap:12px;align-items:center}
    .avatar{width:72px;height:72px;border-radius:10px;background:#0d1220;display:grid;place-items:center;font-weight:800}
    .muted{color:var(--muted);font-size:13px}
    .stat-row{display:flex;gap:10px;margin-top:12px}
    .stat{flex:1;background:linear-gradient(180deg, rgba(255,255,255,0.02), transparent);padding:10px;border-radius:10px;text-align:center;border:1px solid rgba(255,255,255,0.03)}
    .stat .num{font-weight:800;font-size:18px;color:linear-gradient(90deg,var(--accent1),var(--accent2))}
    /* right column */
    .workspace{display:flex;flex-direction:column;gap:16px}
    .cards{display:grid;grid-template-columns:repeat(3,1fr);gap:12px}
    @media (max-width:920px){.cards{grid-template-columns:repeat(2,1fr)}}
    @media (max-width:600px){.cards{grid-template-columns:1fr}}
    .card{background:var(--card);padding:14px;border-radius:12px;border:1px solid var(--glass)}
    .card h4{margin:0 0 8px}
    .recent{display:grid;gap:10px}
    table{width:100%;border-collapse:collapse;font-size:14px;color:var(--muted)}
    th,td{padding:10px;text-align:left;border-bottom:1px solid rgba(255,255,255,0.02)}
    th{color:var(--text);font-weight:700;font-size:13px}
    .btn{padding:8px 10px;border-radius:8px;background:#1b1f36;border:1px solid rgba(255,255,255,0.03);color:var(--text);cursor:pointer}
    .btn.primary{background:linear-gradient(90deg,var(--accent1),var(--accent2));color:#081023;border:none}
    .tag{display:inline-block;padding:6px 8px;border-radius:999px;background:#0f1724;color:var(--muted);font-size:12px;border:1px solid rgba(255,255,255,0.03)}
    .message{display:flex;gap:10px;align-items:flex-start}
    .message .who{font-weight:700;color:var(--text)}
    .small{font-size:13px;color:var(--muted)}
    .empty{padding:18px;text-align:center;color:var(--muted)}
    /* footer */
    .footbar{margin-top:18px;padding:10px;border-radius:10px;background:linear-gradient(180deg,rgba(255,255,255,0.01),transparent);text-align:center;color:var(--muted);font-size:13px}
  </style>
</head>
<body>
  <div class="container">
    <!-- NAV -->
    <header class="nav" role="banner">
      <div class="brand" aria-hidden="true">
        <div class="logo">W</div>
        <div>
          <div style="font-weight:800">WeddScape</div>
          <div class="small muted">Vendor dashboard</div>
        </div>
      </div>

      <nav class="nav-links" aria-label="Vendor actions">
        <a href="/VendorProfile" class="small muted">Profile</a>
        <a href="/VendorBookings" class="small muted">Bookings</a>
        <a href="/VendorPayments" class="small muted">Payments</a>
        <a href="/logout" class="cta">Sign out</a>
      </nav>
    </header>

    <main class="grid" role="main">
      <!-- LEFT: vendor info -->
      <aside class="panel" aria-labelledby="profile-heading">
        <h3 id="profile-heading">Your profile</h3>

        <!-- dynamic vendor info -->
        <div class="vendor-profile" style="margin-top:12px">
          <div class="avatar" aria-hidden="true">
            <c:out value="${vendor.initials}" default="VN"/>
          </div>
          <div>
            <div style="font-weight:800;font-size:16px">
              <c:out value="${vendor.name}" default="Vendor Name"/>
            </div>
            <div class="muted"><c:out value="${vendor.category}" default="Caterer / Photographer"/></div>
            <div class="small muted" style="margin-top:6px">
              <c:out value="${vendor.city}" default="City, State"/> • Member since <fmt:formatDate value="${vendor.joinedAt}" pattern="yyyy"/>
            </div>
          </div>
        </div>

        <!-- quick stats -->
        <div class="stat-row" role="list" aria-label="Quick stats">
          <div class="stat" role="listitem">
            <div class="small muted">Upcoming jobs</div>
            <div class="num">${upcomingCount}</div>
          </div>
          <div class="stat" role="listitem">
            <div class="small muted">Pending payments</div>
            <div class="num">₹ <c:out value="${pendingAmount}" default="0.00"/></div>
          </div>
          <div class="stat" role="listitem">
            <div class="small muted">Avg rating</div>
            <div class="num"><c:out value="${vendor.avgRating}" default="4.8"/></div>
          </div>
        </div>

        <!-- contact & quick actions -->
        <div style="margin-top:14px;display:flex;gap:8px;">
          <a class="btn" href="/VendorEdit">Edit profile</a>
          <form method="post" action="/VendorToggleAvailability" style="display:inline">
            <input type="hidden" name="vendorId" value="${vendor.id}" />
            <button class="btn primary" type="submit">
              <c:choose>
                <c:when test="${vendor.available}">Go offline</c:when>
                <c:otherwise>Go online</c:otherwise>
              </c:choose>
            </button>
          </form>
        </div>

        <!-- tags / skills -->
        <div style="margin-top:14px">
          <div class="small muted">Services</div>
          <div style="margin-top:8px">
            <c:forEach var="s" items="${vendor.services}">
              <span class="tag">${s}</span>
            </c:forEach>
            <c:if test="${empty vendor.services}">
              <span class="small muted">No services listed</span>
            </c:if>
          </div>
        </div>
      </aside>

      <!-- RIGHT: workspace -->
      <section class="workspace" aria-labelledby="workspace-heading">
        <h2 id="workspace-heading" class="small muted">Overview</h2>

        <!-- top cards -->
        <div class="cards" role="region" aria-label="Key metrics">
          <div class="card" aria-hidden="false">
            <h4>Upcoming Bookings</h4>
            <div class="small muted">Next 7 days</div>
            <div style="margin-top:10px;font-weight:800">
              <c:out value="${upcomingCount}" default="0"/> bookings
            </div>
            <div style="margin-top:8px">
              <a href="/VendorBookings" class="btn">View bookings</a>
            </div>
          </div>

          <div class="card">
            <h4>Payments due</h4>
            <div class="small muted">Unsettled invoices</div>
            <div style="margin-top:10px;font-weight:800">₹ <c:out value="${pendingAmount}" default="0.00"/></div>
            <div style="margin-top:8px"><a href="/VendorPayments" class="btn">Manage invoices</a></div>
          </div>

          <div class="card">
            <h4>Messages</h4>
            <div class="small muted">Recent client chats</div>
            <div style="margin-top:10px">
              <c:forEach var="msg" items="${recentMessages}" varStatus="status">
                <div class="message" style="margin-bottom:8px">
                  <div style="width:8px;height:8px;border-radius:50%;background:#ffd166;margin-top:6px"></div>
                  <div>
                    <div class="who">${msg.senderName}</div>
                    <div class="small muted">${msg.preview}</div>
                  </div>
                </div>
                <c:if test="${status.index == 2}"><c:break/></c:if>
              </c:forEach>
              <c:if test="${empty recentMessages}"><div class="empty">No messages</div></c:if>
            </div>
            <div style="margin-top:8px"><a href="/VendorMessages" class="btn">Open chat</a></div>
          </div>
        </div>

        <!-- recent bookings table -->
        <div class="card" style="margin-top:8px">
          <h4>Recent bookings</h4>
          <div class="small muted">Latest 8 bookings (click to view)</div>
          <div class="recent" style="margin-top:10px">
            <table aria-label="Recent bookings table">
              <thead>
                <tr><th>Booking</th><th>Date</th><th>Client</th><th>Status</th><th>Action</th></tr>
              </thead>
              <tbody>
                <c:forEach var="b" items="${recentBookings}">
                  <tr>
                    <td>${b.title}</td>
                    <td><fmt:formatDate value="${b.date}" pattern="dd MMM yyyy, hh:mm a"/></td>
                    <td>${b.clientName}</td>
                    <td>${b.status}</td>
                    <td><a class="btn" href="/VendorBookingView?id=${b.id}">View</a></td>
                  </tr>
                </c:forEach>

                <c:if test="${empty recentBookings}">
                  <tr><td colspan="5" class="empty">No recent bookings</td></tr>
                </c:if>
              </tbody>
            </table>
          </div>
        </div>

        <!-- calendar & analytics -->
        <div style="display:grid;grid-template-columns:1fr 320px;gap:12px">
          <div class="card">
            <h4>Calendar (preview)</h4>
            <div class="small muted">Tap a booking for details</div>
            <!-- simple placeholder calendar: replace with full calendar component in production -->
            <div style="margin-top:12px;background:#0b0d18;padding:12px;border-radius:10px">
              <c:forEach var="day" items="${calendarPreview}">
                <div style="display:flex;justify-content:space-between;padding:8px;border-bottom:1px dashed rgba(255,255,255,0.02)">
                  <div><strong>${day.dateLabel}</strong><div class="small muted">${day.weekday}</div></div>
                  <div class="small muted">${day.count} jobs</div>
                </div>
              </c:forEach>
              <c:if test="${empty calendarPreview}"><div class="empty">No scheduled items</div></c:if>
            </div>
          </div>

          <aside class="card">
            <h4>Quick analytics</h4>
            <div class="small muted">30 day snapshot</div>
            <div style="margin-top:12px;display:flex;flex-direction:column;gap:10px">
              <div>
                <div class="small muted">Bookings</div>
                <div style="font-weight:800;font-size:18px">${analytics.bookings}</div>
              </div>
              <div>
                <div class="small muted">Revenue</div>
                <div style="font-weight:800;font-size:18px">₹ ${analytics.revenue}</div>
              </div>
              <div>
                <div class="small muted">Conversion</div>
                <div style="font-weight:800;font-size:18px">${analytics.conversion}%</div>
              </div>
            </div>
          </aside>
        </div>

        <!-- recent invoices -->
        <div class="card" style="margin-top:12px">
          <h4>Invoices</h4>
          <div class="small muted">Recent activity</div>
          <table style="margin-top:10px" aria-label="Invoices table">
            <thead><tr><th>Invoice</th><th>Amount</th><th>Date</th><th>Status</th><th></th></tr></thead>
            <tbody>
              <c:forEach var="inv" items="${recentInvoices}">
                <tr>
                  <td>${inv.number}</td>
                  <td>₹ ${inv.amount}</td>
                  <td><fmt:formatDate value="${inv.date}" pattern="dd MMM yyyy"/></td>
                  <td>${inv.status}</td>
                  <td><a class="btn" href="/VendorInvoiceView?id=${inv.id}">Open</a></td>
                </tr>
              </c:forEach>
              <c:if test="${empty recentInvoices}">
                <tr><td colspan="5" class="empty">No invoices yet</td></tr>
              </c:if>
            </tbody>
          </table>
        </div>

        <div class="footbar">
          Need support? <a href="/support" class="small muted">Contact WeddScape support</a>
        </div>
      </section>
    </main>
  </div>

  <!-- Minimal scripts for small interactions: enhance in production -->
  <script>
    // progressive placeholders: this file expects server-set attributes:
    // vendor, upcomingCount, pendingAmount, recentMessages, recentBookings, calendarPreview, analytics, recentInvoices
    // No client-side heavy logic here; navigation links point to servlet endpoints.
    (function(){
      // example safe fallback for lists when JSTL not present on client (server renders actual data).
      // This script reserved for tiny interactive bits in future.
    })();
  </script>
</body>
</html>
