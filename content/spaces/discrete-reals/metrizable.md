---
value: true
status: lean
lean: instance
---
The discrete metric ($d(x, y) = 1$ for $x \ne y$) induces it: $B(x, 1) = \{x\}$,
so every singleton, hence every set, is open. In Lean, instance search finds
`MetrizableSpace (WithDiscreteTopology ℝ)` (`TopologicalSpace.DiscreteTopology.metrizableSpace`).
