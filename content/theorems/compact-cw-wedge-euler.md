---
name: Euler characteristic of a one-point union of compact CW-complexes
kind: general
concerns: {properties: [compact, cw-complex, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.CWComplexes.hasEuler_wedge
---
## Statement

Let $X,Y$ be [compact](../properties/compact.md)
[CW-complexes](../properties/cw-complex.md) and form $W$ by identifying
any point $x\in X$ with any point $y\in Y$. Then the rational
[Euler characteristic](../properties/euler-characteristic-zero.md)
satisfies
$$
\chi(W)=\chi(X)+\chi(Y)-1.
$$

## Proof

Choose [open neighbourhoods](compact-cw-pointed-neighbourhood.md)
$A$ of $x$ and $B$ of $y$ contracting to their centres with the
centres fixed. In $W$ use the open cover by $X\cup B$ and $A\cup Y$.
The first set retracts by deformation onto $X$ and the second onto
$Y$, by running the contractions in the opposite summands. The
intersection $A\cup B$ contracts to the common point by running
both contractions together.

Compact CW-complexes have
[finitely generated total homology](cw-compact-implies-finitely-generated-homology.md),
hence [finite-dimensional rational homology vanishing in high degrees](finite-total-rational-homology.md).
The deformation retractions give the same conclusion for the three open sets.
By the Mayer–Vietoris exact sequence the same holds for $W$. Taking
the alternating sum of dimensions in that sequence gives
$$
\chi(W)=\chi(X\cup B)+\chi(A\cup Y)-\chi(A\cup B).
$$
The three terms on the right are $\chi(X)$, $\chi(Y)$ and $1$.
$\blacksquare$
