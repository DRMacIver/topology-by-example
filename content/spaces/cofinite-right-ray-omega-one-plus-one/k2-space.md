---
value: false
status: lean
lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_compactlyGenerated
---
The singleton $\{\omega_1\}$ is not open, but its inverse image under
every continuous map $f : K \to X$ from a compact Hausdorff space is open.

Indeed, suppose $f(p) = \omega_1$ and every neighbourhood of $p$ contains
a point with countable image ordinal. Start with $F_0 = K$. Given a closed
neighbourhood $F_n$ of $p$, choose $x_n \in F_n$ with $f(x_n) = \alpha_n <
\omega_1$. By regularity choose a closed neighbourhood $F_{n+1}$ of $p$
inside $F_n \cap f^{-1}([\alpha_n+1,\omega_1])$.

Compactness gives a cluster point $q$ of $(x_n)$. It belongs to each
$F_{n+1}$, so $f(q) > \alpha_n$ for every $n$. If $f(q)$ is countable,
put $\beta = f(q)$, and otherwise put $\beta = \sup_n \alpha_n + 1$,
still countable. Then $f^{-1}([\beta,\omega_1])$ is an open neighbourhood
of $q$ missing every term of the sequence, a contradiction. $\blacksquare$
