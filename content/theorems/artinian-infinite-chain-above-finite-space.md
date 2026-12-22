---
name: Placing an infinite chain above a finite space
kind: general
concerns:
  properties: [artinian, t0, finite, ultraconnected, completely-normal,
    hereditarily-connected, has-generic-point, extremally-disconnected, has-cut-point,
    has-closed-point, locally-finite, locally-countable, compact, countably-compact,
    lindelof, coherent, homeomorphism-fixed-point-property, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.ArtinianEnds.End.finite_chain
---
## Statement

Let $F$ be a finite T₀ space with at least two points, and let
$Y$ be an infinite [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) [hereditarily connected](../properties/hereditarily-connected.md)
space. Form the [ordered sum](artinian-ordinal-sum-properties.md)
$X=F+Y$. Its open sets are the opens of $F$ and the sets $F\cup V$
for $V$ open in $Y$.

The space $X$ is Artinian, T₀ and
[ultraconnected](../properties/ultraconnected.md), has cardinality
$|Y|$ and has no cut point.

* It is completely normal exactly when $F$ is, and extremally
  disconnected exactly when $F$ has a generic point.
* It agrees with $Y$ on local finiteness, local countability,
  compactness, countable compactness, the Lindelöf property,
  coherence and the existence of a closed point.
* The homeomorphisms of $X$ are precisely those of $F$ extended by
  the identity on $Y$. Thus $X$ has the homeomorphism fixed-point
  property. Every point stabiliser is nontrivial exactly when that
  holds in $F$.

## Proof

Write $x\le y$ for $y\in\overline{\{x\}}$. In this order $Y$ is
a chain and each of its points lies above all of $F$. The closed
subspace $Y$ is met by every nonempty closed subset of $X$.
Thus two such sets intersect by taking the larger of a point
from each trace. Deleting a point still leaves both parts nonempty,
so the remaining space is connected by comparisons across them.

Each descending sequence of open sets stabilises separately on both
parts. Comparisons between parts are strict, giving the T₀ property.
The cardinality assertion follows by finiteness of $F$. Any
neighbourhood of a point of $Y$ contains $F$, so a cover of $Y$
by open subsets of $X$ covers all of $X$. Conversely any open set
in $Y$ becomes open in $X$ by adjoining $F$. This proves the covering
and local cardinality tests. The
[coherence criterion](ordinal-sum-coherence.md) applies since $F$
is compact and coherent.

The closures of points of $F$ acquire the chain $Y$ above their
original elements. Thus the
[test for complete normality](alexandrov-completely-normal-point-closures.md)
is unchanged. A generic point of $F$ is generic in $X$, so in that
case the closure of any nonempty open set is all of $X$. Conversely,
if $X$ is extremally disconnected, take a minimal point of $F$.
Its singleton is open, and its closure contains $Y$. This closure
is open, so must contain $F$ as well.

Finally, $Y$ is [rigid](artinian-hereditarily-connected-t0-implies-rigid.md).
By the [action on an ordered sum](artinian-ordinal-sum-actions.md)
this gives the asserted group action. The stabilisers on $F$ are
unchanged and every point of $Y$ has the full group as stabiliser.
$\blacksquare$
