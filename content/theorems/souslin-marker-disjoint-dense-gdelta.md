---
name: Disjoint dense Gδ sets on a tree with marker coordinates
kind: general
concerns: {properties: [weakly-volterra, omega-resolvable]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.dense_gdelta
---
## Statement

For any colour space and any schedules as in the
[marker construction](souslin-colours-realization.md), the
resulting space contains a sequence of pairwise disjoint
dense $G_\delta$ sets.

## Proof

Choose a countably infinite level $\alpha$ and restrict
each code to the coordinates below $\alpha$. This map
$r$ into $2^\alpha$ has countable range. Nodes below
$\alpha$ form a countable set, and a node at or above
$\alpha$ has the same restriction as its predecessor on
that level, allowing the node itself as predecessor.
Each subset of the range has countable complement in
the range, so its inverse image is $G_\delta$.

Codes of the level $\alpha$ nodes are dense in $2^\alpha$.
Indeed, force any finite list of earlier bits on a cone and
take the predecessor of an extension at or above $\alpha$.
[Split this dense set](dense-subsets-crowded-second-countable-split.md)
into disjoint dense subsets, allowing some unused points.

The inverse image of each of these sets is dense. In any
nonempty basic rectangle, first find one of its level codes
matching the finitely specified bits below $\alpha$. Starting
at the corresponding node, force the remaining finitely many
bits on a higher cone and then take an extension with an
allowed colour. This gives the required point. $\blacksquare$
