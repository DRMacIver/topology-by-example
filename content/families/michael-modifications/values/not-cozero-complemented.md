---
property: cozero-complemented
value: false
when: [second-countable, t1, large, dense-isolated, concentrated]
status: lean
lean: TopologyByExample.MichaelModification.Large.not_cozero
---
Choose a countable $A\subseteq L\setminus D$ dense in $X$ by
taking a point in each nonempty member of a countable base.
The set $A$ is cozero in the modification, as a countable union
of clopen singletons. Indeed, sum their characteristic functions
with positive summable weights.

Every neighbourhood of a retained point meets $A$. A cozero
set $V$ disjoint from $A$ thus misses $D$. Its complement is a
zero set, hence a countable intersection of open neighbourhoods
of $D$. Each has [countable complement](../results/concentration.md),
so $V$ is countable. Since $L\setminus D$ is uncountable,
$A\cup V$ misses an isolated point and cannot be dense. $\blacksquare$
