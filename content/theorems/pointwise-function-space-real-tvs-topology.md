---
name: Pointwise vector operations
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.real-tvs-topology, result.real-tvs-topology]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.realVectorTopology
---
## Statement

If $Y$ admits a [real topological vector space structure](../properties/real-tvs-topology.md),
then so does $C_p(X,Y)$ for every space $X$.

## Proof

Use pointwise addition and scalar multiplication. The sum of two
continuous functions and each scalar multiple of a continuous function
are continuous, and the vector space identities hold at every point.
To check continuity of the operations for the
[pointwise topology](../operators/pointwise-function-space.md), it
suffices to compose them with each evaluation. For $x\in X$ the resulting
maps $(f,g)\mapsto f(x)+g(x)$ and $(t,f)\mapsto t f(x)$ are continuous
by the corresponding properties of $Y$. $\blacksquare$
