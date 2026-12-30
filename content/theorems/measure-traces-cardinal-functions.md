---
name: 'Cardinal functions of positive measurable refinements'
kind: general
concerns:
  properties: [weight-at-most-c, cardinality-c, closed-discrete-continuum, countably-many-open-sets, countably-many-regular-open-sets]
status: lean
lean: TopologyByExample.MeasureInterval.fullSize
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md)
of a Lebesgue measurable set of positive finite measure. Then
$$
|X|=e(X)=s(X)=hd(X)=hL(X)=L(X)=nw(X)=w(X)=\mathfrak c.
$$
Here $e,s,hd,hL,L,nw,w$ denote extent, spread, hereditary density,
hereditary Lindelöf degree, Lindelöf degree, network weight and
weight. The space has $\mathfrak c$ clopen sets and $\mathfrak c$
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
