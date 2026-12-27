---
value: true
status: lean
lean: TopologyByExample.FiniteSubsetOrder.LeafPairs.semiregular
---
We show that each $U_x$ is regular open. If
$y\in\operatorname{int}\overline{U_x}$, then $U_y\subseteq\overline{U_x}$.
Every leaf in $U_y$ lies in $U_x$ since leaves are isolated. In
particular $y\in U_x$ if $y$ is a leaf.

If $y\in P$, then $U_x$ contains both leaves of $y$. Only points of
$P$ lie below both, and for $x\in P$ this means $x\le y$.

If $y$ is a selector, $U_x$ contains a leaf of $(g,3)$ for every $g$.
A single leaf cannot do this, and no $(h,a)$ lies below every $(g,3)$.
Indeed take $g+h$ to consist of two distinct left elements. Thus $x$
is a selector and agrees with $y$ at every $g$, so $x=y$. This proves
$\operatorname{int}\overline{U_x}\subseteq U_x$, and the reverse inclusion
follows from openness. $\blacksquare$
