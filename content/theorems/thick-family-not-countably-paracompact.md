---
name: Spaces with a thick family are not countably paracompact
kind: general
concerns:
  properties: [countably-paracompact]
status: lean
lean: TopologyByExample.IsThick.not_countablyParacompactSpace
---
## Statement

A space with a [thick family](../glossary/thick-family.md) is not [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $(x_i)_{i\in I}$ be a thick family in $X$. Since $I$ is infinite, $I$ and $I\times\mathbb N$ have the same cardinality. So $I$ is the disjoint union of uncountable sets $I_0,I_1,\dots$. For $n\in\mathbb N$ let $U_n$ be the complement of $\{x_i:i\in I_m,\ m\ge n\}$. These sets are open. They cover $X$: a point outside the family lies in $U_0$, and $x_i$ with $i\in I_m$ lies in $U_{m+1}$.

Suppose that $X$ is countably paracompact. Then there is a locally finite open cover $\mathcal V$ of $X$ such that every member of $\mathcal V$ is contained in some $U_n$. Let $G_n$ be the union of all $V\in\mathcal V$ that are contained in none of the sets $U_0,\dots,U_n$. If $i\in I_n$, then $x_i$ lies in none of these sets, and so $x_i\in G_n$. Hence the open set $G_n$ contains uncountably many of the points, and its closure contains $x_i$ for all but countably many $i$.

Since $I$ is uncountable, there is $i\in I$ with $x_i\in\overline{G_n}$ for all $n$. Let $W$ be a neighbourhood of $x_i$ that meets only finitely many members of $\mathcal V$. There is $n$ such that each of these is contained in one of the sets $U_0,\dots,U_n$. But $W$ meets $G_n$, and so it meets a member of $\mathcal V$ that is contained in none of them. This is a contradiction. $\blacksquare$
