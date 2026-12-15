/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.ShadowedRigid

/-!
# A rigid locally arc connected space that is not well-filtered (TBE-OP-10862)

The rigid square with a cofinite shadow copy (`TopologyByExample.ShadowedRigid.Pt`) is rigid and
locally arc connected but not well-filtered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function Cardinal
open scoped unitInterval
open TopologyByExample.ShadowedRigid TopologyByExample.ShadowedRigid.Pt

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10862

/-- TBE-OP-10862 has a positive answer: the rigid square with a cofinite shadow copy. -/
theorem curated100Frontier10862 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10862 := by
  have := RigidSquare.compactSpace
  have := RigidSquare.metrizableSpace
  have := RigidSquare.locallyConnectedSpace
  have := RigidSquare.rigidSpace
  have : LocallyArcConnectedSpace RigidSquare := Peano.locallyArcConnectedSpace
  have hcard : 𝔠 ≤ #RigidSquare := by
    have hinj : Injective fun t : I ↦
        (RigidAttachment.baseIncl (d := RigidAttachmentsConstruction.squareDenseSeq)
          ((t, 0) : I × I) : RigidSquare) :=
      fun s t h ↦ congrArg Prod.fst (RigidAttachment.isClosedEmbedding_baseIncl.injective h)
    rw [← mk_unitInterval]
    exact mk_le_of_injective hinj
  have : Infinite RigidSquare := Cardinal.infinite_iff.2 (aleph0_lt_continuum.le.trans hcard)
  have hinf : ∀ U : Set RigidSquare, IsOpen U → U.Nonempty → U.Infinite := by
    rintro U hU ⟨x, hx⟩ hfin
    apply RigidSquare.not_hasIsolatedPoint
    refine ⟨x, ?_⟩
    have : ({x} : Set RigidSquare) = U ∩ (U \ {x})ᶜ := by
      ext y
      simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, mem_sdiff, not_and, not_not]
      constructor
      · rintro rfl
        exact ⟨hx, fun _ ↦ rfl⟩
      · rintro ⟨h1, h2⟩
        exact h2 h1
    rw [this]
    exact hU.inter (hfin.subset sdiff_subset).isClosed.isOpen_compl
  exact ⟨Pt RigidSquare, inferInstance, locallyArcConnectedSpace hinf hcard, rigidSpace hinf,
    notWellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10862
