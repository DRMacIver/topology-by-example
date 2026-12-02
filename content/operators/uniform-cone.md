---
name: Uniform-height cone
arity: 1
lean: TopologyByExample.UniformCone {arg1}
notation: C_u({arg1})
phrase: the uniform-height cone over {arg1}
---
## Definition

The **uniform-height cone** over a space $X$ is
$C_u(X)=\{v\}\cup(X\times(0,1])$, where $v$ is a new point, called the apex.
A subset $U$ is open precisely when its intersection with $X\times(0,1]$ is
open in the product topology and, whenever $v\in U$, there is an
$\varepsilon>0$ such that
$\{v\}\cup\{(x,t):x\in X,\ 0<t\leq1,\ t<\varepsilon\}\subseteq U$.

## Notes

The cone is [path connected](../theorems/uniform-cone-path-connected.md).
It preserves [local connectedness](../theorems/uniform-cone-locally-connected.md)
and [second countability](../theorems/uniform-cone-second-countable.md).
