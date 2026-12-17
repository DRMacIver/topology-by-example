/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Spaces.GoodManifoldPart01
public import TopologyByExample.Spaces.GoodManifoldPart02
public import TopologyByExample.Spaces.SparseTwin052
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.TinyBundle020

/-!
# Good's manifold and Prüfer-attached spaces (part 3)

Consolidated module combining the following components:
- `GoodManifoldBands`: Disjoint supports for ladder fibre envelopes
- `GoodManifoldLocal`: Controls retained at a completed stage
- `GoodManifoldCompletion`: Transporting an actual slit completion to the fixed stage carrier
- `GoodManifoldInitialControl`: The actual initial stage with all retained controls
- `GoodManifoldRecursion`: Coherent transfinite choice of stage topologies
- `GoodManifoldLocalOld`: Passing completed-stage controls to the next old stage
- `GoodManifoldStages`: Assembling coherent planar stages
- `GoodManifoldOrigins`: The closed origin subspace in the coherent surface
- `GoodManifoldInducedOrigins`: The topology actually induced on the origins
- `GoodManifoldInducedOriginProfile`: Recovering the ordinal profile from the surface
- `GoodManifoldInducedOriginEmbedding`: Closed origin copies for the induced profile

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Disjoint supports for ladder fibre envelopes -/

noncomputable section
open Set Order Filter Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (a : LimitStage)

/-- A point precedes an ordinal cut exactly when its ordinal coordinate does. -/
theorem lt_cut_iff (p : LongRay) (b : Index) :
    p < cut b ↔ (ofLex p).1 < indexEquiv b := by
  obtain ⟨⟨c, t⟩, rfl⟩ := toLex.surjective p
  change toLex (c, t) < toLex (indexEquiv b, icoZero) ↔ c < indexEquiv b
  constructor
  · intro h
    rcases toLex_lt_toLex.1 h with h | ⟨_, h⟩
    · exact h
    · exact (not_lt_of_ge (icoZero_le t) h).elim
  · exact fun h ↦ toLex_lt_toLex.2 (Or.inl h)

/-- Ladder cuts approach their limit cut in the long ray. -/
theorem tendsto_ladder_cut :
    Tendsto (fun n ↦ cut ((G.ladder a).point n)) atTop (𝓝 (cut a.val)) := by
  rw [tendsto_order]
  constructor
  · intro p hp
    have hp' : indexEquiv.symm (ofLex p).1 < a.val := by
      rw [← indexEquiv.lt_iff_lt, OrderIso.apply_symm_apply]
      exact (lt_cut_iff p a.val).1 hp
    obtain ⟨n, hn⟩ := (G.ladder a).cofinal _ hp'
    refine eventually_atTop.2 ⟨n, fun m hm ↦ ?_⟩
    rw [lt_cut_iff, ← indexEquiv.apply_symm_apply (ofLex p).1, indexEquiv.lt_iff_lt]
    exact hn.trans_le ((G.ladder a).strictMono.monotone hm)
  · intro p hp
    exact Eventually.of_forall fun n ↦ (strictMono_cut ((G.ladder a).below n)).trans hp

/-- One chosen cut strictly between consecutive ladder cuts. -/
def bandMid (n : ℕ) : LongRay :=
  Classical.choose (exists_between (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))

/-- The chosen cut lies above its preceding ladder point. -/
theorem ladder_cut_lt_bandMid (n : ℕ) : cut ((G.ladder a).point n) < bandMid G a n :=
  (Classical.choose_spec (exists_between
    (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))).1

/-- The chosen cut lies below its following ladder point. -/
theorem bandMid_lt_ladder_cut (n : ℕ) : bandMid G a n < cut ((G.ladder a).point (n + 1)) :=
  (Classical.choose_spec (exists_between
    (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))).2

/-- The intermediate cuts are strictly increasing. -/
theorem strictMono_bandMid : StrictMono (bandMid G a) :=
  strictMono_nat_of_lt_succ fun n ↦ (bandMid_lt_ladder_cut G a n).trans
    (ladder_cut_lt_bandMid G a (n + 1))

/-- The intermediate cuts approach the new limit cut. -/
theorem tendsto_bandMid : Tendsto (bandMid G a) atTop (𝓝 (cut a.val)) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le (tendsto_ladder_cut G a)
    ((tendsto_ladder_cut G a).comp (tendsto_add_atTop_nat 1))
    (fun n ↦ (ladder_cut_lt_bandMid G a n).le) (fun n ↦ (bandMid_lt_ladder_cut G a n).le)

/-- Positive height thresholds, strictly below one and tending to one. -/
def bandHeight (n : ℕ) : Ioc (0 : ℝ) 1 :=
  ⟨NestedRectangles.halfWidth n, NestedRectangles.halfWidth_pos n,
    (NestedRectangles.halfWidth_lt_one n).le⟩

/-- The thresholds approach the height of the collapsed fibres. -/
theorem tendsto_bandHeight :
    Tendsto bandHeight atTop (𝓝 (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)) :=
  tendsto_subtype_rng.2 NestedRectangles.tendsto_halfWidth

/-- A disjoint open band about the next ladder fibre, high in the strip. -/
def targetBand (n : ℕ) : Set (LongRay × Ioc (0 : ℝ) 1) :=
  Ioo (bandMid G a n) (bandMid G a (n + 1)) ×ˢ Ioi (bandHeight n)

/-- The target bands are open. -/
theorem isOpen_targetBand (n : ℕ) : IsOpen (targetBand G a n) := isOpen_Ioo.prod isOpen_Ioi

/-- The target bands are pairwise disjoint. -/
theorem pairwise_disjoint_targetBand :
    Pairwise (fun m n ↦ Disjoint (targetBand G a m) (targetBand G a n)) := by
  have hlt : ∀ m n : ℕ, m < n → Disjoint (targetBand G a m) (targetBand G a n) := by
    intro m n hmn
    apply disjoint_left.2
    intro p hp hp'
    exact (not_lt_of_ge ((strictMono_bandMid G a).monotone (Nat.succ_le_of_lt hmn)))
      (hp'.1.1.trans hp.1.2)
  intro m n hmn
  rcases lt_or_gt_of_ne hmn with h | h
  · exact hlt m n h
  · exact (hlt n m h).symm

/-- Every neighbourhood of the missing limit point contains all sufficiently late bands. -/
theorem targetBand_shrink (V : Set (LongRay × Ioc (0 : ℝ) 1))
    (hV : V ∈ 𝓝 (cut a.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) :
    ∀ᶠ n : ℕ in atTop, targetBand G a n ⊆ V := by
  obtain ⟨U, hU, W, hW, hUW⟩ := mem_nhds_prod_iff.1 hV
  have hu := tendsto_smallSets_iff.1
    ((tendsto_bandMid G a).Ioo ((tendsto_bandMid G a).comp (tendsto_add_atTop_nat 1))) U hU
  have hw := tendsto_smallSets_iff.1
    (tendsto_bandHeight.Ioc tendsto_const_nhds) W hW
  filter_upwards [hu, hw] with n hn hnW
  intro p hp
  exact hUW ⟨hn hp.1, hnW ⟨hp.2, p.2.property.2⟩⟩

/-- The collapsed point at the limit ordinal is absent from its old stage. -/
theorem missing_old_limit :
    (cut a.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)) ∉
      range (fun p : old a.val ↦ blowdown p.val) := by
  rintro ⟨⟨p, hp⟩, he⟩
  cases p with
  | inl p =>
    have ht : (p.2 : ℝ) = 1 := congrArg (fun z : LongRay × Ioc (0 : ℝ) 1 ↦ z.2.val) he
    exact (ne_of_lt p.2.property.2) ht
  | inr p =>
    have hc : cut p.1.val = cut a.val := congrArg Prod.fst he
    have ha : p.1.val = a.val := strictMono_cut.injective hc
    exact (ne_of_lt hp) ha

/-- The old-stage supports are inverse images of the disjoint high bands. -/
def oldBand (n : ℕ) : Set (old a.val) :=
  (fun p : old a.val ↦ blowdown p.val) ⁻¹' targetBand G a n

/-- Continuous blowdown gives open supports in the actual old-stage topology. -/
theorem isOpen_oldBand [TopologicalSpace (old a.val)]
    (hc : Continuous (fun p : old a.val ↦ blowdown p.val)) (n : ℕ) : IsOpen (oldBand G a n) :=
  (isOpen_targetBand G a n).preimage hc

/-- The supports in the old stage are pairwise disjoint. -/
theorem pairwise_disjoint_oldBand :
    Pairwise (fun m n ↦ Disjoint (oldBand G a m) (oldBand G a n)) :=
  fun _ _ h ↦ (pairwise_disjoint_targetBand G a h).preimage _

/-- Every part of the selected old fibre lies in its prescribed support. -/
theorem fibre_mem_oldBand (n : ℕ) (t : Fibre) :
    (⟨fibrePoint (positiveLadder G a n) t, (G.ladder a).below (n + 1)⟩ : old a.val) ∈
      oldBand G a n := by
  exact ⟨⟨bandMid_lt_ladder_cut G a n, ladder_cut_lt_bandMid G a (n + 1)⟩,
    NestedRectangles.halfWidth_lt_one n⟩

/-- The supports are locally finite in any old-stage topology with continuous blowdown. -/
theorem locallyFinite_oldBand [TopologicalSpace (old a.val)]
    (hc : Continuous (fun p : old a.val ↦ blowdown p.val)) : LocallyFinite (oldBand G a) := by
  apply PrueferAttachment.locallyFinite_of_missing_limit hc (missing_old_limit a)
  intro V hV
  filter_upwards [targetBand_shrink G a V hV] with n hn
  exact preimage_mono hn

end TopologyByExample.GoodManifold
end

/-! ## Controls retained at a completed stage -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- A fibre already present in a completed stage. -/
def stageFibre (a : Index) (b : PositiveIndex) (hb : b.val ≤ a) (r : Fibre) : stage a :=
  ⟨fibrePoint b r, hb⟩

/-- An origin already present in a completed stage. -/
def stageOriginPoint (a : Index) (b : PositiveIndex) (hb : b.val ≤ a) : stage a :=
  stageFibre a b hb icoZero

/-- The original vertical line below an origin already present in the stage. -/
def stageVertical (a : Index) (b : PositiveIndex) (hb : b.val ≤ a)
    (r : Ioo (0 : ℝ) 1) : stage a :=
  ⟨stripPoint (positiveCut b, r), strictMono_cut (hb.trans_lt (lt_next a))⟩

/-- The selected ladder positions that rise by one rank at their limit. -/
def Active (G : ClubGuessingStarSequence) (S : StationaryLevels) (b : LimitStage) (n : ℕ) : Prop :=
  S.level ((G.ladder b).point (n + 1)) + 1 = S.level b

/-- Precisely the geometric controls retained by the actual completed-stage construction. -/
structure LocalControl (G : ClubGuessingStarSequence) (S : StationaryLevels)
    (a : Index) (t : TopologicalSpace (stage a)) : Prop where
  /-- The completed stage is a plane. -/
  plane : letI := t; Nonempty (stage a ≃ₜ (ℝ × ℝ))
  /-- The original bounded strip retains its topology and stays open. -/
  stripEmbedding : @IsOpenEmbedding (BoundedStrip a) (stage a) inferInstance t (boundedStripPoint a)
  /-- Every inserted point is approached by the original strip. -/
  stripDense : letI := t; DenseRange (boundedStripPoint a)
  /-- The literal blowdown remains continuous. -/
  blowdownContinuous : @Continuous (stage a) (LongRay × Ioc (0 : ℝ) 1) t inferInstance
    (fun p ↦ blowdown p.val)
  /-- The entire bounded origin set is closed. -/
  originsClosed : letI := t; IsClosed {p : stage a | ∃ b : PositiveIndex, p.val = origin b}
  /-- Each origin has a neighbourhood whose other origins have smaller rank. -/
  lowerOriginNeighbourhood : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    ∃ U : Set (stage a), IsOpen U ∧ stageOriginPoint a b hb ∈ U ∧
      ∀ c : PositiveIndex, ∀ hc : c.val ≤ a, stageOriginPoint a c hc ∈ U →
        c = b ∨ S.level c.val < S.level b.val
  /-- Every earlier fibre retains an actual standard insertion chart. -/
  fibreCharts : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    ∃ j : PrueferAttachment.Attached PrueferAttachment.planeSlit → stage a,
      IsOpenEmbedding j ∧ ∀ r : Fibre,
        j (PrueferAttachment.fibre PrueferAttachment.planeSlit r) = stageFibre a b hb r
  /-- The central vertical converges to its inserted origin. -/
  verticalLimit : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    Tendsto (stageVertical a b hb) atTop (𝓝 (stageOriginPoint a b hb))
  /-- Every fixed compact fibre head is eventually captured along the active ladder. -/
  compactTail : letI := t; ∀ b : LimitStage, ∀ hb : b.val ≤ a,
    ∀ K : Set Fibre, IsCompact K →
      ∀ U ∈ 𝓝 (stageOriginPoint a (positiveLimit G b) hb), ∃ k : ℕ, ∀ n ≥ k,
        Active G S b n →
          stageFibre a (positiveLadder G b n) (((G.ladder b).below (n + 1)).le.trans hb) '' K ⊆ U

/-- A closed origin set with lower-rank neighbourhoods has closed upper rank levels. -/
theorem isClosed_upper_origin_rank {Y : Type*} {A : Type*} [TopologicalSpace Y]
    (o : A → Y) (rank : A → ℕ) (hc : IsClosed (range o))
    (hlower : ∀ b : A, ∃ U : Set Y, IsOpen U ∧ o b ∈ U ∧
      ∀ c : A, o c ∈ U → c = b ∨ rank c < rank b) (n : ℕ) :
    IsClosed (o '' {b | n ≤ rank b}) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  by_cases hyo : y ∈ range o
  · obtain ⟨b, rfl⟩ := hyo
    have hb : rank b < n := by
      by_contra h
      exact hy ⟨b, le_of_not_gt h, rfl⟩
    obtain ⟨U, hU, hbU, hlow⟩ := hlower b
    refine ⟨U, ?_, hU, hbU⟩
    intro y hyU
    rintro ⟨c, hc, rfl⟩
    rcases hlow c hyU with rfl | hcb
    · exact (not_le_of_gt hb) hc
    · exact (not_le_of_gt (hcb.trans hb)) hc
  · refine ⟨(range o)ᶜ, ?_, hc.isOpen_compl, hyo⟩
    exact compl_subset_compl.2 (image_subset_range _ _)

end TopologyByExample.GoodManifold
end

/-! ## Transporting an actual slit completion to the fixed stage carrier -/

noncomputable section
open Set Topology

namespace TopologyByExample.GoodManifold

/-- The literal carrier equivalence for one positive attachment. -/
def stageSumEquiv (a : PositiveIndex) : (old a.val ⊕ Fibre) ≃ stage a.val := by
  classical
  have hf : Function.Injective (fibrePoint a) := by
    intro r s h
    exact congrArg Prod.snd (Sum.inr.inj h)
  exact ((Equiv.refl (old a.val)).sumCongr
    ((Equiv.ofInjective (fibrePoint a) hf).trans (Set.equivOfEq (stage_diff_old a).symm))).trans
    (Equiv.Set.sumDiffSubset (old_subset_stage a.val))

/-- The old summand retains its exact carrier point. -/
@[simp] theorem stageSumEquiv_inl (a : PositiveIndex) (p : old a.val) :
    (stageSumEquiv a (Sum.inl p)).val = p.val := rfl

/-- The new summand is exactly the newly inserted fibre. -/
@[simp] theorem stageSumEquiv_inr (a : PositiveIndex) (r : Fibre) :
    stageSumEquiv a (Sum.inr r) = stageFibre a.val a le_rfl r := rfl

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]
  (C : SlitCompletion.Data (old a.val) Fibre)

/-- The literal equivalence, with the source now carrying its actual completion topology. -/
def completionStageEquiv : C.Space ≃ stage a.val := stageSumEquiv a

/-- The actual completion topology transported to the fixed completed-stage carrier. -/
@[instance_reducible] def completedStageTopology : TopologicalSpace (stage a.val) :=
  TopologicalSpace.induced (completionStageEquiv a C).symm inferInstance

/-- The fixed stage carrier equipped with this particular actual completion topology. -/
def CompletedStage (_C : SlitCompletion.Data (old a.val) Fibre) := stage a.val

instance : TopologicalSpace (CompletedStage a C) := completedStageTopology a C

/-- The transported stage and the actual completion are homeomorphic by their literal labels. -/
def completedStageHomeomorph : CompletedStage a C ≃ₜ C.Space := by
  let e : CompletedStage a C ≃ C.Space := (completionStageEquiv a C).symm
  exact e.toHomeomorphOfIsInducing ⟨rfl⟩

/-- The coordinate transport sends each old point to its unchanged stage label. -/
@[simp] theorem completedStageHomeomorph_symm_old (p : old a.val) :
    ((completedStageHomeomorph a C).symm (C.old p)).val = p.val := rfl

/-- The coordinate transport sends each new point to its literal new-fibre label. -/
@[simp] theorem completedStageHomeomorph_symm_fibre (r : Fibre) :
    (completedStageHomeomorph a C).symm (C.fibre r) = stageFibre a.val a le_rfl r := rfl

/-- The completed-stage coordinate sends an old literal point back to the old summand. -/
@[simp] theorem completedStageHomeomorph_old (p : old a.val) :
    completedStageHomeomorph a C ⟨p.val, old_subset_stage a.val p.property⟩ = C.old p := by
  apply (completedStageHomeomorph a C).symm.injective
  simp only [Homeomorph.symm_apply_apply]
  rfl

/-- The completed-stage coordinate sends the new literal fibre to the new summand. -/
@[simp] theorem completedStageHomeomorph_fibre (r : Fibre) :
    completedStageHomeomorph a C (stageFibre a.val a le_rfl r) = C.fibre r := by
  apply (completedStageHomeomorph a C).symm.injective
  exact (completedStageHomeomorph a C).symm_apply_apply (stageFibre a.val a le_rfl r)

/-- The unchanged old-stage inclusion is an open embedding after completion. -/
theorem isOpenEmbedding_completed_old :
    @IsOpenEmbedding (old a.val) (stage a.val) inferInstance (completedStageTopology a C)
      (fun p ↦ ⟨p.val, old_subset_stage a.val p.property⟩) := by
  let := completedStageTopology a C
  exact (completedStageHomeomorph a C).symm.isOpenEmbedding.comp C.isOpenEmbedding_old

/-- Any actual old-stage plane chart gives the completed-stage plane chart. -/
def completedStageChart (e : old a.val ≃ₜ (ℝ × ℝ)) :
    @Homeomorph (stage a.val) (ℝ × ℝ) (completedStageTopology a C) inferInstance :=
  (completedStageHomeomorph a C).trans (C.chart e)

end TopologyByExample.GoodManifold
end

/-! ## The actual initial stage with all retained controls -/

noncomputable section
open Set Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The previously constructed open-square topology on the literal zero-stage carrier. -/
@[instance_reducible] def initialTopology : TopologicalSpace (stage zero) :=
  inferInstanceAs (TopologicalSpace InitialStage)

/-- The explicit zero stage satisfies every retained stage-control requirement. -/
theorem initialLocalControl (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    LocalControl G S zero initialTopology := by
  let : TopologicalSpace (stage zero) := initialTopology
  let e : stage zero ≃ₜ BoundedStrip zero :=
    initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩
  have he : ⇑e.symm = boundedStripPoint zero := rfl
  refine {
    plane := ⟨initialChart⟩
    stripEmbedding := ?_
    stripDense := ?_
    blowdownContinuous := continuous_initialBlowdown
    originsClosed := ?_
    lowerOriginNeighbourhood := ?_
    fibreCharts := ?_
    verticalLimit := ?_
    compactTail := ?_ }
  · rw [← he]
    exact e.symm.isOpenEmbedding
  · rw [← he]
    exact e.symm.surjective.denseRange
  · have hset : {p : stage zero | ∃ b : PositiveIndex, p.val = origin b} = ∅ := by
      apply eq_empty_iff_forall_notMem.2
      rintro p ⟨b, heq⟩
      have hp := p.property
      rw [heq] at hp
      exact (not_le_of_gt b.property) hp
    rw [hset]
    exact isClosed_empty
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt (positiveLimit G b).property) hb).elim

end TopologyByExample.GoodManifold
end

/-! ## Coherent transfinite choice of stage topologies -/

noncomputable section
open Set Topology

namespace TopologyByExample.GoodManifold

/-- Coherence of a family of topologies strictly before one stage. -/
def CoherentBefore (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b)) : Prop :=
  ∀ b c (hb : b < a) (hc : c < a) (hbc : b ≤ c),
    @IsOpenEmbedding (stage b) (stage c) (t b hb) (t c hc)
      (fun p ↦ ⟨p.val, monotone_stage hbc p.property⟩)

/-- The exact constructive extension obligation for a chosen local control predicate. -/
def HasStageExtension (P : ∀ a : Index, TopologicalSpace (stage a) → Prop) : Prop :=
  ∀ (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b)),
    (∀ b (hb : b < a), P b (t b hb)) → CoherentBefore a t →
      ∃ s : TopologicalSpace (stage a), P a s ∧
        ∀ b (hb : b < a), @IsOpenEmbedding (stage b) (stage a) (t b hb) s
          (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩)

namespace HasStageExtension

variable {P : ∀ a : Index, TopologicalSpace (stage a) → Prop} (H : HasStageExtension P)

include H

/-- A supplied extension construction yields actual globally coherent controlled topologies. -/
theorem exists_coherent_topologies :
    ∃ t : ∀ a : Index, TopologicalSpace (stage a), (∀ a, P a (t a)) ∧
      ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
        (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩) := by
  let Q (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b))
      (s : TopologicalSpace (stage a)) : Prop := P a s ∧
    ∀ b (hb : b < a), @IsOpenEmbedding (stage b) (stage a) (t b hb) s
      (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩)
  obtain ⟨t, ht⟩ := exists_wellFounded_recursive_choice Q (by
    intro a t ih
    apply H a t (fun b hb ↦ (ih b hb).1)
    intro b c hb hc hbc
    rcases hbc.eq_or_lt with rfl | hbc
    · let := t b hb
      exact IsOpenEmbedding.id
    · exact (ih c hc).2 b hbc)
  refine ⟨t, fun a ↦ (ht a).1, ?_⟩
  intro a b hab
  rcases hab.eq_or_lt with rfl | hab
  · let := t a
    exact IsOpenEmbedding.id
  · exact (ht b).2 a hab

end HasStageExtension

end TopologyByExample.GoodManifold
end

/-! ## Passing completed-stage controls to the next old stage -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The old origins present strictly before a new stage. -/
abbrev OldOriginIndex (a : Index) := {b : PositiveIndex // b.val < a}

instance (a : Index) : Countable (OldOriginIndex a) := by
  let f : OldOriginIndex a → Iio a := fun b ↦ ⟨b.val.val, b.property⟩
  have hf : Function.Injective f := fun _ _ h ↦ Subtype.ext (Subtype.ext
    (congrArg (fun b : Iio a ↦ b.val) h))
  exact hf.countable

/-- Literal old origins in a constructed old topology. -/
def EarlierStages.oldOrigin {a : Index} (D : EarlierStages a) (b : OldOriginIndex a) : (D).Old :=
  ⟨origin b.val, b.property⟩

/-- Distinct old labels give distinct literal origin points. -/
theorem EarlierStages.injective_oldOrigin {a : Index} (D : EarlierStages a) :
    Function.Injective D.oldOrigin := by
  intro b c h
  exact Subtype.ext (congrArg Prod.fst (Sum.inr.inj
    (congrArg (fun p : D.Old ↦ p.val) h)))

/-- Local controls and coherent inclusions supply all inputs to the old-stage construction. -/
def earlierStages (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : Index)
    (t : ∀ b, b < a → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a), LocalControl G S b (t b hb)) (hc : CoherentBefore a t) :
    EarlierStages a where
  topology b := t b.val b.property
  chart b := Classical.choice (ht b.val b.property).plane
  openEmbedding b c h := hc b.val c.val b.property c.property h
  stripEmbedding b := (ht b.val b.property).stripEmbedding
  longitudeContinuous b := by
    let := t b.val b.property
    exact (ht b.val b.property).blowdownContinuous.fst

namespace LocalControl

variable (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : Index)
  (t : ∀ b, b < a → TopologicalSpace (stage b))
  (ht : ∀ b (hb : b < a), LocalControl G S b (t b hb)) (hc : CoherentBefore a t)

local notation "D" => earlierStages G S a t ht hc

/-- The controlled earlier blowdowns give a continuous blowdown on the actual old part. -/
theorem continuous_old_blowdown : Continuous (fun p : (D).Old ↦ blowdown p.val) :=
  (D).continuous_blowdown fun b ↦ (ht b.val b.property).blowdownContinuous

/-- The native strip remains dense in the actual old topology. -/
theorem denseRange_old_strip : DenseRange ((D).piece none) :=
  (D).denseRange_strip fun b ↦ (ht b.val b.property).stripDense

/-- The old origins are precisely the literal origin set in the old carrier. -/
theorem range_oldOrigin : range (D).oldOrigin =
    {p : (D).Old | ∃ b : PositiveIndex, p.val = origin b} := by
  ext p
  constructor
  · rintro ⟨b, rfl⟩
    exact ⟨b.val, rfl⟩
  · rintro ⟨b, hb⟩
    have hba : b.val < a := by
      have hp := p.property
      rw [hb] at hp
      exact hp
    exact ⟨⟨b, hba⟩, Subtype.ext hb.symm⟩

/-- The entire old origin set is closed in the constructed old topology. -/
theorem isClosed_old_origins : IsClosed (range (D).oldOrigin) := by
  rw [range_oldOrigin]
  exact (D).isClosed_originSet fun b ↦ (ht b.val b.property).originsClosed

/-- With its actual induced topology the countable old origin set embeds closedly. -/
theorem isClosedEmbedding_oldOrigin :
    @IsClosedEmbedding (OldOriginIndex a) (D).Old
      (TopologicalSpace.induced (D).oldOrigin inferInstance) inferInstance (D).oldOrigin := by
  let : TopologicalSpace (OldOriginIndex a) :=
    TopologicalSpace.induced (D).oldOrigin inferInstance
  exact ⟨⟨.induced _, (D).injective_oldOrigin⟩, isClosed_old_origins G S a t ht hc⟩

/-- Earlier lower-rank neighborhoods remain lower-rank neighborhoods in the old part. -/
theorem old_lower_neighbourhood (b : OldOriginIndex a) :
    ∃ U : Set (D).Old, IsOpen U ∧ (D).oldOrigin b ∈ U ∧
      ∀ c : OldOriginIndex a, (D).oldOrigin c ∈ U →
        c = b ∨ S.level c.val.val < S.level b.val.val := by
  let i : Iio a := ⟨b.val.val, b.property⟩
  obtain ⟨V, hV, hbV, hlow⟩ := (ht b.val.val b.property).lowerOriginNeighbourhood b.val le_rfl
  refine ⟨(D).piece (some i) '' V, ((D).isOpenEmbedding_piece (some i)).isOpenMap V hV,
    ⟨stageOriginPoint b.val.val b.val le_rfl, hbV, rfl⟩, ?_⟩
  intro c hcU
  obtain ⟨p, hp, he⟩ := hcU
  have hep : p.val = origin c.val := congrArg (fun p : (D).Old ↦ p.val) he
  have hcb : c.val.val ≤ b.val.val := by
    have hs := p.property
    rw [hep] at hs
    exact hs
  have hcp : stageOriginPoint b.val.val c.val hcb = p := Subtype.ext hep.symm
  have hcV : stageOriginPoint b.val.val c.val hcb ∈ V := by rwa [hcp]
  rcases hlow c.val hcb hcV with h | h
  · exact Or.inl (Subtype.ext h)
  · exact Or.inr h

/-- Origins at or above a prescribed rank form a closed forbidden set in the old stage. -/
theorem isClosed_old_upper_rank (n : ℕ) :
    IsClosed ((D).oldOrigin '' {b : OldOriginIndex a | n ≤ S.level b.val.val}) :=
  isClosed_upper_origin_rank (D).oldOrigin (fun b ↦ S.level b.val.val)
    (isClosed_old_origins G S a t ht hc) (old_lower_neighbourhood G S a t ht hc) n

/-- Every point of a lower-rank fibre avoids the forbidden upper-rank origins. -/
theorem old_fibre_avoids_upper_rank (n : ℕ) (b : OldOriginIndex a)
    (hb : S.level b.val.val < n) (r : Fibre) :
    (⟨fibrePoint b.val r, b.property⟩ : (D).Old) ∉
      (D).oldOrigin '' {c : OldOriginIndex a | n ≤ S.level c.val.val} := by
  rintro ⟨c, hc, he⟩
  have heq : c.val = b.val :=
    congrArg Prod.fst (Sum.inr.inj (congrArg (fun p : (D).Old ↦ p.val) he))
  exact (not_le_of_gt hb) (heq ▸ hc)

/-- The standard retained fibre chart transports openly into the old topology. -/
theorem old_fibre_chart (b : OldOriginIndex a) :
    ∃ j : PrueferAttachment.Attached PrueferAttachment.planeSlit → (D).Old,
      IsOpenEmbedding j ∧ ∀ r : Fibre,
        j (PrueferAttachment.fibre PrueferAttachment.planeSlit r) =
          (⟨fibrePoint b.val r, b.property⟩ : (D).Old) := by
  let i : Iio a := ⟨b.val.val, b.property⟩
  obtain ⟨j, hj, hf⟩ := (ht b.val.val b.property).fibreCharts b.val le_rfl
  refine ⟨(D).piece (some i) ∘ j, ((D).isOpenEmbedding_piece (some i)).comp hj, ?_⟩
  intro r
  exact congrArg ((D).piece (some i)) (hf r)

end LocalControl

end TopologyByExample.GoodManifold
end

/-! ## Assembling coherent planar stages -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

/-- Actual topologies and plane charts on the fixed stage carriers. -/
structure StageData where
  /-- The constructed topology at each completed stage. -/
  topology : ∀ a : Index, TopologicalSpace (stage a)
  /-- A global plane chart, needed for the following attachment. -/
  chart : ∀ a : Index, @Homeomorph (stage a) (ℝ × ℝ) (topology a) inferInstance
  /-- Earlier stages remain open with their existing topology. -/
  openEmbedding : ∀ a b (h : a ≤ b),
    @IsOpenEmbedding (stage a) (stage b) (topology a) (topology b)
      (fun x ↦ ⟨x.val, monotone_stage h x.property⟩)

namespace StageData

variable (D : StageData)

/-- The supplied stage family as coherent open-union data. -/
def unionData : CoherentOpenUnion.Data Carrier Index where
  stage := stage
  monotone := monotone_stage
  cover := cover_stage
  topology := D.topology
  openEmbedding := D.openEmbedding

/-- The eventual topology is the coherent open union of the actual stages. -/
abbrev Space := D.unionData.Space

/-- A stage with its specified topology. -/
abbrev Stage (a : Index) := D.unionData.Stage a

/-- The specified plane homeomorphism of a stage. -/
def planeChart (a : Index) : D.Stage a ≃ₜ (ℝ × ℝ) := D.chart a

instance stageT2 (a : Index) : T2Space (D.Stage a) :=
  (Homeomorph.t2Space_iff (D.planeChart a)).2 inferInstance

instance stageFirstCountable (a : Index) : FirstCountableTopology (D.Stage a) :=
  (D.planeChart a).isInducing.firstCountableTopology

instance stageLocallyCompact (a : Index) : LocallyCompactSpace (D.Stage a) :=
  (D.planeChart a).isOpenEmbedding.locallyCompactSpace

instance stageLocallyInjectivelyPathConnected (a : Index) : LocallyInjectivelyPathConnectedSpace
    (D.Stage a) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (D.planeChart a)).2
    locallyInjectivelyPathConnectedSpace_of_normedSpace

instance : Nonempty D.Space := by
  let p : D.Stage zero := (D.planeChart zero).symm (0, 0)
  exact ⟨D.unionData.inclusion zero p⟩

/-- Every point has an open neighbourhood homeomorphic to the plane. -/
theorem locallyEuclidean (x : D.Space) :
    ∃ U : Set D.Space, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (ℝ × ℝ)) := by
  obtain ⟨a, y, rfl⟩ := D.unionData.exists_stage x
  let e := D.unionData.isOpenEmbedding_inclusion a
  exact ⟨range (D.unionData.inclusion a), e.isOpen_range, mem_range_self y,
    ⟨e.isEmbedding.toHomeomorph.symm.trans (D.planeChart a)⟩⟩

/-- Open plane charts give an open arc-connected neighbourhood basis. -/
instance : LocallyInjectivelyPathConnectedSpace D.Space := by
  constructor
  intro x U hU hx
  obtain ⟨a, y, rfl⟩ := D.unionData.exists_stage x
  exact LocallyInjectivelyPathConnectedSpace.exists_open_image
    (D.unionData.isOpenEmbedding_inclusion a) y hU hx

/-- Two points belong to one plane stage and can be joined by an arc there. -/
instance : InjectivelyPathConnectedSpace D.Space := by
  constructor
  intro x y hxy
  obtain ⟨a, p, q, rfl, rfl⟩ := D.unionData.exists_common_stage x y
  have hpq : p ≠ q := fun h ↦ hxy (congrArg (D.unionData.inclusion a) h)
  let : InjectivelyPathConnectedSpace (D.Stage a) :=
    (Homeomorph.injectivelyPathConnectedSpace_iff (D.planeChart a)).2
      injectivelyPathConnectedSpace_of_real_vector_space
  obtain ⟨c, hc⟩ := InjectivelyPathConnectedSpace.exists_injective_path p q hpq
  exact ⟨c.map (D.unionData.continuous_inclusion a),
    (D.unionData.isOpenEmbedding_inclusion a).injective.comp hc⟩

/-- The separation and local properties follow before the global normality proof. -/
theorem local_properties :
    T2Space D.Space ∧ FirstCountableTopology D.Space ∧ LocallyCompactSpace D.Space ∧
    InjectivelyPathConnectedSpace D.Space ∧ LocallyInjectivelyPathConnectedSpace D.Space :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩

end StageData

end TopologyByExample.GoodManifold
end

/-! ## The closed origin subspace in the coherent surface -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
variable (D : StageData) (P : OriginProfile G S)

/-- The positive origins present in a bounded stage. -/
abbrev PositiveInitial (a : Index) := {b : P.PositiveSpace // (b.val : Index) ≤ a}

/-- The bounded positive initial segment is open in the positive ordinal topology. -/
theorem isOpenEmbedding_positiveInitial (a : Index) :
    IsOpenEmbedding (Subtype.val : PositiveInitial P a → P.PositiveSpace) :=
  ((P.isClopen_initial a).isOpen.preimage continuous_subtypeVal).isOpenEmbedding_subtypeVal

/-- The bounded origin copy in a completed plane stage. -/
def stageOrigin (a : Index) (b : PositiveInitial P a) : D.Stage a :=
  ⟨origin ⟨b.val.val, b.val.property⟩, b.property⟩

/-- The origin copy in the eventual coherent union. -/
def originMap (a : P.PositiveSpace) : D.Space := origin ⟨a.val, a.property⟩

/-- The origin map is injective already at the level of carriers. -/
theorem injective_originMap : Function.Injective (originMap D P) := by
  intro a b h
  apply Subtype.ext
  exact congrArg (fun p : PositiveIndex × Fibre ↦ p.1.val) (Sum.inr.inj h)

/-- The origin-copy statement retained by the individual attachments. -/
structure OriginStageData : Prop where
  /-- Each bounded origin copy is a closed embedding into its plane stage. -/
  closedEmbedding : ∀ a : Index, IsClosedEmbedding (stageOrigin D P a)

namespace OriginStageData

variable {D P} (O : OriginStageData D P)

include O

/-- Local continuity of the origin copies gives global continuity. -/
theorem continuous_originMap : Continuous (originMap D P) := by
  constructor
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  let a : Index := x.val
  let W : Set (PositiveInitial P a) :=
    (fun b ↦ D.unionData.inclusion a (stageOrigin D P a b)) ⁻¹' U
  have hW : IsOpen W := hU.preimage
    ((D.unionData.continuous_inclusion a).comp (O.closedEmbedding a).continuous)
  refine ⟨Subtype.val '' W, ?_,
    (isOpenEmbedding_positiveInitial P a).isOpenMap W hW, ?_⟩
  · rintro y ⟨b, hb, rfl⟩
    exact hb
  · exact ⟨⟨x, le_rfl⟩, hx, rfl⟩

omit O in
/-- A stage trace of an origin image is the corresponding bounded origin image. -/
theorem preimage_originMap_image (a : Index) (C : Set P.PositiveSpace) :
    D.unionData.inclusion a ⁻¹' (originMap D P '' C) =
      stageOrigin D P a '' ((Subtype.val : PositiveInitial P a → P.PositiveSpace) ⁻¹' C) := by
  ext y
  constructor
  · rintro ⟨b, hb, he⟩
    have hba : (b.val : Index) ≤ a := by
      change origin ⟨b.val, b.property⟩ ∈ stage a
      rw [show origin ⟨b.val, b.property⟩ = y.val from he]
      exact y.property
    exact ⟨⟨b, hba⟩, hb, Subtype.ext he⟩
  · rintro ⟨b, hb, he⟩
    exact ⟨b.val, hb, congrArg Subtype.val he⟩

/-- Closedness of the bounded copies gives closedness of the entire origin map. -/
theorem isClosedMap_originMap : IsClosedMap (originMap D P) := by
  intro C hC
  rw [← isOpen_compl_iff, D.unionData.isOpen_iff]
  intro a
  rw [preimage_compl, isOpen_compl_iff, preimage_originMap_image (D := D) (P := P)]
  exact (O.closedEmbedding a).isClosedMap _ (hC.preimage continuous_subtypeVal)

/-- The positive ordinal origin space embeds as a closed subspace of the coherent surface. -/
theorem isClosedEmbedding_originMap : IsClosedEmbedding (originMap D P) :=
  .of_continuous_injective_isClosedMap O.continuous_originMap
    (injective_originMap D P) O.isClosedMap_originMap

/-- The coherent surface fails countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace D.Space := by
  intro h
  let := h
  exact P.positive_not_countablyMetacompactSpace
    O.isClosedEmbedding_originMap.countablyMetacompactSpace

/-- The coherent surface fails complete normality. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace D.Space := by
  intro h
  let := h
  exact P.positive_not_completelyNormalSpace
    O.isClosedEmbedding_originMap.isEmbedding.isInducing.completelyNormalSpace

end OriginStageData

end TopologyByExample.GoodManifold
end

/-! ## The topology actually induced on the origins -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.StageData

variable (D : StageData)

/-- Positive indices with the topology induced by their actual origins. -/
def PositiveOrigins (_D : StageData) := PositiveIndex

/-- The literal origin map, before placing any topology on its domain. -/
def literalOrigin (a : D.PositiveOrigins) : D.Space := origin a

instance : TopologicalSpace D.PositiveOrigins :=
  TopologicalSpace.induced D.literalOrigin inferInstance

/-- Different positive indices label different origins. -/
theorem injective_literalOrigin : Function.Injective D.literalOrigin := by
  intro a b h
  exact congrArg Prod.fst (Sum.inr.inj h)

/-- The prescribed positive-origin topology is precisely the subspace topology. -/
theorem isEmbedding_literalOrigin : IsEmbedding D.literalOrigin :=
  ⟨.induced _, D.injective_literalOrigin⟩

/-- The full ordinal carrier with the topology induced on the positive part and isolated zero. -/
def OriginOrdinals (_D : StageData) := Index

instance : LinearOrder D.OriginOrdinals := inferInstanceAs (LinearOrder Index)

/-- Inclusion of the positive indices into the full ordinal carrier. -/
def positiveVal (a : D.PositiveOrigins) : D.OriginOrdinals := a.val

instance : TopologicalSpace D.OriginOrdinals :=
  TopologicalSpace.coinduced D.positiveVal inferInstance

/-- All openness is detected on the positive subspace; zero imposes no extra condition. -/
theorem isOpen_originOrdinals_iff (U : Set D.OriginOrdinals) :
    IsOpen U ↔ IsOpen (D.positiveVal ⁻¹' U) := Iff.rfl

/-- All closedness is likewise detected on the positive subspace. -/
theorem isClosed_originOrdinals_iff (C : Set D.OriginOrdinals) :
    IsClosed C ↔ IsClosed (D.positiveVal ⁻¹' C) := isClosed_coinduced

/-- Inclusion preserves the original positive-origin topology as an open subspace. -/
theorem isOpenEmbedding_positiveVal : IsOpenEmbedding D.positiveVal := by
  have hinj : Function.Injective D.positiveVal := fun _ _ h ↦ Subtype.ext h
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_coinduced_rng hinj
  intro U hU
  rw [D.isOpen_originOrdinals_iff, hinj.preimage_image]
  exact hU

/-- The inclusion has exactly the positive ordinal range. -/
theorem range_positiveVal : range D.positiveVal = {a : D.OriginOrdinals | zero < (a : Index)} := by
  ext a
  exact ⟨fun ⟨b, hb⟩ ↦ hb ▸ b.property, fun ha ↦ ⟨⟨a, ha⟩, rfl⟩⟩

/-- The added zero is an isolated clopen point. -/
theorem isClopen_originZero : IsClopen ({zero} : Set D.OriginOrdinals) := by
  have he : D.positiveVal ⁻¹' ({zero} : Set D.OriginOrdinals) = ∅ := by
    ext a
    exact ⟨fun h ↦ (ne_of_gt a.property h).elim, False.elim⟩
  exact ⟨(D.isClosed_originOrdinals_iff _).mpr (he ▸ isClosed_empty),
    (D.isOpen_originOrdinals_iff _).mpr (he ▸ isOpen_empty)⟩

/-- Continuous longitude makes every bounded ordinal initial segment clopen. -/
theorem isClopen_originInitial
    (hlongitude : Continuous (fun p : D.Space ↦ longitude p)) (a : Index) :
    IsClopen {b : D.OriginOrdinals | (b : Index) ≤ a} := by
  have hc : Continuous (fun b : D.PositiveOrigins ↦ cut b.val) :=
    hlongitude.comp D.isEmbedding_literalOrigin.continuous
  constructor
  · rw [D.isClosed_originOrdinals_iff]
    have he : D.positiveVal ⁻¹' {b : D.OriginOrdinals | (b : Index) ≤ a} =
        {b : D.PositiveOrigins | cut b.val ≤ cut a} := by
      ext b
      exact strictMono_cut.le_iff_le.symm
    rw [he]
    exact isClosed_le hc continuous_const
  · rw [D.isOpen_originOrdinals_iff]
    have he : D.positiveVal ⁻¹' {b : D.OriginOrdinals | (b : Index) ≤ a} =
        {b : D.PositiveOrigins | cut b.val < cut (next a)} := by
      ext b
      exact (strictMono_cut.lt_iff_lt.trans (lt_next_iff b.val a)).symm
    rw [he]
    exact isOpen_lt hc continuous_const

/-- Every open set of the ordinal topology has an actual ambient open origin trace. -/
theorem exists_open_origin_trace {U : Set D.OriginOrdinals} (hU : IsOpen U) :
    ∃ V : Set D.Space, IsOpen V ∧ D.literalOrigin ⁻¹' V = D.positiveVal ⁻¹' U := by
  exact D.isEmbedding_literalOrigin.isInducing.isOpen_iff.mp
    ((D.isOpen_originOrdinals_iff U).mp hU)

end TopologyByExample.GoodManifold.StageData
end

/-! ## Recovering the ordinal profile from the surface -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Geometric controls sufficient to recover the actual ordinal origin topology. -/
structure InducedOriginControl (D : StageData) (G : ClubGuessingStarSequence)
    (S : StationaryLevels) : Prop where
  /-- The actual longitude is continuous. -/
  longitudeContinuous : Continuous (fun p : D.Space ↦ longitude p)
  /-- Every origin has an ambient neighborhood meeting only itself and lower ranks. -/
  lowerNeighbourhood : ∀ a : PositiveIndex, ∃ V : Set D.Space,
    IsOpen V ∧ (show D.Space from origin a) ∈ V ∧
      ∀ b : PositiveIndex, (show D.Space from origin b) ∈ V →
        b = a ∨ S.level b.val < S.level a.val
  /-- The selected compact old fibre heads converge to the actual new origin. -/
  compactTail : ∀ (a : LimitStage) (K : Set Fibre), IsCompact K →
    ∀ U ∈ 𝓝 (show D.Space from origin (positiveLimit G a)), ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        (fun t : Fibre ↦ (fibrePoint (positiveLadder G a j) t : D.Space)) '' K ⊆ U

namespace InducedOriginControl

variable {D : StageData} {G : ClubGuessingStarSequence} {S : StationaryLevels}
  (H : InducedOriginControl D G S)

include H

/-- Ambient lower-rank neighborhoods induce the required neighborhoods on the ordinal carrier. -/
theorem exists_lower_neighbourhood (a : D.OriginOrdinals) :
    ∃ U : Set D.OriginOrdinals, IsOpen U ∧ a ∈ U ∧
      ∀ b ∈ U, b = a ∨ S.level b < S.level a := by
  by_cases ha : a = zero
  · subst a
    exact ⟨{zero}, D.isClopen_originZero.isOpen, rfl, fun b hb ↦ Or.inl hb⟩
  · have hapos : zero < (a : Index) := lt_of_le_of_ne (zero_le a) (Ne.symm ha)
    obtain ⟨V, hV, haV, hVl⟩ := H.lowerNeighbourhood ⟨a, hapos⟩
    refine ⟨D.positiveVal '' (D.literalOrigin ⁻¹' V),
      D.isOpenEmbedding_positiveVal.isOpenMap _
        (hV.preimage D.isEmbedding_literalOrigin.continuous),
      ⟨⟨a, hapos⟩, haV, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    rcases hVl b hb with h | h
    · exact Or.inl (congrArg Subtype.val h)
    · exact Or.inr h

/-- Compact-tail convergence gives ordinary convergence of selected ladder origins. -/
theorem origin_tail (a : LimitStage) {V : Set D.Space} (hV : IsOpen V)
    (haV : (show D.Space from origin (positiveLimit G a)) ∈ V) :
    ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        (show D.Space from origin (positiveLadder G a j)) ∈ V := by
  obtain ⟨k, hk⟩ := H.compactTail a {icoZero} isCompact_singleton V (hV.mem_nhds haV)
  exact ⟨k, fun j hj hlev ↦ hk j hj hlev ⟨icoZero, rfl, rfl⟩⟩

/-- Every induced ordinal neighborhood contains the selected ladder tail. -/
theorem ladder_tail (a : LimitStage) (U : Set D.OriginOrdinals)
    (hU : IsOpen U) (haU : (a.val : D.OriginOrdinals) ∈ U) :
    ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        ((G.ladder a).point (j + 1) : D.OriginOrdinals) ∈ U := by
  obtain ⟨V, hV, htrace⟩ := D.exists_open_origin_trace hU
  have haV : (show D.Space from origin (positiveLimit G a)) ∈ V := by
    change (positiveLimit G a : D.PositiveOrigins) ∈ D.literalOrigin ⁻¹' V
    rw [htrace]
    exact haU
  obtain ⟨k, hk⟩ := H.origin_tail a hV haV
  refine ⟨k, fun j hj hlev ↦ ?_⟩
  change (positiveLadder G a j : D.PositiveOrigins) ∈ D.positiveVal ⁻¹' U
  rw [← htrace]
  exact hk j hj hlev

/-- The ordinal profile of the actual origin subspace, with an isolated zero adjoined. -/
def profile : OriginProfile G S where
  topology := inferInstanceAs (TopologicalSpace D.OriginOrdinals)
  initialClopen := D.isClopen_originInitial H.longitudeContinuous
  lowerNeighbourhood := H.exists_lower_neighbourhood
  ladderTail := H.ladder_tail

end InducedOriginControl

end TopologyByExample.GoodManifold
end

/-! ## Closed origin copies for the induced profile -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

namespace StageData

variable (D : StageData)

/-- Closedness of the literal origin set is detected on the open completed stages. -/
theorem isClosed_originRange_of_stages
    (h : ∀ a : Index, IsClosed (D.unionData.inclusion a ⁻¹' range D.literalOrigin)) :
    IsClosed (range D.literalOrigin) := by
  rw [← isOpen_compl_iff, D.unionData.isOpen_iff]
  intro a
  rw [preimage_compl, isOpen_compl_iff]
  exact h a

end StageData

namespace InducedOriginControl

variable {D : StageData} {G : ClubGuessingStarSequence} {S : StationaryLevels}
  (H : InducedOriginControl D G S)

/-- The recovered positive profile has exactly the topology of the actual origins. -/
def positiveHomeomorph : D.PositiveOrigins ≃ₜ H.profile.PositiveSpace := by
  change D.PositiveOrigins ≃ₜ {a : D.OriginOrdinals // zero < (a : Index)}
  exact D.isOpenEmbedding_positiveVal.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr D.range_positiveVal)

/-- The identification preserves every ordinal label. -/
@[simp] theorem positiveHomeomorph_apply_val (a : D.PositiveOrigins) :
    ((H.positiveHomeomorph a).val : Index) = a.val := rfl

/-- The inverse identification also preserves every ordinal label. -/
@[simp] theorem positiveHomeomorph_symm_val (a : H.profile.PositiveSpace) :
    (H.positiveHomeomorph.symm a).val = (a.val : Index) := by
  exact congrArg (fun b : H.profile.PositiveSpace ↦ (b.val : Index))
    (H.positiveHomeomorph.apply_symm_apply a)

/-- The profile's origin map is the actual subspace embedding. -/
theorem isEmbedding_originMap : IsEmbedding (originMap D H.profile) := by
  convert D.isEmbedding_literalOrigin.comp H.positiveHomeomorph.symm.isEmbedding using 1
  funext a
  exact congrArg (fun b : PositiveIndex ↦ (origin b : D.Space))
    (Subtype.ext (H.positiveHomeomorph_symm_val a).symm)

/-- The profile map and the literal map have the same ambient range. -/
theorem range_originMap : range (originMap D H.profile) = range D.literalOrigin := by
  ext p
  constructor
  · rintro ⟨a, rfl⟩
    exact ⟨⟨a.val, a.property⟩, rfl⟩
  · rintro ⟨a, rfl⟩
    exact ⟨⟨a.val, a.property⟩, rfl⟩

/-- Closedness of the actual origin set gives a closed embedding of the positive profile. -/
theorem isClosedEmbedding_originMap (hclosed : IsClosed (range D.literalOrigin)) :
    IsClosedEmbedding (originMap D H.profile) :=
  ⟨H.isEmbedding_originMap, H.range_originMap.symm ▸ hclosed⟩

/-- Every bounded origin copy is a closed embedding in its actual plane stage. -/
theorem originStageData (hclosed : IsClosed (range D.literalOrigin)) :
    OriginStageData D H.profile where
  closedEmbedding a := by
    have hi : IsClosedEmbedding
        (Subtype.val : PositiveInitial H.profile a → H.profile.PositiveSpace) :=
      ((H.profile.isClopen_initial a).isClosed.preimage
        continuous_subtypeVal).isClosedEmbedding_subtypeVal
    apply IsClosedEmbedding.of_comp
      (hg := (D.unionData.isOpenEmbedding_inclusion a).isEmbedding)
    exact (H.isClosedEmbedding_originMap hclosed).comp hi

end InducedOriginControl

end TopologyByExample.GoodManifold
end
