---
name: "Compact covering number under local σ-compactness"
kind: general
concerns: {properties: [locally-sigma-compact, sigma-compact, lindelof]}
status: lean
lean: TopologyByExample.Cardinals.compactCoveringNumber_le_of_locallySigmaCompact
---
## Statement

If $X$ is [locally σ-compact](../properties/locally-sigma-compact.md), then its compact covering number is at most its Lindelöf degree.
With both cardinals taken to be at least $\aleph_0$, the inequality is $\operatorname{cov}_K(X)\leq L(X)$.

## Proof

Use the interiors of σ-compact neighbourhoods as an open cover.
Choose a subcover of size at most $L(X)$ and cover each corresponding
neighbourhood with countably many compact subsets. Together these
compact sets cover $X$ and number at most $L(X)$. $\blacksquare$
