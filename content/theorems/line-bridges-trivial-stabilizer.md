---
name: 'A homeomorphism fixing the first mark of a dense row of bridges is the identity'
kind: general
concerns:
  properties: [nontrivial-point-stabilizers, rigid]
status: lean
lean: TopologyByExample.LineBridges.Rows.determines
---
## Statement

In the [construction by rows of bridges](line-bridges-constant.md),
any homeomorphism of the enlarged space fixing the first mark
$p_{i0}$ of a dense row is the identity.

## Proof

Join distinct points of the enlarged space by an edge if they
have no disjoint neighbourhoods. The nontrivial components of
this graph are precisely the rays
$$
p_{i0}, b_{i0}, p_{i1}, b_{i1}, p_{i2}, \ldots
$$
Indeed, old points are separated from one another inside the
open Hausdorff subspace $Y$. A bridge can be separated from
any old point other than its endpoints by taking short enough
intervals. Two bridges with disjoint endpoint sets can likewise
be separated. Consecutive bridges use opposite sides of the
same chart at their shared endpoint, so these too can be
separated. The listed edges follow from the neighbourhoods
at each bridge.

A homeomorphism preserves this graph. It takes the initial
vertex of a ray to the initial vertex of some ray, and must then
follow the new ray in order. In particular it permutes the
bridges, so it restricts to a homeomorphism of $Y$. If it fixes
the initial vertex of a dense row, it fixes all marks of that
row. Since $Y$ is Hausdorff, it fixes $Y$ pointwise. Every
bridge is then fixed as well. $\blacksquare$
