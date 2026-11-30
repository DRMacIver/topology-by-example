---
value: true
status: lean
lean: TopologyByExample.OmegaOnePlusOnePlusReverseOmega.scatteredSpace
---
Let $S$ be a nonempty subset. We find a point isolated in $S$.

Every point $n^*$ of $\omega^*$ is isolated in the whole space: $\{0^*\}$ is the open ray
$\{x : x > 1^*\}$, and for $n \ge 1$, $\{n^*\}$ is the open interval between $(n+1)^*$ and
$(n-1)^*$. So if $S$ meets $\omega^*$, any of its points there is isolated in $S$.

Otherwise $S$ consists of ordinals at most $\omega_1$; let $\alpha$ be its least element. If
$\alpha = \omega_1$, then $S = \{\omega_1\}$ and its point is isolated in it. If $\alpha < \omega_1$,
the set $[0, \alpha] = \{x : x < \alpha + 1\}$ is an open ray containing $\alpha$, and it meets $S$
only in $\alpha$, since $\alpha$ is the least element of $S$. $\blacksquare$
