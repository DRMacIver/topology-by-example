---
name: Homogeneous spaces that are not weakly locally compact are nowhere locally compact
kind: implication
hypotheses: [homogeneous, ~weakly-locally-compact]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space that is not [weakly locally compact](../properties/weakly-locally-compact.md) is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Suppose some compact subset $K$ of a homogeneous space $X$ has a point $x_0$ in its interior. For every $x \in X$, choose an autohomeomorphism $h$ with $h(x_0) = x$; then $h(K)$ is a compact neighbourhood of $x$. Thus $X$ is weakly locally compact, a contradiction. $\blacksquare$
