// Author: Amer Karim
#include <cstdio>
#include <vector>
int main(){const int N=2000000;std::vector<char>s(N,1);s[0]=s[1]=0;for(long i=2;i*i<N;i++)if(s[i])for(long j=i*i;j<N;j+=i)s[j]=0;long c=0,t=0;for(long i=0;i<N;i++)if(s[i]){c++;t+=i;}printf("primes below %d : %ld sum: %ld\n",N,c,t);}
