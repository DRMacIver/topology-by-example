---
name: Controlling vanishing Euler characteristic in the presence of a fixed-point-free homeomorphism
kind: general
concerns:
  properties: [finitely-generated-homology, euler-characteristic-zero, homeomorphism-fixed-point-property]
  operators: [sum]
  spaces: [figure-eight, one-point-space]
status: lean
lean: TopologyByExample.IndependentProjection.SumCoordinates.realise_euler_without_hfpp
---
## Statement

Let $\mathcal C$ be a class of spaces closed under binary
[disjoint sums](../operators/sum.md), and let $(D_i)_{i\in I}$ be a family of
homeomorphism-invariant properties such that for nonempty $A,B\in\mathcal C$,
$$
D_i(A\sqcup B)\iff D_i(A)\lor D_i(B).
$$
Suppose $\mathcal C$ contains the [figure-eight](../spaces/figure-eight/index.md) $F$,
the [one-point space](../spaces/one-point-space/index.md) $P$ and a nonempty
space $X$ with [finitely generated total homology](../properties/finitely-generated-homology.md).
For either choice of whether the [Euler characteristic vanishes](../properties/euler-characteristic-zero.md),
there is a space $Y\in\mathcal C$ with that choice, admitting a
[fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md)
and satisfying
$$
D_i(Y)\iff D_i(X)\lor D_i(F)\lor D_i(P)\qquad(i\in I).
$$

## Proof

[Adjoin positive numbers of figure-eights and points](sum-prescribed-euler-characteristic.md)
to $X$ to obtain a space $Z$ of Euler characteristic $0$ or $1$ as desired.
Put $Y=Z\sqcup Z$. Exchanging the copies fixes no point and
[additivity](sum-euler-characteristic-zero.md) gives $\chi(Y)=2\chi(Z)$.
All summands and intermediate sums are nonempty members of $\mathcal C$.
Repeated application of the disjunction law gives the displayed equivalence,
since repeating a term leaves a disjunction unchanged. $\blacksquare$

A property that holds on a sum exactly when it holds on both summands
can be treated by taking its negation as $D_i$, by de Morgan's law.
