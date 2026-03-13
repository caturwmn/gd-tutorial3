# Latihan Mandiri Tutorial 3
### Catur Wira Mukti Nugroho - 2206083483
#### Implementasi fitur latihan mandiri:
1. Double Jump:
   
   Ide awal dari double jump adalah dengan menyimpan sebuah variabel yang menyimpan informasi apabila pemain sudah double jump atau tidak (has_double_jumped). 
   - Informasi ini direset ketika pemain lompat di tanah (lompatan pertama).

   - Apabila di tengah udara pemain menekan tombol lompat dan dalam status belum double jump, maka pemain akan lompat lagi.
   - Status has_double_jumped menjadi true setelah double_jump sehingga pemain tidak bisa triple jump atau lebih ketika di udara.

2. Dash:
   
   Dengan ide awal menyimpan informasi timer untuk menentukan terjadi double tap atau tidak, dibuat sebuah fungsi reusable yang menyatakan suatu tombol mengalami double tap atau tidak. 
   - Untuk kedua arah, ketika pemain menekan tombol gerak, maka is_action_just_pressed() akan ke trigger dan informasi timer disimpan
   - Selama penekanan pertama di tahan, is_action_pressed() ke trigger terus sehingga pemain bisa jalan dengan normal. 

   - Lalu ketika pemain menekan tombol gerak lagi dalam jangka 0.3 detik dari penekanan sebelumnya, maka is_action_just_pressed() ke trigger dan is_double_tap() menjadi true sehingga kecepatan jalan di lipat gandakan.

3. Crouch:
   Implementasi crouch menggunakan fitur AnimatedSprite2D dimana sprite yang aktif bisa dirubah dengan fungsi play().
   - Pertama akan dibuat if case ketika pemain menekan tombol bawah yang mengubah status is_crouched pemain menjadi true dan "Animasi" crouch dimainkan.
   - Selama is_crouched true, kecepatan gerakan ke kanan dan kiri menjadi setengah dan pemain tidak bisa lompat.
   - Selama pemain tidak menekan tombol bawah, "Animation" stand dimainkan sehingga membuat sprite menjadi berdiri


# Latihan Mandiri Tutorial 5
1. Animasi Player:
   Animasi menggunakan spritesheet yang sudah ada sebelumnya di tutorial 3 yaitu adventurer. Implementasi animasi mengikuti tutorial.
2. Animasi Serangga:
   Spritesheet serangga didapat dari [Kenney](https://kenney.nl/assets/pixel-platformer) dan animasi mengunakan teknik sama. Untuk suara tabrakan menggunakan langkah-langkah di tutorial 4 namun dengan membuat efek menjadi memainkan sound effect
3. SFX:
   Didapatkan dari [Kenney](https://kenney.nl/assets/impact-sounds) dan di taruh pada audio stream pada tiap scene yang dimainkan oleh fungsi play ketika diubah menjadi variable oleh parent node.
4. BGM dinamis:
   BGM didapat dari yang ada di tutorial 5. sound streamer bisa dipindahkan posisinya dan dengan menggunakan sound listener pada player, bisa dibuat efek dinamis berdasarkan jarak player ke sumber suara.

### Referensi
[Kenney](https://kenney.nl/assets/): Untuk mendapat asset utama.

[ChatGPT](https://chatgpt.com/): Hanya untuk mendapat gambaran awal dan melakukan debugging

[Dokumentasi Godot Engine](https://docs.godotengine.org/en/stable/tutorials/2d/2d_sprite_animation.html): Untuk tutorial tambahan

