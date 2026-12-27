---
name: 'Changing the scale on one side'
order: 20
status: lean
lean: TopologyByExample.JonesGraph.Example.acts_stretch
when: [additive]
---
## Statement

Suppose $X$ is a rational vector subspace. For every positive rational
$r$ and every real $s$ there is a self-homeomorphism of $X$ inducing
the following map of first coordinates.
\[
t\longmapsto
\begin{cases}
rt & t\le s,\\
t+(rs-s)&t\ge s.
\end{cases}
\]

## Proof

Let $P(t)=(t,f(t))$. On the first closed ray use $p\mapsto rp$ and
on the second use $p\mapsto p+P(rs-s)$. Both maps preserve membership
in $X$ by rational linearity. They agree at $P(s)$ since their first
coordinates coincide there, so the closed-set gluing lemma gives
continuity. The inverse has the same form with parameters $1/r$ and
$rs$. $\blacksquare$
