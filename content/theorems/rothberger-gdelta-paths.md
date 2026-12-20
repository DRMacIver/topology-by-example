---
name: Paths in Rothberger spaces with countable pseudocharacter
kind: implication
hypotheses: [rothberger, gdelta-points]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.RothbergerCompact.pathless
---
## Statement

Every [Rothberger](../properties/rothberger.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The image of a path is compact, hence
[countable](rothberger-gdelta-compact-subsets.md). The space is
[$T_1$](gdelta-points-implies-t1.md), so its subspace consisting of the
path image is also $T_1$. In this subspace
[the endpoints agree](countable-t1-paths-constant.md). $\blacksquare$
