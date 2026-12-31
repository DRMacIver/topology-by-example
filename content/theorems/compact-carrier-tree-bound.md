---
name: 'Sequential compactness below $2^{\mathfrak t}$'
kind: general
concerns:
  properties: [compact, totally-countably-compact, sequentially-compact]
status: lean
lean: TopologyByExample.CompactSplitting.tower_sequential
---
## Statement

Every [compact](../properties/compact.md) space $X$ with
$|X|<2^{\mathfrak t}$ is [sequentially compact](../properties/sequentially-compact.md),
where $\mathfrak t$ is the [tower number](../axioms/tower-number-aleph-one.md).
No separation hypothesis is needed.

## Proof

Suppose $(x_n)$ has no convergent subsequence. A closed set $F$ **carries**
an infinite $A\subseteq\mathbb N$ if each open set containing $F$ contains
$x_n$ for all but finitely many $n\in A$. In particular $F$ is nonempty.
The [splitting lemma](compact-cardinality-less-than-c-implies-sequentially-compact.md)
applied to the subsequence indexed by $A$ gives disjoint closed subsets of
$F$, each carrying an infinite subset of $A$. Keeping these indices is what
lets us continue the construction beyond the first countably many steps.

Build a binary tree of height $\mathfrak t$. Along any branch let the
closed sets decrease by inclusion and the index sets decrease strictly
modulo finite sets. Suppose a branch has been built up to a stage
$\lambda<\mathfrak t$, with pairs $(F_\xi,A_\xi)$ for $\xi<\lambda$.
By the definition of $\mathfrak t$ there is an infinite $P$ almost contained
in each $A_\xi$. Take an infinite $Q\subset P$ with $P\setminus Q$ infinite.
Thus $Q$ is strictly below each $A_\xi$ modulo finite sets.

The closed set $F=\bigcap_{\xi<\lambda} F_\xi$ carries $Q$. Indeed,
if $\lambda>0$ and $U$ is an open set containing $F$, then some $F_\xi$
is contained in $U$. Otherwise the decreasing closed sets
$F_\xi\setminus U$ would have a common point by compactness. Now use
that $F_\xi$ carries $A_\xi$ and $Q\setminus A_\xi$ is finite. For the
empty history take $F=X$. Split $F$ on the indices $Q$ to get the two
children, making this choice once for each history.

Each full branch has a point common to all its closed sets by compactness.
Branches with different bits at their first disagreement have disjoint
closed sets at that stage. Hence there are at least $2^{\mathfrak t}$
distinct points. $\blacksquare$
