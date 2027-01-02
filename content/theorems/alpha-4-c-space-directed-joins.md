---
name: 'Directed completeness and binary joins prevent gaps between $\alpha_4$ and $\alpha_1$ in $C$-spaces'
kind: general
concerns:
  properties: [alpha-1, alpha-4, c-space, d-space]
status: lean
lean: TopologyByExample.Alpha.one_of_cSpace_dSpace_joins
---
## Statement

Suppose that $X$ is both a [$C$-space](../properties/c-space.md)
and a [$d$-space](../properties/d-space.md) and that any two points
with an upper bound in the
[specialisation order](../glossary/specialisation-preorder.md) have
a least upper bound. Then [$\alpha_4$](../properties/alpha-4.md)
implies [$\alpha_1$](../properties/alpha-1.md) in $X$.

## Proof

Let $S$ be nonempty and bounded below.
The set $L$ of lower bounds of $S$ is
[directed](../glossary/dcpo.md). Indeed, any two points of $L$ are
bounded above by every member of $S$. Their least upper bound
exists and still lies below every member of $S$.

By the $d$-space property, $L$ has a supremum.
It lies below every member of $S$, so it is a greatest lower bound
of $S$. In particular this holds for countable $S$, and the
[countable infima criterion](alpha-4-c-space-infima.md) applies.
$\blacksquare$

## The two order assumptions

*Directed completeness.* Take the
[space with three ideal points](../spaces/three-ideal-points/index.md).
It has [$\alpha_4$](../spaces/three-ideal-points/alpha-4.md) and
[fails $\alpha_3$](../spaces/three-ideal-points/alpha-3.md).
At a point witnessing the failure, apply the
[compact coherent construction](alpha-scott-local-model.md).
The resulting space has the Scott topology, has the stated binary
joins and is a [$C$-space](b-space-implies-c-space.md).
It has $\alpha_4$ and fails $\alpha_3$, so it also fails $\alpha_1$
by the implications
[$\alpha_1\Rightarrow\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md),
[$\alpha_{1.5}\Rightarrow\alpha_2$](alpha-1-5-implies-alpha-2.md)
and [$\alpha_2\Rightarrow\alpha_3$](alpha-2-implies-alpha-3.md).

*Binary joins.* Start with the same point and assume
the [continuum hypothesis](../axioms/ch.md). The
[spectral construction](alpha-spectral-model-ch.md) gives a
directed complete example with the same gap, even with coherence,
sobriety and a focal point. Thus some pair with an upper bound must
lack a least upper bound. A
[noncoherent construction](alpha-scott-ideal-model-ch.md)
also gives an explicit pair with uncountably many minimal upper
bounds. $\blacksquare$
