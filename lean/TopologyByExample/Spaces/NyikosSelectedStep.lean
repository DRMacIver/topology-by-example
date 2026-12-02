/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosStep

/-!
# The successor fulfils the scheduled requirements

Closedness in the completed stage pulls back to the original earlier strip,
including closedness relative to a finite-height subspace. The actual chosen
separators therefore contain the scheduled set when required. Every new tail
also contains exactly the prescribed ladder centres used in the later closure
propagation argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

namespace SuccessorPieces

variable {a : OmegaOne} [TopologicalSpace (InitialStrip (blockCoordinate a 0))]
variable {L : Ladder (blockCoordinate a 0)} {R : ℕ → SeparationSet (blockCoordinate a 0)}
variable (P : SuccessorPieces L R)

/-- The old physical inclusion has the same final-carrier point. -/
@[simp]
theorem oldInclusion_val (x : InitialStrip (blockCoordinate a 0)) :
    (P.oldInclusion x).val = Record.physicalPoint x := rfl

/-- The old physical inclusion preserves vertical heights. -/
theorem oldInclusion_height (x : InitialStrip (blockCoordinate a 0)) :
    (P.oldInclusion x).val.2.2 = x.val.2 :=
  congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)

/-- A closed set in the completed carrier has closed earlier trace. -/
theorem isClosed_old_trace {S : Set Point}
    (hS : IsClosed ((fun x : P.Space ↦ x.val) ⁻¹' S)) :
    IsClosed ((Record.physicalPoint (a := blockCoordinate a 0)) ⁻¹' S) :=
  hS.preimage P.isOpenEmbedding_oldInclusion.continuous

/-- Relative closedness below a height cut also restricts to the earlier strip. -/
theorem isClosed_old_height_trace {S : Set Point} (k : ℕ)
    (hS : IsClosed ((fun x : {x : P.Space | x.val.2.2 < k} ↦ x.val.val) ⁻¹' S)) :
    IsClosed ((fun x : {x : InitialStrip (blockCoordinate a 0) | x.val.2 < k} ↦
      Record.physicalPoint x.val) ⁻¹' S) := by
  let f : {x : InitialStrip (blockCoordinate a 0) | x.val.2 < k} →
      {x : P.Space | x.val.2.2 < k} :=
    fun x ↦ ⟨P.oldInclusion x.val, by
      simpa only [mem_ofPred_eq, P.oldInclusion_height] using x.property⟩
  have hf : Continuous f :=
    (P.isOpenEmbedding_oldInclusion.continuous.comp continuous_subtypeVal).subtype_mk _
  exact hS.preimage hf

end SuccessorPieces

namespace Record

/-- Containment of the earlier trace gives containment of the same bounded original set. -/
theorem subset_ofSeparationSet {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : SeparationSet a) {S : Set Point} (hS : ∀ x ∈ S, (physicalEquiv x).1 < a)
    (hr : physicalPoint ⁻¹' S ⊆ r.carrier) : S ⊆ (ofSeparationSet r).carrier := by
  intro x hx
  let y : InitialStrip a := ⟨physicalEquiv x, hS x hx⟩
  refine ⟨y, hr ?_, rfl⟩
  change physicalEquiv.symm (physicalEquiv x) ∈ S
  rw [physicalEquiv.symm_apply_apply]
  exact hx

end Record

namespace StageDatum

variable {a : OmegaOne} (h : ∀ b, b < a → StageDatum b)
variable (hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)))

/-- The chosen successor handles its scheduled countable set and its prescribed ladder centres. -/
theorem nextDatum_selected (E : StripEnumeration) (G : GuessingLadderSystem)
    (ha : 0 < a.toOrd.val) : (nextDatum h hg E G ha).Selected E G := by
  let := earlierTopology h hg
  let T := chooseAttachment h hg E G ha
  have hbound : ∀ x ∈ scheduled E a ha, (physicalEquiv x).1 < blockCoordinate a 0 := by
    obtain ⟨b, hb, hE⟩ := scheduled_bounded E a ha
    exact fun x hx ↦ (hE x hx).trans hb
  refine { closed_cover := ?_, relative_cover := ?_, centres := ?_ }
  · intro _ hclosed
    apply Record.subset_ofSeparationSet T.separators.z hbound
    apply T.separators.z_contains
    exact T.pieces.isClosed_old_trace hclosed
  · intro _ k hheight hclosed
    by_cases hA : IsClosed (earlierScheduled E ha)
    · exact Or.inl (Record.subset_ofSeparationSet T.separators.z hbound
        (T.separators.z_contains hA))
    · apply Or.inr
      apply Record.subset_ofSeparationSet (T.separators.w k) hbound
      apply T.separators.w_contains k hA
      · intro x hx
        have hh := hheight hx
        have he : (Record.physicalPoint x).2.2 = x.val.2 :=
          congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
        change x.val.2 < k
        exact he ▸ hh
      · exact T.pieces.isClosed_old_height_trace k hclosed
  · intro _ j m n hmn i
    refine ⟨T.pieces.data.old (centre _ ⟨(j, n), i⟩),
      T.pieces.centre_mem_tail j hmn i, ?_⟩
    rw [T.pieces.modelPoint_old]
    rfl

end StageDatum

end TopologyByExample.NyikosDowker
