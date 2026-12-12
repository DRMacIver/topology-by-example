/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Cyclic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Separation

/-!
# The centre of the identity component of a locally compact minimal group

Every element of this centre generates a subgroup with compact closure. We do not need
compact generation of the centre or any description of its factors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped IsMulCommutative

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a locally compact minimal group, cyclic subgroups of the centre of the identity
component have compact closure. -/
theorem compact_zpowers_of_central [LocallyCompactSpace G] [T2Space G] (hG : IsMinimalGroup G)
    (x : G) (hx : x ∈ connectedComponent (1 : G))
    (he : ∀ m ∈ connectedComponent (1 : G), x * m = m * x) :
    IsCompact (closure (Subgroup.zpowers x : Set G)) := by
  let H := Subgroup.connectedComponentOfOne G
  have : H.Normal := normal_component
  let B := H ⊓ Subgroup.centralizer (H : Set G)
  have : B.Normal := by infer_instance
  have : IsMulCommutative B := ⟨⟨fun a b => Subtype.ext
    ((Subgroup.mem_centralizer_iff.mp b.property.2) a.val a.property.1)⟩⟩
  have hB : IsClosed (B : Set G) := isClosed_connectedComponent.inter
    (isClosed_centralizer (H : Set G))
  have : LocallyCompactSpace B := hB.locallyCompactSpace
  have hc (m : G) (hm : m ∈ connectedComponent (1 : G)) (a : B) :
      MulAut.conjNormal m a = a := by
    apply Subtype.ext
    rw [MulAut.conjNormal_apply, Subgroup.mem_centralizer_iff.mp a.property.2 m hm,
      mul_inv_cancel_right]
  exact compact_zpowers_of_characters B hG hB hc characters_separate x
    ⟨hx, Subgroup.mem_centralizer_iff.mpr (fun m hm => (he m hm).symm)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
