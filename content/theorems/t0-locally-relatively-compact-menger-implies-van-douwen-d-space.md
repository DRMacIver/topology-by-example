---
name: Locally relatively compact T₀ Menger spaces are D-spaces
kind: implication
hypotheses: [t0, locally-relatively-compact, menger]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_menger_locallyRelativelyCompact
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[T₀](../properties/t0.md) [Menger](../properties/menger.md) space is a
[D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Each point $x$ has a neighbourhood with compact closure. The closed
subset $\overline{\{x\}}$ of this compact set is compact, so it has a
[closed point](compact-t0-nonempty-implies-has-closed-point.md).
This point is closed in the ambient space as well. The
[closed specialisation criterion](menger-closed-specializations.md)
now applies. $\blacksquare$
