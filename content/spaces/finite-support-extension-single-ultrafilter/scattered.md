---
value: true
status: lean
lean: TopologyByExample.FiniteSupportExtension.SingleFilter.scatteredSpace
---
The single ultrafilter space $Y$ is scattered, since every point except one is isolated: a nonempty subset either contains an isolated point of $Y$ or is a single point.

Let $S$ be a nonempty subset of the extension. If $S$ meets $Y$, then $S \cap Y$ has a point $y$ isolated in $S \cap Y$, witnessed by an open set $W$ of $Y$ with $W \cap S = \{y\}$; since $Y$ is open in the extension, $W$ is open there too, and $y$ is isolated in $S$. Otherwise $S$ consists of vertices; choose $v_F \in S$ with $F$ minimal under inclusion. The set of points of $Y$ together with the vertices $v_G$ with $G \subseteq F$ is open, and its only point in $S$ is $v_F$. So every nonempty subset has an isolated point. $\blacksquare$
