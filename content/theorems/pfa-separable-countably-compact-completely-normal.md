---
name: 'Under $\mathsf{PFA}$, separable countably compact completely normal Hausdorff spaces are compact and Fréchet–Urysohn'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.compact_frechet_of_pfa_separable_t5
concerns:
  properties: [separable, countably-compact, completely-normal, t2, compact, frechet-urysohn]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Corollary 1.4, p. 14
    note: the case of a countable dense set
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[separable](../properties/separable.md)
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space is
[compact](../properties/compact.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The Proper Forcing Axiom [implies the Open Coloring Axiom](pfa-implies-oca.md),
which [rules out free $\omega_1$-sequences](oca-no-free-countably-compact-completely-normal.md)
in the space. A singleton and a disjoint closed set have disjoint open
neighbourhoods by complete normality, so the space is regular. The
[compactness criterion](pfa-countably-compact-no-free.md) now gives both
compactness and countable tightness.

The Proper Forcing Axiom then gives the
[strong KC property](pfa-countably-tight-compact-strongly-kc.md).
Together with the hypotheses, this
[implies the Fréchet–Urysohn property](countably-compact-completely-normal-strongly-kc-frechet.md).
$\blacksquare$
