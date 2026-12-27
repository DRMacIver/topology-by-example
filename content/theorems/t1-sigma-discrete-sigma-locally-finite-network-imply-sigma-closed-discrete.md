---
name: "A σ-locally finite network gives closed discrete layers in σ-discrete $T_1$ spaces"
kind: implication
hypotheses: [t1, sigma-discrete, sigma-locally-finite-network]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.sigmaClosedDiscrete_of_network
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md)
[$T_1$ space](../properties/t1.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

[Split each discrete layer](discrete-subset-sigma-locally-finite-network.md)
into countably many closed discrete subsets. This gives a
countable cover by closed discrete sets. $\blacksquare$
