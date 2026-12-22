---
value: true
status: lean
lean: TopologyByExample.LinedWings.coherent
---
## Proof

Each member of $\mathcal B$ is the least neighbourhood of one of its points, so it is compact. The compact open sets are therefore the finite unions of members of $\mathcal B$. The intersection of two members of $\mathcal B$ is empty or a member of $\mathcal B$, so the intersection of two compact open sets is compact.

Let $K$ and $L$ be compact saturated sets, and let $\mathcal W$ be a family of open sets covering $K\cap L$, with union $W$. Consider the sets $C\cap D$, where $C\supseteq K$ and $D\supseteq L$ are compact open sets. They are compact and open, and the family of them is directed downwards. A compact set contained in an open set $V$ is covered by finitely many members of $\mathcal B$ contained in $V$. Since $K$ and $L$ are intersections of open sets, it follows that the intersection of all the sets $C\cap D$ is $K\cap L\subseteq W$.

The space is [quasi-sober](quasi-sober.md), hence [well-filtered](../../theorems/quasi-sober-implies-well-filtered.md). So some $C\cap D$ is contained in $W$. It is compact, so finitely many members of $\mathcal W$ cover it, and these cover $K\cap L$. $\blacksquare$
