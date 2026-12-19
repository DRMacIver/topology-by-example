---
name: Semiregular T₀ spaces of density at most the continuum lie below every measurable cardinal
kind: implication
hypotheses: [t0, semiregular, density-at-most-c]
conclusion: below-measurable
status: lean
lean: TopologyByExample.BelowMeasurable.of_t0_semiregular_density
---
## Statement

Every [semiregular](../properties/semiregular.md) [T₀](../properties/t0.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
has [cardinality below every measurable cardinal](../properties/below-measurable.md).

## Proof

Take a dense set $D$ of cardinality at most $\mathfrak c$. Each regular open
set $U$ is determined by its trace on $D$, since
$U=\operatorname{int}\overline{U\cap D}$. Thus the family $\mathcal R$ of
regular open sets has size at most $2^{\mathfrak c}$.

For any two distinct points an open set contains one and misses the other.
Refining it at the first point by a regular open set shows that
$x\mapsto\{U\in\mathcal R:x\in U\}$ is injective. Now $\mathcal R$ lies
[below every measurable cardinal](cardinality-at-most-2-to-c-implies-below-measurable.md).
As shown in the same proof, this property passes to power sets and subsets.
It therefore holds for $X$. $\blacksquare$
