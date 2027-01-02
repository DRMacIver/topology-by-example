---
name: 'Closed compact neighbourhoods in core-compact normal spaces with compact point closures'
kind: implication
hypotheses: [compact-point-closures, normal, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CompactPointClosures.relative_of_normal
lean_proof: >-
  TopologyByExample.CompactPointClosures.relative_of_normal h1 (.inr h3)
---
## Statement

Every [core-compact](../properties/core-compact.md)
[normal](../properties/normal.md) space with
[compact point closures](../properties/compact-point-closures.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [normal](kolmogorov-quotient-normal.md) and hence
[pseudonormal](normal-implies-pseudonormal.md). It is also
[core-compact](kolmogorov-quotient-core-compact.md) and has
[compact point closures](kolmogorov-quotient-compact-point-closures.md).
Since it is $T_0$, it has
[closed compact neighbourhoods](compact-point-closures-pseudonormal-t0-core-compact.md)
at every point. These [pull back to closed compact neighbourhoods](kolmogorov-quotient-locally-relatively-compact.md)
in the original space. $\blacksquare$
