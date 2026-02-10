<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理原型</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 24px;
            background: #f3f5f9;
            color: #1f2430;
            font-family: "Helvetica Neue", Arial, "PingFang SC", "Microsoft YaHei", sans-serif;
        }

        .prototype-container {
            max-width: 1100px;
            margin: 0 auto;
        }

        .page-title {
            margin: 0;
            font-size: 28px;
            font-weight: 700;
        }

        .page-subtitle {
            margin: 8px 0 20px;
            color: #65718a;
            font-size: 14px;
        }

        .toolbar {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            justify-content: space-between;
            align-items: center;
            padding: 16px;
            border-radius: 10px;
            background: #ffffff;
            box-shadow: 0 2px 8px rgba(31, 36, 48, 0.08);
        }

        .toolbar-left {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }

        .field {
            min-width: 180px;
            height: 36px;
            padding: 0 10px;
            border: 1px solid #d2d7e4;
            border-radius: 6px;
            font-size: 14px;
            background: #ffffff;
        }

        .btn {
            height: 36px;
            border: 0;
            padding: 0 14px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
        }

        .btn-primary {
            background: #3366ff;
            color: #ffffff;
        }

        .btn-secondary {
            background: #eef2ff;
            color: #2b4adf;
        }

        .btn-danger {
            background: #ffecec;
            color: #bf3030;
        }

        .btn-ghost {
            background: #f0f2f7;
            color: #4f5c77;
        }

        .table-card {
            margin-top: 16px;
            border-radius: 10px;
            background: #ffffff;
            box-shadow: 0 2px 8px rgba(31, 36, 48, 0.08);
            overflow: hidden;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th,
        td {
            padding: 12px 14px;
            border-bottom: 1px solid #edf0f6;
            text-align: left;
            font-size: 14px;
            vertical-align: middle;
        }

        th {
            color: #6f7b94;
            background: #fafbff;
            font-weight: 600;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .operation-group {
            display: flex;
            gap: 8px;
        }

        .tag {
            display: inline-block;
            min-width: 54px;
            text-align: center;
            padding: 2px 8px;
            border-radius: 999px;
            font-size: 12px;
            line-height: 20px;
        }

        .tag-role {
            background: #eef2ff;
            color: #3e5bef;
        }

        .tag-on {
            background: #e8f9ee;
            color: #1f7a45;
        }

        .tag-off {
            background: #fff3e8;
            color: #9a5a1d;
        }

        .table-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 16px;
            border-top: 1px solid #edf0f6;
            color: #65718a;
            font-size: 13px;
        }

        .pagination {
            display: flex;
            gap: 8px;
            align-items: center;
        }

        .modal-mask {
            position: fixed;
            inset: 0;
            display: none;
            align-items: center;
            justify-content: center;
            padding: 24px;
            background: rgba(15, 20, 36, 0.45);
            z-index: 1000;
        }

        .modal-mask.active {
            display: flex;
        }

        .modal-window {
            width: 100%;
            max-width: 520px;
            border-radius: 10px;
            background: #ffffff;
            box-shadow: 0 14px 40px rgba(14, 20, 37, 0.2);
            overflow: hidden;
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 14px 16px;
            border-bottom: 1px solid #edf0f6;
        }

        .modal-title {
            margin: 0;
            font-size: 18px;
            font-weight: 600;
        }

        .icon-close {
            width: 28px;
            height: 28px;
            border: 0;
            border-radius: 6px;
            background: #f0f2f7;
            font-size: 16px;
            line-height: 28px;
            cursor: pointer;
        }

        .modal-body {
            padding: 16px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .form-item {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .form-item.full {
            grid-column: 1 / -1;
        }

        .form-item label {
            color: #4f5c77;
            font-size: 13px;
        }

        .input,
        .select {
            height: 36px;
            padding: 0 10px;
            border: 1px solid #d2d7e4;
            border-radius: 6px;
            font-size: 14px;
        }

        .form-tip {
            margin-top: 10px;
            color: #bf3030;
            font-size: 13px;
            min-height: 19px;
        }

        .modal-footer {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            padding: 12px 16px 16px;
        }

        .confirm-text {
            margin: 0;
            font-size: 15px;
            line-height: 1.7;
        }

        .status-panel {
            margin-top: 14px;
            padding: 12px 14px;
            border-radius: 8px;
            background: #fff8e8;
            color: #7b5a20;
            font-size: 13px;
        }

        .empty-tip {
            text-align: center;
            color: #8a95ab;
            padding: 24px 10px;
        }

        @media (max-width: 900px) {
            body {
                padding: 14px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="prototype-container">
    <h1 class="page-title">用户管理原型图</h1>
    <p class="page-subtitle">支持新建、编辑、删除，功能页面以弹出窗交互展示。</p>

    <div class="toolbar">
        <div class="toolbar-left">
            <input id="keywordInput" class="field" type="text" placeholder="按姓名或邮箱搜索">
            <select id="roleFilter" class="field">
                <option value="全部">全部角色</option>
                <option value="管理员">管理员</option>
                <option value="运营">运营</option>
                <option value="访客">访客</option>
            </select>
            <button id="resetBtn" class="btn btn-ghost" type="button">重置筛选</button>
        </div>
        <button id="createBtn" class="btn btn-primary" type="button">+ 新建用户</button>
    </div>

    <div class="table-card">
        <table>
            <thead>
            <tr>
                <th style="width: 70px;">ID</th>
                <th>姓名</th>
                <th>邮箱</th>
                <th>手机号</th>
                <th style="width: 100px;">角色</th>
                <th style="width: 100px;">状态</th>
                <th style="width: 120px;">创建时间</th>
                <th style="width: 180px;">操作</th>
            </tr>
            </thead>
            <tbody id="userTableBody"></tbody>
        </table>
        <div class="table-footer">
            <span id="listSummary">共 0 条</span>
            <div class="pagination">
                <button id="prevPageBtn" class="btn btn-ghost" type="button">上一页</button>
                <span id="pageInfo">1 / 1</span>
                <button id="nextPageBtn" class="btn btn-ghost" type="button">下一页</button>
            </div>
        </div>
    </div>

    <div id="statusPanel" class="status-panel">
        当前状态：已加载用户管理原型，可点击“新建用户”或行内“编辑 / 删除”查看弹窗交互。
    </div>
</div>

<div id="userModal" class="modal-mask" role="dialog" aria-modal="true">
    <div class="modal-window">
        <div class="modal-header">
            <h2 id="userModalTitle" class="modal-title">新建用户</h2>
            <button class="icon-close" type="button" data-close="userModal" aria-label="关闭">×</button>
        </div>
        <form id="userForm">
            <div class="modal-body">
                <div class="form-grid">
                    <div class="form-item">
                        <label for="nameInput">姓名 *</label>
                        <input id="nameInput" class="input" type="text" maxlength="20" required>
                    </div>
                    <div class="form-item">
                        <label for="roleInput">角色 *</label>
                        <select id="roleInput" class="select" required>
                            <option value="管理员">管理员</option>
                            <option value="运营">运营</option>
                            <option value="访客">访客</option>
                        </select>
                    </div>
                    <div class="form-item full">
                        <label for="emailInput">邮箱 *</label>
                        <input id="emailInput" class="input" type="email" maxlength="60" required>
                    </div>
                    <div class="form-item">
                        <label for="phoneInput">手机号 *</label>
                        <input id="phoneInput" class="input" type="text" maxlength="11" required>
                    </div>
                    <div class="form-item">
                        <label for="statusInput">状态</label>
                        <select id="statusInput" class="select">
                            <option value="启用">启用</option>
                            <option value="停用">停用</option>
                        </select>
                    </div>
                </div>
                <div id="formTip" class="form-tip"></div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-ghost" type="button" data-close="userModal">取消</button>
                <button class="btn btn-primary" type="submit">保存</button>
            </div>
        </form>
    </div>
</div>

<div id="deleteModal" class="modal-mask" role="dialog" aria-modal="true">
    <div class="modal-window" style="max-width: 430px;">
        <div class="modal-header">
            <h2 class="modal-title">删除确认</h2>
            <button class="icon-close" type="button" data-close="deleteModal" aria-label="关闭">×</button>
        </div>
        <div class="modal-body">
            <p id="deleteText" class="confirm-text"></p>
        </div>
        <div class="modal-footer">
            <button class="btn btn-ghost" type="button" data-close="deleteModal">取消</button>
            <button id="confirmDeleteBtn" class="btn btn-danger" type="button">确认删除</button>
        </div>
    </div>
</div>

<script>
    (function () {
        var users = [
            {id: 1001, name: "张三", email: "zhangsan@demo.com", phone: "13800001111", role: "管理员", status: "启用", createdAt: "2026-01-02"},
            {id: 1002, name: "李四", email: "lisi@demo.com", phone: "13800002222", role: "运营", status: "启用", createdAt: "2026-01-04"},
            {id: 1003, name: "王五", email: "wangwu@demo.com", phone: "13800003333", role: "访客", status: "停用", createdAt: "2026-01-08"},
            {id: 1004, name: "赵六", email: "zhaoliu@demo.com", phone: "13800004444", role: "运营", status: "启用", createdAt: "2026-01-10"},
            {id: 1005, name: "孙七", email: "sunqi@demo.com", phone: "13800005555", role: "访客", status: "启用", createdAt: "2026-01-14"},
            {id: 1006, name: "周八", email: "zhouba@demo.com", phone: "13800006666", role: "管理员", status: "停用", createdAt: "2026-01-18"},
            {id: 1007, name: "吴九", email: "wujiu@demo.com", phone: "13800007777", role: "运营", status: "启用", createdAt: "2026-01-20"}
        ];

        var pageSize = 5;
        var currentPage = 1;
        var editingUserId = null;
        var deletingUserId = null;

        var keywordInput = document.getElementById("keywordInput");
        var roleFilter = document.getElementById("roleFilter");
        var resetBtn = document.getElementById("resetBtn");
        var createBtn = document.getElementById("createBtn");
        var userTableBody = document.getElementById("userTableBody");
        var listSummary = document.getElementById("listSummary");
        var pageInfo = document.getElementById("pageInfo");
        var prevPageBtn = document.getElementById("prevPageBtn");
        var nextPageBtn = document.getElementById("nextPageBtn");
        var statusPanel = document.getElementById("statusPanel");

        var userModal = document.getElementById("userModal");
        var deleteModal = document.getElementById("deleteModal");
        var userModalTitle = document.getElementById("userModalTitle");
        var formTip = document.getElementById("formTip");
        var deleteText = document.getElementById("deleteText");
        var confirmDeleteBtn = document.getElementById("confirmDeleteBtn");

        var userForm = document.getElementById("userForm");
        var nameInput = document.getElementById("nameInput");
        var emailInput = document.getElementById("emailInput");
        var phoneInput = document.getElementById("phoneInput");
        var roleInput = document.getElementById("roleInput");
        var statusInput = document.getElementById("statusInput");

        function getFilteredUsers() {
            var keyword = keywordInput.value.trim().toLowerCase();
            var role = roleFilter.value;

            return users.filter(function (item) {
                var matchKeyword = !keyword
                    || item.name.toLowerCase().indexOf(keyword) > -1
                    || item.email.toLowerCase().indexOf(keyword) > -1;
                var matchRole = role === "全部" || item.role === role;
                return matchKeyword && matchRole;
            });
        }

        function getPageData() {
            var filtered = getFilteredUsers();
            var totalPage = Math.max(1, Math.ceil(filtered.length / pageSize));
            if (currentPage > totalPage) {
                currentPage = totalPage;
            }
            if (currentPage < 1) {
                currentPage = 1;
            }

            var start = (currentPage - 1) * pageSize;
            var end = start + pageSize;
            return {
                filtered: filtered,
                list: filtered.slice(start, end),
                totalPage: totalPage
            };
        }

        function renderTable() {
            var pageData = getPageData();
            var list = pageData.list;
            var filtered = pageData.filtered;
            var html = "";

            if (!list.length) {
                html = "<tr><td colspan='8'><div class='empty-tip'>暂无匹配用户，请尝试调整筛选条件。</div></td></tr>";
            } else {
                list.forEach(function (item) {
                    var statusClass = item.status === "启用" ? "tag-on" : "tag-off";
                    html += ""
                        + "<tr>"
                        + "  <td>" + item.id + "</td>"
                        + "  <td>" + item.name + "</td>"
                        + "  <td>" + item.email + "</td>"
                        + "  <td>" + item.phone + "</td>"
                        + "  <td><span class='tag tag-role'>" + item.role + "</span></td>"
                        + "  <td><span class='tag " + statusClass + "'>" + item.status + "</span></td>"
                        + "  <td>" + item.createdAt + "</td>"
                        + "  <td>"
                        + "    <div class='operation-group'>"
                        + "      <button class='btn btn-secondary action-edit' type='button' data-id='" + item.id + "'>编辑</button>"
                        + "      <button class='btn btn-danger action-delete' type='button' data-id='" + item.id + "'>删除</button>"
                        + "    </div>"
                        + "  </td>"
                        + "</tr>";
                });
            }

            userTableBody.innerHTML = html;
            listSummary.textContent = "共 " + filtered.length + " 条，当前第 " + currentPage + " 页";
            pageInfo.textContent = currentPage + " / " + pageData.totalPage;
            prevPageBtn.disabled = currentPage <= 1;
            nextPageBtn.disabled = currentPage >= pageData.totalPage;
        }

        function openModal(modal) {
            modal.classList.add("active");
        }

        function closeModal(modal) {
            modal.classList.remove("active");
        }

        function updateStatus(text) {
            statusPanel.textContent = "当前状态：" + text;
        }

        function openCreateModal() {
            editingUserId = null;
            userModalTitle.textContent = "新建用户";
            userForm.reset();
            statusInput.value = "启用";
            formTip.textContent = "";
            openModal(userModal);
            updateStatus("打开【新建用户】弹窗，填写后点击保存。");
        }

        function openEditModal(userId) {
            var target = users.find(function (item) {
                return item.id === userId;
            });
            if (!target) {
                return;
            }
            editingUserId = userId;
            userModalTitle.textContent = "编辑用户";
            nameInput.value = target.name;
            emailInput.value = target.email;
            phoneInput.value = target.phone;
            roleInput.value = target.role;
            statusInput.value = target.status;
            formTip.textContent = "";
            openModal(userModal);
            updateStatus("打开【编辑用户】弹窗，正在编辑用户 " + target.name + "。");
        }

        function openDeleteModal(userId) {
            var target = users.find(function (item) {
                return item.id === userId;
            });
            if (!target) {
                return;
            }
            deletingUserId = userId;
            deleteText.textContent = "确认删除用户「" + target.name + "」吗？删除后无法恢复。";
            openModal(deleteModal);
            updateStatus("打开【删除确认】弹窗，等待确认。");
        }

        function validateForm() {
            var name = nameInput.value.trim();
            var email = emailInput.value.trim();
            var phone = phoneInput.value.trim();

            if (!name || !email || !phone) {
                return "姓名、邮箱、手机号为必填项。";
            }
            if (!/^[\u4e00-\u9fa5a-zA-Z0-9_-]{2,20}$/.test(name)) {
                return "姓名支持 2-20 位中文、英文、数字或下划线。";
            }
            if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                return "邮箱格式不正确。";
            }
            if (!/^1\d{10}$/.test(phone)) {
                return "手机号需为 11 位中国大陆号码。";
            }
            return "";
        }

        function formatDate(dateObj) {
            var year = dateObj.getFullYear();
            var month = (dateObj.getMonth() + 1).toString();
            var day = dateObj.getDate().toString();
            if (month.length < 2) {
                month = "0" + month;
            }
            if (day.length < 2) {
                day = "0" + day;
            }
            return year + "-" + month + "-" + day;
        }

        createBtn.addEventListener("click", openCreateModal);

        resetBtn.addEventListener("click", function () {
            keywordInput.value = "";
            roleFilter.value = "全部";
            currentPage = 1;
            renderTable();
            updateStatus("筛选条件已重置。");
        });

        keywordInput.addEventListener("input", function () {
            currentPage = 1;
            renderTable();
        });

        roleFilter.addEventListener("change", function () {
            currentPage = 1;
            renderTable();
        });

        prevPageBtn.addEventListener("click", function () {
            currentPage -= 1;
            renderTable();
        });

        nextPageBtn.addEventListener("click", function () {
            currentPage += 1;
            renderTable();
        });

        userTableBody.addEventListener("click", function (event) {
            var target = event.target;
            if (!target || !target.getAttribute("data-id")) {
                return;
            }
            var userId = parseInt(target.getAttribute("data-id"), 10);
            if (target.classList.contains("action-edit")) {
                openEditModal(userId);
            }
            if (target.classList.contains("action-delete")) {
                openDeleteModal(userId);
            }
        });

        userForm.addEventListener("submit", function (event) {
            event.preventDefault();
            var error = validateForm();
            if (error) {
                formTip.textContent = error;
                return;
            }

            var payload = {
                name: nameInput.value.trim(),
                email: emailInput.value.trim(),
                phone: phoneInput.value.trim(),
                role: roleInput.value,
                status: statusInput.value
            };

            if (editingUserId === null) {
                var maxId = users.reduce(function (max, item) {
                    return item.id > max ? item.id : max;
                }, 1000);
                payload.id = maxId + 1;
                payload.createdAt = formatDate(new Date());
                users.unshift(payload);
                currentPage = 1;
                updateStatus("已新建用户：" + payload.name + "（ID: " + payload.id + "）。");
            } else {
                users = users.map(function (item) {
                    if (item.id !== editingUserId) {
                        return item;
                    }
                    return {
                        id: item.id,
                        createdAt: item.createdAt,
                        name: payload.name,
                        email: payload.email,
                        phone: payload.phone,
                        role: payload.role,
                        status: payload.status
                    };
                });
                updateStatus("已保存编辑用户，ID: " + editingUserId + "。");
            }

            closeModal(userModal);
            renderTable();
        });

        confirmDeleteBtn.addEventListener("click", function () {
            if (deletingUserId === null) {
                return;
            }
            users = users.filter(function (item) {
                return item.id !== deletingUserId;
            });
            updateStatus("已删除用户，ID: " + deletingUserId + "。");
            deletingUserId = null;
            closeModal(deleteModal);
            renderTable();
        });

        document.addEventListener("click", function (event) {
            var closeTarget = event.target.getAttribute("data-close");
            if (!closeTarget) {
                return;
            }
            var modal = document.getElementById(closeTarget);
            if (modal) {
                closeModal(modal);
                formTip.textContent = "";
            }
        });

        userModal.addEventListener("click", function (event) {
            if (event.target === userModal) {
                closeModal(userModal);
            }
        });

        deleteModal.addEventListener("click", function (event) {
            if (event.target === deleteModal) {
                closeModal(deleteModal);
            }
        });

        document.addEventListener("keydown", function (event) {
            if (event.key === "Escape") {
                closeModal(userModal);
                closeModal(deleteModal);
            }
        });

        renderTable();
    })();
</script>
</body>
</html>
