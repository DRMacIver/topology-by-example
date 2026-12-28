---
name: A star-compact nodec space cannot consist of cut points
kind: implication
hypotheses: [nodec, star-compact]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.NodecSpace.not_cutPointSpace_of_starCompact
---
## Statement

No [star-compact](../properties/star-compact.md)
[nodec](../properties/nodec.md) space is a
[cut-point space](../properties/cut-point-space.md).

## Proof

Suppose otherwise and take the
[chain $\mathcal C$ and disjoint open sets $\mathcal M$](cut-point-space-disjoint-bands.md).
Mark a closed nonisolated point in each member of $\mathcal M$.
The set $D$ of marks is discrete by disjointness, so it is
[closed](nodec-discrete-closed-points.md).

Add to $\mathcal M$ the open sets $X\setminus(F\cup D)$ for
$F\in\mathcal C$. These sets together cover $X$ since the chain has
empty intersection. Each cover member misses some member of the chain,
so any finite subfamily misses one common $F\in\mathcal C$.
Take $U\in\mathcal M$ contained in $F$. Its mark belongs to no other
cover member, so the star of the finite subfamily misses this mark.
$\blacksquare$
