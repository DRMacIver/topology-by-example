---
name: 'A σ-locally finite network in a σ-discrete $G_\delta$ space'
kind: implication
hypotheses: [sigma-discrete, gdelta-space]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.network_of_gDeltaSpace
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[$G_\delta$ space](../properties/gdelta-space.md) has a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[σ-discrete](kolmogorov-quotient-sigma-discrete.md) and a
[$G_\delta$ space](kolmogorov-quotient-gdelta-space.md). Hence it is
[$R_0$](gdelta-space-implies-r0.md), and being
[$T_0$](kolmogorov-quotient-t0.md) it is
[$T_1$](r0-t0-implies-t1.md). It therefore has a
[countable cover by closed discrete sets](sigma-discrete-t1-gdelta-space-imply-sigma-closed-discrete.md)
and thus a
[σ-locally finite network](sigma-closed-discrete-implies-sigma-locally-finite-network.md).
The network [pulls back](kolmogorov-quotient-sigma-locally-finite-network.md)
to the original space. $\blacksquare$
