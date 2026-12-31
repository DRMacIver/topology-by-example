---
name: Eighty-vertex order complex
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FinitePoset.SmallOrders.Seifert.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.FinitePoset.SmallOrders.Seifert.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FinitePoset.SmallOrders.Seifert.nontrivial}
lean:
  type: TopologyByExample.FinitePoset.SmallOrders.Seifert.Space
  module: TopologyByExample.Spaces.SeifertOrder.Manifold
forms:
  subject: the eighty-vertex order complex
---
## Definition

Take the partial order $P$ on $\{0,\ldots,79\}$ given below. The
**eighty-vertex order complex** $M$ consists of all vectors
$(t_0,\ldots,t_{79})\in[0,1]^{80}$ with $\sum_i t_i=1$ for which
$\{i:t_i>0\}$ is a chain in $P$. Give $M$ the subspace topology.

To specify the order, let $\sigma$ cycle each list on the left from
left to right, taking the last entry back to the first. The right
column gives the immediate predecessors of the **first** entry.
Apply $\sigma$ to both sides of these relations to obtain all the
others. For example, $10$ covers $2$ and $7$, so $14$ covers $0$
and $8$. Take the reflexive transitive closure.

| Cycle of $\sigma$ | Immediate predecessors of the first entry |
| --- | --- |
| 0, 3, 1, 4, 2 | — |
| 5, 6, 7, 8, 9 | — |
| 10, 14, 17, 20, 13 | 2, 7 |
| 11, 15, 18, 21, 23 | 2, 6 |
| 12, 16, 19, 22, 24 | 2, 8 |
| 25, 26, 27, 28, 29 | 6, 8 |
| 30, 31, 32, 33, 34 | 0, 1 |
| 35, 36, 37, 38, 39 | 0, 5 |
| 40, 41, 42, 43, 44 | 11, 12, 13, 38 |
| 45, 46, 47, 48, 49 | 22, 32, 34, 36 |
| 50, 51, 52, 53, 54 | 13, 16, 28, 33 |
| 55, 56, 57, 58, 59 | 10, 11, 21, 28, 37 |
| 60, 61, 62, 63, 64 | 12, 18, 28, 36, 39 |
| 65, 66, 67, 68, 69 | 16, 17, 18, 27, 35 |
| 70, 71, 72, 73, 74 | 41, 57, 64, 65, 68 |
| 75, 76, 77, 78, 79 | 44, 46, 48, 50, 54, 59, 60 |

## Description

This [compact](compact.md), [path connected](path-connected.md)
[CW-complex](cw-complex.md) is a [homogeneous three-manifold](homogeneous.md).
It is [aspherical](aspherical.md), yet its
[first integral homology vanishes](trivial-first-homology.md).
Its [integral homology](torsion-free-homology.md) is that of a
three-sphere. The permutation $\sigma$ induces a
[fixed-point-free homeomorphism](homeomorphism-fixed-point-property.md)
of order five.
