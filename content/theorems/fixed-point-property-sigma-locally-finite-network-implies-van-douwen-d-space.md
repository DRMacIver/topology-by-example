---
name: D-spaces from a σ-locally finite network and the fixed-point property
kind: implication
hypotheses: [fixed-point-property, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.FixedPointProperty.vanDouwen_of_network
---
## Statement

Every space with the
[fixed-point property](../properties/fixed-point-property.md)
that has a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

By the [fixed-point property](fixed-point-property-closed-specialization.md),
every $x\in X$ specialises to a closed point.
The subspace of closed points is T₁ and inherits a σ-locally finite
network by intersection. Thus it is a
[D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).
For a neighbourhood assignment on $X$, a closed discrete kernel for
its restriction to that subspace
[remains closed discrete and still gives a cover](menger-closed-specializations.md)
in $X$. $\blacksquare$
