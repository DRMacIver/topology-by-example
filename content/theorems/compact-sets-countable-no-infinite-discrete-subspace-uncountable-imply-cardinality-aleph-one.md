---
name: A cardinal bound from countable compact subsets and finite discrete subspaces
kind: implication
hypotheses: [compact-sets-countable, no-infinite-discrete-subspace, ~countable]
conclusion: cardinality-aleph-one
status: lean
lean: TopologyByExample.CompactSetsCountable.alephOne
---
## Statement

Every uncountable space with
[only countable compact subsets](../properties/compact-sets-countable.md)
and [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

Let $S(x)$ be the intersection of all open neighbourhoods of $x$.
In any open cover of $S(x)$ a member covering $x$ covers all of
$S(x)$. Thus $S(x)$ is compact and hence countable.

Give $X$ the topology of upper sets for the specialisation preorder
of the original topology. The sets $S(x)$ are precisely the
principal upper sets, so this topology is locally countable.

Let $D$ be discrete for the upper-set topology. No two distinct
points of $D$ are comparable, so $D$ is $T_1$ in the original
topology. Since $D$ has no infinite discrete subspace there, it
is [Noetherian](t1-no-infinite-discrete-subspace-imply-noetherian.md),
hence compact and countable.

Thus the upper-set topology also has countable spread. The
[cardinality bound for locally countable spaces of countable spread](locally-countable-countable-spread-implies-cardinality-at-most-c.md)
gives $|X|\le\aleph_1$, with equality by uncountability.
$\blacksquare$
