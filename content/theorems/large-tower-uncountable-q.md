---
name: 'A tower number above $\aleph_1$ gives an uncountable $Q$-set'
kind: general
status: lean
lean: TopologyByExample.GammaTowers.largeQ_of_high_tower
axiom_implication:
  hypothesis: ~tower-number-aleph-one
  conclusion: uncountable-q-set
---
## Statement

If [$\mathfrak t>\aleph_1$](../axioms/tower-number-aleph-one.md), then
[an uncountable $Q$-set exists](../axioms/uncountable-q-set.md).

## Proof

By [Rothberger’s theorem](pseudo-intersection-and-tower-at-aleph-one.md),
$\mathfrak p>\aleph_1$. Choose any $\aleph_1$ members of
Cantor space, for instance the characteristic functions
of the [increments](../families/gamma-towers/results/successors.md)
of the [initial Franklin–Rajagopalan chain](gamma-tower-initial.md).
Every subset of this set is a
[relative $F_\sigma$](q-sets-below-pseudointersection.md),
so by complementation every subset is also a relative $G_\delta$.
$\blacksquare$
