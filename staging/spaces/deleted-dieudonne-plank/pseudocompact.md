---
value: false
status: lean
lean: TopologyByExample.DeletedDieudonnePlank.not_pseudocompactSpace
---
Choose distinct countable ordinals $x_0, x_1, x_2, \dots$ and let $g : F \to \mathbb{R}$ be given by
$g(x_m) = m$ for every $m$ and $g(z) = 0$ for every other point $z$, including $p$.

*$g$ is continuous.* Every countable ordinal is isolated in $F$, so $g$ is continuous there. At
$p$, the set $\{p\} \cup (\omega_1 \setminus \{x_0, x_1, \dots\})$ is a neighbourhood of $p$, since
its complement is countable, and $g$ is zero on it. So $g$ is continuous at $p$ too.

Let $f(z, k) = g(z)$ for $(z, k) \in D$. Then $f$ is continuous, as the composite of $g$ with the
first projection, and it takes the value $m$ on the whole column of $x_m$, in particular at
$(x_m, \omega)$. So $f$ is an unbounded continuous real function on $D$, and $D$ is not
pseudocompact. $\blacksquare$
