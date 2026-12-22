---
name: Removing a set from the neighbourhoods of its other limit points destroys semiregularity
kind: general
status: lean
lean: TopologyByExample.SeamedSheets.not_semiregularSpace
---
## Statement

Let $X$ be a space, let $A\subseteq X$ be a set whose complement is dense, and let $p$ be a point of $\overline A\setminus A$. Then the [sheets over $X$ glued along $A$](../glossary/sheets-glued-along-a-set.md), with exactly one label, are not [semiregular](../properties/semiregular.md).

## Proof

With one label $l$, the points of the space $S$ of sheets correspond to those of $X$, and we write $x$ for the point over $x$. The set $S\setminus A$ is open and contains $p$. Suppose that $S$ is semiregular. Then there is a set $G$ with $p\in G\subseteq S\setminus A$ that is the interior of its closure. There is an open neighbourhood $V$ of $p$ in $X$ with $V\setminus A\subseteq G$.

Every point of $V\cap A$ lies in the closure of $V\setminus A$ in $S$. Indeed, let $a\in V\cap A$ and let $W$ be an open neighbourhood of $a$ in $X$. By density $V\cap W$ contains a point outside $A$. So the closure of $G$ contains $V$. The set $V$ is open in $S$, since $\pi$ is continuous. Hence $V\subseteq G$. But $V$ contains a point of $A$, because $p\in\overline A$, a contradiction. $\blacksquare$
