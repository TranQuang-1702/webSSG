<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AntiScam VN - Hệ thống Mô phỏng</title>
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700&family=Orbitron:wght@700&display=swap" rel="stylesheet">

    <style>
        /* --- 1. CẤU HÌNH CHUNG --- */
        body { font-family: 'Nunito', sans-serif; background-color: #05050a; color: white; margin: 0; padding: 0; min-height: 100vh; display: flex; justify-content: center; align-items: center; overflow-x: hidden; }

        /* --- 2. CONTAINER GAME --- */
        .game-container { position: relative; overflow: visible; background-color: #16213e; width: 95%; max-width: 480px; border-radius: 20px; box-shadow: 0 0 50px rgba(0, 210, 255, 0.1); border: 1px solid #0f3460; display: flex; flex-direction: column; margin-top: 20px; transition: opacity 0.4s ease; }

        /* --- 3. SIDEBAR BUTTONS --- */
        
        /* Nhóm nút Ở TRÊN (Ends, Intel) */
        .sidebar-top { 
            position: absolute; 
            right: -150px; 
            top: 20px; /* Neo theo đỉnh */
            display: flex; flex-direction: column; gap: 15px; 
            z-index: 100; width: 110px; 
        }

        /* Nhóm nút Ở DƯỚI (Real Case, Next) */
        .sidebar-bottom { 
            position: absolute; 
            right: -150px; 
            bottom: 25px; /* Neo theo đáy */
            display: flex; flex-direction: column; gap: 15px; 
            z-index: 100; width: 110px; 
        }

        .btn-side { 
            background: rgba(22, 33, 62, 0.95); 
            border: 1px solid; 
            padding: 12px 10px; 
            border-radius: 8px; 
            cursor: pointer; 
            font-family: 'Orbitron', sans-serif; 
            font-size: 10px; 
            text-align: center; 
            letter-spacing: 1px; 
            transition: 0.3s; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.5); 
            backdrop-filter: blur(5px);
            text-decoration: none; /* Quan trọng cho thẻ a */
            display: flex; flex-direction: column; align-items: center; justify-content: center;
        }

        .btn-side-ends { border-color: #f1c40f; color: #f1c40f; }
        .btn-side-intel { border-color: #00d2ff; color: #00d2ff; }
        .btn-side-ends:hover { background: #f1c40f; color: #16213e; transform: translateX(5px); }
        .btn-side-intel:hover { background: #00d2ff; color: #16213e; transform: translateX(5px); }

        .btn-side-alert { border-color: #e74c3c; color: #e74c3c; animation: pulse-border 2s infinite; }
        .btn-side-alert:hover { background: #e74c3c; color: white; transform: translateX(5px); }

        .btn-side-success { border-color: #2ecc71; color: #2ecc71; }
        .btn-side-success:hover { background: #2ecc71; color: white; transform: translateX(5px); }

        @keyframes pulse-border {
            0% { box-shadow: 0 0 0 0 rgba(231, 76, 60, 0.4); }
            70% { box-shadow: 0 0 0 10px rgba(231, 76, 60, 0); }
            100% { box-shadow: 0 0 0 0 rgba(231, 76, 60, 0); }
        }

        /* --- 4. GAME ELEMENTS --- */
        .energy-section { padding: 20px 25px 15px; }
        .energy-label { font-family: 'Orbitron', sans-serif; font-size: 11px; color: #00d2ff; display: flex; justify-content: space-between; margin-bottom: 8px; }
        .energy-bar-outer { background: rgba(255, 255, 255, 0.05); height: 12px; border-radius: 4px; border: 1px solid rgba(0, 210, 255, 0.3); padding: 2px; }
        .energy-bar-inner { height: 100%; border-radius: 2px; transition: width 0.8s cubic-bezier(0.4, 0, 0.2, 1); background-image: linear-gradient(45deg, rgba(255,255,255,0.1) 25%, transparent 25%, transparent 50%, rgba(255,255,255,0.1) 50%, rgba(255,255,255,0.1) 75%, transparent 75%, transparent); background-size: 20px 20px; animation: move-stripes 1s linear infinite; }
        @keyframes move-stripes { from { background-position: 0 0; } to { background-position: 20px 0; } }

        .img-container { padding: 0 20px; }
        .situation-img { width: 100%; height: 230px; object-fit: cover; border-radius: 12px; border: 1px solid #0f3460; box-shadow: 0 5px 20px rgba(0,0,0,0.5); }

        .content-box { padding: 25px; text-align: center; }
        .story-text { font-size: 16px; line-height: 1.6; color: #e0e0e0; margin-bottom: 25px; font-weight: 500; }
        .choices-list { display: flex; flex-direction: column; gap: 12px; }
        .btn-choice { background: rgba(255, 255, 255, 0.02); color: #00d2ff; padding: 14px; border-radius: 10px; text-decoration: none; font-weight: bold; border: 1px solid rgba(0, 210, 255, 0.2); transition: 0.3s; text-transform: uppercase; font-size: 13px; letter-spacing: 1px; }
        .btn-choice:hover { background: rgba(0, 210, 255, 0.1); border-color: #00d2ff; transform: scale(1.02); box-shadow: 0 0 15px rgba(0,210,255,0.3); }

        /* --- 5. MODALS --- */
        .modal { display: none; position: fixed; z-index: 9999; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(5, 5, 10, 0.95); backdrop-filter: blur(10px); }
        .modal-content { background-color: #16213e; margin: 5vh auto; padding: 25px; border: 1px solid; width: 90%; max-width: 550px; height: 85vh; border-radius: 20px; display: flex; flex-direction: column; box-shadow: 0 0 50px rgba(0,0,0,0.5); }
        .modal-header { display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid rgba(255,255,255,0.1); padding-bottom: 15px; }
        .close-btn-main { background: #e94560; color: white; border: none; padding: 7px 15px; border-radius: 5px; cursor: pointer; font-family: 'Orbitron'; font-size: 11px; transition: 0.3s; }
        .close-btn-main:hover { background: #ff6b81; }
        .modal-body { flex-grow: 1; overflow-y: auto; padding: 20px 0; }

        .item-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(130px, 1fr)); gap: 15px; }
        .item-card { background: rgba(255, 255, 255, 0.03); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; padding: 10px; text-align: center; transition: 0.3s; }
        .item-card:hover { transform: translateY(-3px); background: rgba(255,255,255,0.08); }
        .item-card img { width: 100%; height: 90px; object-fit: cover; border-radius: 6px; margin-bottom: 8px; border: 1px solid rgba(255,255,255,0.1); }
        .item-card h4 { font-size: 10px; margin: 5px 0; font-family: 'Orbitron'; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        
        .detail-view { display: none; margin-top: 25px; padding: 20px; background: rgba(0, 0, 0, 0.6); border-radius: 15px; border: 1px solid; animation: fadeIn 0.4s ease; }
        .detail-img { width: 100%; max-height: 400px; object-fit: contain; border-radius: 8px; background: #000; margin-bottom: 15px; border: 1px solid #333; }
        .btn-close-preview { background: rgba(233, 69, 96, 0.15); border: 1px solid #e94560; color: #e94560; width: 100%; padding: 10px; border-radius: 5px; cursor: pointer; font-family: 'Orbitron'; font-size: 11px; margin-top: 10px; transition: 0.3s; }
        .btn-close-preview:hover { background: #e94560; color: white; }

        .toast-notify { position: fixed; top: 30px; left: 50%; transform: translateX(-50%); background: #2ecc71; color: white; padding: 12px 30px; border-radius: 50px; font-weight: bold; z-index: 10001; box-shadow: 0 5px 20px rgba(0,0,0,0.5); animation: slideDownUp 3s forwards; }
        @keyframes slideDownUp { 0% { top: -60px; opacity: 0; } 15% { top: 30px; opacity: 1; } 85% { top: 30px; opacity: 1; } 100% { top: -60px; opacity: 0; } }
    </style>
</head>
<body>

    <c:if test="${not empty notification}">
        <div class="toast-notify">🛡️ ${notification}</div>
    </c:if>

    <div class="game-container fade-in-up">
        
        <div class="sidebar-top">
            <button onclick="toggleModal('endingModal')" class="btn-side btn-side-ends">
                <div>🏆 ENDS</div>
                <div style="font-size: 13px; margin-top: 2px;">
                    ${empty sessionScope.discoveredEndings ? 0 : sessionScope.discoveredEndings.size()} / ${totalEnding}
                </div>
            </button>
            <button onclick="toggleModal('inventoryModal')" class="btn-side btn-side-intel">
                <div>🔍 INTEL</div>
                <div style="font-size: 13px; margin-top: 2px;">
                    ${empty sessionScope.inventory ? 0 : sessionScope.inventory.size()}
                </div>
            </button>
        </div>

        <c:if test="${tinhHuong.isEnding == 1}">
            <div class="sidebar-bottom">
                
                <a href="RealCaseDetail?id=${tinhHuong.id}" class="btn-side btn-side-alert">
                    <div>⚠️ REAL CASE</div>
                    <div style="font-size: 9px; margin-top: 2px;">VỤ ÁN THỰC TẾ</div>
                </a>

                <a href="Start?id=1" class="btn-side btn-side-success">
                    <div>➜ NEXT</div>
                    <div style="font-size: 9px; margin-top: 2px;">KHÁM PHÁ TIẾP</div>
                </a>
            </div>
        </c:if>

        <%
            model.Situation s = (model.Situation) request.getAttribute("tinhHuong");
            int score = (s != null) ? s.getHealthScore() : 0;
            String energyColor = "#00d2ff";
            if (score < 60) energyColor = "#f1c40f";
            if (score < 30) energyColor = "#e94560";
            String imgUrl = s.getImageUrl();
            if (imgUrl != null && !imgUrl.startsWith("http")) { imgUrl = "images/" + imgUrl; }
        %>

        <div class="energy-section">
            <div class="energy-label"><span>SYSTEM INTEGRITY</span><span><%= score%>%</span></div>
            <div class="energy-bar-outer">
                <div class="energy-bar-inner" style="width: <%= score%>%; background-color: <%= energyColor%>; box-shadow: 0 0 10px <%= energyColor%>80;"></div>
            </div>
        </div>

        <div class="img-container">
            <img src="<%= imgUrl %>" class="situation-img" onerror="this.src='https://placehold.co/600x400?text=SIGNAL+LOST'">
        </div>

        <div class="content-box">
            <c:if test="${tinhHuong.isEnding == 1}">
                 <h2 style="font-family: 'Orbitron'; color: <%= energyColor%>; margin: 0 0 15px 0; font-size: 18px;">
                    <%= (score > 0) ? "MISSION SUCCESS" : "MISSION FAILED" %>
                </h2>
            </c:if>

            <p class="story-text">"${tinhHuong.content}"</p>

            <div class="choices-list">
                <c:if test="${tinhHuong.isEnding != 1}">
                    <c:forEach var="c" items="${cacLuaChon}">
                        <a href="Start?id=${c.nextSituationId}" class="btn-choice" onclick="handleTransition(event, this.href)">
                             ${c.choiceText}
                        </a>
                    </c:forEach>
                </c:if>

                <c:if test="${tinhHuong.isEnding == 1}">
                    <a href="index.jsp" class="btn-choice" style="border-color:#e94560; color:#e94560;">TERMINATE SESSION</a>
                </c:if>
            </div>
        </div>
    </div>

    <div id="inventoryModal" class="modal">
        <div class="modal-content" style="border-color: #00d2ff;">
            <div class="modal-header">
                <h2 style="font-family: 'Orbitron'; color: #00d2ff; margin: 0; font-size: 16px;">INTELLIGENCE</h2>
                <button class="close-btn-main" onclick="toggleModal('inventoryModal')">CLOSE</button>
            </div>
            <div class="modal-body">
                <div class="item-grid">
                    <c:forEach var="item" items="${sessionScope.inventory}">
                        <div class="item-card">
                            <img src="${item.evidenceImage}" onerror="this.src='https://placehold.co/100?text=DATA'">
                            <h4 style="color: #00d2ff;">${item.evidenceName}</h4>
                            <button onclick="showDetail('iv', '${item.evidenceName}', '${item.description}', '${item.evidenceImage}')" style="cursor:pointer; font-size: 9px; background: #00d2ff; color:#16213e; border:none; border-radius:3px; padding:5px 10px; font-weight:bold; font-family:'Orbitron'; margin-top:5px;">VIEW</button>
                        </div>
                    </c:forEach>
                </div>
                <div id="ivDetailView" class="detail-view" style="border-color: #00d2ff;">
                    <h3 id="ivTitle" style="color: #00d2ff; font-family: 'Orbitron'; text-align: center; margin-top: 0;"></h3>
                    <img id="ivImg" class="detail-img" src="">
                    <p id="ivDesc" style="font-size: 14px; line-height: 1.6; text-align: justify; color: #bdc3c7;"></p>
                    <button class="btn-close-preview" onclick="closeDetail('iv')">CLOSE PREVIEW</button>
                </div>
            </div>
        </div>
    </div>

    <div id="endingModal" class="modal">
        <div class="modal-content" style="border-color: #f1c40f;">
            <div class="modal-header">
                <h2 style="font-family: 'Orbitron'; color: #f1c40f; margin: 0; font-size: 16px;">ARCHIVE</h2>
                <button class="close-btn-main" onclick="toggleModal('endingModal')">CLOSE</button>
            </div>
            <div class="modal-body">
                <div class="item-grid">
                    <c:forEach var="end" items="${sessionScope.discoveredEndings}">
                        <div class="item-card">
                            <img src="${end.imageUrl}" onerror="this.src='https://placehold.co/100?text=END'">
                            <h4 style="color: #f1c40f;">END ID: ${end.id}</h4>
                            <button onclick="showDetail('ed', 'ENDING #${end.id}', '${end.content}', '${end.imageUrl}')" style="cursor:pointer; font-size: 9px; background: #f1c40f; color:#16213e; border:none; border-radius:3px; padding:5px 10px; font-weight:bold; font-family:'Orbitron'; margin-top:5px;">REVIEW</button>
                        </div>
                    </c:forEach>
                </div>
                <div id="edDetailView" class="detail-view" style="border-color: #f1c40f;">
                    <h3 id="edTitle" style="color: #f1c40f; font-family: 'Orbitron'; text-align: center; margin-top: 0;"></h3>
                    <img id="edImg" class="detail-img" src="">
                    <p id="edDesc" style="font-size: 14px; line-height: 1.6; text-align: justify; color: #bdc3c7;"></p>
                    <button class="btn-close-preview" onclick="closeDetail('ed')">CLOSE PREVIEW</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        function handleTransition(event, url) {
            event.preventDefault();
            const container = document.querySelector('.game-container');
            container.style.opacity = '0'; container.style.transform = 'scale(0.98)';
            setTimeout(() => { window.location.href = url; }, 400);
        }

        function toggleModal(modalId) {
            const modal = document.getElementById(modalId);
            const isVisible = modal.style.display === "block";
            modal.style.display = isVisible ? "none" : "block";
            if (isVisible) { closeDetail('iv'); closeDetail('ed'); }
        }

        function showDetail(prefix, title, desc, img) {
            document.getElementById(prefix + "Title").innerText = "> " + title;
            document.getElementById(prefix + "Desc").innerText = desc;
            document.getElementById(prefix + "Img").src = img;
            const view = document.getElementById(prefix + "DetailView");
            view.style.display = "block";
            view.scrollIntoView({ behavior: 'smooth', block: 'end' });
        }

        function closeDetail(prefix) { document.getElementById(prefix + "DetailView").style.display = "none"; }
        window.onclick = function(event) { if (event.target.classList.contains('modal')) { event.target.style.display = "none"; } }
    </script>
</body>
</html>