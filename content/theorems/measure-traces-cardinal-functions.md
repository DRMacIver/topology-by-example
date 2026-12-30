---
name: Cardinal functions of measure refinements of positive measure
kind: general
concerns:
  properties: [weight-at-most-c, cardinality-c, closed-discrete-continuum, countably-many-open-sets, countably-many-regular-open-sets]
status: lean
lean: TopologyByExample.MeasureInterval.fullSize
references:
  - {source: tall-1976-density-topology, locator: "Theorem 4.10, p. 283", note: "spread, weight and Lindelöf number of the density topology"}
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md)
of a Lebesgue measurable set of positive finite measure. Then
$$
|X|=e(X)=s(X)=hd(X)=hL(X)=L(X)=nw(X)=w(X)=\mathfrak c.
$$
Here $w$ and $nw$ are the least sizes of a base and of a
[network](../glossary/network-and-pi-base.md). The Lindelöf degree $L$
is the least $\kappa$ such that every open cover has a subcover of
size at most $\kappa$. The extent $e$ and the spread $s$ are the
suprema of the sizes of closed discrete and of discrete subspaces.
The hereditary density $hd$ and hereditary Lindelöf degree $hL$ are
the suprema of the densities and Lindelöf degrees of the subspaces.
The space has $\mathfrak c$ clopen sets and $\mathfrak c$
regular open sets, but $2^{\mathfrak c}$ open sets.

## Proof

The space loses only a null set of points in its construction.
It therefore contains a positive-measure Borel set. Inside that set
take a [null set of size $\mathfrak c$](standard-borel-null-continuum.md).
This set $D$ is [closed and discrete](measure-traces-null.md) in $X$.
Since $X\subseteq\mathbb R$ this also gives $|X|=\mathfrak c$.
Every subset of $D$ is relatively open, so the traces on $D$ already
give $2^{\mathfrak c}$ distinct open sets, the largest possible
number on $X$.

The set $D$ witnesses $e(X),s(X)\geq\mathfrak c$. Its density and
Lindelöf degree are both $\mathfrak c$. The cover by $X\setminus D$
and one open neighbourhood per point isolating it from the rest of
$D$ forces $L(X)\geq\mathfrak c$. A network must contain distinct
members separating the points of $D$ in the same way.

The [clopen algebra bound](measure-traces-clopen-algebra.md)
gives a clopen base with at most $\mathfrak c$ members and at most
$\mathfrak c$ regular open sets. Every subspace inherits this
weight bound. A base bounds density by selecting one point from
each nonempty basic set, and bounds Lindelöf degree by choosing
one cover member for each basic set lying inside some member.
This gives all the upper bounds. Since $w(X)\geq nw(X)$ and the
clopen sets form a base, the bounds on both algebras are attained. $\blacksquare$
