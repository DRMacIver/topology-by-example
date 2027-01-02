---
name: 'Projective permutations over an algebraic closure of a finite field have finite order'
kind: general
concerns:
  properties: [torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.TorsionAction.projective_period
---
## Statement

Let $F$ be the algebraic closure of the field with three elements. Every
[projective permutation](projective-line-permutations.md) of the projective
line over $F$ has finite order.

## Proof

Let the permutation be given by a nonsingular matrix over $F$. Its four
entries are algebraic over the field with three elements, so they generate a
finite subfield $L$. The matrix belongs to the finite group
$\mathrm{GL}_2(L)$, so some positive power of it is the identity matrix.
$\blacksquare$

An affine map $x\mapsto\alpha x+\beta$ of $F$ extends to a projective
permutation fixing $\infty$. So every affine permutation of $F$ has finite
order too.
