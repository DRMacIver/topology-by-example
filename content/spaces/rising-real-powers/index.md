---
name: Sum of real powers of increasing cardinalities
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RisingRealPowers.Space
  module: TopologyByExample.Spaces.RisingRealPowers
forms:
  subject: the sum of real powers of increasing cardinalities
---
## Definition

Start with $I_0=[0,1]$. For each $n\ge 0$ take the product
$X_n=\mathbb R^{I_n}$ and let $I_{n+1}$ be the underlying set of $X_n$.
Take the disjoint sum of the spaces $X_n$.

## Description

The space is [strongly locally homogeneous](strongly-locally-homogeneous.md),
yet its homeomorphism group has [infinitely many orbits](finitely-many-orbits.md).
The summands are the connected components and have strictly increasing
cardinalities, so no homeomorphism can exchange any two of them.
