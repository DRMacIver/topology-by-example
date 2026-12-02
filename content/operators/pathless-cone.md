---
name: Uniform cone with lexicographic height
arity: 1
lean: TopologyByExample.PathlessCone {arg1}
notation: C_K({arg1})
phrase: the uniform cone with lexicographic height over {arg1}
---
## Definition

Let $K$ be the [lexicographically ordered Hilbert cube](../spaces/lexicographic-hilbert-cube/index.md), with least point $0_K$.
For a space $X$, the *uniform cone with lexicographic height* is
$$C_K(X)=\{v\}\cup\bigl(X\times(K\setminus\{0_K\})\bigr),$$
where $v$ is a new point, called the apex.
A subset $U$ is open if its intersection with the cylinder is open in the
product topology and, whenever $v\in U$, there is an $\varepsilon>0_K$ such that
$\{v\}\cup\bigl(X\times(0_K,\varepsilon)\bigr)\subseteq U$.
The height function is $h(v)=0_K$ and $h(x,t)=t$.

The open-set conditions are preserved by arbitrary unions and finite
intersections. In an intersection of two apex neighbourhoods, the smaller
height bound supplies the required initial strip.

## Notes

The cone is [connected](../theorems/pathless-cone-connected.md).
If every path in $X$ is constant, then
[every path in the cone is constant](../theorems/pathless-cone-paths.md).
