---
name: Strict Fréchet–Urysohn selection in the target of a function space
kind: transfer
operator: pointwise-function-space
clauses:
  - [~result.strictly-frechet-urysohn, arg2.strictly-frechet-urysohn]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.target
---
## Statement

If $X$ is nonempty and the
[pointwise function space](../operators/pointwise-function-space.md) $C_p(X,Y)$
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md), then $Y$ is strictly Fréchet–Urysohn.

## Proof

The continuous map sending $y$ to the constant function with value $y$
has a continuous left inverse given by evaluation at a fixed $x\in X$.
Thus $Y$ embeds in $C_p(X,Y)$. Use
[inheritance by subspaces](strict-frechet-induced.md). $\blacksquare$
