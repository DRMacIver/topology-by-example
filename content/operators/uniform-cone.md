---
name: Uniform-height cone
arity: 1
lean: TopologyByExample.UniformCone {arg1}
notation: C_u({arg1})
phrase: the uniform-height cone over {arg1}
---
## Definition

The **uniform-height cone** over a space $X$ is the set
$$
C_u(X) = \{v\} \cup \bigl(X \times (0, 1]\bigr),
$$
where $v$ is a new point, called the *apex*. A subset $U \subseteq C_u(X)$ is
open if and only if its intersection with the cylinder $X \times (0, 1]$ is
open in the product topology and, whenever $v \in U$, there is an
$\varepsilon > 0$ such that
$$
\{v\} \cup \{(x, t) \in X \times (0, 1] : t < \varepsilon\} \subseteq U.
$$
The *height function* $h : C_u(X) \to [0, 1]$ is defined by $h(v) = 0$ and
$h(x, t) = t$.

These sets form a topology. Both $\emptyset$ and $C_u(X)$ satisfy the
conditions (taking $\varepsilon = 1$ for $C_u(X)$), and both conditions are
preserved by arbitrary unions and finite intersections: in the intersection of
two open sets containing $v$, the smaller of the two bounds $\varepsilon$
supplies the required strip. The cylinder $X \times (0, 1]$ is an open subspace
of $C_u(X)$ with its product topology, the height function $h$ is continuous,
and the copy $X \times \{1\}$ at height $1$ is a closed subspace homeomorphic
to $X$.

## Notes

The cone $C_u(X)$ is always
[path connected](../theorems/uniform-cone-path-connected.md), and when $X$ is
Hausdorff it is [injectively path connected](../theorems/uniform-cone-injectively-path-connected.md).
When $X$ is nonempty, $C_u(X)$ is
[not strongly connected](../theorems/uniform-cone-not-strongly-connected.md).

The construction preserves the [Hausdorff](../theorems/uniform-cone-t2.md),
[regular](../theorems/uniform-cone-regular.md) and
[second countable](../theorems/uniform-cone-second-countable.md) properties.
When $X$ is nonempty and compact, $C_u(X)$ is
[compact](../theorems/uniform-cone-compact.md); if in addition $X$ is
Hausdorff and perfectly normal, then $C_u(X)$ is
[perfectly normal](../theorems/uniform-cone-perfectly-normal-compact.md).

If $X$ is locally connected, then $C_u(X)$ is
[locally connected](../theorems/uniform-cone-locally-connected.md); conversely,
if $C_u(X)$ is locally connected, then $X$ is
[locally connected](../theorems/uniform-cone-locally-connected-reflection.md).
If $C_u(X)$ is
[locally path connected](../theorems/uniform-cone-locally-path-connected-reflection.md),
[metrizable](../theorems/uniform-cone-metrizable-reflection.md) or
[completely metrizable](../theorems/uniform-cone-completely-metrizable-reflection.md),
then $X$ has the same property.
