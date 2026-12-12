---
name: A noncompact intersection of compact sets
status: lean
lean: TopologyByExample.CodedCylinderSpace.noncompact_intersection
order: 2
---
## Statement

For each path $p$, the set of words supported at $p$ with negative
height is a noncompact intersection of two compact saturated sets.

## Proof

Fix a path $p$ and set $A=\{t:p\in S_t,\ h(t)<0\}$. There are
[words supported at $p$ in every open interval of heights](../core-compact.md).
Thus the strict lower height rays with negative rational bounds cover
$A$ without a finite subcover.

Choose words $s,u$ supported at $p$ with $0<h(s)<1<h(u)<2$.
Every neighbourhood of $s$ or $u$ contains
[all sufficiently long words of $A$](deep-words.md).
Hence both $A\cup\{s\}$ and $A\cup\{u\}$ are compact. They are saturated
since the space is [T₁](../t1.md), and their intersection is the noncompact
set $A$. $\blacksquare$
