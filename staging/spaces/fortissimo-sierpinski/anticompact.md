---
value: true
status: lean
lean: TopologyByExample.FortissimoSierpinski.anticompactSpace
---
Let $K \subseteq X$ be compact. We show that $K \cap \omega_1$ is finite; then $K$, which adds at most
$p$ and $q$, is finite.

First, a countable set $T \subseteq \omega_1$ is closed: its complement contains $p$ and $q$ and all
elements of $\omega_1$ outside the countable set $T$, so it is open. Its points are isolated in $X$,
so $T$ is discrete as a subspace.

Suppose that $K \cap \omega_1$ is infinite, and choose a countably infinite subset $T$ of it. Then
$T$ is a closed subset of the compact set $K$, so it is compact. The open sets $\{t\}$, $t \in T$,
cover $T$, each meeting it in one point, so by compactness $T$ is finite. This contradicts the
choice of $T$, so $K \cap \omega_1$ is finite. $\blacksquare$
