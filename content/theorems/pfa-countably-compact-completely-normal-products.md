---
name: 'Under $\mathsf{PFA}$, products of countably compact completely normal Hausdorff spaces are countably compact'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.countablyCompact_pi_of_pfa_t5
concerns:
  properties: [countably-compact, completely-normal, t2]
  operators: [product, countable-power]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Corollary 0.3, p. 10
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every product of
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) spaces is countably compact.

## Proof

The product is
[$\omega$-bounded](pfa-countably-compact-completely-normal-products-omega-bounded.md),
so the range of every sequence has compact closure. This
[implies countable compactness](omega-bounded-implies-countably-compact.md).
$\blacksquare$
