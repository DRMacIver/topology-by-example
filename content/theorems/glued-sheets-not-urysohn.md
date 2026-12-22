---
name: Two sheets glued along a set that is not closed are not Urysohn
kind: general
status: lean
lean: TopologyByExample.SeamedSheets.not_t25Space
---
## Statement

Let $X$ be a space, let $A\subseteq X$ be a set whose complement is dense, and let $p$ be a point of $\overline A\setminus A$. Then the [sheets over $X$ glued along $A$](../glossary/sheets-glued-along-a-set.md), with at least two labels, are not [Urysohn](../properties/urysohn.md).

## Proof

Let $l$ and $m$ be different labels. We show that the points $(p,l)$ and $(p,m)$ do not have disjoint closed neighbourhoods. Any neighbourhoods of them contain sets $(V\setminus A)\times\{l\}$ and $(W\setminus A)\times\{m\}$ with open neighbourhoods $V$ and $W$ of $p$. Since $p\in\overline A$, there is a point $a\in A\cap V\cap W$. Let $G$ be an open neighbourhood of $a$ in $X$. The open set $G\cap V\cap W$ contains $a$, so it contains a point $x\notin A$. The neighbourhood $\pi^{-1}(G)$ of $a$ contains $(x,l)$ and $(x,m)$. So $a$ lies in the closure of $(V\setminus A)\times\{l\}$ and in that of $(W\setminus A)\times\{m\}$. $\blacksquare$
