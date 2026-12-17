---
name: An indiscrete double has a countable dispersion set iff the space is countable
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.has-countable-dispersion-set, arg1.countable]
  - [~arg1.countable, result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.IndiscreteDouble.hasCountableDispersionSet_iff
lean_proof: "⟨TopologyByExample.IndiscreteDouble.hasCountableDispersionSet_iff.mp, TopologyByExample.IndiscreteDouble.hasCountableDispersionSet_iff.mpr⟩"
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if $X$ is [countable](../properties/countable.md).

## Proof

If $X$ is countable then $X \times I_2$ is countable and is its own dispersion set. Conversely, if $D \subseteq X \times I_2$ is a countable dispersion set, then $D$ must meet every two-point connected fibre $\{x\} \times I_2$, so $X$ is the projection of $D$ and hence countable. $\blacksquare$
