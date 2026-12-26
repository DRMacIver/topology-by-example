---
name: 'Under $\mathsf{PFA}$, products of countably compact completely normal Hausdorff spaces are $\omega$-bounded'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.omegaBounded_pi_of_pfa_t5
concerns:
  properties: [countably-compact, completely-normal, t2, omega-bounded]
  operators: [product, countable-power]
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every product of
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) spaces is
[$\omega$-bounded](../properties/omega-bounded.md).

## Proof

Take a countable subset $D$ of the product $\prod_{i\in I} X_i$. Its
projection to each factor is countable, so has
[compact closure](pfa-compact-frechet-countable-closures.md) $K_i$ there.
The product $\prod_{i\in I}K_i$ is compact by
[Tychonoff's theorem](tychonoff.md). It is closed, being the intersection
of the inverse images of the closed sets $K_i$ under the projections.
It contains $D$ and hence $\overline D$. Thus $\overline D$ is a closed
subspace of a compact space and is compact. $\blacksquare$
