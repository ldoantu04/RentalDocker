# 🏠 Hệ thống Quản lý Nhà trọ - SmartRental

## Yêu cầu

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

## Cài đặt và chạy

```bash
git clone https://github.com/<your-username>/Rental_Docker.git
cd Rental_Docker
```

⚠️ **BẮT BUỘC:** Tạo file `.env` từ file mẫu và điền thông tin thật trước khi chạy:

```bash
cp .env.example .env
```

> Mở file `.env` và thay các giá trị `your_...` bằng thông tin thực (mật khẩu MySQL, API key...).
> **Nếu bỏ qua bước này, hệ thống sẽ không khởi động được!**

Khởi động hệ thống:

```bash
docker compose up --build
```

Lần đầu sẽ mất khoảng 3-5 phút.

## ❓ Xử lý lỗi thường gặp

| Lỗi | Nguyên nhân | Cách sửa |
|------|------------|----------|
| `MYSQL_ROOT_PASSWORD is not specified` | Chưa tạo file `.env` | Chạy `cp .env.example .env` rồi điền thông tin |
| `dependency db failed to start` | DB chưa sẵn sàng hoặc thiếu `.env` | Kiểm tra `.env`, chạy `docker compose down -v` rồi `up --build` lại |

## Truy cập

| Service  | URL                          |
|----------|------------------------------|
| Frontend | http://localhost:5173        |
| Backend  | http://localhost:8080        |
| MySQL    | localhost:3307 (root)        |

## Dừng hệ thống

```bash
docker compose down
```

Xóa toàn bộ dữ liệu và chạy lại từ đầu:

```bash
docker compose down -v
docker compose up --build
```

## Tech Stack

- **Frontend:** React + Vite + Tailwind CSS
- **Backend:** Spring Boot (Maven, JAR)
- **Database:** MySQL 8
- **Tích hợp:** Cloudinary, VNPay, Gmail SMTP, Gemini AI
