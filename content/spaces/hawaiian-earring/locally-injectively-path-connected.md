---
value: true
status: lean
lean: TopologyByExample.HawaiianEarring.locallyInjectivelyPathConnectedSpace
---
## Proof

At the origin $o = (0, 0)$, consider the open sets $U_\delta = \{(x, y) \in E : x < \delta\}$ for $\delta > 0$. Since every point $(x, y) \in C_n$ satisfies $x^2 + y^2 = 2 r_n x \le 2x$, the sets $U_\delta$ form a neighbourhood base at $o$. Each point $(x, y) \in U_\delta \setminus \{o\}$ lies on some circle $C_n$ and can be joined to $o$ along its upper or lower semicircle on $C_n$ with strictly decreasing first coordinate; this arc stays inside $U_\delta$. By the theorem on [joining arcs in Hausdorff spaces](../../theorems/joining-arcs-in-hausdorff-spaces.md), any two distinct points of $U_\delta$ can be joined by an arc in $U_\delta$, so $U_\delta$ is injectively path connected.

Away from the origin, [inversion in the unit circle](results/inversion.md) is a homeomorphism of $E \setminus \{o\}$ onto the union of the vertical lines $x = (n + 1)/2$ for $n \in \mathbb{N}$. These lines are separated by gaps of width $1/2$, so open intervals on each line are open in the image and map back under inversion to injectively path connected open neighbourhoods forming a neighbourhood base at every point of $E \setminus \{o\}$. $\blacksquare$
