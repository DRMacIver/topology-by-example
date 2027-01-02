---
name: 'Subparacompactness in normal spaces with compact point closures and a σ-locally finite network'
kind: implication
hypotheses: [compact-point-closures, normal, sigma-locally-finite-network]
conclusion: subparacompact
status: lean
lean: TopologyByExample.CompactPointClosures.subparacompact_of_normal
---
## Statement

A [normal](../properties/normal.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [subparacompact](../properties/subparacompact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[normal](kolmogorov-quotient-normal.md) and hence
[pseudonormal](normal-implies-pseudonormal.md). It inherits
[compact point closures](kolmogorov-quotient-compact-point-closures.md)
and a [σ-locally finite network](kolmogorov-quotient-sigma-locally-finite-network.md).
Together with $T_0$ these give the
[D-space property](compact-point-closures-network-d-space.md).
The quotient is therefore
[subparacompact](pseudonormal-network-d-space-subparacompact.md).
Taking inverse images of the refinements gives
[subparacompactness of the original space](kolmogorov-quotient-subparacompact.md). $\blacksquare$
