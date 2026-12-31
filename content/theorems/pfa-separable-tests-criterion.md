---
name: Under PFA, hereditarily separable finite-dimensional spaces are countably metacompact exactly when point closures are countably compact
kind: general
concerns:
  properties: [hereditarily-separable, finite-dimensional, countably-metacompact, countably-compact]
axioms: [pfa]
status: lean
lean: TopologyByExample.SeparableTests.criterion
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
A [hereditarily separable](../properties/hereditarily-separable.md),
[finite-dimensional](../properties/finite-dimensional.md) space $X$
is [countably metacompact](../properties/countably-metacompact.md)
if and only if every singleton has
[countably compact](../properties/countably-compact.md) closure.

## Proof

For necessity suppose that $\overline{\{x\}}$ has a countable open
cover with no finite subcover. Extend its members to open sets in $X$
and add the complement of the closure. In a point-finite open
refinement, each member meeting the closure contains $x$. The finitely
many such members would give a finite subcover.

Conversely, let $G_0\subseteq G_1\subseteq\cdots$ be an increasing
open cover of $X$. Call a set bounded if it lies in some $G_n$.
Every singleton closure is bounded. Suppose $X$ cannot be covered
by countably many bounded closed sets.

Take $d$ with $\dim X\le d$. Apply the
[finite intersection theorem](pfa-separable-tests-intersections.md)
to the family of bounded sets and $d+2$ open sets. We obtain countably
many tests $A$ with unbounded closure. Whenever each of $d+2$ open
sets meets every test in a set with unbounded closure, their common
intersection is nonempty.

List the pairs consisting of a test and one of $d+2$ colours, repeating
each infinitely often. We may include $X$ itself as a test. At step
$n$ choose $y_n$ in the closure of the prescribed test, outside $G_n$
and outside some $G_m$ containing the finitely many earlier point
closures. Then $\overline{\{y_n\}}$ misses $G_n$ and $G_m$ by openness.
These point closures are therefore disjoint and locally finite, since
$G_k$ misses every closure from step $k$ onwards.

The unions by colour are $d+2$ disjoint closed sets. The complements of
the unions of all but one of them cover $X$. By the dimension bound this
cover has an open shrinking that still covers $X$ and has empty common
intersection. Its members contain the respective closed sets, so they are
open expansions of them. But if $V$ is the open expansion for a colour and
$A$ a test, then $V\cap\overline A\subseteq\overline{V\cap A}$
contains $y_n$ for arbitrarily large $n$. This contradicts the
intersection property.

Thus countably many bounded closed sets $C_n$ cover $X$. Choose
$m_n$ with $C_n\subseteq G_{m_n}$. The increasing closed sets
$F_k=\bigcup\{C_n:n\le k,\ m_n\le k\}$ cover $X$ and satisfy
$F_k\subseteq G_k$. For any countable open cover $(U_n)$, take
$G_k=\bigcup_{n\le k}U_n$. The open sets
$U_n\setminus\bigcup_{k<n}F_k$ form a point-finite refinement covering
$X$. $\blacksquare$
