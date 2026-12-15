/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCellLabels
public import TopologyByExample.Spaces.RigidCWComponent

/-!
# A nonseparable rigid CW complex

Attach a different infinite number of cells at each point, using the cardinal labels of
`TopologyByExample.RigidCellLabels`. The number can be recovered from the topology, so every
self-homeomorphism is the identity. The complex, and the component of any of its vertices,
have more than `2 ^ 𝔠` points.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.NonseparableRigidCW

open RigidCellLabels

/-- Use the cardinal labels and enumerations from the ordinal fixed point construction. -/
abbrev cellData : RigidCW.Data :=
  ⟨CellIndex, label, label_injective, continuum_le_label, levelEquiv, fiberEquiv, a₀⟩

/-- The rigid CW complex built from the cardinal labels. -/
abbrev Space : Type := cellData.X

/-- A vertex of the complex. -/
abbrev root : Space := ⟨0, cellData.a₀⟩

/-- The connected component of the vertex `root`. -/
abbrev RootComponent : Type := cellData.Component root

/-- The complex has more than `2 ^ 𝔠` points. -/
theorem not_mk_le : ¬#Space ≤ 2 ^ 𝔠 :=
  (lt_of_lt_of_le large_index cellData.mk_le).not_ge

/-- The component of a vertex has more than `2 ^ 𝔠` points. -/
theorem not_mk_rootComponent_le : ¬#RootComponent ≤ 2 ^ 𝔠 :=
  (lt_of_lt_of_le (large_label _) (cellData.component_mk_le root)).not_ge

end TopologyByExample.NonseparableRigidCW
