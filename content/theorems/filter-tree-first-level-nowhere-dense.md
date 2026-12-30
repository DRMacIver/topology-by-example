---
name: The first level of a proper filter tree is nowhere dense and nonclosed
kind: general
concerns: {properties: [nodec, has-isolated-point]}
status: lean
lean: TopologyByExample.FilterTree.not_nodec
---
## Statement

A [filter tree](filter-tree-monotonically-normal.md) for a proper
filter is not [nodec](../properties/nodec.md).

## Proof

Let $D$ be the words of length one. The root belongs to the
closure of $D$ since every basic star contains a child. But the
closure lies in the first two levels, as all longer words have
cones avoiding $D$. Every nonempty open set contains a child of
each of its words, and hence contains a word of length at least
two. Thus $D$ is nowhere dense without being closed. $\blacksquare$
