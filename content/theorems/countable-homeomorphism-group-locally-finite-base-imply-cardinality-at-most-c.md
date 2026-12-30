---
name: A locally finite base and countably many autohomeomorphisms
kind: implication
hypotheses: [countable-homeomorphism-group, locally-finite-base]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.cardinality_of_countable
---
## Statement

Every space $X$ with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
and a [locally finite base](../properties/locally-finite-base.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

A locally finite base is [point-finite](locally-finite-base-implies-point-finite-base.md),
so $X$ is [Alexandrov](point-finite-base-implies-alexandrov.md).
Each connected component $C$ inherits a locally finite base by
restriction, hence a [locally countable base](locally-finite-base-implies-locally-countable-base.md).
It follows that $C$ is
[second countable](locally-countable-base-connected-imply-second-countable.md).

Two points of $C$ with the same relative open neighbourhoods belong
to exactly the same open sets in $X$. They can be interchanged by
an autohomeomorphism fixing every other point. Each class of such
points therefore lies in a countable orbit. Since $C$ is Alexandrov
and has a countable base, the
[network bound for Alexandrov spaces](alexandrov-network-countable-classes.md)
shows that $C$ is countable. Now
[counting pointed components](alexandrov-countable-components-homeomorphisms.md)
gives $|X|\leq\mathfrak c$. $\blacksquare$
