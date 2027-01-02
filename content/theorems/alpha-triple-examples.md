---
name: 'A nonmeagre cofinite ideal can already rule out $\alpha_{1.5}$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, countable, t2, almost-discrete]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Triple.nonmeagre_obstruction
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a [triple of row ideals](alpha-triple-tests.md) $(B,H,T)$
that fails the test for [$\alpha_{1.5}$](../properties/alpha-1-5.md)
even though $B$ is [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
in Cantor space and $H,T$ are full.

This triple is displayed at the unique nonisolated point of a
[countable](../properties/countable.md) [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space with
[$\alpha_2$](../properties/alpha-2.md) and without $\alpha_{1.5}$.
Its [countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Identify $\mathbb N^2$ with $\mathbb N$ and represent subsets by
their characteristic functions. For a proper ideal $D$ containing
all finite sets, put
$$
 J(D)=\{A\subseteq\mathbb N^2:A_i\in D\text{ for all but finitely many }i\},
 \qquad A_i=\{j:(i,j)\in A\}.
$$
It is an ideal. It is tall since every set with finite sections belongs
to it, as does every set supported on one column. The whole columns
belong to $J(D)$ but no infinite union of them does.

*The cofinite example.* Take $D$ to be the ideal of sets outside a
[free ultrafilter](../glossary/filter-and-ultrafilter.md).
The union of either the even or the odd terms of a disjoint sequence
belongs to $D$, since these two unions are disjoint. Hence by
[diagonalisation in the product](alpha-triple-columns.md),
every disjoint sequence of finite sets has an infinite subunion
in $\prod_i D$, and therefore in $J(D)$.

This forces nonmeagreness. Indeed, suppose a hereditary family with
this finite-block property were covered by an increasing sequence
of closed nowhere dense sets $K_n$ in Cantor space. Construct successive
nonempty finite intervals with a binary word on the $n$th interval
such that every point matching that word avoids $K_n$. To do so,
run through all prefixes preceding the interval. For each prefix
extend the word so far to a cylinder disjoint from $K_n$ using
nowhere density. Later extensions preserve that disjointness.
Choose an infinite subunion of the intervals belonging to the family.
On the chosen intervals follow the prescribed words and put zero
elsewhere. By heredity this point belongs to the family, yet it
avoids arbitrarily late $K_n$ and hence their union.

Now take $B=J(D)$ and $H,T$ full. The whole columns obstruct disjoint
subunions in $B$, so the triple fails the test for $\alpha_{1.5}$
despite passing the test for $\alpha_2$. In particular it cannot
occur at any $\alpha_{1.5}$ point. The
[realisation theorem](alpha-triple-realization.md) gives the stated
space, including the conclusion about its power since $T$ is tall.
$\blacksquare$

## Equal tall ideals

Under the same assumption, three equal tall ideals can occur at an
[$\alpha_4$](../properties/alpha-4.md) point while failing the test
for [$\alpha_3$](../properties/alpha-3.md).

Take $D$ to be the finite sets and $B=H=T=J(D)$. No $T$-set meets
infinitely many whole columns in infinite sets. Thus the triple
cannot occur at any $\alpha_3$ point. The same realisation theorem
gives a countable Hausdorff almost discrete Fréchet–Urysohn space
with this triple at its nonisolated point, with $\alpha_4$ and
with strongly Fréchet–Urysohn countable power.
$\blacksquare$
