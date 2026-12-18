---
name: The deleted comb is connected
status: lean
lean: TopologyByExample.CombSpace.isConnected_deletedComb
order: 3
---
## Statement

The deleted comb $D = C \setminus \{(0, y) : 0 < y < 1\}$ is nonempty and
connected.

## Proof

Let $C'$ be the union of the base and the teeth $\{1/n\} \times [0, 1]$,
$n \ge 1$, so that $D = C' \cup \{(0, 1)\}$. As in the proof that the comb is
[injectively path connected](../injectively-path-connected.md), every point of $C'$ is joined to the
origin by a path in $C'$, so $C'$ is path connected, and hence connected, since
[path connected spaces are connected](../../../theorems/path-connected-implies-connected.md).
The points $(1/n, 1)$ of $C'$ converge to $(0, 1)$, so $(0, 1)$ lies in the closure
of $C'$, and $C' \subseteq D \subseteq \overline{C'}$. So $D$ is connected, by the
theorem that
[a set between a preconnected set and its closure is preconnected](../../../theorems/preconnected-between-closure.md). It contains the origin, so it is nonempty. $\blacksquare$
