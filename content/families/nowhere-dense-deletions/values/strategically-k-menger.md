---
property: strategically-k-menger
value: true
when: [countable-bound, crowded, hausdorff, sigma-compact]
status: lean
lean: TopologyByExample.ThinDeletion.strategic_small
---
The [countable-deletion refinement](../../countable-deletions/index.md)
of $X$ has a [winning strategy](../../countable-deletions/values/strategically-k-menger.md)
for this game. Its topology is finer than that of $X_{\aleph_0}$.
Each compact set in $X_{\aleph_0}$ is [finite](anticompact.md),
so is compact in both topologies. Play each $k$-cover in the
finer topology and use the strategy's finite responses. They
cover all the required compact sets. $\blacksquare$
