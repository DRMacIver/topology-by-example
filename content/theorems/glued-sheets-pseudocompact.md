---
name: Finitely many sheets over a compact space are pseudocompact
kind: general
status: lean
lean: TopologyByExample.SeamedSheets.pseudocompactSpace
---
## Statement

Let $X$ be a [compact](../properties/compact.md) space, and let $A\subseteq X$ be a set whose complement is dense. Then the [sheets over $X$ glued along $A$](../glossary/sheets-glued-along-a-set.md), with a nonempty finite set of labels, are [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $f$ be a continuous real function on the space of sheets. We show that each $x\in X$ has an open neighbourhood $V$ such that $f$ is bounded on $\pi^{-1}(V)$. Since $X$ is compact, finitely many of these neighbourhoods cover $X$, and then $f$ is bounded.

*Case $x\in A$.* By continuity $f$ is bounded on some neighbourhood $N(x,V)=\pi^{-1}(V)$.

*Case $x\notin A$.* For each label $l$ there is an open neighbourhood $V_l$ of $x$ such that $f$ is bounded on $(V_l\setminus A)\times\{l\}$. Let $V$ be the intersection of the finitely many sets $V_l$. Then $f$ is bounded on the union of the sets $(V\setminus A)\times\{l\}$, and by continuity also on the closure of this union. This closure contains each $a\in A\cap V$. Indeed, let $W$ be an open neighbourhood of $a$, and let $l$ be a label, which exists because the set of labels is not empty. By density there is $y\in V\cap W$ with $y\notin A$, and $(y,l)\in\pi^{-1}(W)$. So $f$ is bounded on $\pi^{-1}(V)$. $\blacksquare$
