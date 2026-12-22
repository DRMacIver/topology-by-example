---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.sober
---
## Proof

Let $F$ be a nonempty irreducible closed set. If there are a point $z\in F$ and an open set $W$ with $W\cap F=\{z\}$, then $F=\overline{\{z\}}$: an open set $V$ meeting $F$ also meets $W\cap F$ by irreducibility, so $z\in V$. We find such $z$ and $W$ in each case.

*Case 1: $F$ meets $N$.* Let $z\in F\cap N$ and $W=N$. If $F\cap N$ contained another point $y$, there would be disjoint open subsets of $N$ containing $y$ and $z$. Both meet $F$, contradicting irreducibility.

*Case 2: $F$ contains an isolated point $z$.* Take $W=\{z\}$.

*Case 3: $F$ contains neither a point of $N$ nor an isolated point, but some $\ell_x$.* Take $z=\ell_x$ and $W=\{\ell_x,c(x),d_x\}\cup N$.

*Case 4: $F=\{\omega\}$.* Take $z=\omega$ and $W=X$. $\blacksquare$
