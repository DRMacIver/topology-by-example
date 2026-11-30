---
name: Not homeomorphic to the circle
status: lean
lean: TopologyByExample.Sphere.isEmpty_homeomorph_circle
order: 3
---
## Statement

There is no homeomorphism from $S^2$ onto the circle $S^1$.

## Proof

Suppose $f : S^2 \to S^1$ is a homeomorphism, and let $x = f^{-1}(1)$ and
$y = f^{-1}(-1)$. Then $f$ maps $S^2 \setminus \{x, y\}$ onto $S^1 \setminus \{1, -1\}$.
The first set [is connected](two-points-connected.md), so its continuous image is
connected. But [$S^1 \setminus \{1, -1\}$ is not connected](../../circle/results/two-points-disconnect.md).
$\blacksquare$
