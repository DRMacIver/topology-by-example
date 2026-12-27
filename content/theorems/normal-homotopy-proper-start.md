---
name: Homotopy extension with proper initial map
kind: general
concerns: {properties: [normal, t1, paracompact, compact]}
status: lean
lean: TopologyByExample.NormalHomotopy.of_proper_start
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$
and $Y$ a [paracompact](../properties/paracompact.md)
[absolute neighbourhood retract for normal spaces](normal-anr-extensor.md).
Put $I=[0,1]$ and let
$$
f:(A\times I)\cup(X\times\{0\})\longrightarrow Y
$$
be continuous. If $a\mapsto f(a,0)$ from $A$ to $Y$ is closed
with [compact](../properties/compact.md) fibres, then $f$ extends
continuously to $X\times I$.

## Proof

Consider the relation
$$
D=\Delta_Y\cup\{(f(a,0),f(a,t)):a\in A,\ t\in I\}.
$$
There is a continuous surjection $Y\sqcup(A\times I)\to D$
given by the diagonal and the displayed pairs. Its composite with
the first projection $D\to Y$ is proper. On the first summand it
is the identity, and on the second it is the projection
$A\times I\to A$ followed by the given proper map.

Consequently the first projection $D\to Y$ is proper. The image
of a closed set is closed by pulling the set back along the
surjection, and every fibre is the continuous image of a compact
fibre of the composite. Apply the
[proper relation criterion](normal-homotopy-proper-relation.md).
$\blacksquare$
