---
name: A functionally countable factor and a σ-compact witness
kind: transfer
operator: product
clauses:
  - [~arg1.functionally-countable, ~arg2.projectively-sigma-compact, ~arg2.sigma-compact, result.projectively-sigma-compact]
  - [~arg1.functionally-countable, ~arg2.projectively-menger, ~arg2.sigma-compact, result.projectively-menger]
  - [~arg1.functionally-countable, ~arg2.projectively-rothberger, ~arg2.sigma-compact, result.projectively-rothberger]
  - [~arg1.functionally-countable, ~arg2.projectively-hurewicz, ~arg2.sigma-compact, result.projectively-hurewicz]
  - [~arg1.functionally-countable, ~arg2.projectively-gamma, ~arg2.sigma-compact, result.projectively-gamma]
exchange: true
lean_proof: >-
  ⟨fun h k l ↦ letI := l; TopologyByExample.Projectively.sigmaCompact_stable.prod_sigmaCompact h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.menger_stable.prod_sigmaCompact h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.rothberger_stable.prod_sigmaCompact h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.hurewicz_stable.prod_sigmaCompact h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.gamma_stable.prod_sigmaCompact h k⟩
status: lean
lean: TopologyByExample.Projectively.Stable.prod_sigmaCompact
---
## Statement

If $X$ is [functionally countable](../properties/functionally-countable.md) and $Y$ is [σ-compact](../properties/sigma-compact.md),
each of the [five projective covering properties](projective-selection-continuous-images.md)
passes from $Y$ to $X\times Y$. The same holds with the factors exchanged.

## Proof

A countable compact cover has dense union. Apply the
[compact section theorem](product-dense-compact-union-projective-selection.md). $\blacksquare$
