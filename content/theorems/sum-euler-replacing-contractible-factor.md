---
name: Euler characteristic of a sum with different contractible factors
kind: general
concerns: {properties: [contractible, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.IndependentProjection.mixed_double_iff
---
## Statement

Let $S$ and $B$ be spaces, and suppose $X$ and $Y$ are
[contractible](../properties/contractible.md). Write
$V(T)=(S\times T)\sqcup B$. Then $V(X)\sqcup V(Y)$ has
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
exactly when $V(X)$ does.

## Proof

The homotopy equivalence $Y\simeq X$ gives one between
$S\times Y$ and $S\times X$. Thus a finite Euler characteristic
for either product is also the Euler characteristic of the other,
by isomorphism on rational homology.

If the whole sum has Euler characteristic zero, each summand has
a finite Euler characteristic, and the same applies to its two
parts by [additivity](sum-euler-characteristic-zero.md).
The two summands therefore have equal Euler characteristics.
Since these add to zero, each vanishes. Conversely, if $V(X)$ has
Euler characteristic zero, its parts have finite Euler
characteristics, so $V(Y)$ also has Euler characteristic zero.
Additivity gives the claim. $\blacksquare$
