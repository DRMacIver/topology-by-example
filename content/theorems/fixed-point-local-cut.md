---
name: A local cut between two points is a global cut under the fixed-point property
kind: general
concerns: {properties: [normal, t2, locally-path-connected, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointProperty.joinedIn_sdiff_singleton
---
## Statement

Let $X$ be [normal](../properties/normal.md),
[Hausdorff](../properties/t2.md) and
[locally path connected](../properties/locally-path-connected.md),
with the [fixed-point property](../properties/fixed-point-property.md).
Let $U$ be open in $X$. If $a,b$ can be joined by a path in $U$ and
also by a path in $X\setminus\{z\}$, they can be joined by a path
in $U\setminus\{z\}$.

## Proof

Suppose otherwise. A path between the endpoints in $U$ must hit $z$.
Its two parts [contain arcs](hausdorff-path-contains-arc.md) $p,q$
from $z$ to $a,b$ respectively. Let $A$ be the path component of $a$
in $U\setminus\{z\}$. All of $p$ after its start lies in $A$, and $q$
misses $A$. Local path connectedness makes $A$ and its relative
complement open, so the boundary of $A$ lies in $\{z\}\cup(X\setminus U)$.

Let $j$ be a path from $b$ to $a$ missing $z$. Let $r$ follow $q$
and then $j$. Choose a continuous function $u:X\to[0,1]$ equal to one
at $z$ and zero on the closed set $(X\setminus U)\cup j([0,1])$.
Define
$$
T(x)=\begin{cases}
r(u(x)) & x\in A,\\
p(u(x)) & x\notin A.
\end{cases}
$$
Both paths start at $z$ and end at $a$, so the formulae agree on
the boundary of $A$ and $T$ is continuous.

Outside $A$ the image lies in $\{z\}\cup A$, and $T(z)=a\ne z$.
Inside $A$ a fixed point would have to lie on $j$. But there $u$
vanishes, so $T(x)=z$. This contradicts the fixed-point property.
$\blacksquare$
