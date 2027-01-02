---
name: 'Grid tested at finite-support paths'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: 'TopologyByExample.Alpha.Transversal.Paths.First'
  module: TopologyByExample.Spaces.TransversalPaths
forms:
  subject: 'the grid tested at finite-support paths'
---
## Definition

Use pairs $(p,m)$ of a finite binary word and a natural number.
The origin $o$ is the empty word at height zero. For an infinite
binary sequence $z$ and a natural number $k$ put
$$
 C(z,k)=\{(p,m): |p|\ge k,\ p\restriction k=z\restriction k\}.
$$
A set $A$ passes the test if for each $z$ with only finitely many ones
there is $k$ such that $A\cap C(z,k)=\varnothing$.

A set is open if it omits $o$ or contains all but finitely many
points of every set passing the test.

## Description

[Convergence to the origin](../../theorems/transversal-path-tests.md)
is exactly the test used in the definition. The countably many paths
give a [countable $k$-network](countable-k-network.md).
This passes to the [countable power](../../theorems/countable-power-countable-k-network.md),
so both the [full](../../theorems/locally-countable-k-network-implies-full-transversal-dichotomy.md)
and [partial](../../theorems/locally-countable-k-network-implies-partial-transversal-dichotomy.md)
dichotomies hold there. The [product](../word-grid-product/index.md)
with the [grid with height bounds](../height-bound-grid/index.md)
[fails the partial dichotomy](../word-grid-product/partial-transversal-dichotomy.md).
