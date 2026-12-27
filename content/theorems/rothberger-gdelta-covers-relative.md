---
name: Countable selections from $G_\delta$ covers on compact subsets
kind: general
concerns: {properties: [rothberger, compact, sigma-relatively-compact]}
status: lean
lean: TopologyByExample.GDeltaCover.countablyCovered_of_small
---
## Statement

Let $X$ be a [Rothberger](../properties/rothberger.md) space. Suppose $K\subseteq X$ can be covered
by finitely many members of each countable open cover of $X$.
Then every cover of $X$ by $G_\delta$ sets has a countable
subfamily covering $K$. In particular this holds for every
[compact](../properties/compact.md) subset $K$.

## Proof

Fix a $G_\delta$ cover $\mathcal G$ and call a set small
if it lies in the union of countably many members of $\mathcal G$.
Countable unions of small sets are small. Suppose $K$ is not small.

Use the subsets $A\subseteq K$ that are not small as states,
starting with $K$. At any such state and for every point $x\in X$,
some open neighbourhood $U$ of $x$ leaves $A\setminus U$ not small.
Indeed, choose $\bigcap_n U_n\in\mathcal G$ containing $x$ with the
$U_n$ open. The sets $A\setminus U_n$ cannot all be small since
together with $\bigcap_n U_n$ they cover $A$.

These neighbourhoods form an open cover of $X$.
Thin it to a countable one by applying the Rothberger property
to the constant sequence of this cover. A choice of $U$ changes
the state to $A\setminus U$.
By [adaptive selection](adaptive-open-cover-selection.md),
some sequence of choices covers $X$. Finitely many of those
choices cover $K$. Passing to the state after the last of them
leaves the empty set, which is small, a contradiction. $\blacksquare$
