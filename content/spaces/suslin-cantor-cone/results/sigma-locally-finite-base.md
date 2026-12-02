---
name: No sigma-locally finite base
status: lean
lean: TopologyByExample.SuslinCantorCone.Conditional.not_sigmaLocallyFiniteBase
axioms: [binary-souslin-tree]
---
## Statement

The cone has no sigma-locally finite base.

## Proof

In a compact space a locally finite family of nonempty sets is finite, so a
sigma-locally finite base would be countable. This would make the cone
separable, contradicting its nonseparability. $\blacksquare$
