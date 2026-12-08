package main

import "fmt"

const ukuran = 4

var papan [ukuran][ukuran]string

// Menampilkan papan permainan
func tampilkanPapan() {
	fmt.Println("\n=== GAME TIC TAC TOE 4x4 ===")
	fmt.Println()

	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == "" {
				fmt.Print(" . ")
			} else {
				fmt.Printf(" %s ", papan[i][j])
			}

			if j < ukuran-1 {
				fmt.Print("|")
			}
		}
		fmt.Println()

		if i < ukuran-1 {
			fmt.Println("----------------")
		}
	}
	fmt.Println()
}

// Memeriksa kemenangan
func cekMenang(simbol string) bool {
	for i := 0; i < ukuran; i++ {
		baris := true
		kolom := true

		for j := 0; j < ukuran; j++ {
			if papan[i][j] != simbol {
				baris = false
			}

			if papan[j][i] != simbol {
				kolom = false
			}
		}

		if baris || kolom {
			return true
		}
	}

	diagonal1 := true
	diagonal2 := true

	for i := 0; i < ukuran; i++ {
		if papan[i][i] != simbol {
			diagonal1 = false
		}

		if papan[i][ukuran-1-i] != simbol {
			diagonal2 = false
		}
	}

	return diagonal1 || diagonal2
}

// Memeriksa papan penuh
func papanPenuh() bool {
	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == "" {
				return false
			}
		}
	}
	return true
}

// Program utama
func main() {
	pemain := "X"

	fmt.Println("Selamat Datang di Game Tic Tac Toe!")
	fmt.Println("Papan berukuran 4x4")
	fmt.Println("Pemain 1 menggunakan X")
	fmt.Println("Pemain 2 menggunakan O")
	fmt.Println("Susun 4 simbol untuk memenangkan permainan.")

	for {
		tampilkanPapan()

		var baris, kolom int

		if pemain == "X" {
			fmt.Println("Giliran Pemain 1 (X)")
		} else {
			fmt.Println("Giliran Pemain 2 (O)")
		}

		fmt.Print("Masukkan baris (1-4): ")
		fmt.Scan(&baris)

		fmt.Print("Masukkan kolom (1-4): ")
		fmt.Scan(&kolom)

		// Memeriksa input
		if baris < 1 || baris > ukuran ||
			kolom < 1 || kolom > ukuran {
			fmt.Println("Posisi tidak valid! Coba lagi.")
			continue
		}

		// Memeriksa posisi kosong
		if papan[baris-1][kolom-1] != "" {
			fmt.Println("Kotak sudah terisi! Pilih posisi lain.")
			continue
		}

		// Menempatkan simbol pemain
		papan[baris-1][kolom-1] = pemain

		// Memeriksa kemenangan
		if cekMenang(pemain) {
			tampilkanPapan()

			if pemain == "X" {
				fmt.Println("Selamat! Pemain 1 (X) Menang!")
			} else {
				fmt.Println("Selamat! Pemain 2 (O) Menang!")
			}
			break
		}

		// Memeriksa hasil seri
		if papanPenuh() {
			tampilkanPapan()
			fmt.Println("Permainan berakhir seri!")
			break
		}

		// Mengganti pemain
		if pemain == "X" {
			pemain = "O"
		} else {
			pemain = "X"
		}
	}
}
