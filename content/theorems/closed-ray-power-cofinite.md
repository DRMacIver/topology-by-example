---
name: 'A cofinite obstruction to α-left orderings'
kind: general
status: lean
lean: TopologyByExample.RayPowers.of_cofinite
---
## Statement

Let $I$ have the cofinite topology. If there is a continuous injection
$f\colon I\to X$ into an [$\alpha$-expanded space](closed-ray-power-injection.md),
then $I$ is countable.

## Proof

Pull the order back along $f$. Each segment $S_i=\{j\mid j\le i\}$
is closed by continuity. When $i<k$ the segment $S_i$ is proper,
hence finite, and $S_k$ contains it strictly. Consequently
$i\mapsto |S_i|$, with the value $\infty$ for an infinite segment,
is strictly increasing into $\mathbb N\cup\{\infty\}$. $\blacksquare$
