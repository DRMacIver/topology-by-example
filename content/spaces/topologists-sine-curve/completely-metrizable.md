---
value: true
status: lean
lean: TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
---
Let $\overline{S} = G \cup (\{0\} \times [-1, 1])$ be the
[closed topologist's sine curve](../closed-topologists-sine-curve/index.md), which is
[closed in the plane](../closed-topologists-sine-curve/results/closure-of-the-graph.md), being
the closure of $G$. A point of $\overline{S}$ lies in $S$ if and only if its first coordinate
is nonzero (it is then in $G$) or its second coordinate is $0$ (it is then in $G$ or is $p$). So
$$S = \overline{S} \cap \bigl(\{(x, y) : x \ne 0\} \cup \{(x, y) : y = 0\}\bigr).$$
In the plane every open set is a $G_\delta$ set, and so is every closed set $F$, being the
intersection of the open sets $\{z : d(z, F) < 1/n\}$, $n \ge 1$, where $d$ is the Euclidean
metric. A finite union or finite intersection of $G_\delta$ sets is $G_\delta$ (for the union,
$\bigcap_m U_m \cup \bigcap_n V_n = \bigcap_{m, n} (U_m \cup V_n)$). So $S$ is a $G_\delta$
subset of the plane, which is completely metrizable, and
[a $G_\delta$ subset of a completely metrizable space is completely metrizable](../../theorems/g-delta-completely-metrizable.md).
$\blacksquare$
