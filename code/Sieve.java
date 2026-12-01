// Author: Amer Karim. Run: java Sieve.java
public class Sieve{public static void main(String[] a){int N=2000000;boolean[] s=new boolean[N];java.util.Arrays.fill(s,true);s[0]=s[1]=false;for(long i=2;i*i<N;i++)if(s[(int)i])for(long j=i*i;j<N;j+=i)s[(int)j]=false;long c=0,t=0;for(int i=0;i<N;i++)if(s[i]){c++;t+=i;}System.out.println("primes below "+N+" : "+c+" sum: "+t);}}
