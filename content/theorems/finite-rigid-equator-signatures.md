---
name: Finite rigid equators with prescribed two-pole invariants
kind: general
concerns:
  properties: [finite, t0, rigid, has-isolated-point, has-focal-point,
    contractible, pointed-contractions, h-space, simply-connected, aspherical,
    abelian-fundamental-group, finite-fundamental-group, torsion-free-fundamental-group,
    acyclic, rationally-acyclic, torsion-free-homology, trivial-first-homology,
    euler-characteristic-zero]
  operators: [two-pole-extension]
status: lean
lean: TopologyByExample.FinitePoset.Extended.Poles.freeWord
---
## Statement

One can choose a finite [rigid](../properties/rigid.md) T₀ space $F$
with two distinct isolated points so that its
[two-pole extension](../operators/two-pole-extension.md) $S(F)$
has any of the following properties.

* It is contractible. One may require either a focal point in
  $F$ or a failure of [pointed contraction](../properties/pointed-contractions.md)
  at some point of $S(F)$.
* It is simply connected, aspherical, acyclic and noncontractible.
* It is simply connected and rationally acyclic with torsion in
  integral homology, and is not aspherical.
* It is aspherical with torsion-free integral homology and Euler
  characteristic $1-n$, for any integer $n\ge 1$.
* It is neither aspherical nor rationally acyclic, with arbitrary
  integral Euler characteristic and either choice of torsion-freeness
  of integral homology. Here one can prescribe any integer $n\ge 0$
  for the tests below.

In the last two cases the fundamental group is torsion-free and
is abelian exactly when $n\le 1$. Simple connectivity, finiteness
of the fundamental group and vanishing of the first integral
homology group each hold exactly when $n=0$. In all cases the
extension admits an H-space structure exactly when contractible.

## Proof

For the focal-point case begin with a singleton. The other
contractible example and the next two cases use the
[eight-point order, acyclic complex and projective plane](finite-two-pole-equators.md),
respectively. A simply connected acyclic extension has trivial
homotopy groups by the Hurewicz theorem. The simply connected
extension with torsion cannot be aspherical.

For the fourth case start with $n+1$ discrete points. The
two-pole extension has a graph as its order complex and is
aspherical. For the last case, given the desired Euler characteristic
$z$, take a [connected finite space](finite-prescribed-euler-and-torsion.md)
of Euler characteristic $2-z-n$ with nontrivial reduced rational
homology and the prescribed torsion behaviour. Adjoin $n$ isolated
points by disjoint sum. The extension has
[Euler characteristic](two-pole-euler-characteristic.md) $z$.
The extension of the connected summand is a retract, is simply
connected and has [nonzero reduced homology](two-pole-extension-homology.md).
Thus the extension of the sum is not aspherical either.

In both constructions the equator has $n+1$ components. This gives
the [fundamental group tests](artinian-two-pole-fundamental-groups.md)
and the first homology test. The higher reduced integral homology
is that of the equator shifted up one degree.

Apply the [successive leaf construction](finite-two-pole-equators.md)
to make the order rigid and of size at least two, and add a leaf above every point once
more to ensure two distinct maximal points. In the upper set
topology these are isolated. Each stage retracts onto the previous
one by lowering the leaves, so preserves a least element when
present, the homotopy type of the extension and any failure of
pointed contractions. Finally a connected finite H-space is
[contractible](finite-connected-h-space-implies-contractible.md),
and the [converse](finitely-many-open-sets-contractible-implies-h-space.md)
holds for finite spaces. $\blacksquare$
