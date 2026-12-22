---
name: A finite retract detecting homotopy classes on compact Hausdorff domains
kind: general
concerns: {properties: [artinian, finite, t0, ultraconnected, compact, t2]}
status: lean
lean: TopologyByExample.ArtinianSpace.finite_test_retract
---
## Statement

Every [Artinian space](../properties/artinian.md) $X$ has a finite
[T₀](../properties/t0.md) subspace $S$ and a retraction $r:X\to S$
such that for every map $f:K\to X$ from a compact Hausdorff space,
$f$ is homotopic to $i\circ r\circ f$, where $i:S\hookrightarrow X$
is inclusion. In addition, the inverse images under $r$ of the smallest
open neighbourhoods in $S$ are [ultraconnected](../properties/ultraconnected.md).

## Proof

Write $x\le y$ if $y\in\overline{\{x\}}$. Take a
[finite family](artinian-directed-family.md) $P$ of nonempty
ultraconnected open sets such that every $x$ lies in a least member
$p(x)$. Order $P$ by inclusion and give it the lower set topology.
Then $p:X\to P$ is continuous since $\{x:p(x)\subseteq U\}=U$.

Choose an order preserving section $s:P\to X$, taking members in
order from smaller to larger. In $U$ start with a point outside every
strictly smaller member, which exists by ultraconnectedness. Take
$s(U)$ to be a common upper bound in $U$ of that point and all
previous choices $s(V)$ for $V\subsetneq U$. It still lies outside
each smaller member. The same construction lets us require $s(U)$
to dominate any prescribed compact subset of $U$. Indeed, the smallest
open neighbourhoods of points in $U$ cover it, are directed by
inclusion and hence cover any compact subset with one member.

Since $X$ is [Alexandrov](artinian-implies-alexandrov.md), $s$ is
continuous. It identifies $P$ with a finite T₀ subspace $S$, and
$s\circ p$ gives the retraction. The inverse images of principal
opens are the members of $P$.

For $f$ as in the statement, [shrink](finite-poset-shrinking.md)
the cover by $f^{-1}(U)$ to open sets $O_U$ with
$f(\overline{O_U})\subseteq U$ and with least index $h(z)$ at every
$z\in K$. The map $h:K\to P$ is continuous since the inverse image of
a principal open is a union of the $O_U$. Choose a second order
preserving section $t$ with $t(U)$ above $s(U)$ and all points of the
compact set $f(\overline{O_U})$. Then
$$
f(z)\le t(h(z)),\qquad
s(p(f(z)))\le s(h(z))\le t(h(z)).
$$
Two continuous maps ordered pointwise in this way are homotopic.
Keep the lower map until the final instant and then use the upper map.
Continuity follows because open sets are lower sets. Both maps in
the statement are thus homotopic to $t\circ h$.
$\blacksquare$
