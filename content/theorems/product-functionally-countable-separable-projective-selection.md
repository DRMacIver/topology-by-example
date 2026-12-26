---
name: A functionally countable factor and a separable witness
kind: transfer
operator: product
clauses:
  - [~arg1.functionally-countable, ~arg2.projectively-sigma-compact, ~arg2.separable, result.projectively-sigma-compact]
  - [~arg1.functionally-countable, ~arg2.projectively-menger, ~arg2.separable, result.projectively-menger]
  - [~arg1.functionally-countable, ~arg2.projectively-rothberger, ~arg2.separable, result.projectively-rothberger]
  - [~arg1.functionally-countable, ~arg2.projectively-hurewicz, ~arg2.separable, result.projectively-hurewicz]
  - [~arg1.functionally-countable, ~arg2.projectively-gamma, ~arg2.separable, result.projectively-gamma]
exchange: true
lean_proof: >-
  ⟨fun h k l ↦ letI := l; TopologyByExample.Projectively.sigmaCompact_stable.prod_separable h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.menger_stable.prod_separable h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.rothberger_stable.prod_separable h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.hurewicz_stable.prod_separable h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.gamma_stable.prod_separable h k⟩
status: lean
lean: TopologyByExample.Projectively.Stable.prod_separable
---
## Statement

If $X$ is [functionally countable](../properties/functionally-countable.md) and $Y$ is [separable](../properties/separable.md),
each of the [five projective covering properties](projective-selection-continuous-images.md)
passes from $Y$ to $X\times Y$. The same holds with the factors exchanged.

## Proof

Take countably many singletons with dense union and apply the
[compact section theorem](product-dense-compact-union-projective-selection.md). $\blacksquare$
