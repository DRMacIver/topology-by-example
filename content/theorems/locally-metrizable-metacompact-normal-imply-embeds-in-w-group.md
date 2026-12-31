---
name: W-group embeddings for normal metacompact locally metrizable spaces
kind: implication
hypotheses: [locally-metrizable, metacompact, normal]
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.EmbedsInWGroup.of_local_metric
---
## Statement

Every [locally metrizable](../properties/locally-metrizable.md),
[metacompact](../properties/metacompact.md),
[normal](../properties/normal.md) space
[embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

The space is locally Hausdorff, hence $T_1$. Refine a cover by open
metrizable subspaces to a point-finite open cover $(U_i)$. Normality
gives an open shrinking $(W_i)$ with $\overline{W_i}\subseteq U_i$.
Indeed, well-order the indices and shrink one set at a time around
the closed set missed by the others. At a limit stage any point
lost from the cover would already have been lost after the last of
the finitely many stages whose original sets contained the point.

Each $U_i$ is metrizable, hence perfectly normal, and its
[$\sigma$-locally finite basis](metrizable-implies-sigma-locally-finite-base.md)
is point-countable. Now
[glue the cozero bases](shrinking-open-pieces-w-group.md). $\blacksquare$
