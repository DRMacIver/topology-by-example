---
name: 'A noncompact symmetrizable line of common limits'
kind: general
concerns:
  properties: [countable, symmetrizable, t1, frechet-urysohn, sigma-compact, countable-network, sober, well-filtered, dense-isolated-points, has-countable-dispersion-set, cardinality-c, compact, coherent, unique-sequential-limits, t2, totally-path-disconnected]
status: lean
lean: TopologyByExample.Alpha.LimitLine.witness
---
## Statement

Let $x$ be a point of a countable space $X$. Write $\mathcal I_x$
for the sets $A\subseteq X$ such that every neighbourhood of $x$
contains all but finitely many points of $A$. Suppose some
$A\in\mathcal I_x$ is infinite.

Form the [line of common limits](alpha-line-of-limits.md)
$L_x=X\sqcup\mathbb R$. A set $U$ is open if its real trace is
open in the usual topology and, whenever that trace is nonempty,
$U$ contains all but finitely many points of each member of
$\mathcal I_x$.

Then $L_x$ belongs to the class $\mathcal C$ of spaces satisfying
all the following conditions.

* The space is [symmetrizable](../properties/symmetrizable.md),
  [T₁](../properties/t1.md) and
  [Fréchet–Urysohn](../properties/frechet-urysohn.md).
* It is [σ-compact](../properties/sigma-compact.md) and noncompact,
  has a [countable network](../properties/countable-network.md) and
  has [cardinality $\mathfrak c$](../properties/cardinality-c.md).
* It is [sober](../properties/sober.md) and
  [well-filtered](../properties/well-filtered.md) and
  [fails coherence](../properties/coherent.md).
* It has [dense isolated points](../properties/dense-isolated-points.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
* It is non-Hausdorff, [fails uniqueness of sequential limits](../properties/unique-sequential-limits.md)
  and is [not totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The copy of $X$ consists of isolated points. The real line is
therefore closed. It has its usual topology, since adjoining $X$
to any real open set gives an open set of $L_x$.

*Symmetric distance.* Use the dense labelling in the
[$\alpha$-test for symmetrizable spaces](alpha-symmetrizable-test.md).
Assign to each real $r$ a set $A_r\in\mathcal I_x$ so that each
label occurs in every nonempty open interval with rational endpoints.
There are at most $\mathfrak c$ pairs of a label and such an
interval, since $X$ is countable. Well-order the pairs in order
type their cardinality and assign a fresh real in the interval to
each pair. Fewer than $\mathfrak c$ reals have been used at any
step. Give the remaining reals the empty label.

Choose an injection $i\colon X\to\mathbb N$. Use ordinary distance
on $\mathbb R$ and discrete distance on $X$. For $a\in X$ and
$r\in\mathbb R$ put
$$
 d(a,r)=d(r,a)=
 \begin{cases}
  1/(i(a)+1) & a\in A_r,\\
  1 & a\notin A_r.
 \end{cases}
$$
This symmetric distance separates points. At $a$ the ball of
radius $1/(i(a)+1)$ is a singleton. For $r\in U\cap\mathbb R$ with
$U$ open, choose $0<\varepsilon\le 1$ so that
$(r-\varepsilon,r+\varepsilon)\subseteq U\cap\mathbb R$ and
$\varepsilon\le d(r,a)$ for each of the finitely many
$a\in A_r\setminus U$. Then $B_d(r,\varepsilon)\subseteq U$.

Conversely, a set containing a ball at each of its points has
open real trace. If this is nonempty, each label occurs there.
The ball at a point with that label contains all but finitely
many points of the label by injectivity of $i$. This proves
symmetrizability and [hence T₁](symmetrizable-implies-t1.md).

*Limits and closure.* Let $r\in\mathbb R$ belong to the closure
of $S\subseteq L_x$. If $r$ belongs to the usual closure of
$S\cap\mathbb R$, take a sequence there converging to $r$.
Otherwise some $B\in\mathcal I_x$ meets $S\cap X$ infinitely.
Indeed, if every such intersection were finite, the union of
$X\setminus S$ and a real interval about $r$ missing $S$ would be
an open neighbourhood disjoint from $S$. Enumerate $B\cap S$
without repetition to get a sequence converging to $r$. All
points in the copy of $X$ are isolated, proving the Fréchet–Urysohn
property.

Every open set meeting the line contains almost all of the infinite
set $A$, so the isolated points are dense. An enumeration of $A$
without repetition converges to every real point. In particular
limits are not unique and $L_x$ is not Hausdorff.

*Compact sets and separation.* Adjoining any real point to $A$
gives a compact set, since one open set about that point leaves
only finitely many points to cover. Every subset is saturated by
T₁, as the complement of each omitted singleton is open. Using two
distinct real points gives two compact saturated sets with infinite
discrete intersection $A$. This proves failure of coherence.

An [irreducible closed set](../glossary/irreducible-closed-set.md)
meeting the isolated copy of $X$ must be a singleton, since an
isolated singleton is clopen. One lying entirely in the line must
also be a singleton, since the line is Hausdorff. This proves
sobriety, which [implies well-filteredness](sober-implies-well-filtered.md).

*Size and dispersion.* The closed real line makes $L_x$ noncompact
and contains a path from $0$ to $1$. The cardinality of $L_x$
is $\mathfrak c$ since $X$ is countable. The singletons of $X$
together with the intervals $[-n,n]$ cover $L_x$ by countably
many compact sets. Using the open intervals with rational endpoints
in place of the compact intervals gives a countable network.
Deleting $X$ and the rational points leaves the irrationals, where
a rational cut separates any two distinct points. This gives the
countable dispersion set. $\blacksquare$
