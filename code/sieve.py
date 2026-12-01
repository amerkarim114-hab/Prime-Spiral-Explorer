# Sieve of Eratosthenes. Prints prime count and sum below N. Author: Amer Karim
N=2000000
s=bytearray([1])*N;s[0]=s[1]=0
for i in range(2,int(N**.5)+1):
    if s[i]:s[i*i::i]=bytearray(len(s[i*i::i]))
print("primes below",N,":",sum(s),"sum:",sum(i for i in range(N) if s[i]))
