---
name: Quasi-sobriety of Baire submaximal spaces below measurable cardinals
kind: implication
hypotheses: [baire, submaximal, below-measurable]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.SubmaximalSpace.quasiSober_of_baire
---
## Statement

Every [Baire](../properties/baire.md)
[submaximal](../properties/submaximal.md) space of
[cardinality below every measurable cardinal](../properties/below-measurable.md)
is [quasi-sober](../properties/quasi-sober.md).

## Proof

The space is [nodec](submaximal-implies-nodec.md) and hence
[completely Baire](baire-nodec-imply-completely-baire.md).
Let $F$ be an irreducible closed set. It is hyperconnected and
[submaximal](subspace-submaximal.md), hence a
[door space](submaximal-hyperconnected-imply-door.md).
The cardinal bound therefore makes $F$
[countable-dimensional](door-below-measurable-implies-countable-dimensional.md).

Thus $F$ has a
[dense singleton](baire-hyperconnected-countable-dimensional-dense-singleton.md),
whose closure in the whole space is $F$. $\blacksquare$
