---
value: true
status: lean
lean: TopologyByExample.ContinuumCube.separableSpace
---
The space $C(I, I)$ of continuous maps from $I$ to $I$, with the compact-open topology, is
[separable](../../theorems/continuous-map-second-countable-separable.md). The inclusion
$C(I, I) \hookrightarrow I^I$ is continuous, since evaluation at each coordinate $x \in I$ is
continuous for the compact-open topology (as $\{x\}$ is compact).

We show that its image is dense in $I^I$. A nonempty basic open set in $I^I$ restricts the values at
a finite set $F \subseteq I$ to prescribed nonempty open subsets $V_x \subseteq I$ ($x \in F$).
Choose one point $y_x \in V_x$ for each $x \in F$. Because $F$ is finite and hence closed and
discrete in $I$, the map $x \mapsto y_x$ on $F$ is continuous, and by the Tietze extension theorem
it extends to a continuous map $g \in C(I, I)$. Then $g$ lies in the basic open set.

A continuous image of a separable space is separable, and a space with a dense separable subspace is
separable; hence $I^I$ is separable. $\blacksquare$
