---
value: true
status: lean
lean: TopologyByExample.RadialLayers.contains
---
## Proof

For every open subset $W$ of $Y$, adjoin all triples $(i,d,\mathcal F)$
with $W\in\mathcal F$. The resulting set is open in $X$ by the
[three conditions](index.md). In particular, initial segments of a
well-order of $\mathcal F$ contain $W$ from $W$ onwards.

Conversely, let $U$ be open in $X$. We show by induction on
$|\mathcal F|$ that whenever $(i,d,\mathcal F)\in U$, there is a finite
$\mathcal G\subseteq\mathcal F$ with $\bigcap\mathcal G\subseteq U\cap Y$.
For finite $\mathcal F$ take $\mathcal G=\mathcal F$ by the second condition.
Otherwise order $\mathcal F$ in the least ordinal of its cardinality.
Every initial segment ending at an element has smaller cardinality.
The third condition puts the triple for some such segment at depth
$d+1$ in $U$, so induction gives the desired finite family.

For each $y\in U\cap Y$, the first condition now lets us apply this
to $\mathcal F=\mathcal N_y$. The resulting finite intersection is an
open neighbourhood of $y$ contained in $U\cap Y$. Thus the inclusion
of $Y$ is an embedding. $\blacksquare$
