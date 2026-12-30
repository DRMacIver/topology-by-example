---
name: An interior fibre separates the space but no proper subset does
status: lean
lean: TopologyByExample.SquareFlaps.fibre_deletion
order: 5
---
## Statement

For $t \in I$ let $F_t = p^{-1}(\{t\})$. If $0 < t < 1$, then $X\setminus F_t$
is disconnected. For every $t \in I$ and every proper subset $S$ of $F_t$,
the space $X\setminus S$ is path connected.

## Proof

*Deleting a whole interior fibre.* The image $p(X\setminus F_t) = I\setminus\{t\}$
is disconnected for $0 < t < 1$, so the domain of this continuous map is
disconnected too.

*Leaving one or more points of the fibre.* Fix $x \in F_t\setminus S$ and
choose a [continuous section](sections.md) $s$ through $x$. Its image misses
$S$ since the only point where it meets $F_t$ is $x$.

For $u \ne t$, any point of $F_u$ can be reached from $x$ by following $s$
to $s(u)$ and then travelling within the [arc](projection.md) $F_u$.
To reach a point $y \in F_t\setminus S$, take another section through $y$.
Follow $s$ to any other fibre, cross that fibre to the second section and
follow it back to $y$. Both sections and the whole intervening fibre lie in
$X\setminus S$. $\blacksquare$
