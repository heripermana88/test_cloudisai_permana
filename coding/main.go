package main

import (
	"fmt"
	"sync"
)

// Counter
type Counter struct {
	mu    sync.Mutex
	value int
}

// Inc menambah nilai
func (c *Counter) Inc() {
	c.mu.Lock() // Mengunci agar goroutine lain tidak bisa mengakses
	defer c.mu.Unlock() // Memastikan Unlock dipanggil di akhir fungsi
	c.value++
}

// Value mengembalikan nilai counter saat ini secara aman.
func (c *Counter) Value() int {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.value
}

func main() {
	fmt.Println("--- 1. Safe Counter ---")
	counter := Counter{}
	var wg sync.WaitGroup // WaitGroup untuk menunggu semua goroutine selesai

	numGoroutines := 100
	incrementsPerGoroutine := 1000

	wg.Add(numGoroutines)

	for i := 0; i < numGoroutines; i++ {
		go func() {
			defer wg.Done() // Menandai bahwa goroutine ini selesai
			for j := 0; j < incrementsPerGoroutine; j++ {
				counter.Inc()
			}
		}()
	}

	wg.Wait() // Menunggu semua goroutine selesai

	fmt.Printf("Hasil akhir counter: %d\n", counter.Value()) // Hasil yang diharapkan: 100 * 1000 = 100000
	fmt.Println()
}