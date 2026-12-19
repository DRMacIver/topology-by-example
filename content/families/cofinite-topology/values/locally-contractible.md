---
property: locally-contractible
value: true
when: [continuum]
status: lean
lean: TopologyByExample.CofiniteTopology.locallyContractible
---
Let $U$ be a nonempty open subset of $X$. Its complement is finite, so
$|U|=|X|$. The topology on $U$ is again the cofinite topology. Indeed,
intersecting a cofinite set with $U$ gives a cofinite subset of $U$,
and deleting finitely many points from $U$ gives an open set.
Thus any bijection from $U$ to $X$ is a homeomorphism. Since
[$X$ is contractible](contractible.md), so is $U$. $\blacksquare$
