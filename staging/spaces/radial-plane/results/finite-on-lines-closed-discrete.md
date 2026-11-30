---
name: A set meeting every line in finitely many points is closed and discrete
status: lean
lean: TopologyByExample.RadialPlane.isClosed_isDiscrete_of_finite_line
order: 3
---
## Statement

Let $T$ be a set of points of the radial plane such that for all $p, v \in \mathbb{R}^2$ with
$v \neq 0$ only finitely many $t \in \mathbb{R}$ have $p + tv \in T$. Then $T$ is closed and
discrete.

## Proof

Each line meets $T$ in a finite set, which is closed in the line, so $T$ is closed. Every subset of
$T$ has the same property, so is closed too; hence every subset of $T$ is closed in $T$, and $T$ is
discrete. $\blacksquare$
