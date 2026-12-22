---
value: true
status: lean
lean: TopologyByExample.InducedBlocks.aspherical
---
Suppose a path from $X$ reaches $p$. There is a first such time
$t$ since the space is [$T_1$](t1.md). On every interval immediately
before $t$ the path takes at least two values, since a constant
segment ending just before $t$ would contradict continuity at $t$.
Choose closed subintervals to the left of $t$ tending to $t$ on
which the endpoint values differ.

After reparametrizing these subpaths we have a sequence of paths in
$X$. One block meets infinitely many of them. Its closure in $X$
meets only finitely many blocks, so its complement in $Y$ is a
neighbourhood of $p$. This contradicts continuity at $t$.

Thus $p$ forms one path component and the
[path connected](../step-induced-labels/path-connected.md) space $X$ the other.
Based spheres of positive dimension and their homotopies stay in one
component. Now use [asphericity of $X$](../step-induced-labels/aspherical.md). $\blacksquare$
