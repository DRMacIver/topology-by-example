---
name: Finitely many sheets over a sequentially compact space
kind: general
status: lean
lean: TopologyByExample.SeamedSheets.seqCompactSpace
---
## Statement

Let $X$ be a [sequentially compact](../properties/sequentially-compact.md) space, and let $A\subseteq X$ be a set such that every sequence in $A$ has a subsequence that converges to a point of $A$. Then the [sheets over $X$ glued along $A$](../glossary/sheets-glued-along-a-set.md), with a finite set of labels, are sequentially compact.

## Proof

Let $(q_k)$ be a sequence in the space of sheets.

*Infinitely many terms lie on the seam.* A subsequence lies in $A$, and a further subsequence converges in $X$ to a point $a\in A$. The sets $\pi^{-1}(V)$ with $V$ an open neighbourhood of $a$ form a neighbourhood base at $a$ in the space of sheets, so this subsequence converges to $a$ there.

*Only finitely many terms lie on the seam.* There are finitely many labels, so there are a label $l$ and a subsequence $(x_k,l)$. Since $X$ is sequentially compact, we may assume that $x_k\to x$ in $X$. If $x\in A$, then the subsequence converges to $x$ as in the first case. If $x\notin A$, then for every open neighbourhood $V$ of $x$ almost all $x_k$ lie in $V\setminus A$. So $(x_k,l)\to(x,l)$. $\blacksquare$
