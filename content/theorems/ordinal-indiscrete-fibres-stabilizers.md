---
name: Point stabilizers in an ordinal with indiscrete fibres
kind: general
concerns: {properties: [artinian, hereditarily-connected, nontrivial-point-stabilizers]}
status: lean
lean: TopologyByExample.OrdinalFibres.stabilizers
---
## Statement

A nonempty [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md)
if and only if at least one fibre has three or more points or at least two
fibres have two or more points each.

## Proof

[Every homeomorphism acts separately on the fibres](ordinal-indiscrete-fibres-homeomorphisms.md).
For a point $x$, a nonidentity homeomorphism fixing $x$ must move some
$y\ne x$ to a third point in the same fibre as $y$. Conversely, if two
distinct points other than $x$ belong to one fibre, interchanging them
gives such a homeomorphism.

Thus the stabilizer of $x$ is nontrivial precisely when deleting $x$
leaves two distinct points in some fibre. This holds for every $x$ under
either stated condition. If neither holds, all fibres are singletons
except for at most one pair. Delete a point of that pair if it exists,
and otherwise any point. No fibre then contains two points. $\blacksquare$
