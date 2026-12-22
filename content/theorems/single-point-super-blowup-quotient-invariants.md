---
name: Kolmogorov invariants of the double-power-continuum single-point indiscrete blow-up
kind: transfer
operator: single-point-super-blowup
clauses:
  - [~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
  - [~arg1.abelian-fundamental-group, result.abelian-fundamental-group]
  - [~result.acyclic, arg1.acyclic]
  - [~arg1.acyclic, result.acyclic]
  - [~result.aspherical, arg1.aspherical]
  - [~arg1.aspherical, result.aspherical]
  - [~result.contractible, arg1.contractible]
  - [~arg1.contractible, result.contractible]
  - [~result.dim-at-most-one, arg1.dim-at-most-one]
  - [~arg1.dim-at-most-one, result.dim-at-most-one]
  - [~result.euler-characteristic-zero, arg1.euler-characteristic-zero]
  - [~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~result.finite-fundamental-group, arg1.finite-fundamental-group]
  - [~arg1.finite-fundamental-group, result.finite-fundamental-group]
  - [~result.finitely-many-open-sets, arg1.finitely-many-open-sets]
  - [~arg1.finitely-many-open-sets, result.finitely-many-open-sets]
  - [~result.h-space, arg1.h-space]
  - [~arg1.h-space, result.h-space]
  - [~result.pointed-contractions, arg1.pointed-contractions]
  - [~arg1.pointed-contractions, result.pointed-contractions]
  - [~result.rationally-acyclic, arg1.rationally-acyclic]
  - [~arg1.rationally-acyclic, result.rationally-acyclic]
  - [~result.simply-connected, arg1.simply-connected]
  - [~arg1.simply-connected, result.simply-connected]
  - [~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~arg1.torsion-free-fundamental-group, result.torsion-free-fundamental-group]
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~arg1.torsion-free-homology, result.torsion-free-homology]
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~arg1.trivial-first-homology, result.trivial-first-homology]
  - [~result.weakly-contractible, arg1.weakly-contractible]
  - [~arg1.weakly-contractible, result.weakly-contractible]
status: lean
lean: TopologyByExample.FibreInvariants.blowUp
---
## Statement

A space $X$ and its
[double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md)
agree on each of the following properties.

* [Finiteness of the topology](kolmogorov-quotient-finitely-many-open-sets.md)
  and [covering dimension at most one](kolmogorov-quotient-dim-at-most-one.md).
* [Contractibility](kolmogorov-quotient-contractible.md),
  [pointed contractions at every point](kolmogorov-quotient-pointed-contractions.md),
  [weak contractibility](kolmogorov-quotient-weakly-contractible.md),
  [asphericity](kolmogorov-quotient-aspherical.md) and
  [admitting an H-space structure](kolmogorov-quotient-h-space.md).
* [Simple connectivity](kolmogorov-quotient-simply-connected.md) and each
  of the conditions that all fundamental groups are
  [abelian](kolmogorov-quotient-abelian-fundamental-group.md),
  [finite](kolmogorov-quotient-finite-fundamental-group.md) or
  [torsion-free](kolmogorov-quotient-torsion-free-fundamental-group.md).
* [Acyclicity](kolmogorov-quotient-acyclic.md),
  [rational acyclicity](kolmogorov-quotient-rationally-acyclic.md),
  [trivial first homology](kolmogorov-quotient-trivial-first-homology.md),
  [torsion-free homology](kolmogorov-quotient-torsion-free-homology.md)
  and [vanishing Euler characteristic](kolmogorov-quotient-euler-characteristic-zero.md).

## Proof

Every open set of the enlarged space is the inverse image of an
open set of $X$ under the retraction that identifies the copies of the
chosen point. For empty $X$ the retraction is the identity.
Thus two points are indistinguishable exactly when their images are,
and the induced bijection between the two
[Kolmogorov quotients](../operators/kolmogorov-quotient.md) identifies
their open sets. Each property above is preserved and reflected by
passage to this quotient, by the corresponding linked theorem.
$\blacksquare$
