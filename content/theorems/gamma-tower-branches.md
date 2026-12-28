---
name: 'Reading sets of positions on $Q$-set branches'
kind: general
axioms: [uncountable-q-set]
status: lean
lean: TopologyByExample.GammaTowers.decodable
references:
  - source: hernandez-hernandez-hrusak-2005-q-sets
    locator: 'Proposition 2.2, pp. 157–158'
    note: 'The prefix construction for Q-sets.'
---
## Statement

Assume the existence of an
[uncountable $Q$-set](../axioms/uncountable-q-set.md).
There are branches $r_i$ for $i<\omega_1$ such that each subset
$A$ of $\omega_1$ has a set of finite binary words containing
almost all prefixes of each $r_i$ with $i\in A$ and only
finitely many prefixes of each $r_i$ with $i\notin A$.

## Proof

Take the $r_i$ distinct in a fixed uncountable $Q$-set.
For any $A$, the image of $A$ and its complement relative
to this $Q$-set are both relative $G_\delta$ sets.
Use the [partitioner theorem for branches](psi-branch-partitioners.md). $\blacksquare$
