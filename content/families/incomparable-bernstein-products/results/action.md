---
name: 'The compact-open homeomorphism group'
order: 9
status: lean
lean: TopologyByExample.BernsteinAction.Cross.iso_apply
---
## Statement

The natural map
$$
\prod_{i\in A}\operatorname{Homeo}(G_i)\longrightarrow
\operatorname{Homeo}(X_A),\qquad
(h_i)_{i\in A}\longmapsto \big(x\mapsto (h_i(x_i))_{i\in A}\big)
$$
is a topological group isomorphism for the compact-open topologies.

## Proof

It respects composition, and [coordinate independence](coordinates.md)
applied to a homeomorphism and its inverse gives the inverse map by
restriction and projection. These operations are continuous as in
the [evaluation argument](evaluation.md).

In the forward direction, joint continuity of evaluation in each
factor makes $((h_i),x)\mapsto (h_i(x_i))$ continuous. For a compact
$K\subseteq X_A$ and open $U$ containing its image under a given
tuple, the tube lemma gives a neighbourhood of the tuple throughout
which $K$ is still sent into $U$. This gives compact-open continuity. $\blacksquare$
