---
value: true
status: lean
lean: TopologyByExample.UltrafilterCollapse.semiregularSpace
---
*A criterion.* Let $V$ be an open set such that every point $x\in\{p,q\}$ with a neighbourhood $W$ satisfying
$W\cap(A\cup B)\subseteq V$ belongs to $V$. Then $\operatorname{int}\overline V=V$. For an isolated point of
$\overline V$ belongs to $V$, and if $x\in\{p,q\}$ is an interior point of $\overline V$, then
$W=\operatorname{int}\overline V$ is a neighbourhood of $x$ with $W\cap(A\cup B)\subseteq V$.

The isolated points form regular open sets $\{x\}$, since every neighbourhood of $p$ or $q$ is infinite.

*The point $q$.* Let $U$ be an open set containing $q$, and let $V=\{q\}\cup(U\cap A)$. This set is open and contains no
point of $B$, whereas every neighbourhood of $p$ meets $B$. So $V$ is regular open.

*The point $p$.* Let $U$ be an open set containing $p$. Choose $G\in\mathcal U$ with $\mathbb N\setminus G$ infinite, and
let
$$
V=\{p\}\cup(U\cap B)\cup\{a_n\in U:n\in G\}.
$$
This set is open and omits infinitely many of the $a_n$, whereas every neighbourhood of $q$ contains almost all of
them. So $V$ is regular open. $\blacksquare$
