---
name: Sharp layered space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨0, 0⟩⟩"}
lean:
  type: TopologyByExample.Spaces.SharpLayeredSpace.X
  module: TopologyByExample.Spaces.SparseTwin055
forms:
  subject: the sharp layered space
---
## Definition

The set $\mathbb{Z} \times (\mathbb{Z}/8\mathbb{Z})$ equipped with the upper-set topology of the partial order in which $(m, i) < (n, j)$ whenever $n \ge m + 2$, or $n = m + 1$ and $i + j \in \{0, 1, 2, 4\} \pmod 8$.

## Description

Level shifts and alternating-direction rotations act transitively on the space by order automorphisms and do not commute, while the asymmetric bipartite incidence graph between consecutive levels forces the stabilizer of $(0,0)$ to be trivial. Thus the space is $T_0$ and uniquely homogeneous with a nonabelian homeomorphism group.
