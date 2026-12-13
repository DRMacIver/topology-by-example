---
name: Locally compact Hausdorff spaces are compactly generated
kind: implication
hypotheses: [weakly-locally-compact, t2]
conclusion: k2-space
status: lean
lean: TopologyByExample.compactlyGenerated_of_weaklyLocallyCompact_t2
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[Hausdorff](../properties/t2.md) space is [compactly generated](../properties/k2-space.md).

## Proof

Suppose $A$ passes the compact Hausdorff test for closedness.
For each $x$ in its closure choose a compact neighbourhood $K$ of $x$.
Testing with the inclusion shows that $A \cap K$ is closed in $K$.
Since $K$ is a neighbourhood, $x$ belongs to the closure of $A \cap K$
in $K$, so $x \in A$. $\blacksquare$
