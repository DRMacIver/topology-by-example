---
name: Spaces without a dispersion point are dispersion-free
kind: implication
hypotheses: [~has-dispersion-point]
conclusion: dispersion-free
status: lean
lean: id
lean_proof: ‹¬ TopologyByExample.HasDispersionPoint X›
---
## Statement

Every space that [has no dispersion point](../properties/has-dispersion-point.md) is
[dispersion-free](../properties/dispersion-free.md).

## Proof

This holds directly by definition. $\blacksquare$
