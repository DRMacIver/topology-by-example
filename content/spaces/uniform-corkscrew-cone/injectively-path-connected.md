---
value: true
status: lean
lean: TopologyByExample.UniformConeCorkscrew.injectivelyPathConnectedSpace
---
For each $x \in X$, define $\gamma_x : I \to C(X)$ by $\gamma_x(0) = v$ and $\gamma_x(t) = (x, t)$ for $t \in (0, 1]$. We verify that $\gamma_x$ is continuous: at $0$, every open neighbourhood of $v$ contains $X \times (0, \varepsilon)$ for some $\varepsilon > 0$ and hence contains $\gamma_x([0, \varepsilon))$; on $(0, 1]$, $\gamma_x$ is continuous into the open product subspace $X \times (0, 1]$.

Given any point $(x, t) \in X \times (0, 1]$, the path $s \mapsto \gamma_x(st)$ ($s \in I$) joins $v$ to $(x, t)$. Concatenating the reverse of one such path with another joins any two points of $C(X)$ through $v$, so $C(X)$ is path connected. Because $C(X)$ is [Hausdorff](t2.md) and [path-connected Hausdorff spaces are injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md), $C(X)$ is injectively path connected. $\blacksquare$
