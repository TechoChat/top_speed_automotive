
"use client";

import { useState } from "react";

const services = [
  { number: "01", title: "Logbook Servicing", description: "Keep your vehicle performing at its best with professional scheduled servicing.", icon: "◈" },
  { number: "02", title: "Engine Diagnostics", description: "Advanced diagnostic checks to identify issues and get you back on the road.", icon: "⌁" },
  { number: "03", title: "Brake Repairs", description: "Brake inspections, repairs and replacements for confident, safer driving.", icon: "◎" },
  { number: "04", title: "Tyres & Wheels", description: "Tyre inspections, replacements and wheel services for everyday reliability.", icon: "◉" },
  { number: "05", title: "Transmission", description: "Transmission inspections and servicing to keep your vehicle running smoothly.", icon: "⚙" },
  { number: "06", title: "Battery & Electrical", description: "Battery testing and electrical fault diagnosis for modern vehicles.", icon: "ϟ" },
];

const benefits = [
  ["01", "Experienced technicians", "Professional attention to your vehicle and its individual needs."],
  ["02", "Quality workmanship", "A careful approach to repairs, servicing and maintenance."],
  ["03", "Honest communication", "Clear explanations and quotes before work proceeds."],
  ["04", "Convenient bookings", "Get in touch and arrange a time that suits your schedule."],
];

const reviews = [
  { name: "Michael R.", car: "Regular customer", quote: "Professional service and clear communication throughout. The team explained what needed attention before proceeding.", rating: "★★★★★" },
  { name: "Sarah T.", car: "Local customer", quote: "Really appreciated the straightforward advice and friendly service. Booking and communication were easy.", rating: "★★★★★" },
  { name: "Daniel K.", car: "Vehicle owner", quote: "A great experience from start to finish. Everything was explained clearly and the process was simple.", rating: "★★★★★" },
];

export default function Home() {
  const [menuOpen, setMenuOpen] = useState(false);
  const [submitted, setSubmitted] = useState(false);

  function submitBooking(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault();
    setSubmitted(true);
  }

  return (
    <main>
      <div className="topbar">
        <div className="container topbar-inner">
          <span>168 Smart Road, St Agnes SA 5097</span>
          <span className="topbar-right">MON – FRI · CONTACT OUR TEAM FOR OPENING HOURS</span>
        </div>
      </div>

      <header className="header">
        <div className="container nav-inner">
          <a className="brand" href="#home">
            <span className="brand-mark">TS</span>
            <span className="brand-name">TOP SPEED<span>AUTOMOTIVE</span></span>
          </a>
          <button className="menu-toggle" onClick={() => setMenuOpen(!menuOpen)} aria-label="Toggle navigation">
            {menuOpen ? "✕" : "☰"}
          </button>
          <nav className={menuOpen ? "nav-links open" : "nav-links"}>
            <a href="#home" onClick={() => setMenuOpen(false)}>Home</a>
            <a href="#services" onClick={() => setMenuOpen(false)}>Our Services</a>
            <a href="#about" onClick={() => setMenuOpen(false)}>About Us</a>
            <a href="#reviews" onClick={() => setMenuOpen(false)}>Reviews</a>
            <a href="#contact" onClick={() => setMenuOpen(false)}>Contact</a>
            <a className="nav-cta" href="#booking" onClick={() => setMenuOpen(false)}>BOOK A SERVICE <span>↗</span></a>
          </nav>
        </div>
      </header>

      <section className="hero" id="home">
        <div className="hero-shade" />
        <div className="container hero-content">
          <div className="eyebrow"><span /> YOUR LOCAL AUTOMOTIVE SPECIALISTS</div>
          <h1>DRIVE WITH<br /> <span>CONFIDENCE.</span></h1>
          <p className="hero-description">
            Reliable automotive servicing and repairs, backed by quality workmanship and honest advice.
          </p>
          <div className="hero-actions">
            <a href="#booking" className="button button-orange">BOOK YOUR SERVICE <span>↗</span></a>
            <a href="#services" className="button button-outline">EXPLORE SERVICES <span>→</span></a>
          </div>
          <div className="hero-note"><span className="pulse" /> SERVICING ST AGNES & SURROUNDING ADELAIDE SUBURBS</div>
        </div>
        <div className="hero-index"><span>01</span> / AUTOMOTIVE CARE</div>
      </section>

      <section className="trust-strip">
        <div className="container trust-grid">
          <div><strong>QUALITY</strong><span>Workmanship first</span></div>
          <div><strong>HONEST</strong><span>Clear communication</span></div>
          <div><strong>LOCAL</strong><span>St Agnes, Adelaide</span></div>
          <div><strong>CARE</strong><span>Your vehicle matters</span></div>
        </div>
      </section>

      <section className="section services-section" id="services">
        <div className="container">
          <div className="section-heading">
            <div>
              <div className="eyebrow dark-eyebrow"><span /> WHAT WE DO</div>
              <h2>COMPLETE CARE.<br /><em>EVERY KILOMETRE.</em></h2>
            </div>
            <p>From routine maintenance to diagnosing unexpected issues, explore our automotive services.</p>
          </div>
          <div className="services-grid">
            {services.map((service) => (
              <article className="service-card" key={service.number}>
                <div className="service-top"><span>{service.number} / SERVICE</span><span className="service-icon">{service.icon}</span></div>
                <h3>{service.title}</h3>
                <p>{service.description}</p>
                <a href="#booking" className="service-link">ENQUIRE NOW <span>↗</span></a>
              </article>
            ))}
          </div>
          <div className="services-bottom">NOT SURE WHAT YOUR VEHICLE NEEDS? <a href="#booking">TALK TO OUR TEAM ↗</a></div>
        </div>
      </section>

      <section className="about-section" id="about">
        <div className="about-image" role="img" aria-label="Automotive technician working on a vehicle" />
        <div className="about-content">
          <div className="eyebrow"><span /> ABOUT TOP SPEED AUTOMOTIVE</div>
          <h2>MORE THAN<br />JUST A <em>SERVICE.</em></h2>
          <p>Looking after your vehicle should be straightforward. Top Speed Automotive is here to help local drivers with vehicle servicing, maintenance and repair needs.</p>
          <p>We believe in clear communication, practical advice and taking care of every vehicle that comes through the workshop.</p>
          <a href="#contact" className="button button-orange">GET TO KNOW US <span>↗</span></a>
        </div>
      </section>

      <section className="section why-section">
        <div className="container">
          <div className="eyebrow dark-eyebrow"><span /> THE TOP SPEED DIFFERENCE</div>
          <div className="section-heading">
            <h2>WHY DRIVERS<br /><em>CHOOSE US.</em></h2>
            <p>Good automotive care starts with trust. Here's what matters in every customer interaction.</p>
          </div>
          <div className="benefit-grid">
            {benefits.map(([number, title, description]) => (
              <div className="benefit" key={number}>
                <span className="benefit-number">{number}</span>
                <h3>{title}</h3>
                <p>{description}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section className="process-section">
        <div className="container">
          <div className="eyebrow"><span /> SIMPLE FROM START TO FINISH</div>
          <h2>GET BACK ON THE ROAD<br /><em>IN THREE STEPS.</em></h2>
          <div className="process-grid">
            <div><span>01</span><h3>Get in touch</h3><p>Tell us about your vehicle and what it needs.</p></div>
            <div><span>02</span><h3>Arrange a booking</h3><p>Our team can discuss your requirements and availability.</p></div>
            <div><span>03</span><h3>Leave it to us</h3><p>We'll communicate with you about the work required.</p></div>
          </div>
        </div>
      </section>

      <section className="section reviews-section" id="reviews">
        <div className="container">
          <div className="eyebrow dark-eyebrow"><span /> CUSTOMER EXPERIENCE</div>
          <div className="section-heading">
            <h2>GOOD SERVICE.<br /><em>GOOD WORDS.</em></h2>
            <p>A preview of the customer feedback section. Replace these demonstration testimonials with verified customer reviews before launch.</p>
          </div>
          <div className="reviews-grid">
            {reviews.map((review) => (
              <article className="review-card" key={review.name}>
                <div className="stars">{review.rating}</div>
                <p>“{review.quote}”</p>
                <div className="review-person"><span className="avatar">{review.name.charAt(0)}</span><div><strong>{review.name}</strong><small>{review.car} · Demo content</small></div></div>
              </article>
            ))}
          </div>
        </div>
      </section>

      <section className="booking-section" id="booking">
        <div className="container booking-layout">
          <div className="booking-intro">
            <div className="eyebrow"><span /> LET'S GET YOU MOVING</div>
            <h2>YOUR NEXT<br />SERVICE STARTS <em>HERE.</em></h2>
            <p>Tell us a little about your vehicle and what you need. Our team can get back to you to discuss the next steps.</p>
            <div className="booking-detail"><span>⌖</span><div><strong>VISIT OUR WORKSHOP</strong><p>168 Smart Road, St Agnes SA 5097</p></div></div>
            <div className="booking-detail"><span>↗</span><div><strong>HAVE A QUESTION?</strong><p>Get in touch with our team.</p></div></div>
          </div>

          <div className="booking-form-card">
            {submitted ? (
              <div className="success-state">
                <span className="success-icon">✓</span>
                <h3>THANK YOU!</h3>
                <p>Your demonstration enquiry has been recorded in this browser session. No real booking has been sent.</p>
                <button className="button button-orange" onClick={() => setSubmitted(false)}>SUBMIT ANOTHER ENQUIRY</button>
              </div>
            ) : (
              <>
                <div className="form-heading"><span>01 / SERVICE REQUEST</span><h3>HOW CAN WE HELP?</h3><p>Fill in your details and we'll take it from there.</p></div>
                <form onSubmit={submitBooking}>
                  <div className="form-row">
                    <label>YOUR NAME<input required placeholder="Full name" /></label>
                    <label>PHONE NUMBER<input required type="tel" placeholder="04XX XXX XXX" /></label>
                  </div>
                  <label>EMAIL ADDRESS<input required type="email" placeholder="you@example.com" /></label>
                  <div className="form-row">
                    <label>VEHICLE MAKE<input required placeholder="e.g. Toyota" /></label>
                    <label>VEHICLE MODEL<input required placeholder="e.g. Corolla" /></label>
                  </div>
                  <label>SERVICE REQUIRED
                    <select required defaultValue=""><option value="" disabled>Select a service</option><option>Logbook servicing</option><option>Engine diagnostics</option><option>Brake repairs</option><option>Tyres and wheels</option><option>Transmission</option><option>Battery and electrical</option><option>Other / Not sure</option></select>
                  </label>
                  <label>ADDITIONAL DETAILS<textarea rows={3} placeholder="Tell us a little more about what your vehicle needs..." /></label>
                  <button type="submit" className="button button-orange form-submit">SEND SERVICE ENQUIRY <span>↗</span></button>
                  <small className="form-disclaimer">DEMO ONLY · Your details are not transmitted or stored.</small>
                </form>
              </>
            )}
          </div>
        </div>
      </section>

      <section className="contact-section" id="contact">
        <div className="container contact-inner">
          <div><div className="eyebrow"><span /> FIND YOUR WAY TO US</div><h2>LET'S TALK<br /><em>AUTOMOTIVE.</em></h2></div>
          <div className="contact-address"><span>WORKSHOP ADDRESS</span><strong>168 Smart Road<br />St Agnes SA 5097</strong><a href="https://www.google.com/maps/search/?api=1&query=168+Smart+Road+St+Agnes+SA+5097" target="_blank" rel="noreferrer">GET DIRECTIONS ↗</a></div>
        </div>
      </section>

      <footer className="footer">
        <div className="container footer-main">
          <a className="brand footer-brand" href="#home"><span className="brand-mark">TS</span><span className="brand-name">TOP SPEED<span>AUTOMOTIVE</span></span></a>
          <p>Professional automotive care.<br />St Agnes, South Australia.</p>
          <a className="footer-top" href="#home">BACK TO TOP ↑</a>
        </div>
        <div className="container footer-bottom">
          <span>© 2026 TOP SPEED AUTOMOTIVE · DEMONSTRATION WEBSITE</span>
          <span>DESIGNED FOR THE ROAD AHEAD.</span>
        </div>
      </footer>
    </main>
  );
}
