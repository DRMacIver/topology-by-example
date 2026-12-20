---
name: Point stabilizers when the whole group fixes a cut point
kind: general
concerns:
  properties: [has-cut-point, has-isolated-point, finitely-many-orbits, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.CutStabilizers.of_fixed
---
## Statement

Suppose $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
and [no isolated points](../properties/has-isolated-point.md).
If some [cut point](../properties/has-cut-point.md) $p$ is fixed by every
homeomorphism of $X$, then $X$ has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Suppose only the identity fixes $x$. In a separation of
$X\setminus\{p\}$ choose a nonempty side $A$ missing $x$.
Both sides are open in $X$. Indeed, if either open representative
contains $p$, the two representatives cover $X$ and meet by connectedness.
Their intersection would be the open singleton $\{p\}$.

Let $h$ be a homeomorphism of $X$. We claim that
$y,h(y)\in A$ implies $h^2(y)\in A$. Otherwise
$$
D=\{y\in A:h(y)\in A,\ h^2(y)\notin A\}
$$
is nonempty. The sets $D$ and $h[D]$ are disjoint subsets of $A$,
clopen in $X\setminus\{p\}$ because $h$ fixes $p$. Exchange them by
$h$ on $D$ and $h^{-1}$ on $h[D]$, fixing all other points.
This involution is continuous, since the three formulas agree at $p$,
the only possible boundary point. It fixes $x$ and moves every point
of $D$, a contradiction.

Applying the claim to $h$ and $h^{-1}$ shows that
$E=A\cap h^{-1}[A]$ satisfies $h[E]=E$. Acting by $h$ on $E$
and fixing its complement again gives a homeomorphism, by the same
boundary argument for this map and its inverse. It fixes $x$, so $h$
fixes $E$ pointwise. Thus $A$ meets each orbit at most once.

In particular $A$ is finite. In a minimal nonempty open subset of $A$
all points are topologically indistinguishable, so exchanging any two
of them gives a homeomorphism of $X$. The subset must be a singleton,
contrary to the absence of isolated points. $\blacksquare$
