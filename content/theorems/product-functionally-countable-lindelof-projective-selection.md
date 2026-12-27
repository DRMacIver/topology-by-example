---
name: A functionally countable factor in a Lindelöf product
kind: transfer
operator: product
clauses:
  - [~arg1.functionally-countable, ~arg2.projectively-sigma-compact, ~result.lindelof, result.projectively-sigma-compact]
  - [~arg1.functionally-countable, ~arg2.projectively-menger, ~result.lindelof, result.projectively-menger]
  - [~arg1.functionally-countable, ~arg2.projectively-rothberger, ~result.lindelof, result.projectively-rothberger]
  - [~arg1.functionally-countable, ~arg2.projectively-hurewicz, ~result.lindelof, result.projectively-hurewicz]
  - [~arg1.functionally-countable, ~arg2.projectively-gamma, ~result.lindelof, result.projectively-gamma]
exchange: true
lean_proof: >-
  ⟨fun h k l ↦ letI := l; TopologyByExample.Projectively.sigmaCompact_stable.prod_lindelof h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.menger_stable.prod_lindelof h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.rothberger_stable.prod_lindelof h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.hurewicz_stable.prod_lindelof h k,
  fun h k l ↦ letI := l; TopologyByExample.Projectively.gamma_stable.prod_lindelof h k⟩
status: lean
lean: TopologyByExample.Projectively.Stable.prod_lindelof
---
## Statement

If $X$ is [functionally countable](../properties/functionally-countable.md) and $X\times Y$ is
[Lindelöf](../properties/lindelof.md), each of the [five projective covering properties](projective-selection-continuous-images.md)
passes from $Y$ to $X\times Y$. The same holds with the factors exchanged.

## Proof

Let $f:X\times Y\to Z$ be a continuous surjection onto a separable
metrizable space and embed $Z$ in the Hilbert cube. For each real
coordinate of $f$ take a [countable set of tests](lindelof-product-countably-many-tests.md)
in $Y$ distinguishing its sections. These countably many real functions
on $X$ have only [countably many joint values](functionally-countable-joint-images.md).
If two points of $X$ give the same joint value, their sections agree
on all of $Y$ in each coordinate and hence in $Z$. Thus $Z$ is covered
by the ranges of countably many continuous maps from $Y$. Apply the
[countable image theorem](projective-selection-countable-images.md)
and test $Z$ by the identity. An empty product is immediate. $\blacksquare$
