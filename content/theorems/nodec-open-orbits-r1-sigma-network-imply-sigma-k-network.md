---
name: 'R₁ nodec spaces with open orbits and a σ-locally finite network have a σ-locally finite $k$-network'
kind: implication
hypotheses: [open-orbits, r1, sigma-locally-finite-network, nodec]
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.NodecDensity.sigma_upgrade
---
## Statement

Every [R₁](../properties/r1.md) [nodec](../properties/nodec.md)
space with [open orbits](../properties/open-orbits.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

The Kolmogorov quotient [has a σ-locally finite network](kolmogorov-quotient-sigma-locally-finite-network.md)
and [is anticompact](nodec-open-orbits-compact-classes.md). Hence that
[network is a $k$-network](anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network.md).
The existence of such a family [passes back from the quotient](kolmogorov-quotient-sigma-locally-finite-k-network.md). $\blacksquare$
