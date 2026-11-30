---
name: Locally compact spaces are weakly locally compact
kind: implication
hypotheses: [locally-compact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace
cross_ids:
  pi-base: [T000245]
---
## Statement

Every [locally compact](../properties/locally-compact.md) space (every point has
a neighbourhood base of compact sets) is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Let $x$ be a point of a locally compact space $X$. The set $X$ is a
neighbourhood of $x$, so it contains a compact neighbourhood of $x$.
$\blacksquare$
