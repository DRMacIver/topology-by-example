---
name: Refining a filter over a σ-relatively compact space
kind: general
concerns: {properties: [sigma-relatively-compact]}
status: lean
lean: TopologyByExample.CoverGames.SigmaRelative.refine_map
---
## Statement

Let $p:I\to X$ be any map to a [σ-relatively compact](../properties/sigma-relatively-compact.md) space. Every proper countably
complete filter on $I$ has a proper countably complete refinement
$\mathcal G$ such that for every ultrafilter containing $\mathcal G$,
the image ultrafilter under $p$ converges in $X$.

Here countable completeness means closure under countable intersections.

## Proof

Let $(A_n)$ be a countable cover of $X$ by relatively compact sets.
Some $p^{-1}[A_n]$ meets every member of the original filter, since
otherwise every such preimage would have its complement in the filter,
with empty intersection. Adjoin this $p^{-1}[A_n]$ to the filter. The
resulting filter is proper and countably complete, since every member
contains the intersection of the adjoined set with a member of the original
filter. For every ultrafilter extending it, the image contains $A_n$ and
therefore [converges](relative-compactness-ultrafilters.md). $\blacksquare$
