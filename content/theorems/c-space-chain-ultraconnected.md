---
name: Connected C-spaces with linearly preordered point closures are ultraconnected
kind: general
concerns: {properties: [connected, c-space, ultraconnected]}
status: lean
lean: TopologyByExample.StrongLocalTree.ultraconnected_of_chains
---
## Statement

Let $X$ be a [connected](../properties/connected.md)
[$C$-space](../properties/c-space.md). Write $x\le y$ if
$x\in\overline{\{y\}}$. Suppose any two points below a common point
are comparable. Then $X$ is [ultraconnected](../properties/ultraconnected.md).

## Proof

Relate two points if they have a common lower bound. The relation is
reflexive and symmetric. For transitivity, suppose $a\le p,q$ and
$b\le q,r$. Both $a$ and $b$ lie below $q$, so one lies below the other
and is therefore a lower bound of $p$ and $r$.

Each equivalence class is open. Indeed, for each $q\in X$ there is
some $b$ such that $q$ belongs to the interior of the principal upper
set $\uparrow b=\{t:b\le t\}$. All points of $\uparrow b$ are related
to $q$. Thus we have a partition into open sets. By connectedness any
two points belong to the same class, so their closures meet. $\blacksquare$
