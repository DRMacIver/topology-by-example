---
name: 'Partitions avoiding either of two colour classes'
kind: general
concerns: {properties: [go-space, dim-at-most-one, weakly-infinite-dimensional]}
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.two_avoidable
---
## Statement

Every [GO-space](../properties/go-space.md) $X$ admits a two-colouring
with the following property. For either colour class $S$ and any disjoint
closed sets $A,B$ in $X$, there are disjoint open neighbourhoods of
$A$ and $B$ whose union contains $S$.

## Proof

Use the [two-colouring](two-colours-linear-order.md) in which
every nonempty monochromatic interval $[x,y)$ has a last point.
Fix one colour class $S$. For any $u<v$ there are disjoint open sets
$P,Q$ covering $S$ with $P$ containing all points at or below $u$ and
$Q$ all points at or above $v$. Indeed, if some $t$ between $u$ and $v$
is outside $S$, take the strict rays at $t$. Otherwise $v$ has an
immediate predecessor $b$, either $u$ itself or the last point of
$[t,v)$ for any $u<t<v$. Take the rays below $v$ and above $b$.

Mark $A$ red and $B$ blue. Split the complement of $A\cup B$ into its
maximal convex subsets, called gaps. Each is open since each of its points
has a convex neighbourhood missing $A\cup B$. Give a gap a red left
label if there are a point $x$ of the gap and an $a\in A$ with $a\le x$
and $[a,x]$ disjoint from $B$. Otherwise give it a blue left label.
The choice of $x$ is immaterial since the interval between any two
points of the gap misses both marked sets. Define a right label by
reversing the order.

If the labels agree, give the entire gap that label. Otherwise, for a
gap with at least two points, choose $u<v$ in the gap and $P,Q$ as
above. Give its points in $P$ the left label and those in $Q$ the
right label, leaving the rest unlabelled. For a singleton gap just
use the left label. All of $S$ is now labelled, and each label is
open within each gap.

At $a\in A\cup B$, take a convex neighbourhood $V$ missing the other
marked set. For $x\in V$ to the right of $a$ in a gap, the left label
of that gap agrees with the mark at $a$. This follows immediately
for a red mark. For a blue mark, a red witness would either be in
$V$ or have $a$ between it and $x$, both impossible. Likewise, if
there is a marked point of $V$ to the right of $x$, the right label
also agrees with the mark at $a$.

Thus every point of $V$ on this side with a wrong or missing label
lies in a gap containing all later points of $V$. If any such points
exist, they therefore lie in a single gap. All of them are at or above
the chosen $u$ of this gap, or at its sole point for a singleton.
Restrict $V$ to the open ray below that bound, which still contains $a$.
Doing the same on the other side gives a neighbourhood carrying only
the mark of $a$. The two sets of labelled points are the required
open neighbourhoods. $\blacksquare$
