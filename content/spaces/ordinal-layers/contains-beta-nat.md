---
value: true
status: lean
lean: TopologyByExample.OrdinalLayers.contains
---
## Proof

For an open set $W$ of $Y$, adjoin every point whose label contains
$W$. This gives an open set of $X$. Indeed on an interval for a family
containing $W$ we take the open final interval strictly after its
index. The same holds for the maps in the third
[openness condition](index.md). At an original point in $W$ every
last point for its neighbourhood family is included, and the finite
intersection condition follows immediately.

Conversely let $U$ be open in $X$. For each auxiliary point of $U$
with label $L$ there is a finite $G\subseteq L$ with
$\bigcap G\subseteq U\cap Y$. We argue by induction on $|L|$.
For finite $L$ take $G=L$. Otherwise $a(L)$ is a limit ordinal, so the
open inverse image in the third condition contains some $k<a(L)$.
The label there has smaller cardinality and is contained in $L$.
The induction hypothesis supplies $G$.

For $y\in U\cap Y$ apply this result to a last point with label $N_y$
in $U$. The intersection obtained is an open neighbourhood of $y$ contained
in $U\cap Y$. This proves that $Y$ has its original topology. $\blacksquare$
