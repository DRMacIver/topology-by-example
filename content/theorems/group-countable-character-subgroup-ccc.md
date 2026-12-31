---
name: 'The countable chain condition from a subgroup of countable character'
kind: general
concerns:
  properties: [weakly-lindelof, admits-topological-group-structure, countable-chain-condition]
status: lean
lean: TopologyByExample.Alpha.Feathered.ccc_of_subgroup
---
## Statement

Let $K$ be a subgroup with a countable neighbourhood base in a
[weakly Lindelöf](../properties/weakly-lindelof.md)
[topological group](../properties/admits-topological-group-structure.md)
$G$. If $K$ satisfies the
[countable chain condition](../properties/countable-chain-condition.md),
so does $G$.

## Proof

Choose [countably many left cosets of $K$ with dense union](group-dense-countably-many-cosets.md).
Each is homeomorphic to $K$ by translation. For a disjoint family of
nonempty open sets in $G$, the members meeting a fixed coset have
pairwise disjoint, nonempty relatively open traces there. Thus only
countably many meet that coset. Every member meets some chosen coset
by density, so the whole family is countable.
$\blacksquare$
