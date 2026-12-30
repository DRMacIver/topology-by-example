---
name: 'Uncountably many disjoint uncountable closed subsets in a subspace'
kind: general
concerns:
  properties: [second-countable, t1]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.rows
---
## Statement

Assume [Martin's axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Every uncountable subset of a second countable $T_1$ space contains
a subspace with $\aleph_1$ pairwise disjoint uncountable relatively
closed subsets.

## Proof

Choose distinct points $e_{ij}$ for $i,j<\omega_1$. Relative to
this array each row is [$F_\sigma$](martin-relative-f-sigma.md).
At least one closed piece of the row must be uncountable. These
pieces from distinct rows are automatically disjoint. $\blacksquare$
