---
name: Locally countable metrizable spaces with abelian homeomorphism groups are finite
kind: implication
hypotheses: [metrizable, locally-countable, abelian-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.CountableMetrizable.finite_of_locallyCountable_abelian
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[metrizable](../properties/metrizable.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

We show every singleton is open. Fix a compatible metric. For each $x$, choose $r>0$ so that $B(x,r)$
is countable. The distances from $x$ to points of this ball omit some
$s\in(0,r)$. Thus $B(x,s)$ coincides with the corresponding closed
ball, giving a countable clopen neighbourhood of $x$.

Every homeomorphism of this smaller ball extends by the identity off
the ball. Any two such extensions commute, so the ball itself has an
abelian homeomorphism group. It is therefore
[finite by the countable case](countable-metrizable-abelian-homeomorphism-group-implies-finite.md).
Deleting its finitely many points other than $x$ leaves an open
singleton. The whole space is discrete, so
[it too is finite](discrete-abelian-homeo-implies-finite.md). $\blacksquare$
