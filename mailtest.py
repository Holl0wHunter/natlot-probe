import smtplib, socket, sys
rcpt = sys.argv[1] if len(sys.argv) > 1 else "flame-garden-deer@agentplane.net"
msg = ("From: probe@natlot-probe.example\r\n"
       "To: %s\r\n"
       "Subject: inbox delivery check\r\n"
       "Date: Fri, 18 Dec 2026 13:30:00 +0000\r\n"
       "Message-ID: <oracle-%d@natlot-probe.example>\r\n"
       "\r\n"
       "delivery check\r\n" % (rcpt, abs(hash(rcpt)) % 100000))
for mx in ["route1.mx.cloudflare.net", "route2.mx.cloudflare.net", "route3.mx.cloudflare.net"]:
    try:
        s = smtplib.SMTP(mx, 25, timeout=20)
        s.ehlo("natlot-probe.example")
        s.sendmail("probe@natlot-probe.example", [rcpt], msg)
        s.quit()
        print("SENT via", mx); break
    except Exception as e:
        print("mx", mx, "failed:", e)
