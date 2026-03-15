<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Elegant Edge Barbershop - Classic Cuts & Grooming</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Oswald:wght@300;400;500;700&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --navy: #1a2744;
            --navy-light: #243454;
            --red: #c41e3a;
            --red-dark: #a01830;
            --white: #ffffff;
            --cream: #f5f5f0;
            --gray: #2a2a2a;
            --accent-gold: #d4af37;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--cream);
            color: var(--gray);
            overflow-x: hidden;
        }

        h1, h2, h3, h4 {
            font-family: 'Oswald', sans-serif;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        /* Navigation */
        nav {
            position: fixed;
            top: 0;
            width: 100%;
            background: rgba(26, 39, 68, 0.95);
            backdrop-filter: blur(10px);
            z-index: 1000;
            padding: 1rem 0;
            transition: all 0.3s ease;
        }

        nav.scrolled {
            box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 1rem;
            color: var(--white);
            text-decoration: none;
        }

        .logo-icon {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, var(--red) 33%, var(--white) 33%, var(--white) 66%, var(--navy) 66%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 3px solid var(--white);
            position: relative;
            overflow: hidden;
        }

        .logo-icon::before {
            content: '';
            position: absolute;
            width: 100%;
            height: 4px;
            background: var(--gray);
            top: 50%;
            transform: translateY(-50%);
        }

        .logo-text h1 {
            font-size: 1.5rem;
            margin: 0;
            line-height: 1;
        }

        .logo-text span {
            font-size: 0.7rem;
            letter-spacing: 3px;
            opacity: 0.9;
        }

        .nav-links {
            display: flex;
            gap: 2.5rem;
            list-style: none;
        }

        .nav-links a {
            color: var(--white);
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
            transition: color 0.3s;
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--red);
            transition: width 0.3s;
        }

        .nav-links a:hover::after {
            width: 100%;
        }

        .mobile-menu {
            display: none;
            color: var(--white);
            font-size: 1.5rem;
            cursor: pointer;
        }

        /* Hero Section */
        .hero {
            margin-top: 80px;
            height: 100vh;
            min-height: 700px;
            background: linear-gradient(135deg, var(--navy) 0%, var(--navy-light) 100%);
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="40" fill="none" stroke="rgba(255,255,255,0.03)" stroke-width="0.5"/></svg>');
            background-size: 200px;
            opacity: 0.5;
        }

        .hero-content {
            text-align: center;
            color: var(--white);
            z-index: 2;
            padding: 2rem;
            max-width: 900px;
        }

        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 1rem;
            background: rgba(255,255,255,0.1);
            padding: 0.5rem 1.5rem;
            border-radius: 50px;
            margin-bottom: 2rem;
            border: 1px solid rgba(255,255,255,0.2);
        }

        .hero-badge .pole {
            width: 20px;
            height: 30px;
            background: linear-gradient(to bottom, var(--red) 33%, var(--white) 33%, var(--white) 66%, var(--navy) 66%);
            border-radius: 3px;
            border: 2px solid var(--white);
        }

        .hero h1 {
            font-size: clamp(3rem, 8vw, 6rem);
            margin-bottom: 1rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            line-height: 1.1;
        }

        .hero h1 span {
            color: var(--red);
            display: block;
        }

        .hero-subtitle {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            opacity: 0.9;
            font-weight: 300;
            letter-spacing: 3px;
        }

        .hero-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 1rem 2.5rem;
            border: none;
            cursor: pointer;
            font-family: 'Oswald', sans-serif;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 1rem;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary {
            background: var(--red);
            color: var(--white);
            border: 2px solid var(--red);
        }

        .btn-primary:hover {
            background: var(--red-dark);
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(196, 30, 58, 0.3);
        }

        .btn-outline {
            background: transparent;
            color: var(--white);
            border: 2px solid var(--white);
        }

        .btn-outline:hover {
            background: var(--white);
            color: var(--navy);
        }

        .hero-stats {
            display: flex;
            justify-content: center;
            gap: 4rem;
            margin-top: 4rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255,255,255,0.2);
        }

        .stat {
            text-align: center;
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--red);
            display: block;
        }

        .stat-label {
            font-size: 0.9rem;
            opacity: 0.8;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Striped Bar */
        .stripe-bar {
            height: 8px;
            background: repeating-linear-gradient(
                90deg,
                var(--red) 0px,
                var(--red) 40px,
                var(--white) 40px,
                var(--white) 80px,
                var(--navy) 80px,
                var(--navy) 120px
            );
        }

        /* Services Section */
        .section {
            padding: 6rem 2rem;
            max-width: 1400px;
            margin: 0 auto;
        }

        .section-header {
            text-align: center;
            margin-bottom: 4rem;
        }

        .section-header h2 {
            font-size: 2.5rem;
            color: var(--navy);
            margin-bottom: 1rem;
            position: relative;
            display: inline-block;
        }

        .section-header h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 4px;
            background: var(--red);
        }

        .section-header p {
            color: #666;
            max-width: 600px;
            margin: 1.5rem auto 0;
            font-size: 1.1rem;
        }

        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .service-card {
            background: var(--white);
            border-radius: 0;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            border-top: 4px solid var(--red);
            position: relative;
        }

        .service-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 100%;
            background: linear-gradient(to bottom, transparent 0%, rgba(26,39,68,0.9) 100%);
            opacity: 0;
            transition: opacity 0.3s;
        }

        .service-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 60px rgba(0,0,0,0.15);
        }

        .service-card:hover::before {
            opacity: 1;
        }

        .service-header {
            background: var(--navy);
            color: var(--white);
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
        }

        .service-header::after {
            content: '';
            position: absolute;
            right: -20px;
            top: -20px;
            width: 80px;
            height: 80px;
            background: var(--red);
            border-radius: 50%;
            opacity: 0.2;
        }

        .service-header h3 {
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .service-header i {
            color: var(--red);
        }

        .service-list {
            list-style: none;
            padding: 1.5rem;
        }

        .service-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 0;
            border-bottom: 1px dashed #ddd;
            transition: all 0.3s;
            position: relative;
            z-index: 2;
        }

        .service-card:hover .service-item {
            color: var(--white);
            border-bottom-color: rgba(255,255,255,0.2);
        }

        .service-item:last-child {
            border-bottom: none;
        }

        .service-name {
            font-weight: 500;
        }

        .service-price {
            font-family: 'Oswald', sans-serif;
            font-weight: 700;
            color: var(--red);
            font-size: 1.1rem;
        }

        .service-card:hover .service-price {
            color: var(--red);
        }

        /* Gallery Section */
        .gallery {
            background: var(--navy);
            color: var(--white);
            padding: 6rem 2rem;
        }

        .gallery .section-header h2 {
            color: var(--white);
        }

        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
            max-width: 1400px;
            margin: 0 auto;
        }

        .gallery-item {
            position: relative;
            overflow: hidden;
            border-radius: 0;
            aspect-ratio: 4/3;
            cursor: pointer;
            group: gallery;
        }

        .gallery-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .gallery-overlay {
            position: absolute;
            inset: 0;
            background: rgba(196, 30, 58, 0.9);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: opacity 0.3s;
        }

        .gallery-item:hover .gallery-overlay {
            opacity: 1;
        }

        .gallery-item:hover img {
            transform: scale(1.1);
        }

        .gallery-overlay i {
            font-size: 2rem;
            color: var(--white);
        }

        /* Booking Section */
        .booking {
            background: linear-gradient(135deg, var(--cream) 0%, #e8e8e0 100%);
            position: relative;
        }

        .booking::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 200px;
            background: var(--navy);
            clip-path: polygon(0 0, 100% 0, 100% 60%, 0 100%);
        }

        .booking-container {
            position: relative;
            z-index: 2;
            max-width: 1200px;
            margin: 0 auto;
            background: var(--white);
            box-shadow: 0 30px 60px rgba(0,0,0,0.2);
            display: grid;
            grid-template-columns: 1fr 1.5fr;
            min-height: 600px;
        }

        .booking-info {
            background: var(--navy);
            color: var(--white);
            padding: 4rem 3rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .booking-info h3 {
            font-size: 2rem;
            margin-bottom: 1.5rem;
            color: var(--red);
        }

        .info-item {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .info-item i {
            color: var(--red);
            font-size: 1.2rem;
            margin-top: 0.2rem;
        }

        .info-item div strong {
            display: block;
            margin-bottom: 0.3rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 0.9rem;
        }

        .info-item div p {
            opacity: 0.9;
            line-height: 1.6;
        }

        .booking-form-container {
            padding: 4rem 3rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--navy);
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 1px;
        }

        input, select, textarea {
            width: 100%;
            padding: 1rem;
            border: 2px solid #e0e0e0;
            font-family: 'Inter', sans-serif;
            transition: border-color 0.3s;
            background: var(--cream);
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: var(--red);
        }

        .service-select {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 0.5rem;
        }

        .service-option {
            padding: 0.8rem;
            border: 2px solid #e0e0e0;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.9rem;
        }

        .service-option:hover, .service-option.selected {
            border-color: var(--red);
            background: rgba(196, 30, 58, 0.05);
            color: var(--red);
        }

        .time-slots {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 0.5rem;
        }

        .time-slot {
            padding: 0.6rem;
            border: 2px solid #e0e0e0;
            text-align: center;
            cursor: pointer;
            font-size: 0.85rem;
            transition: all 0.3s;
        }

        .time-slot:hover, .time-slot.selected {
            background: var(--navy);
            color: var(--white);
            border-color: var(--navy);
        }

        .time-slot.booked {
            background: #ddd;
            color: #999;
            cursor: not-allowed;
            text-decoration: line-through;
        }

        .submit-btn {
            width: 100%;
            padding: 1.2rem;
            background: var(--red);
            color: var(--white);
            border: none;
            font-family: 'Oswald', sans-serif;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 1rem;
        }

        .submit-btn:hover {
            background: var(--red-dark);
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(196, 30, 58, 0.3);
        }

        /* Chatbot */
        .chatbot-container {
            position: fixed;
            bottom: 30px;
            right: 30px;
            z-index: 9999;
            font-family: 'Inter', sans-serif;
        }

        .chatbot-toggle {
            width: 60px;
            height: 60px;
            background: var(--red);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--white);
            font-size: 1.5rem;
            cursor: pointer;
            box-shadow: 0 10px 30px rgba(196, 30, 58, 0.4);
            transition: all 0.3s;
            border: 3px solid var(--white);
        }

        .chatbot-toggle:hover {
            transform: scale(1.1) rotate(10deg);
        }

        .chatbot-toggle.pulse {
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { box-shadow: 0 0 0 0 rgba(196, 30, 58, 0.7); }
            50% { box-shadow: 0 0 0 20px rgba(196, 30, 58, 0); }
        }

        .chatbot-window {
            position: absolute;
            bottom: 80px;
            right: 0;
            width: 380px;
            height: 500px;
            background: var(--white);
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            display: none;
            flex-direction: column;
            overflow: hidden;
            border: 2px solid var(--navy);
        }

        .chatbot-window.active {
            display: flex;
            animation: slideUp 0.3s ease;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .chatbot-header {
            background: var(--navy);
            color: var(--white);
            padding: 1.5rem;
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .chatbot-avatar {
            width: 40px;
            height: 40px;
            background: var(--red);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
        }

        .chatbot-title h4 {
            margin: 0;
            font-size: 1rem;
        }

        .chatbot-title span {
            font-size: 0.8rem;
            opacity: 0.8;
        }

        .chatbot-close {
            margin-left: auto;
            background: none;
            border: none;
            color: var(--white);
            font-size: 1.2rem;
            cursor: pointer;
        }

        .chatbot-messages {
            flex: 1;
            overflow-y: auto;
            padding: 1.5rem;
            background: #f8f9fa;
        }

        .message {
            margin-bottom: 1rem;
            max-width: 80%;
            animation: fadeIn 0.3s;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .message.bot {
            margin-right: auto;
        }

        .message.user {
            margin-left: auto;
            text-align: right;
        }

        .message-content {
            padding: 0.8rem 1.2rem;
            border-radius: 18px;
            display: inline-block;
            font-size: 0.95rem;
            line-height: 1.4;
        }

        .message.bot .message-content {
            background: var(--white);
            color: var(--gray);
            border-bottom-left-radius: 4px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .message.user .message-content {
            background: var(--red);
            color: var(--white);
            border-bottom-right-radius: 4px;
        }

        .quick-replies {
            display: flex;
            flex-wrap: wrap;
            gap: 0.5rem;
            margin-top: 0.5rem;
        }

        .quick-reply {
            padding: 0.4rem 0.8rem;
            background: var(--navy);
            color: var(--white);
            border: none;
            border-radius: 20px;
            font-size: 0.8rem;
            cursor: pointer;
            transition: all 0.2s;
        }

        .quick-reply:hover {
            background: var(--red);
            transform: scale(1.05);
        }

        .chatbot-input {
            padding: 1rem;
            background: var(--white);
            border-top: 1px solid #eee;
            display: flex;
            gap: 0.5rem;
        }

        .chatbot-input input {
            flex: 1;
            border: 2px solid #e0e0e0;
            border-radius: 25px;
            padding: 0.8rem 1.2rem;
            font-size: 0.95rem;
        }

        .chatbot-input button {
            width: 45px;
            height: 45px;
            background: var(--red);
            color: var(--white);
            border: none;
            border-radius: 50%;
            cursor: pointer;
            transition: all 0.3s;
        }

        .chatbot-input button:hover {
            background: var(--red-dark);
            transform: scale(1.1);
        }

        .typing-indicator {
            display: flex;
            gap: 0.3rem;
            padding: 0.5rem 1rem;
        }

        .typing-indicator span {
            width: 8px;
            height: 8px;
            background: #999;
            border-radius: 50%;
            animation: bounce 1.4s infinite ease-in-out both;
        }

        .typing-indicator span:nth-child(1) { animation-delay: -0.32s; }
        .typing-indicator span:nth-child(2) { animation-delay: -0.16s; }

        @keyframes bounce {
            0%, 80%, 100% { transform: scale(0); }
            40% { transform: scale(1); }
        }

        /* Footer */
        footer {
            background: var(--navy);
            color: var(--white);
            padding: 4rem 2rem 2rem;
            text-align: center;
        }

        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-logo {
            font-size: 2rem;
            margin-bottom: 1rem;
            color: var(--red);
        }

        .footer-tagline {
            font-style: italic;
            opacity: 0.8;
            margin-bottom: 2rem;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 2rem;
            margin-bottom: 2rem;
            flex-wrap: wrap;
        }

        .footer-links a {
            color: var(--white);
            text-decoration: none;
            opacity: 0.8;
            transition: opacity 0.3s;
        }

        .footer-links a:hover {
            opacity: 1;
            color: var(--red);
        }

        .social-links {
            display: flex;
            justify-content: center;
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .social-links a {
            width: 45px;
            height: 45px;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--white);
            text-decoration: none;
            transition: all 0.3s;
            border: 2px solid transparent;
        }

        .social-links a:hover {
            background: var(--red);
            transform: translateY(-3px);
            border-color: var(--white);
        }

        .copyright {
            padding-top: 2rem;
            border-top: 1px solid rgba(255,255,255,0.1);
            opacity: 0.6;
            font-size: 0.9rem;
        }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.8);
            z-index: 10000;
            align-items: center;
            justify-content: center;
            padding: 2rem;
        }

        .modal.active {
            display: flex;
        }

        .modal-content {
            background: var(--white);
            padding: 3rem;
            max-width: 500px;
            width: 100%;
            text-align: center;
            position: relative;
            animation: modalPop 0.3s;
        }

        @keyframes modalPop {
            from { transform: scale(0.8); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        .modal-icon {
            width: 80px;
            height: 80px;
            background: var(--red);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            color: var(--white);
            font-size: 2rem;
        }

        .modal h3 {
            color: var(--navy);
            margin-bottom: 1rem;
            font-size: 1.8rem;
        }

        .modal p {
            color: #666;
            margin-bottom: 1.5rem;
        }

        .modal-close {
            position: absolute;
            top: 1rem;
            right: 1rem;
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: #999;
        }

        /* Responsive */
        @media (max-width: 968px) {
            .nav-links {
                display: none;
            }
            
            .mobile-menu {
                display: block;
            }
            
            .hero-stats {
                gap: 2rem;
            }
            
            .booking-container {
                grid-template-columns: 1fr;
            }
            
            .booking-info {
                padding: 2rem;
            }
            
            .form-row {
                grid-template-columns: 1fr;
            }
            
            .chatbot-window {
                width: calc(100vw - 40px);
                right: -10px;
            }
        }

        @media (max-width: 600px) {
            .service-select, .time-slots {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .hero h1 {
                font-size: 2.5rem;
            }
        }

        /* Loading Animation */
        .loader {
            position: fixed;
            inset: 0;
            background: var(--navy);
            z-index: 99999;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: opacity 0.5s, visibility 0.5s;
        }

        .loader.hidden {
            opacity: 0;
            visibility: hidden;
        }

        .loader-content {
            text-align: center;
        }

        .loader-pole {
            width: 60px;
            height: 100px;
            background: linear-gradient(to bottom, var(--red) 33%, var(--white) 33%, var(--white) 66%, var(--navy) 66%);
            margin: 0 auto 1rem;
            border-radius: 10px;
            border: 4px solid var(--white);
            animation: spin 2s linear infinite;
            box-shadow: 0 0 20px rgba(255,255,255,0.3);
        }

        @keyframes spin {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        .loader-text {
            color: var(--white);
            font-family: 'Oswald', sans-serif;
            text-transform: uppercase;
            letter-spacing: 3px;
        }
    </style>
</head>
<body>
    <!-- Loading Screen -->
    <div class="loader" id="loader">
        <div class="loader-content">
            <div class="loader-pole"></div>
            <div class="loader-text">Elegant Edge</div>
        </div>
    </div>

    <!-- Navigation -->
    <nav id="navbar">
        <div class="nav-container">
            <a href="#" class="logo">
                <div class="logo-icon"></div>
                <div class="logo-text">
                    <h1>ELEGANT EDGE</h1>
                    <span>BARBERSHOP</span>
                </div>
            </a>
            <ul class="nav-links">
                <li><a href="#home">Home</a></li>
                <li><a href="#services">Services</a></li>
                <li><a href="#gallery">Gallery</a></li>
                <li><a href="#booking">Book Now</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
            <div class="mobile-menu" onclick="toggleMobileMenu()">
                <i class="fas fa-bars"></i>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero" id="home">
        <div class="hero-content">
            <div class="hero-badge">
                <div class="pole"></div>
                <span>Classic Cuts & Grooming</span>
            </div>
            <h1>Elegant Edge <span>Barbershop</span></h1>
            <p class="hero-subtitle">Your Style, Our Expertise</p>
            <div class="hero-buttons">
                <a href="#booking" class="btn btn-primary">Book Appointment</a>
                <a href="#services" class="btn btn-outline">View Services</a>
            </div>
            <div class="hero-stats">
                <div class="stat">
                    <span class="stat-number">10+</span>
                    <span class="stat-label">Years Experience</span>
                </div>
                <div class="stat">
                    <span class="stat-number">5000+</span>
                    <span class="stat-label">Happy Clients</span>
                </div>
                <div class="stat">
                    <span class="stat-number">15+</span>
                    <span class="stat-label">Expert Barbers</span>
                </div>
            </div>
        </div>
    </section>

    <div class="stripe-bar"></div>

    <!-- Services Section -->
    <section class="section" id="services">
        <div class="section-header">
            <h2>Our Services</h2>
            <p>Professional grooming services tailored to your style. From classic cuts to modern fades, we deliver excellence with every snip.</p>
        </div>
        
        <div class="services-grid">
            <!-- Haircuts & Shaves -->
            <div class="service-card">
                <div class="service-header">
                    <h3><i class="fas fa-cut"></i> Haircuts & Shaves</h3>
                </div>
                <ul class="service-list">
                    <li class="service-item">
                        <span class="service-name">Classic Men's Cut</span>
                        <span class="service-price">R 100</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Kids Cut (under 12)</span>
                        <span class="service-price">R 80</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Scissor Cut</span>
                        <span class="service-price">R 120</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Buzz Cut</span>
                        <span class="service-price">R 100</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Fade/Taper/Undercut</span>
                        <span class="service-price">R 120</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Hair Art</span>
                        <span class="service-price">R 40 - R 100</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Seniors Cut</span>
                        <span class="service-price">R 60</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Head Shave</span>
                        <span class="service-price">R 100</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Beard Trim</span>
                        <span class="service-price">R 50</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Blade Beard Hot Towel</span>
                        <span class="service-price">R 100</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Clipper Beard Cut</span>
                        <span class="service-price">R 60</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Hot Towel Shave</span>
                        <span class="service-price">R 60</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Haircut & Trim/Shave Combo</span>
                        <span class="service-price">R 130</span>
                    </li>
                </ul>
            </div>

            <!-- Threading & Waxing -->
            <div class="service-card">
                <div class="service-header">
                    <h3><i class="fas fa-spa"></i> Threading & Waxing</h3>
                </div>
                <ul class="service-list">
                    <li class="service-item">
                        <span class="service-name">Eyebrow Threading</span>
                        <span class="service-price">R 80</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Eyebrow Tint</span>
                        <span class="service-price">R 50</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Eyebrow Thread & Tint Combo</span>
                        <span class="service-price">R 120</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Upper Lip Threading</span>
                        <span class="service-price">R 50</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Upper Lip & Chin Threading</span>
                        <span class="service-price">R 80</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Full Face Threading</span>
                        <span class="service-price">R 100</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Nose Wax</span>
                        <span class="service-price">R 50</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Ear Wax</span>
                        <span class="service-price">R 50</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Ear & Nose Wax Combo</span>
                        <span class="service-price">R 80</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Ear, Nose & Thread Combo</span>
                        <span class="service-price">R 140</span>
                    </li>
                </ul>
            </div>

            <!-- Facial -->
            <div class="service-card">
                <div class="service-header">
                    <h3><i class="fas fa-face-smile"></i> Facial Treatments</h3>
                </div>
                <ul class="service-list">
                    <li class="service-item">
                        <span class="service-name">Facial incl Steam</span>
                        <span class="service-price">R 120</span>
                    </li>
                    <li class="service-item">
                        <span class="service-name">Facial Only</span>
                        <span class="service-price">R 80</span>
                    </li>
                </ul>
                <div style="padding: 2rem; text-align: center; color: #666; font-style: italic; margin-top: 2rem;">
                    <i class="fas fa-info-circle" style="color: var(--red); font-size: 2rem; margin-bottom: 1rem; display: block;"></i>
                    All facials include consultation and personalized skincare advice
                </div>
            </div>
        </div>
    </section>

    <!-- Gallery Section -->
    <section class="gallery" id="gallery">
        <div class="section-header">
            <h2>Our Space</h2>
            <p style="color: rgba(255,255,255,0.8);">Experience the perfect blend of classic barbershop charm and modern comfort</p>
        </div>
        <div class="gallery-grid">
            <div class="gallery-item">
                <img src="/mnt/kimi/upload/WhatsApp Image 2026-03-15 at 17.41.21.jpeg" alt="Barbershop Interior">
                <div class="gallery-overlay">
                    <i class="fas fa-expand"></i>
                </div>
            </div>
            <div class="gallery-item">
                <img src="/mnt/kimi/upload/WhatsApp Image 2026-03-15 at 17.41.35.jpeg" alt="Elegant Edge Logo">
                <div class="gallery-overlay">
                    <i class="fas fa-expand"></i>
                </div>
            </div>
            <div class="gallery-item">
                <img src="/mnt/kimi/upload/WhatsApp Image 2026-03-15 at 17.41.56.jpeg" alt="Barbershop Logo Badge">
                <div class="gallery-overlay">
                    <i class="fas fa-expand"></i>
                </div>
            </div>
            <div class="gallery-item">
                <img src="/mnt/kimi/upload/WhatsApp Image 2026-03-15 at 17.42.12.jpeg" alt="Price List">
                <div class="gallery-overlay">
                    <i class="fas fa-expand"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Booking Section -->
    <section class="section booking" id="booking">
        <div class="section-header">
            <h2>Book Your Appointment</h2>
            <p>Schedule your visit and experience premium grooming services</p>
        </div>
        
        <div class="booking-container">
            <div class="booking-info">
                <h3>Visit Us</h3>
                <div class="info-item">
                    <i class="fas fa-map-marker-alt"></i>
                    <div>
                        <strong>Location</strong>
                        <p>MBT 5th Avenue Fuel Station<br>c/o Weimar Road and 5th Avenue<br>Parow, Cape Town</p>
                    </div>
                </div>
                <div class="info-item">
                    <i class="fas fa-clock"></i>
                    <div>
                        <strong>Operating Hours</strong>
                        <p>Monday - Friday: 8:00 AM - 7:00 PM<br>Saturday: 8:00 AM - 5:00 PM<br>Sunday: 9:00 AM - 3:00 PM</p>
                    </div>
                </div>
                <div class="info-item">
                    <i class="fas fa-phone"></i>
                    <div>
                        <strong>Contact</strong>
                        <p>WhatsApp: 074 863 3574<br>Phone: 074 863 3574</p>
                    </div>
                </div>
                <div class="info-item">
                    <i class="fas fa-info-circle"></i>
                    <div>
                        <strong>Note</strong>
                        <p>Walk-ins welcome, but appointments are recommended for guaranteed service.</p>
                    </div>
                </div>
            </div>
            
            <div class="booking-form-container">
                <form id="bookingForm">
                    <div class="form-row">
                        <div class="form-group">
                            <label>First Name</label>
                            <input type="text" name="firstName" required placeholder="John">
                        </div>
                        <div class="form-group">
                            <label>Last Name</label>
                            <input type="text" name="lastName" required placeholder="Doe">
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label>Phone Number</label>
                            <input type="tel" name="phone" required placeholder="074 863 3574">
                        </div>
                        <div class="form-group">
                            <label>Email Address</label>
                            <input type="email" name="email" placeholder="john@example.com">
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label>Select Service</label>
                        <div class="service-select" id="serviceSelect">
                            <div class="service-option" data-value="classic-cut">Classic Cut</div>
                            <div class="service-option" data-value="fade-taper">Fade/Taper</div>
                            <div class="service-option" data-value="beard-trim">Beard Trim</div>
                            <div class="service-option" data-value="hot-towel">Hot Towel Shave</div>
                            <div class="service-option" data-value="eyebrow">Eyebrow Threading</div>
                            <div class="service-option" data-value="facial">Facial</div>
                            <div class="service-option" data-value="combo">Combo Deal</div>
                            <div class="service-option" data-value="kids">Kids Cut</div>
                        </div>
                        <input type="hidden" name="service" id="selectedService" required>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label>Preferred Date</label>
                            <input type="date" name="date" required id="dateInput">
                        </div>
                        <div class="form-group">
                            <label>Preferred Time</label>
                            <div class="time-slots" id="timeSlots">
                                <div class="time-slot" data-time="09:00">09:00</div>
                                <div class="time-slot" data-time="10:00">10:00</div>
                                <div class="time-slot" data-time="11:00">11:00</div>
                                <div class="time-slot" data-time="12:00">12:00</div>
                                <div class="time-slot" data-time="13:00">13:00</div>
                                <div class="time-slot" data-time="14:00">14:00</div>
                                <div class="time-slot" data-time="15:00">15:00</div>
                                <div class="time-slot" data-time="16:00">16:00</div>
                            </div>
                            <input type="hidden" name="time" id="selectedTime" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label>Special Requests (Optional)</label>
                        <textarea name="notes" rows="3" placeholder="Any specific requirements or preferred barber..."></textarea>
                    </div>
                    
                    <button type="submit" class="submit-btn">
                        <i class="fas fa-calendar-check"></i> Confirm Booking
                    </button>
                </form>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer id="contact">
        <div class="footer-content">
            <div class="footer-logo">
                <i class="fas fa-cut"></i> Elegant Edge
            </div>
            <p class="footer-tagline">"Your Style, Our Expertise"</p>
            
            <div class="footer-links">
                <a href="#home">Home</a>
                <a href="#services">Services</a>
                <a href="#gallery">Gallery</a>
                <a href="#booking">Book Now</a>
                <a href="#" onclick="openChatbot()">Chat Support</a>
            </div>
            
            <div class="social-links">
                <a href="https://wa.me/27748633574" target="_blank" title="WhatsApp">
                    <i class="fab fa-whatsapp"></i>
                </a>
                <a href="#" title="Facebook"><i class="fab fa-facebook-f"></i></a>
                <a href="#" title="Instagram"><i class="fab fa-instagram"></i></a>
                <a href="#" title="TikTok"><i class="fab fa-tiktok"></i></a>
            </div>
            
            <div class="copyright">
                <p>&copy; 2026 Elegant Edge Barbershop. All rights reserved.</p>
                <p style="margin-top: 0.5rem; font-size: 0.8rem;">Classic Cuts & Grooming in Parow, Cape Town</p>
            </div>
        </div>
    </footer>

    <!-- Chatbot -->
    <div class="chatbot-container">
        <div class="chatbot-window" id="chatbotWindow">
            <div class="chatbot-header">
                <div class="chatbot-avatar">
                    <i class="fas fa-robot"></i>
                </div>
                <div class="chatbot-title">
                    <h4>Edge Assistant</h4>
                    <span>Online</span>
                </div>
                <button class="chatbot-close" onclick="toggleChatbot()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="chatbot-messages" id="chatMessages">
                <div class="message bot">
                    <div class="message-content">
                        👋 Welcome to Elegant Edge Barbershop! I'm your virtual assistant. How can I help you today?
                    </div>
                    <div class="quick-replies">
                        <button class="quick-reply" onclick="sendQuickReply('Book appointment')">Book appointment</button>
                        <button class="quick-reply" onclick="sendQuickReply('Services & prices')">Services & prices</button>
                        <button class="quick-reply" onclick="sendQuickReply('Opening hours')">Opening hours</button>
                        <button class="quick-reply" onclick="sendQuickReply('Location')">Location</button>
                    </div>
                </div>
            </div>
            <div class="chatbot-input">
                <input type="text" id="chatInput" placeholder="Type your message..." onkeypress="handleChatKeypress(event)">
                <button onclick="sendMessage()">
                    <i class="fas fa-paper-plane"></i>
                </button>
            </div>
        </div>
        <div class="chatbot-toggle pulse" id="chatToggle" onclick="toggleChatbot()">
            <i class="fas fa-comments"></i>
        </div>
    </div>

    <!-- Success Modal -->
    <div class="modal" id="successModal">
        <div class="modal-content">
            <button class="modal-close" onclick="closeModal()">
                <i class="fas fa-times"></i>
            </button>
            <div class="modal-icon">
                <i class="fas fa-check"></i>
            </div>
            <h3>Booking Confirmed!</h3>
            <p>Thank you for choosing Elegant Edge Barbershop. We've received your booking request and will send a confirmation shortly via WhatsApp.</p>
            <button class="btn btn-primary" onclick="closeModal()" style="margin-top: 1rem;">
                Got it!
            </button>
        </div>
    </div>

    <script>
        // Remove loader
        window.addEventListener('load', () => {
            setTimeout(() => {
                document.getElementById('loader').classList.add('hidden');
            }, 1500);
        });

        // Navbar scroll effect
        window.addEventListener('scroll', () => {
            const navbar = document.getElementById('navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });

        // Service selection
        document.querySelectorAll('.service-option').forEach(option => {
            option.addEventListener('click', function() {
                document.querySelectorAll('.service-option').forEach(o => o.classList.remove('selected'));
                this.classList.add('selected');
                document.getElementById('selectedService').value = this.dataset.value;
            });
        });

        // Time slot selection
        document.querySelectorAll('.time-slot').forEach(slot => {
            slot.addEventListener('click', function() {
                if (this.classList.contains('booked')) return;
                document.querySelectorAll('.time-slot').forEach(s => s.classList.remove('selected'));
                this.classList.add('selected');
                document.getElementById('selectedTime').value = this.dataset.time;
            });
        });

        // Set minimum date to today
        document.getElementById('dateInput').min = new Date().toISOString().split('T')[0];

        // Form submission
        document.getElementById('bookingForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            if (!document.getElementById('selectedService').value) {
                alert('Please select a service');
                return;
            }
            if (!document.getElementById('selectedTime').value) {
                alert('Please select a time slot');
                return;
            }
            
            // Show success modal
            document.getElementById('successModal').classList.add('active');
            
            // Reset form
            this.reset();
            document.querySelectorAll('.service-option, .time-slot').forEach(el => el.classList.remove('selected'));
        });

        function closeModal() {
            document.getElementById('successModal').classList.remove('active');
        }

        // Chatbot functionality
        let chatbotOpen = false;
        
        function toggleChatbot() {
            const window = document.getElementById('chatbotWindow');
            const toggle = document.getElementById('chatToggle');
            chatbotOpen = !chatbotOpen;
            
            if (chatbotOpen) {
                window.classList.add('active');
                toggle.classList.remove('pulse');
            } else {
                window.classList.remove('active');
            }
        }

        function openChatbot() {
            if (!chatbotOpen) toggleChatbot();
        }

        function sendQuickReply(text) {
            addMessage(text, 'user');
            setTimeout(() => processBotResponse(text), 500);
        }

        function sendMessage() {
            const input = document.getElementById('chatInput');
            const text = input.value.trim();
            if (!text) return;
            
            addMessage(text, 'user');
            input.value = '';
            setTimeout(() => processBotResponse(text), 500);
        }

        function handleChatKeypress(e) {
            if (e.key === 'Enter') sendMessage();
        }

        function addMessage(text, sender) {
            const container = document.getElementById('chatMessages');
            const messageDiv = document.createElement('div');
            messageDiv.className = `message ${sender}`;
            messageDiv.innerHTML = `<div class="message-content">${text}</div>`;
            container.appendChild(messageDiv);
            container.scrollTop = container.scrollHeight;
        }

        function showTyping() {
            const container = document.getElementById('chatMessages');
            const typingDiv = document.createElement('div');
            typingDiv.className = 'message bot typing';
            typingDiv.innerHTML = `
                <div class="message-content">
                    <div class="typing-indicator">
                        <span></span><span></span><span></span>
                    </div>
                </div>
            `;
            container.appendChild(typingDiv);
            container.scrollTop = container.scrollHeight;
            return typingDiv;
        }

        function removeTyping() {
            const typing = document.querySelector('.typing');
            if (typing) typing.remove();
        }

        function processBotResponse(userMessage) {
            const typing = showTyping();
            
            setTimeout(() => {
                removeTyping();
                const response = generateResponse(userMessage.toLowerCase());
                addMessage(response.text, 'bot');
                
                if (response.quickReplies) {
                    const container = document.getElementById('chatMessages');
                    const qrDiv = document.createElement('div');
                    qrDiv.className = 'message bot';
                    qrDiv.innerHTML = `<div class="quick-replies">${response.quickReplies.map(qr => 
                        `<button class="quick-reply" onclick="sendQuickReply('${qr}')">${qr}</button>`
                    ).join('')}</div>`;
                    container.appendChild(qrDiv);
                    container.scrollTop = container.scrollHeight;
                }
            }, 1000);
        }

        function generateResponse(input) {
            if (input.includes('book') || input.includes('appointment') || input.includes('schedule')) {
                return {
                    text: "I'd be happy to help you book an appointment! You can either use our online booking form on the website, or I can assist you here. What service would you like to book?",
                    quickReplies: ['Classic Cut', 'Fade/Taper', 'Beard Trim', 'Hot Towel Shave', 'Back to menu']
                };
            }
            else if (input.includes('price') || input.includes('cost') || input.includes('how much') || input.includes('service')) {
                return {
                    text: "Here are our most popular services:\n\n💈 Classic Men's Cut - R 100\n✂️ Fade/Taper/Undercut - R 120\n🧔 Beard Trim - R 50\n♨️ Hot Towel Shave - R 60\n👁️ Eyebrow Threading - R 80\n🧖 Facial incl Steam - R 120\n\nWould you like to see our full price list or book a specific service?",
                    quickReplies: ['Book appointment', 'Opening hours', 'Location', 'Back to menu']
                };
            }
            else if (input.includes('hour') || input.includes('open') || input.includes('time') || input.includes('when')) {
                return {
                    text: "🕐 Our operating hours are:\n\nMonday - Friday: 8:00 AM - 7:00 PM\nSaturday: 8:00 AM - 5:00 PM\nSunday: 9:00 AM - 3:00 PM\n\nWe're located at MBT 5th Avenue Fuel Station in Parow. Walk-ins are welcome, but appointments are recommended!",
                    quickReplies: ['Book appointment', 'Services & prices', 'Location']
                };
            }
            else if (input.includes('location') || input.includes('where') || input.includes('address') || input.includes('find')) {
                return {
                    text: "📍 You can find us at:\n\nMBT 5th Avenue Fuel Station\nc/o Weimar Road and 5th Avenue\nParow, Cape Town\n\nWe're conveniently located at the fuel station. Look for the classic barber pole! 🎪",
                    quickReplies: ['Book appointment', 'Opening hours', 'Contact number']
                };
            }
            else if (input.includes('contact') || input.includes('phone') || input.includes('number') || input.includes('whatsapp') || input.includes('call')) {
                return {
                    text: "📞 You can reach us at:\n\nWhatsApp/Phone: 074 863 3574\n\nFeel free to message us on WhatsApp for quick responses or to book your appointment!",
                    quickReplies: ['Book appointment', 'Services & prices', 'Opening hours']
                };
            }
            else if (input.includes('classic cut')) {
                return {
                    text: "Great choice! Our Classic Men's Cut is R 100 and includes a wash and style. Would you like to book this service?",
                    quickReplies: ['Book Classic Cut', 'View other services', 'Back to menu']
                };
            }
            else if (input.includes('fade') || input.includes('taper')) {
                return {
                    text: "Excellent! Our Fade/Taper/Undercut is R 120. This is one of our specialties! Would you like to book this service?",
                    quickReplies: ['Book Fade/Taper', 'View other services', 'Back to menu']
                };
            }
            else if (input.includes('beard')) {
                return {
                    text: "We offer several beard services:\n\n🧔 Beard Trim - R 50\n♨️ Blade Beard Hot Towel - R 100\n✂️ Clipper Beard Cut - R 60\n\nWhich would you prefer?",
                    quickReplies: ['Beard Trim', 'Hot Towel Beard', 'Back to menu']
                };
            }
            else if (input.includes('back') || input.includes('menu') || input.includes('help')) {
                return {
                    text: "What can I help you with today?",
                    quickReplies: ['Book appointment', 'Services & prices', 'Opening hours', 'Location', 'Contact number']
                };
            }
            else if (input.includes('hello') || input.includes('hi') || input.includes('hey')) {
                return {
                    text: "Hello there! 👋 Welcome to Elegant Edge Barbershop. Ready to look sharp? What can I do for you today?",
                    quickReplies: ['Book appointment', 'Services & prices', 'Opening hours', 'Location']
                };
            }
            else {
                return {
                    text: "I'm not sure I understood that correctly. I'm here to help with bookings, pricing, hours, and location info. What would you like to know?",
                    quickReplies: ['Book appointment', 'Services & prices', 'Opening hours', 'Location', 'Contact number']
                };
            }
        }

        // Gallery lightbox
        document.querySelectorAll('.gallery-item').forEach(item => {
            item.addEventListener('click', function() {
                const img = this.querySelector('img');
                const modal = document.createElement('div');
                modal.className = 'modal active';
                modal.style.background = 'rgba(0,0,0,0.95)';
                modal.innerHTML = `
                    <button class="modal-close" onclick="this.parentElement.remove()" style="position: absolute; top: 20px; right: 40px; color: white; font-size: 2rem; z-index: 10;">
                        <i class="fas fa-times"></i>
                    </button>
                    <img src="${img.src}" style="max-width: 90%; max-height: 90vh; object-fit: contain;">
                `;
                modal.onclick = (e) => {
                    if (e.target === modal) modal.remove();
                };
                document.body.appendChild(modal);
            });
        });

        // Mobile menu toggle
        function toggleMobileMenu() {
            const nav = document.querySelector('.nav-links');
            nav.style.display = nav.style.display === 'flex' ? 'none' : 'flex';
            nav.style.position = 'absolute';
            nav.style.top = '100%';
            nav.style.left = '0';
            nav.style.right = '0';
            nav.style.background = 'var(--navy)';
            nav.style.flexDirection = 'column';
            nav.style.padding = '2rem';
            nav.style.gap = '1.5rem';
        }

        // Smooth scroll for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });
    </script>
</body>
</html>
