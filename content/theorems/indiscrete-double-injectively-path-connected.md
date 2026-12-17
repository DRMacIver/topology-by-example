---
name: The indiscrete double of a nontrivial injectively-path-connected space is injectively path connected
kind: transfer
operator: indiscrete-double
clauses:
  - [~arg1.injectively-path-connected, result.injectively-path-connected]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.IndiscreteDouble.injectivelyPathConnectedSpace_of
lean_proof: "fun _ ↦ TopologyByExample.IndiscreteDouble.injectivelyPathConnectedSpace_of"
---
## Statement

If $X$ has at least two points and is [injectively path connected](../properties/injectively-path-connected.md), then its [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ is injectively path connected.

## Proof

Points in different fibres are joined injectively by lifting an arc in $X$ and switching sheets at the endpoint. Two points $(x, 0)$ and $(x, 1)$ in the same fibre are joined injectively by traversing an arc from $x$ to another point $y \in X$ along the first sheet on $[0, 1/2]$ and returning from $y$ to $x$ along the second sheet on $(1/2, 1]$. $\blacksquare$
