---
name: Nowhere locally compact σ-compact Hausdorff Baire spaces have at most one point
kind: implication
hypotheses:
- t2
- baire
- sigma-compact
- nowhere-locally-compact
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_subsingleton
---
## Statement

Every [Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space that is both [$\sigma$-compact](../properties/sigma-compact.md) and [nowhere locally compact](../properties/nowhere-locally-compact.md) [has at most one point](../properties/subsingleton.md).

## Proof

Write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact. Because $X$ is Hausdorff and nowhere locally compact, each $K_n$ is closed with empty interior. By the Baire category theorem, the intersection of their open dense complements is dense, forcing $X$ to be empty. $\blacksquare$
