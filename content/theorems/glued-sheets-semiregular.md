---
name: Two or more sheets over a regular space are semiregular
kind: general
status: lean
lean: TopologyByExample.SeamedSheets.semiregularSpace
---
## Statement

Let $X$ be a [regular](../properties/regular.md) space, and let $A\subseteq X$ be a set whose complement is dense. Then the [sheets over $X$ glued along $A$](../glossary/sheets-glued-along-a-set.md), with at least two labels, are [semiregular](../properties/semiregular.md).

## Proof

Let $q$ be a point of the space $S$ of sheets, let $U$ be an open neighbourhood of $q$, and let $W$ be an open neighbourhood of $\pi(q)$ with $N(q,W)\subseteq U$. Since $X$ is regular, there is an open neighbourhood $V$ of $\pi(q)$ with $\overline V\subseteq W$. Let $G$ be the interior of the closure of $N(q,V)$. It is an open neighbourhood of $q$, and it is the interior of its own closure. We show that $G\subseteq N(q,W)$.

Let $r\in G$. The set $\pi^{-1}(\overline V)$ is closed and contains $N(q,V)$, so $\pi(r)\in\overline V\subseteq W$. If $q$ lies on the seam, then $N(q,W)=\pi^{-1}(W)$ and we are done.

Now let $q=(x,l)$. The other sheets are open and disjoint from $N(q,V)$, so $G$ does not meet them. Suppose that $r$ lies on the seam. Then $\pi^{-1}(H)\subseteq G$ for some open neighbourhood $H$ of $r$ in $X$. By density there is $y\in H\setminus A$. Let $m\neq l$ be another label. Then $(y,m)\in G$, a contradiction. So $r$ lies in the sheet with label $l$, and $r\in(W\setminus A)\times\{l\}=N(q,W)$. $\blacksquare$
