---
name: A strongly connected factor and projective covering properties
kind: transfer
operator: product
clauses:
  - [~arg1.strongly-connected, ~arg2.projectively-sigma-compact, result.projectively-sigma-compact]
  - [~arg1.strongly-connected, ~arg2.projectively-menger, result.projectively-menger]
  - [~arg1.strongly-connected, ~arg2.projectively-rothberger, result.projectively-rothberger]
  - [~arg1.strongly-connected, ~arg2.projectively-hurewicz, result.projectively-hurewicz]
  - [~arg1.strongly-connected, ~arg2.projectively-gamma, result.projectively-gamma]
exchange: true
lean_proof: >-
  ⟨fun h k ↦ letI := h; TopologyByExample.Projectively.sigmaCompact_stable.prod_stronglyConnected k,
  fun h k ↦ letI := h; TopologyByExample.Projectively.menger_stable.prod_stronglyConnected k,
  fun h k ↦ letI := h; TopologyByExample.Projectively.rothberger_stable.prod_stronglyConnected k,
  fun h k ↦ letI := h; TopologyByExample.Projectively.hurewicz_stable.prod_stronglyConnected k,
  fun h k ↦ letI := h; TopologyByExample.Projectively.gamma_stable.prod_stronglyConnected k⟩
status: lean
lean: TopologyByExample.Projectively.Stable.prod_stronglyConnected
---
## Statement

If $X$ is [strongly connected](../properties/strongly-connected.md),
each of the [five projective covering properties](projective-selection-continuous-images.md)
passes from $Y$ to $X\times Y$. The same holds with the factors exchanged.

## Proof

Assume $X$ is nonempty and fix $a\in X$. For a continuous map $f$
from $X\times Y$ to a separable metric space, fix $y\in Y$. The
continuous function $x\mapsto d(f(x,y),f(a,y))$ is constant on $X$
and vanishes at $a$. Hence $f(x,y)=f(a,y)$. The image of $f$ is
a continuous image of $Y$. For empty $X$ the assertion is immediate. $\blacksquare$
