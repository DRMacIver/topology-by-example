---
name: 'A dense row of bridges makes the compact-open homeomorphism group discrete'
kind: general
concerns:
  properties: [compact-open-homeo-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.LineBridges.Rows.discrete_group
---
## Statement

The [compact-open topology](../properties/compact-open-homeo-group.md)
on the homeomorphism group of the
[space with rows of bridges](line-bridges-constant.md) is discrete
when one row is dense.

## Proof

Join two distinct points by an edge if they have no disjoint
neighbourhoods. The edges form the rays
$p_{i0},b_{i0},p_{i1},b_{i1},\ldots$, one for each row, and every
homeomorphism carries rays to rays in order. So it permutes the
bridges. Each bridge has a neighbourhood containing no other
bridge, hence is isolated in its orbit. A homeomorphism fixing the
first bridge $b_{i0}$ of a dense row maps that row's ray to itself,
so it fixes the first mark $p_{i0}$ and is
[the identity](line-bridges-trivial-stabilizer.md).
Apply the [isolated orbit point test](compact-open-isolated-orbit-point.md).
$\blacksquare$
