---
name: Contracting maps from compact sequential spaces into ultraconnected P-spaces
kind: general
concerns:
  properties: [ultraconnected, p-space, compact, sequential, weakly-contractible]
status: lean
lean: TopologyByExample.PSpace.nullhomotopic_of_ultraconnected
---
## Statement

Let $X$ be a nonempty [ultraconnected](../properties/ultraconnected.md)
[P-space](../properties/p-space.md). Every continuous map $f:Y\to X$
from a [compact](../properties/compact.md)
[sequential](../properties/sequential.md) space is nullhomotopic.

## Proof

For $x\in X$ put
$$
U_x=\{y\in Y:x\in\overline{\{f(y)\}}\}.
$$
Suppose $y_n\to y$ and $y\in U_x$. For each $n$ with $y_n\notin U_x$,
the open set $X\setminus\overline{\{f(y_n)\}}$ contains $f(y)$.
Indeed, if its complement contained $f(y)$ it would also contain $x$.
The intersection of these open sets is still an open neighbourhood
of $f(y)$. Eventually $f(y_n)$ belongs to this intersection, so
eventually $y_n\in U_x$. Thus the complement of $U_x$ is sequentially
closed and hence closed.

The open sets $U_x$ cover $Y$, since $y\in U_{f(y)}$. Choose a finite
subcover. Ultraconnectedness gives a point $p$ in all the corresponding
singleton closures by induction, using nonemptiness of $X$ if the
subcover is empty. Then $p\in\overline{\{f(y)\}}$ for every $y\in Y$.
Use $f$ until the final instant of the homotopy and then take the
constant value $p$. Continuity follows since any open neighbourhood
of $p$ contains the image of $f$. $\blacksquare$
