---
name: 'Strongly connected quasi-regular locally compact locally Hausdorff spaces are indiscrete'
kind: implication
hypotheses: [locally-compact, locally-hausdorff, quasi-regular, strongly-connected]
conclusion: indiscrete
status: lean
lean: TopologyByExample.LocalCozero.indiscrete_compact
---
## Statement

A [locally compact](../properties/locally-compact.md),
[locally Hausdorff](../properties/locally-hausdorff.md),
[quasi-regular](../properties/quasi-regular.md) space that is
[strongly connected](../properties/strongly-connected.md) is
[indiscrete](../properties/indiscrete.md).

## Proof

Choose a compact neighbourhood inside a Hausdorff neighbourhood at
each point. These compact Hausdorff neighbourhoods are
[normal](compact-t2-implies-normal.md), hence completely regular. If a nonempty proper open set existed, it would
contain a [nonempty cozero set](quasi-regular-local-cozero-sets.md).
The defining function would be nonzero somewhere and zero outside
the open set, contradicting strong connectedness. $\blacksquare$

Such a space has at most one point, since it is also
[$T_1$](locally-hausdorff-implies-t1.md) and an
[indiscrete $T_0$ space has at most one point](indiscrete-t0-implies-subsingleton.md).
