---
name: Nonseparable weak Cayley network for the countable Boolean group times S₃ with a fixed vertex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Cayley.Space (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 1 ℝ true
  module: TopologyByExample.Spaces.CayleyExamples
forms:
  subject: the nonseparable weak Cayley network for the countable Boolean group times S₃ with a fixed vertex
---
## Definition

Take the group $G=(\bigoplus_{\mathbb N} C_2) \times S_3$ and the index set $J=\mathbb R$.
Here $C_2$ is the cyclic group of order two.
Let $V$ consist of $G$ and one extra vertex $o$ fixed by all the translations.
Write $1_G$ for the group identity and $T_g$ for left translation
by $g$, extended by the identity on any extra vertex.
For every $g\in G$, $v\in V\setminus\{1_G\}$
and $j\in J$ take an edge from $g$ to $T_g(v)$ with label $(v,j)$.

Assign distinct heights $t\in(0,1]$ to the labels. Use a copy of the
[rigid square](../rigid-square/index.md) $K$ for each edge, identifying
$p(t)=(0,t)$ with the source and $p(0)$ with the target. Use a compatible
metric on $K$ and an embedding $q$ of $K$ into the Hilbert cube.

For a point $x$ of this edge put
$$
u=\frac{d(x,p(t))}{d(x,p(t))+d(x,p(0))},\qquad w=\min(u,1-u).
$$
Give the network the weak topology for the edge inclusions. A set is
open if its intersection with each edge is open in that copy of $K$.
Associate three coordinates to each point.

* In $[0,1]^V$ with the uniform topology, put $1-u$ at the source
  and $u$ at the target, with all other entries zero.
* In the uniform cube on the edge set put $w$ at this edge and zero elsewhere.
* In the Hilbert cube with its product topology use $wq(x)$.

At a vertex only its own vertex coordinate is nonzero, with value one.

## Description

The network is [connected](connected.md) and [Hausdorff](t2.md).
Its [homeomorphisms](finite-homeomorphism-group.md) are exactly the
translations $T_g$ extended by preserving square coordinates.
