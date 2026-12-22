---
value: false
status: lean
lean: TopologyByExample.SmallCrownCantor.not_sigmaCompactSpace
---
Let $\pi$ be the projection $(x,j)\mapsto x$, which is continuous onto $C$. Suppose that the space is the union of compact sets $K_0,K_1,\dots$. The sets
$\pi(K_m)$ are compact, hence closed in $C$, and they cover $C$. By the Baire category theorem there are $m$ and a nonempty open $W\subseteq C$ with
$W\subseteq\pi(K_m)$. By density there are $x\in W$ with $s(x)=a_0$ and points $x^{(k)}\in W$ with $s(x^{(k)})=a_1$ that converge to $x$. For each $k$ choose $z_k\in K_m$ with $\pi(z_k)=x^{(k)}$. The
sequence $(z_k)$ has a cluster point $z\in K_m$, and $\pi(z)=x$ by continuity.

Then $r(z)\in\{a_0,a_2\}$, and the neighbourhood $\{w:r(w)\geq r(z)\}$ of $z$ contains some $z_k$. But $r(z_k)\in\{a_1,a_{3}\}$, and
distinct minimal elements of $P$ are not comparable. This is a contradiction. $\blacksquare$
