---
value: false
status: lean
lean: TopologyByExample.TamePieces.not_stronglyLocallyHomogeneousSpace_Q
---
*A homeomorphism $h$ that fixes all points of a row $W\times\{p\}$ and a column $\{p\}\times W$ is the identity.* Use the
description of [the homeomorphisms](results/homeomorphisms.md). If $h(x,y)=(\varphi(x),\psi(y))$, then the row shows that $\varphi$ is
the identity, and the column shows the same for $\psi$. The case $h(x,y)=(\psi(y),\varphi(x))$ is impossible, since
$h(p,y)=(p,y)$ would give $\varphi(p)=y$ for every $y\in W$.

Let $p$ and $a$ be two points of $W$, and let $O=(W\setminus\{p\})^2$. This is an open neighbourhood of
$(a,a)$. Suppose that there is an open set $V$ with $(a,a)\in V\subseteq O$ such that any two points of $V$ are mapped
to each other by a homeomorphism that fixes all points outside $V$. These homeomorphisms fix the row and the column given by
$p$, so each of them is the identity. Hence $V=\{(a,a)\}$, and the set $\{a\}$ is open in $W$. This is impossible, since
$W$ is [hyperconnected](../coarse-punctured-cantor-group/hyperconnected.md) and $W\setminus\{a\}$ is open and not
empty. $\blacksquare$
