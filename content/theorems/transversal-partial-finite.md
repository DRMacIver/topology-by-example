---
name: 'The partial transversal dichotomy and the ideal of finite sets'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.partialAt_iff_fin
---
## Statement

For a [converging array](alpha-triple-tails.md) $S=(S_i)$ at $x$,
write $H(S)$ and $T(S)$ for the
[infinite-intersection and hit ideals](alpha-triple-infinite.md).
Thus $I\in H(S)$ if some set converging to $x$ meets each $S_i$
for $i\in I$ in an infinite set. Membership in $T(S)$ requires
only nonempty intersections. Write $\mathrm{Fin}$ for the family
of finite subsets of $\mathbb N$.

The [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
holds at $x$ if and only if every disjoint array $S$ at $x$ with
$H(S)=\mathrm{Fin}$ admits a thinning $W$ with $T(W)=\mathrm{Fin}$.

## Proof

Both ideals contain $\mathrm{Fin}$, since the union of finitely
many converging rows converges. This also holds after thinning.

*The ideal condition gives the dichotomy.* If $H(S)$ has an
infinite member, its witness meets infinitely many rows in infinite
sets. Otherwise $H(S)=\mathrm{Fin}$. Choose $W$ with
$T(W)=\mathrm{Fin}$. A converging infinite partial transversal
of $W$ would put its infinite set of indices in $T(W)$.

*The dichotomy gives the ideal condition.* Suppose
$H(S)=\mathrm{Fin}$. No set converging to $x$ meets infinitely
many rows in infinite sets. The dichotomy supplies a thinning
$W$ with no converging infinite partial transversal. If $T(W)$
had an infinite member $I$, a converging witness would meet each
$W_i$ for $i\in I$. Choosing one point of each intersection gives
a converging infinite partial transversal, since the rows are
disjoint and every subset of a converging set converges to the
same point. Thus $T(W)=\mathrm{Fin}$. $\blacksquare$
