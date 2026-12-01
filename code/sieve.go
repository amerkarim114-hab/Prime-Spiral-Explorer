// Author: Amer Karim
package main

import "fmt"

func main() {
	const N = 2000000
	s := make([]bool, N)
	for i := range s {
		s[i] = true
	}
	s[0], s[1] = false, false
	for i := 2; i*i < N; i++ {
		if s[i] {
			for j := i * i; j < N; j += i {
				s[j] = false
			}
		}
	}
	c, t := 0, 0
	for i := 0; i < N; i++ {
		if s[i] {
			c++
			t += i
		}
	}
	fmt.Println("primes below", N, ":", c, "sum:", t)
}
