---
property: scattered
value: false
when: [not-reverse-well-ordered]
status: lean
lean: TopologyByExample.ClosedRayTopologies.not_scatteredSpace
---
Let $S \subseteq X$ be a nonempty set with no greatest element. Each $x \in S$ has some $y \in S$
with $y > x$, and $y$ lies in every neighbourhood of $x$, since every neighbourhood of $x$ contains
$[x, \to)$. So no point of $S$ is isolated in $S$, and $X$ is not scattered (this is one half of
[the characterisation of scattered closed-ray topologies](../results/scattered-iff.md)).
$\blacksquare$
