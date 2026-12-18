---
name: Closed specializations suffice for the Menger D-space theorem
kind: general
concerns:
  properties: [menger, van-douwen-d-space, has-closed-point]
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_menger_closedPoints
---
## Statement

Let $X$ be [Menger](../properties/menger.md). Suppose that the closure of
each singleton contains a [closed point](../properties/has-closed-point.md).
Then $X$ is a [D-space](../properties/van-douwen-d-space.md) in the sense
of van Douwen.

## Proof

Write $Z$ for the subspace of closed points. For every $x\in X$ choose
$z\in Z\cap\overline{\{x\}}$. Every open neighbourhood of $z$ contains
$x$. Thus any family of open sets in $X$ covering $Z$ covers all of $X$.

First, $Z$ is Menger. For each open cover of $Z$ in a sequence, take all
open subsets of $X$ whose traces on $Z$ belong to that cover. These give
a sequence of open covers of $X$. Finite selections covering $X$ restrict
to finite selections covering $Z$.

The space $Z$ is [T₁](../properties/t1.md), so it is a
[D-space](t1-menger-implies-van-douwen-d-space.md). Given a neighbourhood
assignment on $X$, restrict it to $Z$. Choose a closed discrete subset
$D$ of $Z$ whose assigned neighbourhoods cover $Z$. The original
neighbourhoods at these same points cover $X$.

It remains to see that $D$ is closed in $X$. Take $x\notin D$ and choose
$z$ as above. Since $D$ is closed discrete in $Z$, there is an open
neighbourhood $U$ of $z$ in $X$ with $U\cap D\subseteq\{z\}$. It contains
$x$. If $z\in D$, remove the closed singleton $\{z\}$ from $U$. In either
case we have an open neighbourhood of $x$ disjoint from $D$. $\blacksquare$
