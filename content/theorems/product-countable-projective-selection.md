---
name: A countable factor and projective covering properties
kind: transfer
operator: product
clauses:
  - [~arg1.projectively-sigma-compact, ~arg2.countable, result.projectively-sigma-compact]
  - [~arg1.projectively-menger, ~arg2.countable, result.projectively-menger]
  - [~arg1.projectively-rothberger, ~arg2.countable, result.projectively-rothberger]
  - [~arg1.projectively-hurewicz, ~arg2.countable, result.projectively-hurewicz]
  - [~arg1.projectively-gamma, ~arg2.countable, result.projectively-gamma]
exchange: true
lean_proof: >-
  ⟨fun h k ↦ letI := k; TopologyByExample.Projectively.sigmaCompact_stable.prod_countable h,
  fun h k ↦ letI := k; TopologyByExample.Projectively.menger_stable.prod_countable h,
  fun h k ↦ letI := k; TopologyByExample.Projectively.rothberger_stable.prod_countable h,
  fun h k ↦ letI := k; TopologyByExample.Projectively.hurewicz_stable.prod_countable h,
  fun h k ↦ letI := k; TopologyByExample.Projectively.gamma_stable.prod_countable h⟩
status: lean
lean: TopologyByExample.Projectively.Stable.prod_countable
---
## Statement

If $Y$ is [countable](../properties/countable.md), each of the
[five projective covering properties](projective-selection-continuous-images.md)
passes from $X$ to $X\times Y$. The same holds with the factors exchanged.

## Proof

For nonempty $Y$ enumerate $Y$ as $(y_n)$, allowing repetitions. The
ranges of the continuous maps $x\mapsto(x,y_n)$ cover the product.
Apply the [countable image theorem](projective-selection-countable-images.md).
An empty product space has all five properties. $\blacksquare$
