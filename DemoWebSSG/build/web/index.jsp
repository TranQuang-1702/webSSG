<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phòng Chống Lừa Đảo - Web Game Tương Tác</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;700&display=swap" rel="stylesheet">

    <style>
        /* --- CSS Reset & Global --- */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Roboto', sans-serif; background-color: #f4f7f6; color: #333; }
        a { text-decoration: none; color: inherit; }

        /* --- Header / Navbar --- */
        header {
            background-color: #1a2a6c; /* Màu xanh đậm cảnh sát/bảo mật */
            color: white;
            padding: 15px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .logo { font-size: 24px; font-weight: bold; color: #fdbb2d; }
        .nav-links a { margin-left: 20px; font-weight: 500; transition: color 0.3s; }
        .nav-links a:hover { color: #fdbb2d; }

        /* --- Hero Section (Phần mở đầu) --- */
        .hero {
            background: linear-gradient(to right, #1a2a6c, #b21f1f, #fdbb2d); /* Hiệu ứng màu Gradient */
            color: white;
            text-align: center;
            padding: 80px 20px;
            margin-bottom: 40px;
        }
        .hero h1 { font-size: 48px; margin-bottom: 20px; text-shadow: 2px 2px 4px rgba(0,0,0,0.5); }
        .hero p { font-size: 18px; margin-bottom: 30px; max-width: 700px; margin-left: auto; margin-right: auto; }
        
        .btn-play {
            background-color: #fdbb2d;
            color: #1a2a6c;
            padding: 15px 40px;
            font-size: 20px;
            font-weight: bold;
            border-radius: 50px;
            border: none;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
            display: inline-block;
        }
        .btn-play:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 15px rgba(253, 187, 45, 0.4);
            background-color: #fff;
        }

        /* --- Scenarios Section (Danh sách tình huống) --- */
        .container { max-width: 1200px; margin: 0 auto; padding: 0 20px; }
        .section-title { text-align: center; margin-bottom: 40px; font-size: 32px; color: #1a2a6c; }
        
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-bottom: 60px;
        }

        .card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            display: flex;
            flex-direction: column;
        }
        .card:hover { transform: translateY(-10px); }
        
        .card-img {
            height: 200px;
            background-color: #ddd;
            background-size: cover;
            background-position: center;
            position: relative;
        }
        /* Nhãn HOT cho tình huống mới */
        .badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background-color: #e74c3c;
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 12px;
            font-weight: bold;
        }

        .card-content { padding: 20px; flex-grow: 1; display: flex; flex-direction: column; }
        .card-title { font-size: 22px; margin-bottom: 10px; color: #1a2a6c; }
        .card-desc { font-size: 14px; color: #666; margin-bottom: 20px; line-height: 1.5; flex-grow: 1; }
        
        .btn-card {
            background-color: #1a2a6c;
            color: white;
            text-align: center;
            padding: 10px;
            border-radius: 8px;
            font-weight: bold;
            transition: background 0.3s;
        }
        .btn-card:hover { background-color: #2c3e50; }

        /* --- Footer --- */
        footer {
            background-color: #222;
            color: #aaa;
            text-align: center;
            padding: 20px;
            margin-top: auto;
        }
        
        /* --- Responsive Mobile --- */
        @media (max-width: 768px) {
            .hero h1 { font-size: 32px; }
            .card-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

    <header>
        <div class="logo">AntiScam VN</div>
        <nav class="nav-links">
            <a href="#">Trang chủ</a>
            <a href="#kham-pha">Các tình huống</a>
            <a href="#">Về chúng tôi</a>
        </nav>
    </header>

    <section class="hero">
        <h1>Bạn có chắc mình không bao giờ bị lừa?</h1>
        <p>Hàng ngàn người mất tiền tỷ mỗi ngày vì những chiêu trò tinh vi. <br> Hãy thử đối mặt với kẻ lừa đảo trong môi trường giả lập an toàn này.</p>
        
        <a href="ready.jsp?id=1" class="btn-play">THỬ THÁCH NGAY ▶</a>
    </section>

    <div class="container" id="kham-pha">
        <h2 class="section-title">Chọn Tình Huống Giả Lập</h2>
        
        <div class="card-grid">
            
            <div class="card">
                <div class="card-img" style="background-image: url('https://placehold.co/600x400/1a2a6c/FFF?text=Police+Scam');">
                </div>
                <div class="card-content">
                    <h3 class="card-title">Mạo Danh Công An</h3>
                    <p class="card-desc">Bạn nhận được cuộc gọi dọa bắt giam vì dính líu đến đường dây rửa tiền. Liệu bạn có giữ được bình tĩnh hay sẽ mất sạch tiền?</p>
                    <a href="ready.jsp?id=1" class="btn-card">Chơi Ngay</a>
                </div>
            </div>

            <div class="card">
                <div class="card-img" style="background-image: url('https://placehold.co/600x400/e67e22/FFF?text=Shipper+Scam');">
                </div>
                <div class="card-content">
                    <h3 class="card-title">Shipper Giao Hàng</h3>
                    <p class="card-desc">"Alo em ơi, anh giao hàng, chuyển khoản trước cho anh 30k nhé". Một tình huống đời thường nhưng đầy rẫy bẫy rập.</p>
                    <a href="#" onclick="alert('Tính năng đang phát triển!')" class="btn-card" style="background-color: #95a5a6;">Sắp ra mắt</a>
                </div>
            </div>

            <div class="card">
                <div class="card-img" style="background-image: url('https://placehold.co/600x400/2ecc71/FFF?text=Job+Scam');">
                </div>
                <div class="card-content">
                    <h3 class="card-title">Việc Nhẹ Lương Cao</h3>
                    <p class="card-desc">Chỉ cần like video TikTok kiếm 500k/ngày? Tham gia nhóm Telegram làm nhiệm vụ? Cẩn thận kẻo mất cả chì lẫn chài.</p>
                    <a href="#" onclick="alert('Tính năng đang phát triển!')" class="btn-card" style="background-color: #95a5a6;">Sắp ra mắt</a>
                </div>
            </div>

        </div>
    </div>

    <footer>
        <p>&copy; 2026 Dự án Web Phòng Chống Lừa Đảo - Java Servlet JSP.</p>
        <p>Cảnh báo: Đây chỉ là trò chơi mô phỏng giáo dục.</p>
    </footer>

</body>
</html>