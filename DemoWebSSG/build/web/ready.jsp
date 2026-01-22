<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hồ Sơ Nhiệm Vụ - AntiScam VN</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto+Mono:wght@400;700&family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    
    <style>
        /* --- Global --- */
        body {
            background-color: #1a2a6c; /* Nền tối bí ẩn */
            font-family: 'Roboto', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            color: #333;
        }

        /* --- Mission Folder (Hiệu ứng bìa hồ sơ) --- */
        .mission-folder {
            background-color: #f4f1ea; /* Màu giấy cũ */
            width: 90%;
            max-width: 700px;
            padding: 40px;
            border-radius: 5px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            position: relative;
            border-top: 10px solid #c0392b; /* Viền đỏ "MẬT" */
            background-image: repeating-linear-gradient(0deg, transparent, transparent 19px, #e5e5e5 20px); /* Dòng kẻ giấy */
        }

        /* --- Tem đóng dấu "TOP SECRET" --- */
        .stamp {
            position: absolute;
            top: 20px;
            right: 20px;
            border: 3px solid #c0392b;
            color: #c0392b;
            padding: 5px 15px;
            font-family: 'Roboto Mono', monospace;
            font-weight: bold;
            font-size: 18px;
            transform: rotate(-10deg);
            opacity: 0.8;
            letter-spacing: 2px;
        }

        /* --- Nội dung --- */
        h1 {
            font-family: 'Roboto Mono', monospace;
            color: #2c3e50;
            font-size: 28px;
            border-bottom: 2px solid #2c3e50;
            padding-bottom: 10px;
            margin-bottom: 20px;
            text-transform: uppercase;
        }

        .mission-info {
            background: rgba(255,255,255,0.9);
            padding: 20px;
            border-radius: 8px;
            border: 1px solid #ddd;
        }

        .info-row {
            margin-bottom: 15px;
            font-size: 16px;
            line-height: 1.6;
        }
        
        .label {
            font-weight: bold;
            color: #1a2a6c;
            width: 120px;
            display: inline-block;
        }

        /* --- Stat Box (Luật chơi) --- */
        .rules-box {
            margin-top: 20px;
            background-color: #e8f6f3;
            border-left: 5px solid #2ecc71;
            padding: 15px;
        }
        .rules-box h3 { margin-top: 0; color: #16a085; font-size: 18px; }

        /* --- Buttons --- */
        .action-area {
            margin-top: 30px;
            text-align: center;
            display: flex;
            justify-content: center;
            gap: 20px;
        }

        .btn-start {
            background-color: #c0392b;
            color: white;
            padding: 15px 50px;
            font-size: 20px;
            font-weight: bold;
            text-decoration: none;
            border-radius: 4px;
            box-shadow: 0 4px 0 #922b21; /* Hiệu ứng nút nổi */
            transition: all 0.2s;
            text-transform: uppercase;
            font-family: 'Roboto Mono', monospace;
        }

        .btn-start:hover {
            transform: translateY(2px);
            box-shadow: 0 2px 0 #922b21;
        }

        .btn-back {
            padding: 15px 20px;
            color: #555;
            text-decoration: underline;
            font-size: 16px;
        }
    </style>
</head>
<body>

    <div class="mission-folder">
        <div class="stamp">MẬT - KHẨN CẤP</div>

        <h1>HỒ SƠ VỤ ÁN: #001</h1>

        <div class="mission-info">
            <div class="info-row">
                <span class="label">ĐỐI TƯỢNG:</span> 
                <span style="color: #c0392b; font-weight: bold;">Tội phạm giả danh Cục Cảnh sát</span>
            </div>
            <div class="info-row">
                <span class="label">NẠN NHÂN:</span> 
                <span>Chính BẠN (Nhân viên văn phòng)</span>
            </div>
            <div class="info-row">
                <span class="label">BỐI CẢNH:</span> 
                <span>Bạn đang ngồi làm việc tại nhà. Đột nhiên, điện thoại reo lên từ một số lạ. Giọng nói bên kia rất nghiêm trọng, xưng là cán bộ điều tra...</span>
            </div>
            <div class="info-row">
                <span class="label">MỤC TIÊU:</span> 
                <span>Bảo vệ tài sản và không để lộ thông tin cá nhân.</span>
            </div>

            <div class="rules-box">
                <h3>LUẬT CHƠI</h3>
                <p>❤️ <strong>Độ tỉnh táo ban đầu: 100/100</strong></p>
                <p>⚠️ Mỗi quyết định sai lầm sẽ bị trừ điểm.</p>
                <p>💀 Nếu điểm về 0 hoặc chuyển tiền cho kẻ gian: <strong>NHIỆM VỤ THẤT BẠI.</strong></p>
            </div>
        </div>

        <div class="action-area">
            <a href="index.jsp" class="btn-back">Quay lại</a>
            
            <a href="Start?id=1" class="btn-start">TIẾP NHẬN NHIỆM VỤ</a>
        </div>
    </div>

</body>
</html>