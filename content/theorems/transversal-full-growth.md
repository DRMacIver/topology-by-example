---
name: 'Growing fibres and $\alpha_1$ on the exceptional set'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1, alpha-2]
status: lean
lean: TopologyByExample.Alpha.FullAt.iff_one_on
---
## Statement

Let $f:X\to Y$ [induce the topology](transversal-row-lift.md) of
$X$ and put $y=f(x)$. For $E\subseteq Y$, the properties
[$\alpha_1$](../properties/alpha-1.md) and
[$\alpha_2$](../properties/alpha-2.md) *at $y$ on $E$* use
countably infinite input sets contained in $E$ and converging to $y$
in $Y$. The point $y$ may lie outside $E$.

Suppose the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $y$ and $\alpha_2$ holds at $y$ on $E$. Assume that the
fibres over $Y\setminus E$ have a common finite bound on their sizes
and that for every $n\in\mathbb N$,
$$
 \{z\in E:|f^{-1}\{z\}|<n\}\quad\text{is finite}.
$$
Then the full transversal dichotomy holds at $x$ if and only if
$\alpha_1$ holds at $y$ on $E$.

## Proof

*From $\alpha_1$ to the dichotomy.* Apply the
[criterion for exceptional fibres](transversal-full-exceptions.md).
The $\alpha_1$ conclusion for all rows implies the required conclusion
for infinitely many rows.

*From the dichotomy to $\alpha_1$.* This direction uses only the
dichotomy at $x$, the induced topology, $\alpha_2$ at $y$ on $E$
and the growth condition on $E$. Take any sequence of countably
infinite sets $S_j\subseteq E$ converging to $y$ and put
$$
 T_i=\left(\bigcup_{j\le i}S_j\right)
       \setminus\{z\in E:|f^{-1}\{z\}|<i+1\}.
$$
Each $T_i$ is countably infinite since the deletion is finite.
It converges to $y$ since it lies in a union of finitely many sets
converging to $y$. A point with exactly
$m$ preimages can occur only for $i<m$. A point with infinitely
many preimages satisfies the multiplicity bound automatically.

Every thinning of the $T_i$ consists of countably infinite subsets
of $E$ converging to $y$. Thus $\alpha_2$ gives a set converging to
$y$ and meeting every thinned row in an infinite set. By the
[fibre multiplicity test](transversal-full-fibres.md), some set $A$
converges to $y$ with $T_i\setminus A$ finite for infinitely many $i$.
For each $j$ choose such an $i\ge j$. Only finitely many points of
$S_j$ were deleted in forming $T_i$, so $S_j\setminus A$ is finite.
Intersecting $A$ with $\bigcup_j S_j$ gives the required countably
infinite witness. $\blacksquare$
