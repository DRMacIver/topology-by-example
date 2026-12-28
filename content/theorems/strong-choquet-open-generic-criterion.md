---
name: A strong Choquet strategy from generic points of open sets
kind: general
concerns: {properties: [strongly-choquet, has-generic-point]}
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_open_generic
---
## Statement

Suppose each nonempty closed subspace of $X$ contains a nonempty
relatively open set with a [generic point](../properties/has-generic-point.md).
Then $X$ is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

Call an open set $G$ good if we can assign to every $x\in G$ a
neighbourhood $V(x)\subseteq G$ so that for each nonempty $S\subseteq G$
there are $x\in S$ and $p\in X$ with
$$
S\cap V(x)\subseteq\overline{\{p\}}.
$$

The union of all good open sets is good. To see this, fix an assignment
on each of them and well-order the sets. At a point of their union
use the assignment from the first set containing it. For any nonempty
$S$ in the union, take the first good set $G$ meeting $S$. Apply its
condition to $S\cap G$. Every point there uses the assignment from $G$,
and the assigned neighbourhood lies in $G$, so the same witnesses
work for $S$.

Write $A$ for this union. If its complement is nonempty, take an
open $W$ whose trace on $X\setminus A$ is nonempty with a generic
point $p$. Extend the assignment to $A\cup W$ by assigning $W$ itself
to each new point. For a set $S$ meeting $A$, apply the old condition
to $S\cap A$. Otherwise $S\subseteq W\setminus A$ and every point
of $S$ lies in $\overline{\{p\}}$. Thus $A\cup W$ is good,
contradicting the definition of $A$.

We now have an assignment on $X$. To a point $x$ marked in $U$,
reply with $U\cap\operatorname{int}V(x)$. Apply the condition to
the set of all marked points, obtaining a mark $x$ and a point $p$.
Each later mark lies in $V(x)$, hence belongs to $\overline{\{p\}}$.
Therefore every later open move contains $p$, and so do the earlier
ones by nesting. $\blacksquare$
