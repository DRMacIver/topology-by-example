---
name: 'Weakly Lindelöf groups of pointwise countable type omitting $\beta\mathbb N$ are separable'
kind: implication
hypotheses: [weakly-lindelof, admits-topological-group-structure, pointwise-countable-type, ~contains-beta-nat]
conclusion: separable
status: lean
lean: TopologyByExample.Alpha.Feathered.separable_no_beta
lean_proof: "@TopologyByExample.Alpha.Feathered.separable_no_beta X t h1 h2 h3 h4"
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
which contains no [copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
is [separable](../properties/separable.md).

## Proof

In such a group $G$ choose a
[compact subgroup $K$ of countable character](group-compact-subgroup-countable-character.md).
The [Kolmogorov quotient of $K$](compact-group-dyadic-reflection.md)
is dyadic, has the same weight as $K$ and embeds in $K$. It therefore
contains no copy of $\beta\mathbb N$. By the
[dyadic weight theorem](dyadic-not-weight-at-most-c-implies-contains-beta-nat.md)
we have $w(K)\le\mathfrak c$.

The [subgroup character bound](group-character-from-subgroup.md)
gives $\chi(G)\le w(K)$, and
[weak Lindelöfness](group-weakly-lindelof-subspace-weight.md)
gives $w(G)\le\chi(G)$, where weight and character are taken to be
at least $\aleph_0$. Thus $G$ has weight at most the continuum,
so the [group separability theorem](pointwise-countable-type-weakly-lindelof-group-separable.md)
applies.
$\blacksquare$
