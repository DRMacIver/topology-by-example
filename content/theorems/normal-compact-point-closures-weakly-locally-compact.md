---
name: 'Closed compact neighbourhoods in weakly locally compact normal spaces with compact point closures'
kind: implication
hypotheses: [compact-point-closures, normal, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CompactPointClosures.relative_of_normal
lean_proof: >-
  TopologyByExample.CompactPointClosures.relative_of_normal h1 (.inl h3)
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[normal](../properties/normal.md) space with
[compact point closures](../properties/compact-point-closures.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [normal](kolmogorov-quotient-normal.md) and hence
[pseudonormal](normal-implies-pseudonormal.md). It is also
[weakly locally compact](kolmogorov-quotient-weakly-locally-compact.md) and has
[compact point closures](kolmogorov-quotient-compact-point-closures.md).
Since it is $T_0$, it has
[closed compact neighbourhoods](compact-point-closures-pseudonormal-t0-weakly-locally-compact.md)
at every point. These [pull back to closed compact neighbourhoods](kolmogorov-quotient-locally-relatively-compact.md)
in the original space. $\blacksquare$
