---
name: 'Collapsing one convergent sequence can destroy $\alpha_2$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, compact, t2, pseudonormal, strongly-frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.tower_quotient
---
## Statement

Suppose $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
with the [tower](../axioms/tower-number-aleph-one.md),
[bounding](../axioms/bounding-number-aleph-one.md) and
[dominating](../axioms/dominating-number-aleph-one.md) numbers.
There exist $Y\subseteq X\subseteq 2^{\mathbb N}$ with
$|X|=\mathfrak b$ and a closed continuous surjection
$q:K(X)\to K(Y)$ between
[compactified branch spaces](alpha-branch-classification.md)
with $q(\infty)=\infty$. The fibre over $\infty$ is homeomorphic
to a convergent sequence with its limit. Every other fibre is
a singleton.

* $K(X)$ has [$\alpha_2$](../properties/alpha-2.md) and fails
  [$\alpha_{1.5}$](../properties/alpha-1-5.md).
* $K(Y)$ has [$\alpha_3$](../properties/alpha-3.md) and fails
  $\alpha_2$.
* The puncture of $K(Y)$ is [pseudonormal](../properties/pseudonormal.md).
  The puncture of $K(X)$ fails pseudonormality.

## Proof

Take infinite sets $S_i\subseteq\mathbb N$ for $i<\mathfrak b$
[decreasing modulo finite sets with unbounded increasing enumerations](unbounded-almost-decreasing-enumerations.md).
Regard them as binary sequences and put
$$
Y=\{S_i:i<\mathfrak b\},\qquad
X=Y\cup\mathrm{Fin},
$$
where $\mathrm{Fin}$ consists of all finite sets of integers.
The unbounded enumerations require at least $\mathfrak b$
distinct supports. Hence $|Y|=|X|=\mathfrak b$.

The [interval selection argument](tower-gamma-example.md) yields
[$S_1(\Gamma,\Gamma)$](selection-principles.md) for $X$.
Indeed, after choosing a support missing infinitely many of the
prescribed intervals, one needs only that there are fewer than
$\mathfrak b$ earlier indices and that all later supports are
almost contained in this one. Hence the
[closed membership test](alpha-gamma-closed-tests.md) gives
$\alpha_2$ for $K(X)$.

For $Y$, the [missing-path test](alpha-branch-two.md) against
$\mathrm{Fin}$ would [bound its increasing enumerations](alpha-branch-relabelling.md).
Thus $K(Y)$ fails $\alpha_2$, and like every such compactum has
[$\alpha_3$](alpha-branch-classification.md). The [deletion criterion](alpha-branch-deletions.md)
now gives failure of $\alpha_{1.5}$ on $K(X)$ and failure of
pseudonormality on its puncture. The [quotient deleting these
tips](alpha-branch-delete-quotient.md) gives the map asserted.

It remains to see that $Y$ is a [$\lambda$-set](psi-branches-pseudonormal.md).
The empty subset is $G_\delta$. List any nonempty countable
subset of $Y$ as $\{z_n:n\in\mathbb N\}$, with repetitions if finite.
There is $i$ such that $z_n\setminus S_i$ is infinite for every
$n$. Otherwise each $S_i$ almost contains some $z_n$, so its
increasing enumeration is bounded by a finite shift of the
enumeration of $z_n$. The countably many possible shifted
enumerations have a common eventual bound, a contradiction.

The $G_\delta$ of supports containing infinitely many integers
outside $S_i$ contains all $z_n$ and misses every $S_j$ for $j\ge i$.
The earlier labels are fewer than $\mathfrak b$, so
[all their Borel images are bounded](bounding-dominating-splitting-numbers.md)
and every countable subset is a relative
[$G_\delta$](lower-semicontinuous-borel-bounds.md).
Intersecting the two tests cuts out exactly the $z_n$ in $Y$.
$\blacksquare$

## Consequences

Both compacta are Hausdorff and
[strongly Fréchet–Urysohn](psi-branches-compact-strong.md).
Thus the conclusion of the
[descent theorem for $\alpha_2$](alpha-closed-map-descent.md)
can fail when a single fibre contains countably infinitely many
non-isolated points of the domain, namely the deleted tips
and $\infty$.

The labels $X$ give $\alpha_2$ for every family with
[closed memberships](alpha-gamma-closed-tests.md), including the
branches of every continuous image in Cantor space. Yet some
family with [open memberships](alpha-open-tests.md) fails
[$\alpha_4$](../properties/alpha-4.md), since $K(X)$ fails
$\alpha_{1.5}$.
