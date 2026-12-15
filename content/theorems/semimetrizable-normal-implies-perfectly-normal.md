---
name: 'Normal semimetrizable spaces are perfectly normal'
kind: implication
hypotheses: [normal, semimetrizable]
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.SatD.semi_normal_perfectlyNormal
---
## Statement

Every [normal](../properties/normal.md) [semimetrizable](../properties/semimetrizable.md) space is [perfectly normal](../properties/perfectly-normal.md).

## Proof

In a semimetrizable space every closed set is a countable intersection of open sets: with a symmetric distance $d$ whose balls are neighbourhoods forming a base, a closed set $C$ is the intersection of the open sets $\operatorname{int}\bigcup_{c\in C}B(c,1/n)$, because a point $x$ in all of them has, for each $n$, a point $c\in C$ with $c\in B(x,1/n)$, and therefore lies in $\overline C=C$. A normal space in which every closed set is a $G_\delta$ is perfectly normal. $\blacksquare$
