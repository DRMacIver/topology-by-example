---
name: 'An algebraic integer from every finite critical orbit'
status: lean
lean: TopologyByExample.isIntegral_of_finite_quadraticPostcriticalSet
order: 10
---
## Statement

If the orbit of $0$ under $f_c$ is finite then $c$ is an algebraic integer.

## Proof

Write $P_0(X)=0$ and $P_{n+1}(X)=P_n(X)^2+X$. Then $P_n(c)=f_c^n(0)$,
and $P_n$ for $n>0$ is a monic integer polynomial of degree $2^{n-1}$.
A repetition at times $m<n$ makes $c$ a root of the monic polynomial
$P_n-P_m$. $\blacksquare$
