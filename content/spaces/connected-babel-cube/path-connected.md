---
value: true
status: lean
lean: TopologyByExample.ConnectedBabelCube.pathPreconnectedSpace
---
Each factor $X \in \mathcal{K}$ is path connected:
[finite spaces are Alexandrov](../../theorems/finite-implies-alexandrov.md),
[Alexandrov spaces are locally path connected](../../theorems/alexandrov-implies-locally-path-connected.md),
and [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).

Given $x, y \in \mathcal{C}$, choose for each $X \in \mathcal{K}$ a path $\gamma_X$ in $X$ from
$x_X$ to $y_X$. The map $t \mapsto (\gamma_X(t))_X$ is continuous, since each coordinate is, and it
is a path from $x$ to $y$. $\blacksquare$
