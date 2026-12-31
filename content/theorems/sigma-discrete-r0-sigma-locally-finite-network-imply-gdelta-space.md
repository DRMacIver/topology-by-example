---
name: 'Closed sets in σ-discrete $R_0$ spaces with a σ-locally finite network'
kind: implication
hypotheses: [sigma-discrete, r0, sigma-locally-finite-network]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.gDeltaSpace_of_network
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[$T_1$](kolmogorov-quotient-r0.md) and
[σ-discrete](kolmogorov-quotient-sigma-discrete.md), and it has a
[σ-locally finite network](kolmogorov-quotient-sigma-locally-finite-network.md).
Consequently it is
[σ-closed-discrete](t1-sigma-discrete-sigma-locally-finite-network-imply-sigma-closed-discrete.md).
Each of its closed sets is therefore a
[$G_\delta$](sigma-closed-discrete-implies-gdelta-space.md).
This property [passes back](kolmogorov-quotient-gdelta-space.md)
to the original space. $\blacksquare$
