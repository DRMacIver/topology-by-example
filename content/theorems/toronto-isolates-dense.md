---
name: Density of the isolated points in a Toronto space
kind: general
concerns: {properties: [toronto, has-isolated-point, finite]}
status: lean
lean: TopologyByExample.TorontoTraces.dense_iso
---
## Statement

If an infinite [Toronto space](../properties/toronto.md) has
an [isolated point](../properties/has-isolated-point.md), then its
isolated points are dense.

## Proof

Write $I$ for the set of isolated points and set
$A=\operatorname{int}\overline I$. The complement $X\setminus A$
has no relatively isolated point. Indeed, if an open set $U$
meets that complement in just $x$, then $U\setminus\overline I$
is either empty or the singleton $\{x\}$. In the first case
$U\subseteq A$. In the second $x$ is isolated. Both are impossible.

Thus $|X\setminus A|<|X|$ by the Toronto property, so $|A|=|X|$.
Since $I\subseteq A$ and $I$ is dense there, $A$ has dense
isolated points. Transfer this along a homeomorphism $X\cong A$. $\blacksquare$
