---
name: Evaluation and Hurewicz finite powers
kind: transfer
operator: pointwise-function-space
clauses:
  - [~result.omega-hurewicz, arg2.omega-hurewicz]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.target
---
## Statement

For nonempty $X$, if the
[pointwise function space](../operators/pointwise-function-space.md) $C_p(X,Y)$
has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md), then so does $Y$.

## Proof

Fix $x\in X$. Evaluation $f\mapsto f(x)$ is continuous in the topology
of pointwise convergence and is onto because constant functions are continuous.
Apply [preservation by continuous images](omega-hurewicz-continuous-images.md). $\blacksquare$
