# こんにちは 👋

Mình là **SIX** — dev nghiệp dư nhưng yêu nghề. Thích code, anime và mấy thứ lặt vặt kiểu "không cần thiết nhưng thấy vui".

- 🌸 Trang cá nhân: **[hung319.is-a.dev](https://hung319.is-a.dev/)**
- 🧩 Đang viết extension cho **CloudStream** — thêm nguồn phim, sửa mấy cái cũ đã hết cứu
- 🐧 Vọc **Linux trên điện thoại** (Alpine + PRoot), tiện thì ghi lại, hỏng thì lặng lẽ xoá

---

### Đang dùng

`Kotlin` · `JavaScript` · `Python` · `HTML/CSS` · `Alpine Linux` · `Git`

### Anime yêu thích

| Nhân vật | Bộ |
| --- | --- |
| Oguri Cap | Uma Musume |
| Arisu Sakayanagi | You-Zitsu |
| Rem | Re:Zero |
| Roxy Migurdia | Mushoku Tensei |
| Aisha Greyrat | Mushoku Tensei |
| Mahiro Oyama | Onii-chan wa Oshimai! |

### Về repo này

Đây vừa là profile GitHub, vừa là source của trang cá nhân ở trên: một `index.html` duy nhất (CSS + JS nằm trong file), thêm `404.html`, ảnh nhân vật trong `img/`, `favicon.svg`, `og.png` và vài file SEO (`robots.txt`, `sitemap.xml`).

<details>
<summary>Cấu trúc & cách chạy</summary>

```
index.html      # toàn bộ trang
404.html        # trang lỗi cùng theme
img/            # ảnh nhân vật (WebP, 700px, nền trong suốt)
six.webp        # logo
music.mp3       # nhạc nền
og.png          # ảnh chia sẻ mạng xã hội
favicon.svg
robots.txt / sitemap.xml
tools/make-og.sh  # tạo lại og.png bằng ImageMagick
CNAME           # hung319.is-a.dev
```

Không cần build — mở thẳng `index.html`, hoặc:

```sh
python3 -m http.server 8000
```

</details>

<sub>Ảnh nhân vật lấy từ các wiki, bản quyền thuộc tác giả/nhà phát hành gốc — dùng cho mục đích cá nhân, phi thương mại.</sub>
