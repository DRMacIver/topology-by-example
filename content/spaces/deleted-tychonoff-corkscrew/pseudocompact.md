---
value: false
status: lean
lean: TopologyByExample.DeletedTychonoffCorkscrew.not_pseudocompactSpace
---
In each plank quadrant $P_n$ ($n \in \mathbb{Z}$), let $p_n$ be the image of the point
$(0, 0)$. Because $(0, 0)$ does not lie on either glued edge $H = [0, \omega_1) \times \{\omega\}$
or $K = \{\omega_1\} \times \mathbb{N}$, the points $p_n$ are pairwise distinct in the
quotient, and $\{p_n\}$ is clopen in $P_n$.

Define $f$ from the deleted Tychonoff corkscrew to $\mathbb{R}$ by setting
$f(p_n) = \max(-n, 0)$ for each $n \in \mathbb{Z}$, and $f(x) = 0$ for every other point $x$
(including $a^+$). On each quadrant $P_n$, the function $f$ is constant on the clopen singleton
$\{p_n\}$ and constant on its complement, so its pullback to $P_n$ is continuous. Moreover,
$f$ vanishes identically on $a^+$ and on every quadrant $P_n$ with $n \ge 0$, so the preimage
of any open set in $\mathbb{R}$ containing $0$ includes all quadrants $P_n$ with $n \ge 0$.
Thus $f$ is continuous. Since $f(p_{-m}) = m$ for every $m \in \mathbb{N}$, the function $f$
is unbounded, and hence the space is not pseudocompact. $\blacksquare$
