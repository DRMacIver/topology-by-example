---
name: Continuity points of the oscillatory sum
status: lean
lean: TopologyByExample.OscillatoryGraph.continuousAt_oscillation_iff
order: 2
---
## Statement

The function $g$ is continuous at $x$ if and only if $x\ne q_n$ for every $n$.

## Proof

At an irrational number $x$, every summand $a_ns_n$ is continuous, and uniform
convergence makes $g$ continuous there.

Fix $n$. The remainder
$$h_n(x)=\sum_{j\ne n}a_js_j(x)$$
is continuous at $q_n$, since each of its summands is continuous there and the
series converges uniformly. Moreover, $g(q_n)=h_n(q_n)$. Along the sequences
$$x_k^\pm=q_n\pm\frac1{(k+1)\pi},$$
the summand $s_n$ vanishes, so $g(x_k^\pm)\to g(q_n)$. Along
$$z_k=q_n+\frac1{\pi/2+2k\pi},$$
the summand $s_n$ equals $1$, so $g(z_k)\to g(q_n)+a_n$.
Since $a_n>0$, the function is discontinuous at $q_n$. $\blacksquare$
