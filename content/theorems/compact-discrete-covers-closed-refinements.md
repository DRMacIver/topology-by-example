---
name: Closed refinements in compact $\Delta$-spaces and $\sigma$-discrete spaces
kind: general
concerns:
  properties: [compact, delta-set-space, sigma-discrete]
status: lean
lean: TopologyByExample.CompactRefinements.no_family
---
## Statement

Let $X$ be [compact](../properties/compact.md) and either a
[$\Delta$-space](../properties/delta-set-space.md) or
[$\sigma$-discrete](../properties/sigma-discrete.md).
For any nonempty family $\mathcal C$ of nonempty closed subsets of
$X$, there is a $C\in\mathcal C$ such that all members of
$\mathcal C$ contained in $C$ have a common point.

## Proof

Suppose every $C\in\mathcal C$ contains members whose intersection
is empty. By compactness finitely many suffice for each $C$.
Starting with one member and repeating this choice at each step
gives a countable family $(C_i)$ with the same property. Call $j$
a refinement of $i$ if $C_j\subseteq C_i$.

Choose nonempty closed $D_i\subseteq C_i$ with $D_j\subseteq D_i$
whenever $j$ refines $i$, minimal under coordinatewise inclusion.
The sets $C_i$ themselves give a first choice. Intersecting a chain
coordinatewise preserves all the conditions by compactness, so
Zorn's lemma applies.

Every $D_i$ is infinite. Indeed, by successive refinements of $i$
we can avoid any prescribed finite set of points. Also, if $U$ is
open and meets $D_i$, some $D_j$ with $j$ refining $i$ is contained
in $U$. Otherwise we could remove $U$ from every $D_j$ for which
$j$ refines $i$, preserving all the conditions while shrinking $D_i$.

It suffices to cover $X$ by countably many sets $A_n$ such that
each $D_i$ contains some $D_j$ disjoint from $A_n$, for each $n$.
We could then choose a decreasing sequence of nonempty closed
sets $D_j$ avoiding the $A_n$ in turn, contrary to compactness.

In the $\sigma$-discrete case, take the $A_n$ discrete. If $D_i$
meets $A_n$ at $x$, take an open neighbourhood of $x$ meeting
$A_n$ only there. Shrink to a $D_j$ inside this neighbourhood,
then refine once more to avoid $x$.

In the $\Delta$ case, choose $f:X\to\mathbb N$ unbounded on every
$D_i$. Enumerate the pairs $(i,n)$, choosing a fresh point of $D_i$
at each step and assigning it the value $n$. Give any remaining
points value zero. Take a [majorant](delta-set-space-majorants.md)
$g$ of $f$ with closed sublevel sets $A_n=\{x:g(x)\leq n\}$.
Their complements are open and meet every $D_i$, so again each
$D_i$ contains a $D_j$ missing $A_n$. $\blacksquare$
