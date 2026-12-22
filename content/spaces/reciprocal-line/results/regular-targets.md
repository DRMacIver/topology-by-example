---
name: Continuous maps into regular spaces
status: lean
lean: TopologyByExample.ReciprocalLine.continuous_ordinary
order: 1
---
## Statement

Every continuous map from the reciprocal line to a
[regular space](../../../properties/regular.md) is continuous for the
Euclidean topology on its domain.

## Proof

The closure in the reciprocal line of any neighbourhood of $x$ contains
a Euclidean neighbourhood of $x$. Indeed, take a Euclidean open interval
$I$ about $x$ with $I\setminus H_x$ in the given neighbourhood.
If $y\in I$, each basic neighbourhood of $y$ meets $I\setminus H_x$,
since deleting the countable set $H_x\cup H_y$ from a nonempty open
interval leaves a point.

Let $f$ be continuous on the reciprocal line. A neighbourhood of $f(x)$
contains a closed neighbourhood $V$ of $f(x)$ by regularity. Then
$f^{-1}V$ is a closed neighbourhood of $x$ in the reciprocal line, so
it contains a Euclidean neighbourhood of $x$. This gives Euclidean
continuity at $x$. $\blacksquare$
