---
name: Uniform cone with lexicographic height
arity: 1
lean: TopologyByExample.PathlessCone {arg1}
notation: C_K({arg1})
phrase: the uniform cone with lexicographic height over {arg1}
---
## Definition

Let $K$ be the
[lexicographically ordered Hilbert cube](../spaces/lexicographic-hilbert-cube/index.md),
with least point $0_K$ and greatest point $1_K$. For a space $X$, the
**uniform cone with lexicographic height** over $X$ is the set
$$
C_K(X) = \{v\} \cup \bigl(X \times (K \setminus \{0_K\})\bigr),
$$
where $v$ is a new point, called the *apex*. A subset $U \subseteq C_K(X)$ is
open if and only if its intersection with the cylinder
$X \times (K \setminus \{0_K\})$ is open in the product topology (where
$K \setminus \{0_K\}$ carries the subspace topology from $K$) and, whenever
$v \in U$, there is a point $\varepsilon \in K$ with $\varepsilon > 0_K$ such
that
$$
\{v\} \cup \bigl(X \times (0_K, \varepsilon)\bigr) \subseteq U,
$$
where $(0_K, \varepsilon) = \{t \in K : 0_K < t < \varepsilon\}$. The *height
function* $h : C_K(X) \to K$ is defined by $h(v) = 0_K$ and $h(x, t) = t$.

These sets form a topology. Both $\emptyset$ and $C_K(X)$ satisfy the
conditions (taking $\varepsilon = 1_K$ for $C_K(X)$), and both conditions are
preserved by arbitrary unions and finite intersections: in the intersection of
two open sets containing $v$, the smaller of the two bounds $\varepsilon$
supplies the required initial strip. The cylinder
$X \times (K \setminus \{0_K\})$ is an open subspace of $C_K(X)$ with its
product topology, the height function $h$ is continuous, and the copy
$X \times \{1_K\}$ at height $1_K$ is a closed subspace homeomorphic to $X$.

## Notes

The cone $C_K(X)$ is always
[connected](../theorems/pathless-cone-connected.md). If every path in $X$ is
constant, then
[every path in $C_K(X)$ is constant](../theorems/pathless-cone-paths.md). The
construction preserves the [Hausdorff](../theorems/pathless-cone-t2.md) and
[completely regular](../theorems/pathless-cone-completely-regular.md)
properties. When $X$ is nonempty and Hausdorff, $C_K(X)$ is
[not biconnected](../theorems/pathless-cone-not-biconnected.md).

Conversely, if $C_K(X)$ is
[locally connected](../theorems/pathless-cone-locally-connected-reflection.md)
or [countably metacompact](../theorems/pathless-cone-countably-metacompact-reflection.md),
then $X$ has the same property. If $C_K(X)$ is normal, then $X$ is
[countably paracompact](../theorems/pathless-cone-normal-reflection.md).
