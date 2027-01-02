---
name: 'Three cardinal values determine the whole of Cichoń’s diagram'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.diagram
---
## Statement

Suppose the continuum is $\aleph_2$ and the
[uniformity](../axioms/meagre-uniformity-aleph-one.md) and
[covering number](../axioms/meagre-covering-aleph-one.md) of the
meagre ideal satisfy
$$
 \operatorname{non}(\mathcal M)=\aleph_1<\operatorname{cov}(\mathcal M).
$$
Then
$$
\begin{aligned}
 \operatorname{add}(\mathcal M)&=\operatorname{non}(\mathcal M)
 =\operatorname{add}(\mathcal N)=\operatorname{cov}(\mathcal N)=\aleph_1,\\
 \mathfrak b&=\mathfrak p=\mathfrak t=\mathfrak h=\mathfrak s=\aleph_1,\\
 \operatorname{cov}(\mathcal M)&=\operatorname{cof}(\mathcal M)
 =\operatorname{non}(\mathcal N)=\operatorname{cof}(\mathcal N)=\aleph_2,\\
 \mathfrak d&=\mathfrak r=\mathfrak c=\aleph_2 .
\end{aligned}
$$

Here $\mathcal M$ is the ideal of meagre sets in Baire space
and $\mathcal N$ the ideal of Lebesgue null sets on the real line.
For each ideal, $\operatorname{add}$ is the least size of a subfamily
whose union is outside the ideal, $\operatorname{cov}$ the least size
of a cover by members, $\operatorname{non}$ the least size of a set
outside the ideal and $\operatorname{cof}$ the least size of a
subfamily cofinal under inclusion.

Use the usual [cardinals of splitting and eventual domination](bounding-dominating-splitting-numbers.md)
and the [pseudo-intersection](../axioms/pseudo-intersection-number-continuum.md),
[tower](../axioms/tower-number-aleph-one.md) and
[distributivity](alpha-half-products-below-distributivity.md) numbers.
The reaping number $\mathfrak r$ is the least size of a family of
infinite sets of integers which no single set splits.

## Proof

*The category bounds.* The
[bounding number](meagre-uniformity-aleph-one-implies-bounding-number-aleph-one.md)
and [splitting number](splitting-number-le-meagre-uniformity.md)
are $\aleph_1$. As for the lower four values in the proof of the [cardinal calculation for small splitting](transversal-reading-cardinals.md),
this puts $\mathfrak p,\mathfrak t,\mathfrak h$ at $\aleph_1$.
Since $\mathfrak c=\aleph_2$ the hypothesis on covering gives
$\operatorname{cov}(\mathcal M)=\aleph_2$. Every eventually bounded
family in Baire space is meagre. Indeed, for a fixed bound and a
fixed starting index the inequalities define a closed nowhere dense
set. Hence $\mathfrak d=\aleph_2$. For each fixed infinite set $A$
of integers, the functions $f$ for which
$\{n\mid f(n)=0\}$ splits $A$ form a comeagre set. Beyond each
cutoff a finite extension can set one new value on $A$ to zero and
another to one. Fewer than $\operatorname{cov}(\mathcal M)$ such
requirements have a common solution. This gives
$\mathfrak r=\aleph_2$.

*Crossing from category to measure.* The category numbers are
unchanged on passing to the real line. The irrationals form a
dense $G_\delta$ [homeomorphic to Baire space](../spaces/baire-space/results/irrationals.md), and the omitted set
is countable. A set meagre in this dense subspace remains meagre
in the line by taking closures of nowhere dense sets. Intersecting
an ambient nowhere dense set with the dense subspace also preserves
nowhere density.

Write $\mathbb R=M\cup N$ with $M$ meagre and $N$ null. For
example, intersect dense open sets of measures tending to zero
to obtain $N$, using small intervals around the rationals.
If $A$ is nonmeagre, its translates $a+N$ for $a\in A$ cover
the line. A missed $x$ would give $A\subseteq x-M$. Likewise if
$A$ is non-null the translates $a+M$ cover the line since
$A$ cannot be contained in $x-N$. Consequently
$$
 \operatorname{cov}(\mathcal N)\le\operatorname{non}(\mathcal M),
 \qquad
 \operatorname{cov}(\mathcal M)\le\operatorname{non}(\mathcal N).
$$
These give the two claimed middle values for $\mathcal N$.

*The endpoints.* For either ideal the additivity is at least
$\aleph_1$ by countable closure. It is bounded by the covering
number and by the uniformity, using a cover and the singletons
of a positive set respectively. A cofinal family covers since
it must contain each singleton in some member. Choosing one
point outside each member gives a positive set, since no member
contains all the chosen points. Thus cofinality is at least the
larger of covering number and uniformity. It is at most
$\mathfrak c$ since a countable base gives at most $\mathfrak c$ open
and closed sets and hence at most $\mathfrak c$ sequences of either kind. Use countable unions of closed nowhere
dense sets for $\mathcal M$ and intersections of open covers of
arbitrarily small measure for $\mathcal N$. $\blacksquare$

## Applications

Even at these fixed cardinal values two hypotheses distinguish
[ten from eleven joint profiles](alpha-bounds-spectrum.md),
[the existence of a large family with a common interval partition for each test](alpha-interval-models.md)
and [the possible sizes of compactified branch spaces](alpha-branch-tower-comparison.md).
