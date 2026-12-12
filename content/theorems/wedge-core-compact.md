---
name: A closed-point wedge is core-compact iff both summands are
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.core-compact, ~arg2.core-compact, result.core-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.core-compact, arg1.core-compact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.core-compact, arg2.core-compact]
status: lean
lean: TopologyByExample.ClosedPointWedge.coreCompactSpace_iff
lean_proof: >-
  ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mpr ⟨hx, hy⟩,
  fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mp h).1,
  fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.coreCompactSpace_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
Their [closed-point wedge](../operators/wedge.md) $X\vee Y$ is
[core-compact](../properties/core-compact.md) if and only if both summands are.

## Proof

Suppose both summands are core-compact. Let $U$ be open in the wedge,
and write $U_X$ and $U_Y$ for its traces on the two summands.
If $U$ contains the glued point, choose open neighbourhoods
$V_X\ll U_X$ and $V_Y\ll U_Y$ of the two basepoints. Their images
together form an open neighbourhood of the glued point. Every open
cover of $U$ restricts to covers of $U_X$ and $U_Y$, so finitely many
members suffice to cover each of $V_X$ and $V_Y$ and hence their union.

At any other point of $U$, say in $X$, first remove the closed basepoint
from $U_X$. A neighbourhood way below this smaller open set has open
image in the wedge, and restricting covers as before shows that its
image is way below $U$.

Conversely, each summand is a retract of the wedge by collapsing
the other to the glued point. In general, let $s\colon X\to Z$ and
$r\colon Z\to X$ be continuous with $rs$ the identity and $Z$ core-compact.
For $x\in U$ with $U$ open in $X$, choose an open neighbourhood
$V\ll r^{-1}(U)$ of $s(x)$. Pulling an open cover of $U$ back along
$r$ gives finitely many members whose preimages cover $V$. The original
members cover $s^{-1}(V)$, so $s^{-1}(V)\ll U$. $\blacksquare$
