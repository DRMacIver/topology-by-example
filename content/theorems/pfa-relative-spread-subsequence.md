---
name: Convergent subsequences from relative compactness in finite dimension under PFA
kind: general
concerns:
  properties: [finite-dimensional, lindelof, countable-spread, countable-tightness, sequentially-compact]
axioms: [pfa]
status: lean
lean: TopologyByExample.RelativeSpread.subsequence
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be
[finite-dimensional](../properties/finite-dimensional.md) and
[Lindelöf](../properties/lindelof.md), with compact point closures.
Suppose either that $X$ has [countable spread](../properties/countable-spread.md),
or that $X$ has [countable tightness](../properties/countable-tightness.md)
and [$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).

If each open cover of $X$ has a finite subfamily covering the range of
$f\colon\mathbb N\to X$, then $f$ has a subsequence converging in $X$.

## Proof

For an [ultrafilter](../glossary/filter-and-ultrafilter.md) $p$ on the
indices, write $L_p$ for the set of limits of $f$ along $p$. It is nonempty.
Otherwise each point has an open neighbourhood whose inverse image misses
a member of $p$. No finitely many such neighbourhoods cover the range.
Moreover $L_p$ is [compact](finite-dimensional-compact-filter-limits.md).

### Refining closed transversals

A condition consists of a proper countably generated filter $\mathcal F$
on $\mathbb N$ containing the cofinite sets, and a closed set $T$ minimal
for meeting every $L_p$ with $p\supseteq\mathcal F$. Such sets $T$ exist
by Zorn's lemma, since the intersection of a decreasing chain of closed
transversals still meets each compact $L_p$. A refinement extends the
filter and shrinks the closed set.

Any nonempty family of at most $\aleph_1$ conditions directed towards
refinements has a common refinement. The union of their countable
filter bases has all finite intersections infinite. By
[Martin's Axiom for $\aleph_1$](pfa-implies-ma-aleph-one.md), take
[an infinite set](ma-aleph-one-pseudointersection.md) almost contained
in each basis member. Adjoin this set to the cofinite filter. For every
ultrafilter extending the resulting filter, $L_p$ meets the intersection
of the old closed sets by compactness and directedness. Minimize inside
this intersection.

If an open $U$ meets $T$, we may refine so that the new closed set lies
in $U$. By minimality some $p\supseteq\mathcal F$ has
$L_p\cap(T\setminus U)=\varnothing$. Cover $T\setminus U$ by countably
many open sets $V_i$ with $f^{-1}[V_i]\notin p$, using Lindelöfness.
Adjoin the complements of these inverse images to $\mathcal F$.
The new filter is proper since $p$ extends it. For each ultrafilter $q$
extending it, $L_q$ misses all $V_i$. Thus we can minimize inside
$T\setminus\bigcup_i V_i$.

Suppose no subsequence converges. For each $x\in T$ we can refine away
from an open neighbourhood $U$ of $x$. Indeed, if every such $U$ has
$f^{-1}[U]\in\mathcal F$, choose strictly increasing indices eventually
in each member of a countable filter base by taking successive finite
intersections. This gives convergence to $x$. So for some $U$ we may
adjoin the complement of $f^{-1}[U]$ to $\mathcal F$ and minimize inside
$T\setminus U$.

### Simultaneous limits

Given a subspace $A$ containing the closed set of a condition, some
refinement has no two points of its closed set separated by disjoint
neighbourhoods in $A$.

For countable spread, suppose otherwise. At each stage $\alpha<\omega_1$
take a common refinement of the original and all earlier conditions.
Choose two points of its closed set with disjoint relatively open
neighbourhoods $U_\alpha,V_\alpha$ in $A$. Refine into $V_\alpha$ by
using an open set of $X$ inducing it. Then the first point at each later
stage misses the closure of $U_\alpha$ in $A$. This contradicts
[almost hereditary Lindelöfness](pfa-countable-spread-almost-hereditarily-lindelof.md)
of $A$, since a countable subfamily of the $U_\alpha$ has closures
covering their union and its indices are bounded.

For countable tightness and $\mathfrak c=\aleph_2$, apply the
[relative separation argument](pfa-pseudoradial-many-limits.md) to the
identity of $X$, with $T$ as the closed set of each condition. The
[recursion and large set argument](pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md)
use compactness of the domain only to find a point in the closure of
every tail of an $\omega_1$-sequence. Lindelöfness suffices. Otherwise
the complements of the tail closures have a countable subcover, which
misses every term beyond its indices.

Now start with the filter $\mathcal G=\{X\}$ on $X$ and any condition.
Maintain that every point of $T$ is a cluster point of $\mathcal G$.
Take $A$ to be the set of all these cluster points of $\mathcal G$
in $X$ and refine as above. Choose $x_n$ in the new closed set minimal
for specialisation. Such points exist in any nonempty closed set.
Inside the compact closure of one of its points choose a minimal
nonempty closed subset by Zorn's lemma. It is the closure of each
of its points.

Adjoin the neighbourhoods of $x_n$ to $\mathcal G$. All points of
the current closed set remain cluster points. Indeed, open
neighbourhoods of any such point and of $x_n$ intersect in a point
of $A$, so their intersection meets every old filter member. Refine
the condition away from some neighbourhood of $x_n$ and repeat.

The union of the filters $\mathcal G$ is proper and converges to
each $x_n$. Their point closures are pairwise disjoint, since two
intersecting minimal point closures coincide, whereas each $x_n$ has
a neighbourhood missing all later terms. Let $\dim X\le d$. The complements
of the unions of all but one of the first $d+2$ closures cover $X$. An
open shrinking that still covers $X$ has the $i$th closure in its $i$th
member, so all its members belong to the limit filter and have a common
point. This contradicts the dimension bound.
$\blacksquare$
