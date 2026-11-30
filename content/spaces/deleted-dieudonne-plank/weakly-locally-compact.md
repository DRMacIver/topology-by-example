---
value: false
status: lean
lean: TopologyByExample.DeletedDieudonnePlank.not_weaklyLocallyCompactSpace
---
*The fortissimo space $F$ is not weakly locally compact.* Suppose that $K$ is a compact
neighbourhood of $p$ in $F$. [Compact subsets of $F$ are finite](../../families/fortissimo-spaces/results/compact-iff-finite.md),
so $K \setminus \{p\}$ is a finite set of countable ordinals. It is closed in $F$, since its
complement contains $p$ and has countable complement, so is open. Removing it from the neighbourhood $K$ leaves $\{p\}$, which is therefore a neighbourhood of $p$, so $p$ is isolated. But the
complement of $\{p\}$ is the uncountable set $\omega_1$, so $\{p\}$ is not open.

*The row of $0$ is a closed copy of $F$.* The map $e(z) = (z, 0)$ from $F$ to $D$ is continuous,
and its inverse on its image is the restriction of the first projection, so it is a homeomorphism
onto $F \times \{0\}$. This image is closed in $D$, as the trace of the closed set
$F \times \{0\}$ of $T$.

A closed subspace of a weakly locally compact space is weakly locally compact: a compact
neighbourhood of a point in the whole space meets the closed subspace in a compact neighbourhood
of the point there. So if $D$ were weakly locally compact, so would be $F$, which it is not.
$\blacksquare$
