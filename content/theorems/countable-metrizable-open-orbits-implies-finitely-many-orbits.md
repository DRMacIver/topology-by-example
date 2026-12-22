---
name: 'Countable metrizable spaces with open orbits have finitely many orbits'
kind: implication
hypotheses: [countable, metrizable, open-orbits]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.CountableMetrizable.finitelyManyOrbits_of_openOrbits
---
## Statement

Every [countable](../properties/countable.md) [metrizable](../properties/metrizable.md) space with [open homeomorphism orbits](../properties/open-orbits.md) has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Let $X$ be such a space. The transposition of two isolated points is a homeomorphism, since their singletons are open
and closed. So the isolated points lie in one orbit.

Let $x \neq y$ be points that are not isolated. Their orbits are open and contain no isolated points. The space $X$ is
completely regular and countable, and hence [zero-dimensional](countable-completely-regular-implies-zero-dimensional.md), so there are clopen sets $A$ and $B$ containing $x$ and $y$ and contained in the respective orbits. The set
$W = A \cup B$ is nonempty, countable and metrizable and has no isolated points, so it [is homeomorphic to $\mathbb Q$](sierpinski-rationals-characterisation.md). Since translations act transitively on $\mathbb Q$, some
homeomorphism of $W$ maps $x$ to $y$. It extends by the identity to the space $X$, because $W$ is clopen. So the points that are not isolated lie
in one orbit as well, and there are at most two orbits. $\blacksquare$
