---
value: false
status: lean
lean: TopologyByExample.TaggedRationalCurve.not_piCharacter
---
## Proof

A *local $\pi$-base* at a point $x$ is a family $\mathcal V$ of nonempty open sets such that every neighbourhood of $x$ contains a member of $\mathcal V$. We show that the point $x\in N$ with $x_j=\sqrt2$ for all $j$ has no countable local $\pi$-base.

Let $\mathcal V$ be a countable family of nonempty open subsets of $X$. For each $V\in\mathcal V$ which meets $N$, choose a nonempty box $B_V\subseteq V$. The boxes $B_V$ restrict only countably many coordinates altogether, so there is an index $j$ which none of them restricts. Then each $B_V$ contains a point $y$ with $y_j=\sqrt2+2$, obtained by changing the coordinate $j$ of any of its points to this irrational number. So the neighbourhood $\{y\in N:|y_j-\sqrt2|<1\}$ of $x$ contains no member of $\mathcal V$ which meets $N$. It also contains no member of $\mathcal V$ disjoint from $N$, since these are nonempty. So $\mathcal V$ is not a local $\pi$-base at $x$. $\blacksquare$
