---
name: Moving every movable point in an ordered sum
kind: general
concerns:
  properties: [artinian, rigid, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.ordered_motion
---
## Statement

Let $X,Y$ be [Artinian](../properties/artinian.md) spaces.
Suppose $f$ and $g$ are homeomorphisms of $X$ and $Y$, respectively,
and that every fixed point of either map is fixed by all
homeomorphisms of its space.

Act by $f$ and $g$ on the two parts of the
[ordered sum](artinian-ordinal-sum-properties.md) $X+Y$, whose
open sets are the open sets of $X$ and the sets $X\cup V$ for
$V$ open in $Y$. The resulting homeomorphism also has the property
that every fixed point is fixed by all homeomorphisms. Its fixed set
is finite exactly when both original fixed sets are finite.

## Proof

[Every homeomorphism acts separately](artinian-ordinal-sum-actions.md)
on the two parts of this sum. In particular it fixes each point of
$\operatorname{Fix}(f)\sqcup\operatorname{Fix}(g)$, which is the
fixed set of the combined homeomorphism. $\blacksquare$
