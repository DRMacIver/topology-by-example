---
name: 'Sequentiality of compactly generated $\Delta$-spaces'
kind: implication
hypotheses: [k2-space, delta-set-space]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_delta
lean_proof: >-
  @TopologyByExample.CompactRadialLayers.sequential_delta X t h1 h2
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[$\Delta$-space](../properties/delta-set-space.md) is
[sequential](../properties/sequential.md).

## Proof

Suppose $A$ is sequentially closed but not closed.
It has [compact traces](compact-clusters-intersection.md)
and [countably compact inverse images](compact-clusters-preimage.md)
under compact Hausdorff tests. Thus $A$ contains a nonempty compact
subspace $H$ in which every countable family of nonempty relatively
open sets has
[uncountable intersection](compact-obstruction-uncountable-intersections.md).

In particular $H$ is infinite. Choose a function $r:X\to\mathbb N$
unbounded on $H$, then a [majorant](delta-set-space-majorants.md)
$g\ge r$ with closed sublevel sets. The open sets $\{x:g(x)>n\}$
all meet $H$ and have empty intersection, a contradiction. $\blacksquare$
