---
name: Local images in the incidence stars
order: 4
status: lean
lean: TopologyByExample.ThreeColourGraph.local_star
---
## Statement

Let $f$ be a continuous map from a
[locally path connected](../../../properties/locally-path-connected.md)
space into the [three-colour graph](../index.md).
If $f(z)$ is an edge, then $f$ is constant near $z$.
If $f(z)$ is a vertex, then $f$ maps some neighbourhood of $z$ into
that vertex and its incident edges.

## Proof

The edges form a countable open $T_1$ subspace. A path connected
neighbourhood mapping into this subspace has
[constant image](../../../theorems/countable-t1-paths-constant.md).

Now suppose $f(z)=v_k$, of colour $i$. The edges and the vertices
of colour $i$ form an open subspace $U$. Label each vertex in $U$
by its index. Label each edge by the index of its endpoint of colour
$i$ if present, and otherwise by the index of its larger endpoint.
There is at most one endpoint of colour $i$, since both edge lengths
are congruent to one modulo three.

The map from $U$ to the [cofinite naturals](../../cofinite-naturals/index.md)
given by these labels is continuous. Each fibre is finite, and with
each edge it contains every endpoint belonging to $U$, so it is closed
in $U$. Choose a path connected neighbourhood of $z$ mapping into $U$.
The label is constant there by the same countable $T_1$ argument. Thus
the image lies in the fibre of $k$, which consists of $v_k$ and all
its incident edges. $\blacksquare$
