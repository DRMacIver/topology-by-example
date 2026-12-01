---
name: Intersecting composants of an indecomposable continuum coincide
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.composant_eq_of_inter_nonempty
references:
- source: nadler-continuum-theory
  locator: 11.17, p. 204
---
## Statement

Any two [composants](composants-dense.md) of an indecomposable continuum
are equal or disjoint.

## Proof

Sharing a proper subcontinuum is a symmetric relation. It is also
transitive. If proper subcontinua $A,B$ contain $x,y$ and $y,z$,
respectively, then $A\cup B$ is compact and connected. Indecomposability
makes this union proper, so it contains $x,z$ in one proper subcontinuum.
If $w\in C(x)\cap C(y)$, transitivity in both directions gives
$C(x)=C(y)$. $\blacksquare$
