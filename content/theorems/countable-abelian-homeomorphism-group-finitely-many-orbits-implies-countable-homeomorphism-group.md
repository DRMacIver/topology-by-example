---
name: Abelian homeomorphism groups with finitely many orbits on countable spaces are countable
kind: implication
hypotheses: [countable, abelian-homeomorphism-group, finitely-many-orbits]
conclusion: countable-homeomorphism-group
status: lean
lean: TopologyByExample.countableHomeomorphismGroup_of_abelian_finitelyManyOrbits
---
## Statement

A [countable](../properties/countable.md) space with an [abelian homeomorphism
group](../properties/abelian-homeomorphism-group.md) and [finitely many homeomorphism
orbits](../properties/finitely-many-orbits.md) has a [countable homeomorphism
group](../properties/countable-homeomorphism-group.md).

## Proof

Choose a finite set $S$ that meets every orbit. If a homeomorphism $f$ is given on $S$, it is
determined everywhere: each point is $k(s)$ for some $s\in S$ and some homeomorphism $k$, and
$f(k(s))=k(f(s))$. There are countably many maps from the finite set $S$ to the countable
space, so there are countably many homeomorphisms. $\blacksquare$
