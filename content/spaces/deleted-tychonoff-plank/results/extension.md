---
name: Continuous maps into metric spaces extend to the plank
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.exists_continuous_extension
order: 3
references:
  - {source: engelking, locator: "Problem 3.12.20(a), p. 237", note: 'the plank is the Stone–Čech compactification of the deleted plank'}
---
## Statement

Every continuous map $f$ from $D$ to a metric space $Y$ extends to a continuous map
$g : T \to Y$ on the whole plank.

## Proof

By the result that
[continuous maps on $D$ are constant along the rows beyond some countable ordinal](eventually-constant-rows.md),
there is a countable ordinal $c$ with $f(x, k) = f(c, k)$ for every point $(x, k)$ of $D$ with
$x \ge c$. Put $g = f$ on $D$ and $g(\omega_1, \omega) = f(c, \omega)$. Then $g(x, k) = f(c, k)$
for every point $(x, k)$ of $T$ with $x \ge c$, the corner included.

*Continuity at the points of $D$.* The plank is Hausdorff, so its points are closed and $D$ is
open in $T$. On the open set $D$ the map $g$ agrees with the continuous map $f$, so $g$ is
continuous at every point of $D$.

*Continuity at the corner.* The set $[0, c]$ is
[compact in $\omega_1$](../../omega-one/results/closed-initial-segments-compact.md), hence compact,
and so closed, in the Hausdorff space $[0, \omega_1]$. So $N = ([0, \omega_1] \setminus [0, c])
\times [0, \omega]$ is an open neighbourhood of the corner in $T$. Every point $(x, k)$ of $N$ has
$x > c$, so $g(x, k) = f(c, k)$ there. The map $(x, k) \mapsto f(c, k)$ on $T$ is continuous, as
the composite of the second projection and the continuous map $k \mapsto f(c, k)$. So $g$ agrees
near the corner with a continuous map, and it is continuous at the corner. $\blacksquare$
