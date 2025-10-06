# Implementasi Safe Counter

membuat counter yang aman digunakan oleh banyak goroutine secara bersamaan (thread-safe), kita perlu menggunakan sync.Mutex. Mutex (Mutual Exclusion) akan memastikan bahwa hanya satu goroutine yang dapat mengakses dan memodifikasi nilai counter pada satu waktu, sehingga mencegah kondisi yang disebut race condition.

Struktur Counter akan berisi nilai integer itu sendiri dan sebuah sync.Mutex.

Inc(): Metode ini akan mengunci (Lock()) mutex sebelum menambah nilai, dan membukanya kembali (Unlock()) setelah selesai.

Value(): Sama seperti Inc(), metode ini juga akan mengunci mutex sebelum membaca nilai untuk memastikan data yang dibaca konsisten dan tidak sedang dalam proses modifikasi oleh goroutine lain.