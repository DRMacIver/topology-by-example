---
name: 'If $\mathsf{MA}(\aleph_1)$, every uncountable subset of a second countable T₁ space contains a subspace with $\aleph_1$ disjoint uncountable closed subsets'
kind: general
concerns:
  properties: [second-countable, t1]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.rows
references:
- source: kunen-1976-luzin-spaces
  locator: 'Lemma 2.0, pp. 195–196'
  note: 'The corresponding statement for uncountable subsets of Cantor space.'
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every uncountable subset of a [second countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space
contains a subspace with $\aleph_1$ pairwise disjoint uncountable
relatively closed subsets.

## Proof

Choose distinct points $e_{ij}$ of the given set for $i,j<\omega_1$. Relative to
this array each row is [$F_\sigma$](martin-relative-f-sigma.md).
At least one closed piece of the row must be uncountable. These
pieces from distinct rows are automatically disjoint. $\blacksquare$
