---
name: Sheets glued along a set that is not closed are not regular
kind: general
status: lean
lean: TopologyByExample.SeamedSheets.not_regularSpace
---
## Statement

Let $X$ be a space, let $A\subseteq X$ be a set whose complement is dense, and let $p$ be a point of $\overline A\setminus A$. Then the [sheets over $X$ glued along $A$](../glossary/sheets-glued-along-a-set.md), with a nonempty set of labels, are not [regular](../properties/regular.md).

## Proof

Let $q=(p,l)$ and let $V$ be an open neighbourhood of $p$. We show first that every $a\in A\cap V$ lies in the closure of $N(q,V)=(V\setminus A)\times\{l\}$. Let $W$ be an open neighbourhood of $a$. The open set $V\cap W$ contains $a$, so it contains a point $x\notin A$, because $X\setminus A$ is dense. Then $(x,l)$ lies in $N(q,V)$ and in $\pi^{-1}(W)=N(a,W)$.

Let $l$ be a label and $q=(p,l)$. The seam is closed and does not contain $q$. If the space were regular, then $q$ would have a closed neighbourhood $M$ disjoint from the seam. Then $N(q,V)\subseteq M$ for some open neighbourhood $V$ of $p$. Since $p\in\overline A$, there is a point $a\in A\cap V$. It lies in the closure of $N(q,V)$, hence in $M$, a contradiction. $\blacksquare$
