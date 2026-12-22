---
name: Rigid nine-point order of Euler characteristic minus one
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: euler-minus-one, status: lean, lean: TopologyByExample.RigidPoset.euler}
lean:
  type: TopologyByExample.RigidPoset.Space
  module: TopologyByExample.Spaces.RigidPoset
forms:
  subject: the rigid nine-point order of Euler characteristic minus one
---
## Definition

Let $Y$ be the disjoint union of three chains
$$
\{a\},\qquad \{b_0<b_1\},\qquad \{c_0<c_1<c_2\},
$$
with no relations between points of different chains. Add three points $p$, $q_0$ and $q_1$, all
below every point of $Y$, with $q_0<q_1$ and with $p$ comparable to neither $q_0$ nor $q_1$. The
open sets are the [upper sets](../../glossary/specialisation-preorder.md) of this order on nine
points. The space is the [asymmetric suspension](../../operators/asymmetric-suspension.md) of the
space $Y$ of upper sets of the three chains.

## Description

The three chains have different lengths, and this makes the space [rigid](rigid.md).
Each chain is [contractible](../../theorems/hyperconnected-isolated-point-implies-contractible.md), so $Y$ has Euler
characteristic $3$. Identifying $q_0$ with $q_1$ gives the
[two-pole extension](../../operators/two-pole-extension.md) $S(Y)$, and the quotient map is a homotopy
equivalence. By the [formula for two-pole extensions](../../theorems/two-pole-euler-characteristic.md)
the space has Euler characteristic $2-3=-1$. Hence its
[sum with a rationally acyclic space](../../theorems/sum-euler-minus-one.md) has
[vanishing Euler characteristic](../../properties/euler-characteristic-zero.md).
