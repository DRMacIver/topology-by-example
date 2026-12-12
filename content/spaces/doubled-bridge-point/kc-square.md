---
value: true
status: lean
lean: TopologyByExample.DoubledBridgePoint.kcSquare
---
Let $C$ be compact and put $L=\pi(C)$ in the
[bridge tree](../bridge-tree-point/index.md). We show that $L\setminus\{p\}$
is closed. Since the tree is [Hausdorff](../bridge-tree-point/t2.md), $L$ is
closed. Among the attaching maps only the one at $p$ has $p$ in its image,
and the starting space is a singleton. Thus it suffices to check the trace
on the bridge attached at $p$.

This bridge embeds as a closed subspace. Indeed, the map makes no identifications
within the bridge, and the image of a closed subset has closed trace on each
other bridge, since that trace is contained in the closed discrete set
$\{e\}\cup\{r_n:n\in\mathbb N\}$. The trace of $L$ on the bridge at $p$ is therefore compact. Its projection
onto the [single ultrafilter space](../single-ultrafilter/anticompact.md)
is finite, so deleting the only point over infinity leaves a closed subset
of the bridge.

Consequently the part of $C$ away from the two copies of $p$ is the closed
set $\pi^{-1}(L\setminus\{p\})$ and is homeomorphic to $L\setminus\{p\}$.
The remaining points of $C$ form a finite closed discrete set. Thus $C$ is
closed and Hausdorff, giving the [KC square criterion](../../properties/kc-square.md). $\blacksquare$
