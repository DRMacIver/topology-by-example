---
name: Scott topology
aliases: [Scott-open set, Scott-open, Scott space]
topics: [order-and-domain]
summary: The topology on a preordered or partially ordered set whose open sets are upward-closed and inaccessible by directed suprema.
---
## Definition

Let $(P, \le)$ be a preordered or partially ordered set. A subset $U \subseteq P$ is **Scott-open** if it satisfies two conditions:

1. $U$ is an [upper set](specialisation-preorder.md): whenever $x \in U$ and $x \le y$, also $y \in U$.
2. $U$ is *inaccessible by directed suprema*: whenever $D \subseteq P$ is a nonempty [directed](dcpo.md) subset that has a least upper bound $\sup D \in U$, the intersection $D \cap U$ is nonempty.

The Scott-open subsets of $P$ form a topology on $P$, called the **Scott topology** $\sigma(P)$. It is closed under arbitrary unions directly from the two conditions, and under finite intersections because if $D$ is directed and meets two upper sets $U$ and $V$ at $d_1 \in D \cap U$ and $d_2 \in D \cap V$, then an upper bound $d \in D$ of $d_1$ and $d_2$ lies in $D \cap U \cap V$.

The closed sets of $\sigma(P)$ are the lower sets closed under taking existing suprema of nonempty directed subsets. The [specialisation preorder](specialisation-preorder.md) of $(P, \sigma(P))$ recovers $\le$.

## Relation to topological properties and examples

A topological space $X$ has the property of [having the Scott topology](../properties/scott.md) if its topology coincides with the Scott topology of its own specialisation preorder. When $P$ is a [dcpo](dcpo.md), $(P, \sigma(P))$ is always a [$d$-space](../properties/d-space.md), though it need not be [sober](../properties/sober.md), as shown by [Johnstone's non-sober dcpo](../spaces/johnstone-dcpo/index.md) and [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md).

A function $f : P \to Q$ between posets is continuous for their Scott topologies if and only if it is *Scott-continuous*, meaning order-preserving and preserving all existing suprema of nonempty directed subsets. Simple examples include the [Scott topology on $\omega + 1$](../spaces/nat-top-scott/index.md) and the [Sierpiński space](../spaces/sierpinski-space/index.md) (the Scott topology on the two-element chain).
