---
property: scattered
value: false
when: [not-reverse-well-ordered]
status: lean
lean: TopologyByExample.RightOrderTopologies.not_scatteredSpace
---
Some nonempty subset of $X$ has no greatest element, so $X$ is not scattered by the
[characterisation of scattered right order topologies](../results/scattered-iff.md). Directly:
if $S \subseteq X$ is nonempty with no greatest element, every neighbourhood of a point $x \in S$
contains every point above $x$, among them a point of $S \setminus \{x\}$, so no point of $S$ is
isolated in $S$. $\blacksquare$
