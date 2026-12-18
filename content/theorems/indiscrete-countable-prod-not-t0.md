---
name: "Countable indiscrete product of a nonempty space is not T₀"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [arg1.empty-space-property, ~result.t0]
status: lean
lean: TopologyByExample.IndiscreteProd.not_t0Space_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{\aleph_0}$ is not [T₀](../properties/t0.md).

## Proof

Two distinct points in the same indiscrete fibre of $X \times I_{\aleph_0}$ are topologically indistinguishable. $\blacksquare$
