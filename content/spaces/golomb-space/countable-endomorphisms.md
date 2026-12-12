---
value: false
status: lean
lean: TopologyByExample.MoreEndomorphisms.golomb
---
For a binary sequence $(b_k)_{k\ge1}$ put
$$
f(n)=n\left(1+\sum_{k=1}^n b_k n(n-1)\cdots(n-k+1)\right).
$$
The values successively recover the bits since the coefficient of $b_n$ at $n$ is $n\cdot n!$. The map preserves congruences modulo every positive integer. Indeed when comparing two arguments we can extend both sums to the larger argument by zero terms, giving a single integer polynomial. A modulus coprime to $f(n)$ is coprime to $n$, so a basic progression about $f(n)$ contains the image of the progression about $n$ with that same modulus. Hence all these maps are continuous. $\blacksquare$
