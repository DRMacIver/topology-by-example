---
name: Sheets glued along extreme points of a convex set are locally path connected
kind: general
status: lean
lean: TopologyByExample.SeamedSheets.locallyPathConnectedSpace
---
## Statement

Let $K$ be a convex subset of a locally convex real topological vector space $E$, and let $A$ be a set of extreme points of $K$. Then the [sheets over $K$ glued along $A$](../glossary/sheets-glued-along-a-set.md), with a nonempty set of labels, are [locally path connected](../properties/locally-path-connected.md).

## Proof

Let $S$ be the space of sheets, let $q\in S$, and let $W\subseteq E$ be a convex set containing $\pi(q)$. Write $N(q,W)$ for $\pi^{-1}(W)$ if $q$ lies on the seam, and for $((W\cap K)\setminus A)\times\{l\}$ if $q=(x,l)$. We show that every $r\in N(q,W)$ is joined to $q$ by a path in $N(q,W)$.

If $\pi(q)=\pi(r)$, then $q=r$. This is clear if the common image lies in $A$, and otherwise $q$ and $r$ have the same label. So let $\pi(q)\neq\pi(r)$, and for $t\in[0,1]$ let $g(t)=(1-t)\pi(r)+t\pi(q)$, a point of $W\cap K$. For $0<t<1$ this point is not an extreme point of $K$, so $g(t)\notin A$. At most one label occurs among $q$ and $r$. Let $l$ be this label, or any label if both points lie on the seam. Let $\gamma(0)=r$, $\gamma(1)=q$ and $\gamma(t)=(g(t),l)$ for $0<t<1$. Then $\pi\circ\gamma=g$.

The map $\gamma$ is continuous. At a parameter $t$ with $\gamma(t)$ on the seam this follows from the continuity of $g$, because the sets $\pi^{-1}(V)$ form a neighbourhood base at $\gamma(t)$. At the other parameters $\gamma(t)$ has the label $l$, and so has $\gamma(s)$ for all $s$ near $t$. So the continuity of $g$ again suffices.

The path stays in $N(q,W)$. This is clear if $q$ lies on the seam. If $q$ has the label $l$, then $r$ has the same label, and so does every $\gamma(t)$.

The convex neighbourhoods of $\pi(q)$ form a neighbourhood base at $\pi(q)$ in $E$. So the sets $N(q,W)$ with $W$ a convex neighbourhood of $\pi(q)$ form a neighbourhood base at $q$ in $S$, and each of them is path connected. $\blacksquare$

The set $A$ need not be closed in $K$. A point of $\overline A\setminus A$ keeps small path connected neighbourhoods when $A$ is removed from its neighbourhoods, because the segments that join it to other points avoid $A$.
