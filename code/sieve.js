// Author: Amer Karim
const N=2000000,s=new Uint8Array(N).fill(1);s[0]=s[1]=0;for(let i=2;i*i<N;i++)if(s[i])for(let j=i*i;j<N;j+=i)s[j]=0;let c=0,t=0;for(let i=0;i<N;i++)if(s[i]){c++;t+=i}
console.log("primes below",N,":",c,"sum:",t);
