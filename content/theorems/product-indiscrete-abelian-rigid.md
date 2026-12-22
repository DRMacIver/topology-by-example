---
name: An abelian symmetry group with a nontrivial indiscrete factor forces rigidity of the other factor
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~result.abelian-homeomorphism-group, arg2.subsingleton, arg1.rigid]
lean_proof: "by intro hi ha; rcases subsingleton_or_nontrivial Y with h | h; exact Or.inl h; exact Or.inr (TopologyByExample.IndiscreteProd.rigid_of_abelian (I := Y))"
exchange: true
status: lean
lean: TopologyByExample.IndiscreteProd.rigid_of_abelian
---
## Statement

Let $I$ be [indiscrete](../properties/indiscrete.md) with at least
two points. If $X\times I$ has
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then $X$ is [rigid](../properties/rigid.md).

The same holds with the two factors exchanged.

## Proof

Choose distinct $i,j\in I$. The transposition of $(x,i)$ and $(x,j)$
is a homeomorphism, since an open set containing either contains both.
Conjugating by $f\times\mathrm{id}_I$ for a homeomorphism $f$ of $X$
gives the corresponding transposition over $f(x)$. Commutativity makes
these transpositions equal. Hence $f(x)=x$ for every $x$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
