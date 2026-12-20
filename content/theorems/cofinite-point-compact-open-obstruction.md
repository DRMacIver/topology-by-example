---
name: A compact-open obstruction for cofinite-point extensions
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t2, ~arg1.homogeneous, ~arg1.zero-dimensional, ~result.compact-open-homeo-group, arg1.weakly-locally-compact, arg1.anticompact]
status: lean
lean: TopologyByExample.CofinitePoint.compactOpen_alternatives
lean_proof: "fun _ _ _ h ↦ TopologyByExample.CofinitePoint.compactOpen_alternatives (X := X) h"
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md),
[zero-dimensional](../properties/zero-dimensional.md)
[Hausdorff](../properties/t2.md) space. If the homeomorphisms of its
[cofinite-point extension](../operators/cofinite-point.md) form a
[topological group in the compact-open topology](../properties/compact-open-homeo-group.md),
then $X$ is [weakly locally compact](../properties/weakly-locally-compact.md)
or [anticompact](../properties/anticompact.md).

## Proof

Suppose that $X$ has an infinite compact subset $L$ and that some point
has no compact neighbourhood. By homogeneity no compact set has interior.
Take a nonempty clopen set $B$ disjoint from $L$.

Inside any open set $W$ we can move any point to any other by a
homeomorphism fixing the complement of $W$. Indeed, given distinct
$x,y\in W$, choose a homeomorphism taking $x$ to $y$. A sufficiently
small clopen neighbourhood of $x$ and its image are disjoint and contained
in $W$. Interchange them by the given map and its inverse.

Consider a basic neighbourhood of the identity in the homeomorphism group
of the extension, given by finitely many tests $h[K]\subseteq U$ with
$K$ compact, $U$ open and $K\subseteq U$. We use homeomorphisms of $X$
extended by fixing the new point. If $K$ contains that point we can meet
the test by fixing the finite complement of $U$. Write $F$ for the union
of those complements. The remaining tests have compact domains in $X$.
Let $C$ be the union of these domains and $F$.

Choose $x\in L\setminus F$. There is an open neighbourhood $V$ of $x$
in $X$ missing $F$ that, for every remaining test, lies inside $U$ if
$x\in K$ and misses $K$ otherwise. Move $x$ inside $V$ to a point
$y\in V\setminus C$. Then move $y$ inside $X\setminus C$ to a point of
$B\setminus C$. Both motions meet all the tests. Their composite fails the
single test $h[L]\subseteq X\setminus B$, contradicting continuity of
composition at the identity. $\blacksquare$
