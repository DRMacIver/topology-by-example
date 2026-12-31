---
name: 'Under $\aleph_1<\mathfrak b\le\mathfrak c\le\aleph_2$, groups of pointwise countable type without $\beta\mathbb N$ satisfy $\alpha_1$'
kind: implication
hypotheses: [admits-topological-group-structure, pointwise-countable-type, ~contains-beta-nat]
conclusion: alpha-1
axioms: [~continuum-above-aleph-two, ~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.one_local_no_beta
lean_proof: "@TopologyByExample.Alpha.CompactGroup.one_local_no_beta X t h1 h2 h3 (TopologyByExample.Alpha.bounding_of_low_continuum a1 a2)"
---
## Statement

Assume [$\mathfrak c\le\aleph_2$](../axioms/continuum-above-aleph-two.md)
and [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
containing no [copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
satisfies [$\alpha_1$](../properties/alpha-1.md).

## Proof

Take a [compact subgroup $K$ of countable outer character](group-compact-subgroup-countable-character.md).
Its [Kolmogorov quotient](compact-group-dyadic-reflection.md) is dyadic
and embeds in the group, so contains no copy of $\beta\mathbb N$.
The [conditional dyadic theorem](large-bounding-small-continuum-dyadic-no-beta-implies-alpha-1.md)
gives $\alpha_1$ for this quotient. Thus the
[dyadic weight criterion](dyadic-alpha-weight-criterion.md) bounds its
weight, which is $w(K)$, strictly below $\mathfrak b$. By the
[subgroup character bound](group-character-from-subgroup.md) the group
has character below $\mathfrak b$ and hence
[satisfies $\alpha_1$](group-alpha-character.md). $\blacksquare$
