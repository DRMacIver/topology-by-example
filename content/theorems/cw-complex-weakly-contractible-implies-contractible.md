---
name: 'Weakly contractible CW complexes are contractible'
kind: implication
hypotheses: [cw-complex, weakly-contractible]
conclusion: contractible
status: lean
lean: TopologyByExample.WeakCW.contractible
cross_ids:
  pi-base: [T000893]
---
## Statement

Every weakly contractible CW complex is contractible.

## Proof

Fix a point $c$ of the complex. Join every vertex to $c$ by a path,
which is possible by weak contractibility. Suppose a contraction to $c$
has been defined on the $k$-skeleton. For each $(k+1)$-cell prescribe a map
on the boundary of $[0,1]\times D^{k+1}$. Use the characteristic map at
time zero, the constant $c$ at time one and the given contraction of the
attaching map on the side. The prescriptions agree where they overlap.
This boundary is a sphere, so the map is nullhomotopic and extends over
the cylinder by coning. The extensions descend to the closed cells because
they agree on identified boundary points.

At each stage these maps fit together continuously. Indeed the adjoint
map into the space of paths with the compact-open topology is continuous
on each closed cell, hence continuous on the skeleton by the weak topology.
Evaluation is continuous since the interval is locally compact. The stages
agree on earlier skeleta, so their union defines a contraction on the whole
complex, continuous by the same argument.
$\blacksquare$
