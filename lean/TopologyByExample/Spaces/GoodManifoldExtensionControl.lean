/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldPositiveAttachment
public import TopologyByExample.Spaces.GoodManifoldLocalOld

/-!
# Retaining every local control after an actual positive attachment

The literal completion topology has the new controls supplied by the concrete
attachment. Every earlier control transfers through the open old inclusion.
The forbidden origins are closed, so their complement supplies the lower-rank
neighborhood of the new origin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]
  (C : SlitCompletion.Data (old a.val) Fibre)

/-- The literal origin set is precisely the transported old origins together with the new one. -/
theorem completed_originSet :
    (completedStageHomeomorph a C).symm ''
      insert (C.fibre icoZero) (C.old '' oldOriginSet a.val) =
        {p : CompletedStage a C | ∃ b : PositiveIndex, p.val = origin b} := by
  ext p
  constructor
  · rintro ⟨q, hq, rfl⟩
    rcases hq with rfl | ⟨r, ⟨b, hb⟩, rfl⟩
    · exact ⟨a, rfl⟩
    · exact ⟨b, hb⟩
  · rintro ⟨b, hb⟩
    have hba : b.val ≤ a.val := by
      have hp := p.property
      rw [hb] at hp
      exact hp
    rcases hba.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      exact ⟨C.fibre icoZero, Or.inl rfl, Subtype.ext hb.symm⟩
    · let q : old a.val := ⟨origin b, hlt⟩
      exact ⟨C.old q, Or.inr ⟨q, ⟨b, rfl⟩, rfl⟩, Subtype.ext hb.symm⟩

/-- Blowdown on the transported carrier is the literal sum blowdown. -/
theorem completed_blowdown (p : C.Space) :
    blowdown ((completedStageHomeomorph a C).symm p).val =
      Sum.elim (fun q : old a.val ↦ blowdown q.val) (fun _ : Fibre ↦ nativeEnd a) p := by
  cases p <;> rfl

/-- The actual attachment extends every previously proved local control. -/
theorem localControl_of_positiveAttachment
    (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hc : CoherentBefore a.val t) :
    letI : TopologicalSpace (old a.val) :=
      inferInstanceAs (TopologicalSpace (earlierStages G S a.val t ht hc).Old)
    ∀ Q : PositiveAttachment G S a,
      LocalControl G S a.val (completedStageTopology a Q.completion) := by
  let D := earlierStages G S a.val t ht hc
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace D.Old)
  intro Q
  let C := Q.completion
  let : TopologicalSpace (stage a.val) := completedStageTopology a C
  let e := completedStageHomeomorph a C
  let inc : D.Old → stage a.val := fun p ↦ ⟨p.val, old_subset_stage a.val p.property⟩
  have hi : IsOpenEmbedding inc := isOpenEmbedding_completed_old a C
  let prev (b : Index) (hb : b < a.val) : D.Stage ⟨b, hb⟩ → stage a.val :=
    inc ∘ D.piece (some ⟨b, hb⟩)
  have hpemb (b : Index) (hb : b < a.val) : IsOpenEmbedding (prev b hb) :=
    hi.comp (D.isOpenEmbedding_piece (some ⟨b, hb⟩))
  refine {
    plane := ⟨completedStageChart a C (Classical.choice (D.nonempty_homeomorph_old a.property))⟩
    stripEmbedding := ?_
    stripDense := ?_
    blowdownContinuous := ?_
    originsClosed := ?_
    lowerOriginNeighbourhood := ?_
    fibreCharts := ?_
    verticalLimit := ?_
    compactTail := ?_ }
  · exact e.symm.isOpenEmbedding.comp Q.control.stripEmbedding
  · exact e.symm.surjective.denseRange.comp Q.control.stripDense e.symm.continuous
  · have hh := Q.control.blowdownContinuous.comp e.continuous
    apply hh.congr
    intro p
    symm
    exact (congrArg (fun q : CompletedStage a C ↦ blowdown q.val)
      (e.symm_apply_apply p)).symm.trans (completed_blowdown a C (e p))
  · exact (completed_originSet a C) ▸ e.symm.isClosedMap _ Q.control.originsClosed
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      let U : Set (stage a.val) := e ⁻¹' (C.old '' Q.forbidden)ᶜ
      refine ⟨U, Q.control.forbiddenClosed.isOpen_compl.preimage e.continuous, ?_, ?_⟩
      · change e (stageOriginPoint a.val a le_rfl) ∉ C.old '' Q.forbidden
        have he : e (stageOriginPoint a.val a le_rfl) = C.fibre icoZero :=
          completedStageHomeomorph_fibre a C icoZero
        rintro ⟨p, _, hp⟩
        have h := hp.trans he
        change Sum.inl _ = Sum.inr _ at h
        cases h
      · intro b hb hU
        rcases hb.eq_or_lt with heq | hlt
        · exact Or.inl (Subtype.ext heq)
        · apply Or.inr
          by_contra hn
          have hF := Q.rankCover b hlt (le_of_not_gt hn)
          apply hU
          refine ⟨⟨origin b, hlt⟩, hF, ?_⟩
          exact (completedStageHomeomorph_old a C ⟨origin b, hlt⟩).symm
    · obtain ⟨V, hV, hbV, hlow⟩ := (ht b.val hlt).lowerOriginNeighbourhood b le_rfl
      refine ⟨prev b.val hlt '' V, (hpemb b.val hlt).isOpenMap V hV,
        ⟨stageOriginPoint b.val b le_rfl, hbV, rfl⟩, ?_⟩
      intro c hca hcV
      obtain ⟨p, hp, he⟩ := hcV
      have hep : p.val = origin c := congrArg (fun p : stage a.val ↦ p.val) he
      have hcb : c.val ≤ b.val := by
        have hs := p.property
        rw [hep] at hs
        exact hs
      apply hlow c hcb
      have he' : stageOriginPoint b.val c hcb = p := Subtype.ext hep.symm
      rwa [he']
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      obtain ⟨j, hj, hf⟩ := Q.control.fibreChart
      refine ⟨e.symm ∘ j, e.symm.isOpenEmbedding.comp hj, ?_⟩
      intro r
      exact congrArg e.symm (hf r)
    · obtain ⟨j, hj, hf⟩ := (ht b.val hlt).fibreCharts b le_rfl
      refine ⟨prev b.val hlt ∘ j, (hpemb b.val hlt).comp hj, ?_⟩
      intro r
      exact congrArg (prev b.val hlt) (hf r)
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      exact e.symm.continuous.continuousAt.tendsto.comp Q.control.verticalLimit
    · let := t b.val hlt
      exact (hpemb b.val hlt).continuous.continuousAt.tendsto.comp
        ((ht b.val hlt).verticalLimit b le_rfl)
  · intro b hb K hK U hU
    rcases hb.eq_or_lt with heq | hlt
    · have hlim : IsSuccLimit a.val := heq ▸ b.property
      have hb' : b = (⟨a.val, hlim⟩ : LimitStage) := Subtype.ext heq
      subst b
      have hpre : e.symm ⁻¹' U ∈ 𝓝 (C.fibre icoZero) :=
        e.symm.continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨k, hk⟩ := Q.compactTail hlim K hK _ hpre
      refine ⟨k, fun n hn ha ↦ ?_⟩
      rintro _ ⟨r, hr, rfl⟩
      exact hk n hn ha ⟨r, hr, rfl⟩
    · let := t b.val hlt
      have hpre : prev b.val hlt ⁻¹' U ∈
          𝓝 (stageOriginPoint b.val (positiveLimit G b) le_rfl) :=
        (hpemb b.val hlt).continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨k, hk⟩ := (ht b.val hlt).compactTail b le_rfl K hK _ hpre
      refine ⟨k, fun n hn ha ↦ ?_⟩
      rintro _ ⟨r, hr, rfl⟩
      exact hk n hn ha ⟨r, hr, rfl⟩

/-- Every earlier completed stage remains open after the actual positive attachment. -/
theorem isOpenEmbedding_earlier_completed
    (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hc : CoherentBefore a.val t) :
    letI : TopologicalSpace (old a.val) :=
      inferInstanceAs (TopologicalSpace (earlierStages G S a.val t ht hc).Old)
    ∀ Q : PositiveAttachment G S a, ∀ b (hb : b < a.val),
      @IsOpenEmbedding (stage b) (stage a.val) (t b hb)
        (completedStageTopology a Q.completion)
        (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩) := by
  let D := earlierStages G S a.val t ht hc
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace D.Old)
  intro Q b hb
  let := completedStageTopology a Q.completion
  exact (isOpenEmbedding_completed_old a Q.completion).comp
    (D.isOpenEmbedding_piece (some ⟨b, hb⟩))

end TopologyByExample.GoodManifold
