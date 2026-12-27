---
name: How a connected family of self-maps forces connectedness of map spaces
status: lean
lean: TopologyByExample.PseudoArcConstruction.connected_maps_of_family
---
## Statement

Let $P$ be the pseudo-arc and give spaces of continuous maps the
compact-open topology. If a nondegenerate connected subset of $C(P,P)$
contains a nonconstant map, then $C(Z,P)$ is connected for every
topological space $Z$.

## Proof

Take distinct maps in the given family $S$, at least one nonconstant.
There is a [subcontinuum separating their images](../../../theorems/maps-separated-subcontinuum.md)
on which at least one map still varies. Call that map $f$ and
the other $g$.

For every $\varepsilon>0$ the
[simultaneous approximation](simultaneous-approximation.md) gives
$Q,R:P\to P$ such that $QgR$ is constant at $p=(0,0)$ and $QfR$
is uniformly within $\varepsilon$ of the identity. The map
$h\mapsto QhR$ is continuous. Its image of $S$ is therefore
contained in the connected component $D$ of the constant map at
$p$. The compact-open topology on $C(P,P)$ is that of uniform
convergence. Since components are closed, the identity belongs
to $D$.

Now fix $u:Z\to P$ continuous. The map $h\mapsto hu$ from
$C(P,P)$ to $C(Z,P)$ is continuous. Its image of $D$ is a
connected set containing both $u$ and the constant map at $p$.
These sets cover $C(Z,P)$ and have a common member. $\blacksquare$
