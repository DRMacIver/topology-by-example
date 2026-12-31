---
name: 'Under $\mathfrak t=\mathfrak c$, groups of pointwise countable type without $\beta\mathbb N$ satisfy $\alpha_1$'
kind: implication
hypotheses: [admits-topological-group-structure, pointwise-countable-type, ~contains-beta-nat]
conclusion: alpha-1
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.one_local_no_beta
lean_proof: "@TopologyByExample.Alpha.CompactGroup.one_local_no_beta X t h1 h2 h3 (TopologyByExample.Alpha.bounding_of_tower a1)"
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
containing no [copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
satisfies [$\alpha_1$](../properties/alpha-1.md).

## Proof

Take a [compact subgroup $K$ of countable outer character](group-compact-subgroup-countable-character.md).
Its [Kolmogorov quotient](compact-group-dyadic-reflection.md) is dyadic
and embeds in the group, so contains no copy of $\beta\mathbb N$.
The [conditional dyadic theorem](tower-number-continuum-dyadic-no-beta-implies-alpha-1.md)
gives $\alpha_1$ for this quotient. Thus the
[dyadic weight criterion](dyadic-alpha-weight-criterion.md) bounds its
weight, which is $w(K)$, strictly below $\mathfrak b$. By the
[subgroup character bound](group-character-from-subgroup.md) the group
has character below $\mathfrak b$ and hence
[satisfies $\alpha_1$](group-alpha-character.md). $\blacksquare$
