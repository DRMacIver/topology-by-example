---
name: Scattered spaces with finitely many orbits have finite Cantor–Bendixson rank
kind: implication
hypotheses: [scattered, finitely-many-orbits]
conclusion: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits
---
## Statement

Every [scattered](../properties/scattered.md) space with
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).
In fact, if there are $m$ orbits, the $m$th derivative is empty.

## Proof

Every homeomorphism of $X$ preserves each derivative $X^{(n)}$.
This holds for $X^{(0)}=X$, and a homeomorphism preserving $X^{(n)}$
permutes its relatively isolated points, hence also preserves
$X^{(n+1)}$.

Thus each derivative is a union of whole orbits. Whenever $X^{(n)}$
is nonempty, scatteredness gives a relatively isolated point in it.
The entire orbit of this point disappears at the next step.
There can be at most $m$ such steps. $\blacksquare$
