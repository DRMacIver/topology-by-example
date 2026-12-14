---
value: true
status: lean
lean: TopologyByExample.CocountableReal.cone_kcSquare
---
## Proof

A space has a KC square exactly when each of its [compact subspaces is closed and Hausdorff](../../properties/kc-square.md). In the cocountable reals compact sets are finite, and they are $T_1$, so their compact subspaces are closed and Hausdorff. The same then holds for $X \times [\delta, 1]$, where $X$ is the cocountable line and $\delta > 0$: a compact set $C$ lies in the product of its two projections, a closed Hausdorff subspace, so $C$ is closed and Hausdorff.

Let $K$ be a compact subset of the cone, with apex $v$ and height function $h$. For $\delta > 0$ the set $\{h \ge \delta\}$ is a closed copy of $X \times [\delta, 1]$, so $K_\delta = K \cap \{h \ge \delta\}$ is closed in the cone and Hausdorff.

*$K$ is closed.* If $v \notin K$, then $h(K)$ is a compact subset of $(0, 1]$, so it lies in $[\delta, 1]$ for some $\delta > 0$, and $\{h < \delta\}$ is a neighbourhood of $v$ missing $K$. A point $z \notin K$ with $h(z) > \delta > 0$ has the neighbourhood $\{h > \delta\} \setminus K_\delta$ missing $K$.

*$K$ is Hausdorff.* Two points of $K$ of positive height, both above some $\delta > 0$, are separated in $K_\delta$, hence by sets open in $K$ after intersecting with $\{h > \delta\}$. The apex and a point of height $t > 0$ are separated by $\{h < t/2\}$ and $\{h > t/2\}$. $\blacksquare$
