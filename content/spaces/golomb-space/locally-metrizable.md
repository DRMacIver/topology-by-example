---
value: false
status: lean
lean: TopologyByExample.LocalMore.golomb
---
## Proof

Suppose $S$ is a metrizable neighbourhood of $1$. Write $P_m$ for the
positive integers congruent to $1$ modulo $m$. Choose $P_a\subseteq S$
and a prime $p>a$. By regularity in $S$ there is a progression $P_b$
about $1$ whose closure in $S$ lies in $P_p$.

Write $b=p^kd$ with $p\nmid d$. Choose $y>0$ divisible by $p$ and
congruent to $1$ modulo $ad$. Then $y\in S\setminus P_p$. Every basic
neighbourhood of $y$ has modulus $c$ coprime to $y$, so $\gcd(c,b)$
divides $d$. The congruences $z\equiv y\pmod c$ and $z\equiv1\pmod b$
therefore have a common positive solution. This puts $y$ in the closure
of $P_b$ in $S$, a contradiction. $\blacksquare$
