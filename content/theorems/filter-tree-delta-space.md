---
name: Finite ancestry makes every filter tree a Δ-space
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.FilterTree.delta_space
---
## Statement

Every [filter tree](filter-tree-monotonically-normal.md) is a
[$\Delta$-space](../properties/delta-set-space.md).

## Proof

Given decreasing subsets $H_n$ with empty intersection, put
$U_n=\bigcup_{s\in H_n}C(s)$. These are decreasing open supersets.
For a word $t$, each prefix of $t$ eventually drops out of $H_n$.
There are only finitely many prefixes, so they all eventually drop
out together. Thus $t$ eventually drops out of $U_n$. $\blacksquare$
