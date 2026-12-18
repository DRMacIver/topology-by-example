---
value: true
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.locallyCompactSpace
---
The open subspace $Y$ is compact Hausdorff, so its points have compact
neighbourhood bases. For each $p\in P$ the map $f_p\colon Y\to X$ that
sends $K_p$ to $a_p$ and fixes all other points of $Y$ is continuous.
Indeed, the preimage of an open subset of $Y$ is that set minus $K_p$,
and the preimage of a basic neighbourhood of $a_p$ is the corresponding
open set $V$ containing $K_p$. At any other added point there is a
neighbourhood basis whose preimages are open as well, since these
preimages are open subsets of $Y$ with $K_p$ removed.

Given an open set $V$ containing $K_p$ in $Y$, choose a compact set $L$
with $K_p\subseteq\operatorname{int} L\subseteq L\subseteq V$. Then
$f_p(L)$ is compact, contains the basic neighbourhood associated to
$\operatorname{int} L$, and lies in the one associated to $V$.
$\blacksquare$
