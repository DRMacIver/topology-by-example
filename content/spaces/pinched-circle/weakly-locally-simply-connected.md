---
value: false
status: lean
lean: TopologyByExample.EarringTorus.PinchedCircle.not_weak
---
Let $U$ be a neighbourhood of $b(0)$. If it contains the whole rim,
the rim loop projects to $a$. A contraction would contract $a$, whose
lift to the real line starting at zero ends at $2\pi$.

Otherwise some $b(s)$ with $0<s<1$ is missing. The initial earring
meets $U$ in a neighbourhood of its origin and so
[contains a whole circle in $U$](../hawaiian-earring/results/circles-converge.md).
The [retraction after deleting a rim point](../earring-torus/weakly-locally-simply-connected.md)
works with this collar as well. On the chosen punctured circle at
time $t<s$, in the real coordinate given by inversion, translate by
$t/(s-t)$. Send everything else to the point at infinity. The
translation tends to infinity as $t$ approaches $s$ from below at
each finite coordinate. The only indeterminacy on that sheet is the
deleted point. The resulting retraction fixes the chosen circle at
time zero, so its essential loop cannot contract in $U$. $\blacksquare$
