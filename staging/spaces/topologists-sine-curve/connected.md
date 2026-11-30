---
value: true
status: lean
lean: TopologyByExample.TopologistsSineCurve.preconnectedSpace
---
The graph $G$ is the image of the interval $(0, 1]$ under the continuous map
$x \mapsto (x, \sin(1/x))$, so it is connected. The origin lies in the closure of $G$, since
[the closure of $G$ is the closed sine curve](../closed-topologists-sine-curve/results/closure-of-the-graph.md),
which contains $\{0\} \times [-1, 1]$. So $G \subseteq S \subseteq \overline{G}$, and
[a set between a connected set and its closure is connected](../../theorems/preconnected-between-closure.md).
$\blacksquare$
