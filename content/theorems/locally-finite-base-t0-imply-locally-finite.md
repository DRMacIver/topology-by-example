---
name: 'Finite neighbourhoods from a locally finite base'
kind: implication
hypotheses: [locally-finite-base, t0]
conclusion: locally-finite
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.locallyFinite
---
## Statement

A [$T_0$ space](../properties/t0.md) with a
[locally finite base](../properties/locally-finite-base.md)
is [locally finite](../properties/locally-finite.md).

## Proof

At a point choose a neighbourhood $V$ meeting only finitely many
basic open sets. Any two points of $V$ are distinguished by a
basic open set, which necessarily meets $V$. Thus the points of
$V$ have distinct membership patterns in a finite family and
$V$ is finite. $\blacksquare$
