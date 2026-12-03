---
name: Hereditarily connected and fully T₄ implies compact
kind: implication
hypotheses: [hereditarily-connected, fully-t4]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_hereditarilyConnectedSpace_of_fullyT4Space
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
[fully T₄](../properties/fully-t4.md) space is [compact](../properties/compact.md).

## Proof

If $X$ is empty, it is compact. Otherwise, fix a point $x \in X$ and let
$\mathcal{U}$ be an open cover of $X$. By the
[point-star form of full T₄](../properties/fully-t4.md), $\mathcal{U}$ has an
open point-star refinement $\mathcal{V}$.

In a hereditarily connected space, the open sets are linearly ordered by
inclusion: if two open sets $A$ and $B$ satisfied $a \in A \setminus B$ and
$b \in B \setminus A$, then $\{a\}$ and $\{b\}$ would be disjoint nonempty
relatively open sets covering the subspace $\{a, b\}$, contradicting
connectedness of $\{a, b\}$.

Now let $y \in X$ be arbitrary, and choose $V_x, V_y \in \mathcal{V}$ with
$x \in V_x$ and $y \in V_y$. One of $V_x$ and $V_y$ contains the other, so the
larger set belongs to $\mathcal{V}$ and contains both $x$ and $y$. Hence the
point-star of $x$ in $\mathcal{V}$ is all of $X$. Because $\mathcal{V}$ is a
point-star refinement of $\mathcal{U}$, this point-star lies in a single member
of $\mathcal{U}$, which therefore covers $X$ by itself. Thus $X$ is compact.
$\blacksquare$
