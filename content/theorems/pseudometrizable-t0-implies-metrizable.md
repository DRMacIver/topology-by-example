---
name: Pseudometrizable T₀ spaces are metrizable
kind: implication
hypotheses: [pseudometrizable, t0]
conclusion: metrizable
status: lean
lean: instance
---
## Statement

Pseudometrizable T₀ spaces are metrizable.

## Proof

If two points have distance zero, the triangle inequality gives them
the same distance to every centre. They belong to exactly the same
open balls, so the T₀ axiom makes them equal. $\blacksquare$
