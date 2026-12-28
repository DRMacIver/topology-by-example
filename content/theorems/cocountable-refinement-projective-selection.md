---
name: Separable metrizable images before and after countable deletions
kind: transfer
operator: cocountable-refinement
clauses:
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~result.projectively-rothberger, arg1.projectively-rothberger]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~result.projectively-gamma, arg1.projectively-gamma]
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
status: lean
lean: TopologyByExample.CocountableRefinement.projective_reflection
lean_proof: >-
  ⟨TopologyByExample.CocountableRefinement.projective_reflection,
  TopologyByExample.CocountableRefinement.projective_reflection,
  TopologyByExample.CocountableRefinement.projective_reflection,
  TopologyByExample.CocountableRefinement.projective_reflection,
  TopologyByExample.CocountableRefinement.projective_reflection⟩
---
## Statement

If the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$ is [projectively Menger](../properties/projectively-menger.md),
[projectively Rothberger](../properties/projectively-rothberger.md),
[projectively Hurewicz](../properties/projectively-hurewicz.md),
[projectively $\gamma$](../properties/projectively-gamma.md) or
[projectively $\sigma$-compact](../properties/projectively-sigma-compact.md),
then $X$ has the corresponding property.

## Proof

Every continuous surjection from $X$ to a separable metrizable space
is still continuous and onto when the topology of its domain is
refined. $\blacksquare$
