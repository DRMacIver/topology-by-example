---
name: Sheets glued along extreme points of a convex set are path connected
kind: general
status: lean
lean: TopologyByExample.SeamedSheets.pathConnectedSpace
---
## Statement

Let $K$ be a convex subset of a real topological vector space, and let $A$ be a nonempty set of extreme points of $K$. Then the [sheets over $K$ glued along $A$](../glossary/sheets-glued-along-a-set.md), with a nonempty set of labels, are [path connected](../properties/path-connected.md).

## Proof

Let $S$ be the space of sheets and let $a\in A$. We show that every point $r\in S$ with $r\neq a$ is joined to $a$ by a path. Then $\pi(r)\neq a$, since $a$ is the only point of $S$ over $a$. For $t\in[0,1]$ let $g(t)=(1-t)\pi(r)+ta$, a point of $K$. For $0<t<1$ this point is not an extreme point of $K$, so $g(t)\notin A$. Let $l$ be the label of $r$, or any label if $r$ lies on the seam. Let $\gamma(0)=r$, $\gamma(1)=a$ and $\gamma(t)=(g(t),l)$ for $0<t<1$.

The map $\gamma$ is continuous. If $\gamma(t)$ lies on the seam, then the sets $\pi^{-1}(V)$ form a neighbourhood base at $\gamma(t)$, and $\pi\circ\gamma=g$ is continuous. Otherwise $\gamma(s)$ has the label $l$ for all $s$ near $t$, and the continuity of $g$ again suffices. $\blacksquare$

The seam must be nonempty: if $A=\emptyset$ and $K\neq\emptyset$, then the sheets are disjoint nonempty open sets, and with two labels the space is not connected.
