---
name: Open and closed sets in Jones chains of locally compact totally disconnected spaces
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.exists_isClopen_chart
---
## Statement

Let $Y$ be a [Hausdorff](../properties/t2.md), locally compact and [totally disconnected](../properties/totally-disconnected.md) space and let $H,K\subseteq Y$ be disjoint closed sets. Let $p$ be a point of a level of the [Jones chain](../glossary/jones-chain.md) $J(Y,H,K)$ and let $x\ne p$ be any other point. Then there is an open and closed set that contains $p$ and not $x$.

## Proof

In the space $Y$ [every point has a neighbourhood base of open and closed sets](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).

Let $p=[n,y]$ with $y\notin H\cup K$. Let $V$ be an open and closed neighbourhood of $y$ in $Y$ that is disjoint from $H\cup K$. If $x=[n,z]$, we choose $V$ with $z\notin V$. Then $[n,V]$ is open. It is closed, because levels are closed copies of $Y$. It does not contain $x$.

Let $p=[n,y]=[n+1,y]$, and let $L\in\{H,K\}$ be the set that does not contain $y$. Let $V$ be an open and closed neighbourhood of $y$ in $Y$ that is disjoint from $L$. If $x$ is $[n,z]$ or $[n+1,z]$, then $z\ne y$, and we choose $V$ with $z\notin V$. If $x=[n,z]=[n+1,z']$, then $z=z'$, so one condition suffices. The set $[n,V]\cup[n+1,V]$ is open and closed and does not contain $x$. $\blacksquare$
