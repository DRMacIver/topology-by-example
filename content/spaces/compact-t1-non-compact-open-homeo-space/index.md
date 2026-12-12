---
name: Compact $T_1$ non-compact-open homeomorphism space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨.apex⟩"}
lean:
  type: TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
  module: TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
forms:
  subject: the compact $T_1$ non-compact-open homeomorphism space
---
## Definition

The space $(\mathbb{N} \times \mathbb{Z}) \cup \{\text{apex}, \infty\}$ in which every grid point $(n, k)$ is isolated, open neighbourhoods of $\text{apex}$ contain all but finitely many points of the half-grid $\mathbb{N} \times \mathbb{N}$, and open neighbourhoods of $\infty$ are cofinite.

## Description

The space is compact and $T_1$ (though not Hausdorff). Shifting row $n$ by $+1$ defines a sequence of homeomorphisms converging to the identity in the compact-open topology, yet their inverses fail to map the compact open half-grid $\{\text{apex}\} \cup (\mathbb{N} \times \mathbb{N})$ into itself, showing that inversion is discontinuous in the compact-open topology.
