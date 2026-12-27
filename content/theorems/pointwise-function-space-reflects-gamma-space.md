---
name: Evaluation and the γ property
kind: transfer
operator: pointwise-function-space
clauses:
  - [~result.gamma-space, arg2.gamma-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.target
---
## Statement

For nonempty $X$, if the
[pointwise function space](../operators/pointwise-function-space.md) $C_p(X,Y)$
has [the Gerlits–Nagy γ property](../properties/gamma-space.md), then so does $Y$.

## Proof

Fix $x\in X$. Evaluation $f\mapsto f(x)$ is continuous in the topology
of pointwise convergence and is onto because constant functions are continuous.
Apply [preservation by continuous images](gerlits-nagy-continuous-image.md). $\blacksquare$
