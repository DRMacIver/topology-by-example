/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer037
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer051
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer109
public import VaughtConjecture.Layer113
public import VaughtConjecture.Layer115
public import VaughtConjecture.Layer122
public import VaughtConjecture.Layer126
public import VaughtConjecture.Layer134
public import VaughtConjecture.Layer135
public import VaughtConjecture.Layer136
public import VaughtConjecture.Layer137

/-!
# `VaughtConjecture.Layer140`

DAG-level consolidated bundle of 12 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CanonicalCodingSupport
section _Consolidated_001

/-! # Coding from finite canonical fields and supported orbits

Shortness alone does not bound the ordinal block. These lemmas use the
actual coded field inventory and grid, and retain coding under replacement.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalCodingSupport
open Transform Value ExtOrd PairedSlotComparison SourcePrefixRows
noncomputable section

theorem at_grade {i j : ℕ} {x : ExtOrd} (he : i = j) (hx : IsCodedLabel i x) :
    IsCodedLabel j x := he ▸ hx

theorem replacement {k i : ℕ} {x : ExtOrd} (hx : IsCodedLabel k x) (hi : i ≤ k) :
    IsCodedLabel k (extVisibilityReplace x k i) := by
  rcases hx with rfl | ⟨b, j, hj, rfl⟩
  · exact Or.inl rfl
  · by_cases h : j < k
    · rw [extVisibilityReplace_ofOrd, visibilityReplace,
        ite_eq_left (by rwa [finitePart_mul_add]), ordinalReplace, limitPart_mul_add]
      exact Or.inr ⟨b, i, hi.trans (Nat.le_succ k), rfl⟩
    · rw [extVisibilityReplace_of_le_finitePart (by
        rw [finitePart_mul_add]; exact le_of_not_gt h)]
      exact Or.inr ⟨b, j, hj, rfl⟩

theorem supported {X : Type*} {k : ℕ} {G : Set ExtOrd} {p : X → ExtOrd}
    (hG : ∀ x ∈ G, IsCodedLabel k x) (hp : ∀ d, IsCodedLabel k (p d))
    {x : ExtOrd} (hx : OrbitPrefixSupport.Supported k G p x) : IsCodedLabel k x := by
  rcases hx with rfl | hx | ⟨d, i, hi, rfl⟩
  · exact Or.inl rfl
  · exact hG _ hx
  · exact replacement (hp d) hi

theorem grid (k B : ℕ) {x : ExtOrd} (hx : x ∈ sourceGrid k B) : IsCodedLabel k x := by
  rcases Finset.mem_insert.mp hx with rfl | hx
  · exact Or.inl rfl
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hx
    exact Or.inr ⟨b, k, Nat.le_succ k, rfl⟩

theorem field {ι X : Type*} [DecidableEq ι] [Fintype X]
    {A : Finset ι} {D : CellScheme A} (sem : Semantics D) (k : ℕ) (occ : Cell D → X)
    (q : CanonicalFieldLayer.Profile sem k X occ) (d : X) : IsCodedLabel k (q.val d) := by
  rcases mem_codedAlphabet_iff.mp (CanonicalPairedProfiles.inventory_coded X k q.property.2 d)
    with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, hi, he⟩

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

theorem gradeCut {D : CellScheme A} (sem : Semantics D) (k : ℕ) (hc : sem.IsCoded) :
    (GradeCutBoundary.rows D k sem).IsCoded := fun _ _ => hc _ _

/-- Coding transport over an appended layer uses the actual inherited row
equivalences; no consistency or catalogue equivalence is substituted. -/
theorem layer (D : CellScheme A) (Q : Type*) [Fintype Q]
    (k : ℕ) (hk : 0 < k) (hA : k ≤ A.card)
    (hs : ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d))
    (sem : Semantics D) (out : Semantics (SourceLayerCarrier.scheme D Q k hk hA))
    (hc : sem.IsCoded)
    (hold : ∀ c d, out.E (SourceLayerCarrier.toCell D Q k hk hA (.inl c))
      (SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA hs c d) = sem.E c d)
    (hnew : ∀ q d, IsCodedLabel k
      (out.E (SourceLayerCarrier.toCell D Q k hk hA (.inr q)) d)) : out.IsCoded := by
  intro c d
  obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration D Q k hk hA).surjective c
  change IsCodedLabel ((SourceLayerCarrier.scheme D Q k hk hA).grade
    (SourceLayerCarrier.toCell D Q k hk hA x))
    (out.E (SourceLayerCarrier.toCell D Q k hk hA x) d)
  rw [CellScheme.grade, SourceLayerCarrier.cell_toCell]
  cases x with
  | inl c =>
    obtain ⟨e, rfl⟩ := (SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA hs c).surjective d
    rw [hold]
    exact hc c e
  | inr q => exact hnew q d

end
end VaughtConjecture.Knight.CanonicalCodingSupport

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CanonicalSeedCoding
section _Consolidated_002

/-! # Coding of the actual retained canonical seed pair

Every long old row is transported literally. New values are coded because
their boundary fields and supported grid/orbit values are coded.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedCoding
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer CanonicalCodingSupport
open PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

theorem fieldLayer (sem : Semantics D) (j : ℕ) (X : Type*) [Fintype X]
    (occ : Cell D → X) (hj : 0 < j) (hA : j ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ j)
    (hc : sem.IsCoded) : (CanonicalFieldLayer.rows sem j X occ hj hA hp hg).IsCoded := by
  apply layer D _ j hj hA (SeparatedSourceLayerCarrier.separated_of_proper D j hp)
    sem _ hc (CanonicalFieldLayer.inherited_row sem j X occ hj hA hp hg)
  intro q d
  let F := CanonicalFieldLayer.data sem j X occ hj hA hp hg
  change IsCodedLabel j (F.rows.E (CanonicalFieldLayer.controller sem j X occ hj hA q).1 d)
  rw [F.row_new (CanonicalFieldLayer.controller sem j X occ hj hA q) d]
  by_cases hd : (CanonicalFieldLayer.scheme sem j X occ hj hA).cell d.1 = (A, j)
  · rw [show d.1 = (⟨d.1, hd⟩ : Controller _ j).1 from rfl, F.profile_new]
    exact grid j _ (cut_mem (sourceGrid_bot _ _) _ _)
  · obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence D
      (CanonicalFieldLayer.Profile sem j X occ) j hj hA d.1 hd
    change IsCodedLabel j (CanonicalFieldLayer.source sem j X occ hj hA hp hg q d.1)
    rw [hx, CanonicalFieldLayer.source_old]
    exact field sem j occ q (occ x)

theorem cutLayer (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hA : j ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (hc : sem.IsCoded) :
    (CanonicalGradeCutSections.rows sem j hj hA hp).IsCoded := by
  let Q := CanonicalGradeCutSections.Profiles sem j
  have low := fieldLayer (GradeCutBoundary.rows D j sem) j (Cell D)
    (GradeCutBoundary.toCell D j) hj hA (GradeCutBoundary.proper D j hp)
    (GradeCutBoundary.grade_bound D j) (gradeCut sem j hc)
  apply layer D Q j hj hA (SeparatedSourceLayerCarrier.separated_of_proper D j hp)
    sem _ hc (CanonicalGradeCutSections.old_row sem j hj hA hp)
  intro q d
  rw [CanonicalGradeCutSections.rows, GradeCutLayerRows.rows_toCell]
  change IsCodedLabel j ((CanonicalGradeCutSections.lowerRows sem j hj hA hp).E
    (SourceLayerCarrier.toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q)) _)
  have he : (CanonicalGradeCutSections.lower sem j hj hA).grade
      (SourceLayerCarrier.toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q)) = j :=
    congrArg Prod.snd (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inr q))
  apply at_grade he
  exact low (SourceLayerCarrier.toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q)) _

theorem mixed (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
    (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k) (hc : sem.IsCoded) :
    (CanonicalMixedGradeLayers.rows sem j hj hjA hp k hg hk hkA hjk).IsCoded := by
  apply layer (CanonicalMixedGradeLayers.lowerScheme sem j hj hjA) _ k hk hkA
    (CanonicalMixedGradeLayers.lower_separated sem j hj hjA hp k hjk)
    (CanonicalMixedGradeLayers.lowerSem sem j hj hjA hp) _
    (cutLayer sem j hj hjA hp hc)
    (CanonicalMixedGradeLayers.inherited_row sem j hj hjA hp k hg hk hkA hjk)
  intro q d
  let F := CanonicalMixedGradeLayers.data sem j hj hjA hp k hg hk hkA hjk
  change IsCodedLabel k
    (F.rows.E (CanonicalMixedGradeLayers.controller sem j hj hjA k hk hkA q).1 d)
  rw [F.row_new (CanonicalMixedGradeLayers.controller sem j hj hjA k hk hkA q) d]
  apply supported (fun _ hh => grid k _ hh) (field sem k id q)
  exact CanonicalMixedGradeLayers.source_supported sem j hj hjA hp k hg hk hkA hjk q d.1

theorem pairSplice (D : CellScheme A) (Q R : Type*) [Fintype Q] [Fintype R]
    (j k : ℕ) (hj : 0 < j) (hjA : j ≤ A.card) (hk : 0 < k) (hkA : k ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (hjk : j ≤ k)
    (sem : Semantics D) (low : Semantics (GradeCutPairCarrier.small D Q R j k hj hjA hk hkA))
    (hc : sem.IsCoded) (hl : low.IsCoded) :
    (GradeCutPairRows.rows D Q R j k hj hjA hk hkA hp hjk sem low).IsCoded := by
  intro c d
  obtain ⟨x, rfl⟩ := (GradeCutPairCarrier.occEquiv D Q R j k hj hjA hk hkA).surjective c
  change IsCodedLabel ((GradeCutPairCarrier.enlarged D Q R j k hj hjA hk hkA).grade
    (GradeCutPairCarrier.cell D Q R j k hj hjA hk hkA x))
    ((GradeCutPairRows.rows D Q R j k hj hjA hk hkA hp hjk sem low).E
      (GradeCutPairCarrier.cell D Q R j k hj hjA hk hkA x) d)
  apply at_grade (congrArg Prod.snd
    (GradeCutPairCarrier.cell_idx D Q R j k hj hjA hk hkA x)).symm
  rw [GradeCutPairRows.rows_cell D Q R j k hj hjA hk hkA hp hjk sem low x d]
  rcases x with (c | q) | r
  · exact hc c _
  · exact at_grade (congrArg Prod.snd (GradeCutPairCarrier.cell_idx
      (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inr q)))) (hl _ _)
  · exact at_grade (congrArg Prod.snd (GradeCutPairCarrier.cell_idx
      (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inr r))) (hl _ _)

theorem pair (sem : Semantics D) (hA : 2 ≤ A.card)
    (hp : ∀ d : Cell D, D.scope d ≠ A) (hc : sem.IsCoded) :
    (CanonicalPairLocalSections.semantics sem hA hp).IsCoded := by
  apply pairSplice D _ _ 1 2 (by decide) _ (by decide) hA hp (by decide) sem _ hc
  exact mixed (GradeCutBoundary.rows D 2 sem) 1 (by decide) _
    (GradeCutBoundary.proper D 2 hp) 2 (GradeCutBoundary.grade_bound D 2)
    (by decide) hA (by decide) (gradeCut sem 2 hc)

end
end VaughtConjecture.Knight.CanonicalSeedCoding

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalOneCoatom
section _Consolidated_003

/-! # The small grade-one coatom seed, at every original cap

The catalogue and rows are the existing canonical field layer. Old legal-face
lifts supply the boundary; no lift or completion of the output is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalOneCoatom
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 1 ≤ A.card)
  (hp : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 1)
abbrev scheme := CanonicalFieldLayer.scheme sem 1 (Cell D) id (by decide) hA
abbrev rows := CanonicalFieldLayer.rows sem 1 (Cell D) id (by decide) hA hp hg
abbrev old := CanonicalFieldLayer.old sem 1 (Cell D) id (by decide) hA
abbrev equiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :=
  GradeCutLayerCarrier.properEquiv D (CanonicalFieldLayer.Profile sem 1 (Cell D) id)
    1 (by decide) hA J hJ

theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow (rows sem hA hp hg) J (p ∘ (equiv sem hA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv sem hA J hJ)
    (fun d => (congrArg Prod.snd (SourceLayerCarrier.cell_toCell D _ 1 (by decide) hA
      (.inl d.1))).symm) (fun d e => ?_) (fun c d _ => ?_) p
  · change (D.cell d.1).1 ⊆ (D.cell e.1).1 ↔
      ((scheme sem hA).cell (old sem hA d.1)).1 ⊆ ((scheme sem hA).cell (old sem hA e.1)).1
    simp only [old, CanonicalFieldLayer.old, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index]
  · exact (CanonicalFieldLayer.inherited_row sem 1 (Cell D) id (by decide) hA hp hg c.1 d).symm

theorem pullback {J : Finset ι × ℕ} (hJ : ¬ A ⊆ J.1)
    {q : (scheme sem hA).below J → ExtOrd} (hq : RespectsSemanticsBelow (rows sem hA hp hg) J q) :
    RespectsSemanticsBelow sem J (q ∘ equiv sem hA J hJ) := by
  apply (respects_iff sem hA hp hg J hJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

theorem proper_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : ¬ A ⊆ J.1)
    (hl : CappedLift sem h) : CappedLift (rows sem hA hp hg) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ A ⊆ I.1 := fun hi => hJ (hi.trans h.1)
  let eI := equiv sem hA I hI
  let eJ := equiv sem hA J hJ
  have hm (d : D.below I) : eJ (CellScheme.below.mono h d) =
      CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hc, he⟩ := hl (p ∘ eI) (q ∘ eJ) γ
    (pullback sem hA hp hg hI hpr) (pullback sem hA hp hg hJ hqr) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, (respects_iff sem hA hp hg J hJ r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hc (eJ.symm d)
  · intro d
    have hd : eJ.symm (CellScheme.below.mono h d) = CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, he]
    exact congrArg p (eI.apply_symm_apply d)

/-- Literal tops are decoded from proper representatives, not inserted into the catalogue. -/
theorem exists_whole {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p) :
    ∃ r : Cell (scheme sem hA) → ExtOrd, RespectsSemantics (rows sem hA hp hg) r ∧
      ∀ d, r (old sem hA d) = p d := by
  let all (d : Cell D) : D.below (A, 1) :=
    ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩
  obtain ⟨S, u, hu, _, hcode, hdecode⟩ :=
    (hpr.toBelow (A, 1)).exists_coded_representative (fun d => hg d.1)
      (le_refl (Nat.card (D.below (A, 1))))
  let v : Cell D → ExtOrd := fun d => u (all d)
  have hv : RespectsSemantics sem (v ∘ id) := hu.toRespects (fun d => (all d).2)
  have ht (d : Cell D) : v d ≠ ⊤ := by
    rcases mem_codedAlphabet_iff.mp (hcode (all d)) with hb | ⟨b, i, _, _, he⟩
    · exact hb.trans_ne bot_ne_top
    · exact he.trans_ne (ofOrd_ne_top _)
  let s := CanonicalFieldLayer.sectionOf sem 1 (Cell D) id (by decide) hA hp hg hv ht ∅ ⊤
  have hs := CanonicalFieldLayer.section_lawful sem 1 (Cell D) id (by decide) hA hp hg hv ht
    (G := ∅) (by simp) (extVisibilityReplace_top 1 1)
  let all' (d : Cell (scheme sem hA)) : (scheme sem hA).below (A, 1) :=
    ⟨d, (scheme sem hA).isPlan.subset_of_mem ((scheme sem hA).scope_mem_plan d),
      (CanonicalFieldLayer.data sem 1 (Cell D) id (by decide) hA hp hg).max_grade d⟩
  have hd := (hs.toBelow (A, 1)).decoded S (fun d => d.2.2)
  refine ⟨fun d => canonicalDecoder S 1 (s d), hd.toRespects (fun d => (all' d).2), ?_⟩
  intro d
  exact (congrArg (canonicalDecoder S 1)
    (CanonicalFieldLayer.section_old sem 1 (Cell D) id (by decide) hA hp hg hv ht
      (G := ∅) (by simp) (extVisibilityReplace_top 1 1) d)).trans (hdecode (all d))

variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
  (hLc : 1 ≤ L.card) (hRc : 1 ≤ R.card) (hO : L ∩ R ∈ D.plan)
  (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
  (hcomplete : ∀ C ∈ D.plan, C ≠ A → 1 ≤ C.card → ∃ d, D.cell d = (C, 1))

include hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_left {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A) (hCc : 1 ≤ C.card)
    (hCL : C ⊆ L) : CappedLift (rows sem hA hp hg)
      (show GradedLe (C, 1) (A, 1) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  let h : GradedLe (C, 1) (A, 1) := ⟨D.isPlan.subset_of_mem hC, le_rfl⟩
  have hn : ¬ A ⊆ C := fun hh => hCA (Finset.Subset.antisymm h.1 hh)
  have cover (d : Cell D) : GradedLe (D.cell d) (L, 1) ∨ GradedLe (D.cell d) (R, 1) :=
    (hcover _ (D.scope_mem_plan d) (hp d)).imp (fun hh => ⟨hh, hg d⟩) (fun hh => ⟨hh, hg d⟩)
  have hl : CappedLift sem (show GradedLe (C, 1) (L, 1) from ⟨hCL, le_rfl⟩) :=
    hold (C, 1) (L, 1) (Plan.mem_gradedPlan.mpr ⟨hC, (by decide : 0 < 1), hCc⟩)
      (Plan.mem_gradedPlan.mpr ⟨hL, (by decide : 0 < 1), hLc⟩) hLA ⟨hCL, le_rfl⟩
  have hr : CappedLift sem (target_le_right (U := (L, 1)) (V := (R, 1))) := by
    by_cases hne : (L ∩ R).Nonempty
    · exact hold _ _ (target_mem_gradedPlan hO (by decide : 0 < 1) (by decide : 0 < 1) hne)
        (Plan.mem_gradedPlan.mpr ⟨hR, (by decide : 0 < 1), hRc⟩) hRA target_le_right
    · let := target_empty (D := D) (U := (L, 1)) (V := (R, 1))
        (Finset.not_nonempty_iff_eq_empty.mp hne)
      exact lift_empty target_le_right
  intro p q γ hpr hqr hγ hag
  let e := equiv sem hA (C, 1) hn
  have hpr' := pullback sem hA hp hg hn hpr
  have inter (d : Cell D) (hl : GradedLe (D.cell d) (L, 1))
      (hr : GradedLe (D.cell d) (R, 1)) := (below_target_iff d).mpr ⟨hl, hr⟩
  by_cases hb : γ = ⊥
  · obtain ⟨b, hread⟩ := section_left (show GradedLe (C, 1) (L, 1) from ⟨hCL, le_rfl⟩)
      target_le_left target_le_right inter hl hr (p ∘ e) hpr'
    obtain ⟨r, hrr, he⟩ := exists_whole sem hA hp hg (b.whole_respects cover)
    refine ⟨fun d => r d.1, hrr.toBelow (A, 1), fun _ => by simp only [hb, min_bot_right], ?_⟩
    intro d
    obtain ⟨a, rfl⟩ := e.surjective d
    exact (he a.1).trans (hread a)
  · obtain ⟨c, hc⟩ := hcomplete C hC hCA hCc
    have hf : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1) :=
      ⟨⟨c, by rw [hc]; exact GradedLe.refl _⟩, hc⟩
    obtain ⟨r, hrr, he, hcap⟩ := CanonicalGradeOneLift.exists_positive_lift
      sem (Cell D) id hA hp hg Function.injective_id hf hpr' hqr hγ hb
      (fun d => (hag (e d)).symm) cover ⟨hCL, le_rfl⟩ target_le_left target_le_right
      inter hl hr le_rfl le_rfl
    refine ⟨r, hrr, hcap, ?_⟩
    intro d
    obtain ⟨a, rfl⟩ := e.surjective d
    exact he a

include hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem bountiful : (rows sem hA hp hg).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (CanonicalFieldLayer.data sem 1 (Cell D) id (by decide) hA hp hg).max_grade (by decide : 0 < 1)
  intro C B j hC hB hj hCB
  have hj1 : j = 1 := by have := (Plan.mem_gradedPlan.mp hC).2.1; omega
  subst j
  by_cases hBA : B = A
  · subst B
    by_cases hCA : C = A
    · subst C; exact lift_refl
    have hc := Plan.mem_gradedPlan.mp hC
    rcases hcover C hc.1 hCA with hl | hr
    · exact full_left sem hA hp hg hold hL hR hLA hRA hLc hRc hO hcover hcomplete hc.1 hCA hc.2.2 hl
    · exact full_left sem hA hp hg hold hR hL hRA hLA hRc hLc
        (Finset.inter_comm L R ▸ hO) (fun C hC hCA => (hcover C hC hCA).symm)
        hcomplete hc.1 hCA hc.2.2 hr
  · exact proper_lift sem hA hp hg (I := (C, 1)) (J := (B, 1)) ⟨hCB, le_rfl⟩
      (fun hh => hBA (Finset.Subset.antisymm
        (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hB).1) hh))
      (hold _ _ hC hB hBA ⟨hCB, le_rfl⟩)

end
end VaughtConjecture.Knight.CanonicalOneCoatom

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.FinalGateCompletion
section _Consolidated_004

/-! # Coding and completeness of the actual final gate layer

New weighted rows are coded because every master reading is supported by the
coded original field vector and grid. Old rows remain literal. Completeness
through the final active grade only needs the predecessor's missing-index
ledger, and does not assume that the predecessor is already complete there.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer.Input
open Transform Value ExtOrd AmalgamationPlan
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ} (F : Input D N X Q)

theorem node_row (a : Q) (marked : Bool)
    (d : F.carrier.below (F.carrier.cell (F.added a marked))) :
    F.rows.E (F.added a marked) d = min (F.source a d.1) (F.nodeWeight (a, marked)) := by
  have hm : WeightedSourcePrefixLayer.master F.data F.weight (F.controller (a, marked)) d.1 =
      F.source a d.1 := by
    simp only [source, WeightedSourcePrefixLayer.master, ScopedSourcePrefixLayer.Data.profile,
      data, member_controller]
  exact (WeightedSourcePrefixLayer.row_new F.data F.weight F.weight_visible
    (F.controller (a, marked)) d).trans (by
      rw [hm]
      simp only [weight, member_controller])

theorem grade_bound (hD : ∀ d : Cell D, D.grade d ≤ N) :
    ∀ d : Cell F.carrier, F.carrier.grade d ≤ N := by
  intro d
  obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration D (Node (Q := Q)) N
    F.positive F.height).surjective d
  change (F.carrier.cell (SourceLayerCarrier.toCell D (Node (Q := Q)) N
    F.positive F.height x)).2 ≤ N
  rw [SourceLayerCarrier.cell_toCell]
  cases x with
  | inl c => exact hD c
  | inr a => exact le_rfl

theorem coded (hc : F.sem.IsCoded)
    (hfields : ∀ a f, IsCodedLabel N (F.fields a f))
    (hgrid : ∀ z ∈ F.grid, IsCodedLabel N z)
    (hsupport : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (F.grid : Set ExtOrd) (F.fields a) (F.lower a d)) :
    F.rows.IsCoded := by
  apply CanonicalCodingSupport.layer D (Node (Q := Q)) N F.positive F.height F.separated
    F.sem F.rows hc F.inherited_row
  rintro ⟨a, marked⟩ d
  rw [F.node_row]
  have hs : IsCodedLabel N (F.source a d.1) := CanonicalCodingSupport.supported
    hgrid (hfields a) (F.source_supported hsupport a d.1 (by
      simpa only [CellScheme.grade, F.added_index] using d.2.2))
  have hw : IsCodedLabel N (F.nodeWeight (a, marked)) := by
    unfold nodeWeight
    split
    · exact hfields a F.gate
    · exact hgrid _ F.ceiling_mem
  rcases le_total (F.source a d.1) (F.nodeWeight (a, marked)) with he | he
  · rwa [min_eq_left he]
  · rwa [min_eq_right he]

/-- Fill the unique missing full active index by an actual ceiling leaf. -/
theorem complete_through (seed : Q)
    (hc : ∀ J ∈ Plan.gradedPlan D.plan, J.2 ≤ N → J ≠ (A, N) → ∃ d, D.cell d = J) :
    ∀ J ∈ Plan.gradedPlan F.carrier.plan, J.2 ≤ N → ∃ d, F.carrier.cell d = J := by
  intro J hJ hJN
  by_cases he : J = (A, N)
  · exact ⟨F.added seed false, (F.added_index seed false).trans he.symm⟩
  · obtain ⟨d, hd⟩ := hc J hJ hJN he
    exact ⟨F.old d, (F.old_index d).trans hd⟩

end
end VaughtConjecture.Knight.FinalGateLayer.Input

namespace VaughtConjecture.Knight.OrdinaryFinalCatalogue
open Transform Value ExtOrd CappedDonor CappedDonor.Ref PairedSlotComparison
noncomputable section
variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

theorem member_coded (a : Member R) (f : Field P C) : IsCodedLabel N (a.val f) := by
  rcases mem_codedAlphabet_iff.mp
    (CanonicalPairedProfiles.inventory_coded (Field P C) N a.property.1 f)
    with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, hi, he⟩

end
end VaughtConjecture.Knight.OrdinaryFinalCatalogue

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthPaddedInstallation
section _Consolidated_005

/-! # Coding and literal ordered faces of the recursive padded growth carrier

Each recursive output retains both original semantic faces, with their actual
ordered occurrences and exhaustive lower domains. Coding is derived from the
canonical fields and supported native grid, not merely from shortness. Under
the two-original scope cover, completeness holds through the installed height.
No bountifulness of higher outputs is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedInstallation
open Transform Value ExtOrd CappedDonor Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration GrowthPaddedStepRows
open AmalgamationPlan CoatomBoundaryExtension
noncomputable section

section Fields
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}
  (X : RelativeData DA semA DQ semQ)

theorem field_coded {j : ℕ} (a : Catalogue X j) (d : Field DA DQ) :
    IsCodedLabel j (fields X j a d) := by
  rcases mem_codedAlphabet_iff.mp
      (CanonicalPairedProfiles.inventory_coded (Field DA DQ) j a.property.1 d)
      with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, hi, he⟩
end Fields

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem initial_coded : (initial I X attach hA hB hC).rows.IsCoded := by
  let J := GrowthPaddedSuccessor.input I X attach hA hB hC
  apply CanonicalCodingSupport.layer J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA J.separation J.lowerRows J.rows
    (RelativeLadderLayer.coded I.boundary I.rows (by omega)
      (field I) (fields X 1) (proper I hB hC) I.coded) J.inherited_row
  rintro ⟨a, v⟩ d
  cases v with
  | some v => exact Empty.elim v
  | none =>
    change IsCodedLabel 2 ((GrowthPaddedSuccessor.rows I X attach hA hB hC).E
      (GrowthPaddedSuccessor.leaf I X attach hA hB hC a) d)
    rw [GrowthPaddedSuccessor.leaf_row]
    exact CanonicalCodingSupport.supported
      (fun _ hz => CanonicalCodingSupport.grid _ _ hz) (field_coded X a)
      (GrowthPaddedSuccessor.source_supported I X attach hA hB hC a d.1)

section Successor
variable {I X attach hA hB hC} {k : ℕ}
  (P : Layer I X attach hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem successor_coded (hc : P.rows.IsCoded) : (successor P hk hnext).rows.IsCoded := by
  apply CanonicalCodingSupport.layer P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))
    P.rows (rows P hk hnext) hc (inherited_row P hk hnext)
  intro a d
  change IsCodedLabel (k + 1) ((rows P hk hnext).E (controller P hnext a).1 d)
  have he := (data P hk hnext).row_new (controller P hnext a) d
  exact he.symm ▸ CanonicalCodingSupport.supported
    (fun _ hz => CanonicalCodingSupport.grid _ _ hz) (field_coded X a)
    (source_supported P hk hnext a d.1)

def successor_face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows P.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows (successor P hk hnext).rows :=
  SeparatedLayerFace.face P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))
    P.rows (rows P hk hnext) (inherited_row P hk hnext) G hT

end Successor

theorem build_coded (t : ℕ) (ht : t + 2 ≤ A.card) :
    (build I X attach hA hB hC t ht).rows.IsCoded := by
  induction t with
  | zero => exact initial_coded I X attach hA hB hC
  | succ t ih => exact successor_coded _ _ _ (ih (by omega))

def face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    (t : ℕ) → (ht : t + 2 ≤ A.card) →
      ExactSemanticFace oldRows (build I X attach hA hB hC t ht).rows
  | 0, _ => GrowthPaddedFaces.face I X attach hA hB hC G hT
  | t + 1, ht => successor_face (build I X attach hA hB hC t (by omega))
      (by omega) ht (face G hT t (by omega)) hT

theorem face_map {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T)
    (t : ℕ) (ht : t + 2 ≤ A.card) (d : Cell E) :
    (face I X attach hA hB hC G hT t ht).map d =
      (build I X attach hA hB hC t ht).baseMap
        (RelativeLadderLayer.old I.boundary (by omega) (G.map d)) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    exact congrArg (old (build I X attach hA hB hC t (by omega)) (by omega)) (ih (by omega))

def donorFace (t : ℕ) (ht : t + 2 ≤ A.card) :
    ExactSemanticFace I.leftRows (build I X attach hA hB hC t ht).rows :=
  face I X attach hA hB hC I.leftFace hB.not_ge t ht

def privateFace (t : ℕ) (ht : t + 2 ≤ A.card) :
    ExactSemanticFace I.rightRows (build I X attach hA hB hC t ht).rows :=
  face I X attach hA hB hC I.rightFace hC.not_ge t ht

theorem donor_order (t : ℕ) (ht : t + 2 ≤ A.card) :
    StrictMono (donorFace I X attach hA hB hC t ht).map := by
  have he := funext (face_map I X attach hA hB hC I.leftFace hB.not_ge t ht)
  change StrictMono (face I X attach hA hB hC I.leftFace hB.not_ge t ht).map
  rw [he]
  exact (build I X attach hA hB hC t ht).base_mono.comp
    ((SourceLayerCarrier.old_order _ _ _ _ _).comp I.left_order)

theorem private_order (t : ℕ) (ht : t + 2 ≤ A.card) :
    StrictMono (privateFace I X attach hA hB hC t ht).map := by
  have he := funext (face_map I X attach hA hB hC I.rightFace hC.not_ge t ht)
  change StrictMono (face I X attach hA hB hC I.rightFace hC.not_ge t ht).map
  rw [he]
  exact (build I X attach hA hB hC t ht).base_mono.comp
    ((SourceLayerCarrier.old_order _ _ _ _ _).comp I.right_order)

/-- Every installed full-scope grade has an actual owner, obtained from the
constructed ceiling receipt rather than an assumed completeness contract. -/
theorem full_occupied (t : ℕ) (ht : t + 2 ≤ A.card) (j : ℕ)
    (hj : 1 ≤ j) (hjt : j ≤ t + 2) :
    ∃ d, (build I X attach hA hB hC t ht).carrier.cell d = (A, j) := by
  obtain ⟨d, hd, _⟩ := (build I X attach hA hB hC t ht).ceiling_at le_rfl
    zero (zero_admitted X (t + 2)) (fun f => by cases f <;> exact bot_ne_top)
    (G := ∅) (H := ⊤) (by simp) (by simp [SelfVis]) (fun _ => le_top) j hj hjt
  exact ⟨d, hd⟩

theorem complete_through (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)
    (t : ℕ) (ht : t + 2 ≤ A.card) {J : Finset ι × ℕ}
    (hJ : J ∈ Plan.gradedPlan R) (hj : J.2 ≤ t + 2) :
    ∃ d, (build I X attach hA hB hC t ht).carrier.cell d = J := by
  rcases J with ⟨T, j⟩
  by_cases hT : T = A
  · subst T
    exact full_occupied I X attach hA hB hC t ht j (Plan.mem_gradedPlan.mp hJ).2.1 hj
  · obtain ⟨d, hd⟩ := (I.occupied_iff hJ).mpr (hcover T (Plan.mem_gradedPlan.mp hJ).1 hT)
    refine ⟨(build I X attach hA hB hC t ht).baseMap
      (RelativeLadderLayer.old I.boundary (by omega) d), ?_⟩
    exact ((build I X attach hA hB hC t ht).base_index _).trans
      ((RelativeLadderLayer.old_index I.boundary (by omega) d).trans hd)

/-- At the full available height every graded-plan index is occupied. This
packages completeness, not the still separate bountifulness assertion. -/
theorem complete (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) :
    (build I X attach hA hB hC (A.card - 2) (by omega)).carrier.IsComplete := by
  intro J hJ
  have hp := build_plan I X attach hA hB hC (A.card - 2) (by omega)
  have hJ' : J ∈ Plan.gradedPlan R := by rwa [hp] at hJ
  have hg := (Plan.mem_gradedPlan.mp hJ').2.2
  have hs := I.boundary.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hJ').1
  have hc := Finset.card_le_card hs
  exact complete_through I X attach hA hB hC hcover (A.card - 2) (by omega) hJ' (by omega)

/-- The literal face transport also preserves the original bountiful clauses
for targets contained in either input, at all grades. -/
theorem inherited_lift (t : ℕ) (ht : t + 2 ≤ A.card) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift (build I X attach hA hB hC t ht).rows h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace I X attach hA hB hC t ht).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace I X attach hA hB hC t ht).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

end
end VaughtConjecture.Knight.GrowthPaddedInstallation

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GrowthReplicatedRows
section _Consolidated_006

/-! # The actual growth rows on every mixed scope

Instantiate scope replication on the constructed one-scope growth layers.
The catalogue and the full padded grade-one base are unchanged. Every mixed
scope receives each eligible full-scope prototype, with actual enlarged rows.
Consistency, coding, selected lawfulness, prefix agreement and support are
derived. Original faces remain literal and ordered. Completeness through the
installed height no longer assumes that proper scopes lie in an original face.
This does not yet prove arbitrary mixed-section extension or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthReplicatedRows
open AmalgamationPlan Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration ScopeReplicationCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A}
  {k : ℕ} (P : Layer I X attach hA hB hC k)

/-- Every proper old owner lies inside an original face. This concerns
occupied cells, not a two-face cover of the whole plan. -/
theorem proper_covered (c : Cell P.carrier) (hc : P.carrier.scope c ≠ A) :
    P.carrier.scope c ⊆ B ∨ P.carrier.scope c ⊆ C := by
  rcases P.cases c with ⟨d, rfl⟩ | ⟨hs, _, _⟩
  · rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) d with
      ⟨e, rfl⟩ | ⟨v, rfl⟩
    · have hi := (P.base_index (RelativeLadderLayer.old I.boundary (by omega) e)).trans
        (RelativeLadderLayer.old_index I.boundary (by omega) e)
      have he := (I.occupied_iff (I.boundary.cell_mem e)).mp ⟨e, rfl⟩
      simpa only [CellScheme.scope, hi] using he
    · exact (hc ((congrArg Prod.fst (P.base_index _)).trans
        (congrArg Prod.fst (RelativeLadderLayer.added_index I.boundary (by omega) v)))).elim
  · exact (hc hs).elim

abbrev carrier := ScopeReplicationCarrier.scheme P.carrier B C
abbrev old := ScopeReplicationCarrier.old P.carrier B C
abbrev erase := ScopeReplicationCarrier.erase P.carrier B C

def rows : Semantics (carrier P) :=
  ScopeReplicationSemantics.rows P.carrier B C (proper_covered P) P.rows

theorem consistent : (rows P).IsConsistent :=
  ScopeReplicationSemantics.consistent P.carrier B C (proper_covered P) P.rows P.consistent

theorem coded (hp : P.rows.IsCoded) : (rows P).IsCoded := by
  intro c d
  change IsCodedLabel ((carrier P).grade c) (P.rows.E (erase P c) _)
  rw [← ScopeReplicationCarrier.erase_grade P.carrier B C c]
  exact hp _ _

theorem inherited_row (c : Cell P.carrier) (d : P.carrier.below (P.carrier.cell c)) :
    (rows P).E (old P c)
      ⟨old P d.1, by rw [old_index, old_index]; exact d.2⟩ = P.rows.E c d :=
  ScopeReplicationSemantics.inherited_row P.carrier B C (proper_covered P) P.rows c d

def render {j : ℕ} (hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) (G : Finset ExtOrd) (H : ExtOrd) :
    Cell (carrier P) → ExtOrd := P.render hj S hS hp G H ∘ erase P

theorem render_lawful {j : ℕ} (hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) {G H}
    (hG : ∀ z ∈ G, SelfVis k z) (hH : SelfVis k H) (hb : ∀ f, S.profile f ≤ H) :
    RespectsSemanticsBelow (rows P) (A, j) (fun d => render P hj S hS hp G H d.1) := by
  apply ScopeReplicationSemantics.duplicateBelow_respects P.carrier B C (proper_covered P)
    P.rows (K := (A, j))
      (fun d => ⟨P.carrier.isPlan.subset_of_mem (P.carrier.scope_mem_plan _),
        (ScopeReplicationCarrier.erase_grade P.carrier B C d.1).le.trans d.2.2⟩)
      (P.lawful hj S hS hp hG hH hb)

theorem render_prefix {j : ℕ} (hj : k ≤ j) (S T : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hT : Admitted X j T)
    (hp : ∀ f, S.profile f ≠ ⊤) (ht : ∀ f, T.profile f ≠ ⊤) {G H h}
    (hG : ∀ z ∈ G, SelfVis k z) (hH : SelfVis k H) (hh : h ∈ G) (hb : h ≤ H)
    (hag : SourcePrefixRows.Agree S.profile T.profile h) :
    SourcePrefixRows.Agree (render P hj S hS hp G H) (render P hj T hT ht G H) h :=
  fun d => P.agreement hj S T hS hT hp ht hG hH hh hb hag (erase P d)

theorem render_supported {j : ℕ} (hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hp : ∀ f, S.profile f ≠ ⊤) {G : Finset ExtOrd} {H : ExtOrd}
    {l : ℕ} (hl : k ≤ l) (hH : H ∈ G) (d : Cell (carrier P)) :
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile (render P hj S hS hp G H d) :=
  P.supported hj S hS hp hl hH (erase P d)

def face {T : Finset ι} {E : CellScheme T} {semE : Semantics E}
    (F : ExactSemanticFace semE P.rows) (hT : T ⊆ B ∨ T ⊆ C) :
    ExactSemanticFace semE (rows P) :=
  ScopeReplicationSemantics.face P.carrier B C (proper_covered P) P.rows F hT

theorem copy_eq {V : Finset ι × ℕ} {p : (carrier P).below V → ExtOrd}
    (hp : RespectsSemanticsBelow (rows P) V p) (a b : (carrier P).below V)
    (hs : (carrier P).scope a.1 ⊆ (carrier P).scope b.1) (he : erase P a.1 = erase P b.1) :
    p a = p b :=
  ScopeReplicationSemantics.copy_eq P.carrier B C (proper_covered P) P.rows hp a b hs he

/-- Replication consumes the single-scope lift, not a selected rendering or
an assumed extension of the replicated ambient. -/
theorem lift_to_full {U : Finset ι × ℕ} {j : ℕ} (h : GradedLe U (A, j))
    (hside : U.1 ⊆ B ∨ U.1 ⊆ C) (hl : CoatomBoundaryExtension.CappedLift P.rows h) :
    CoatomBoundaryExtension.CappedLift (rows P) h :=
  ScopeReplicationLifting.lift_to_full P.carrier B C (proper_covered P) P.rows h hside hl

section Constructed
variable (I X attach hA hB hC) (t : ℕ) (ht : t + 2 ≤ A.card)

abbrev built := build I X attach hA hB hC t ht

theorem build_consistent : (rows (built I X attach hA hB hC t ht)).IsConsistent :=
  consistent _

theorem build_coded : (rows (built I X attach hA hB hC t ht)).IsCoded :=
  coded _ (GrowthPaddedInstallation.build_coded I X attach hA hB hC t ht)

def donorFace : ExactSemanticFace I.leftRows (rows (built I X attach hA hB hC t ht)) :=
  face _ (GrowthPaddedInstallation.donorFace I X attach hA hB hC t ht) (Or.inl le_rfl)

def privateFace : ExactSemanticFace I.rightRows (rows (built I X attach hA hB hC t ht)) :=
  face _ (GrowthPaddedInstallation.privateFace I X attach hA hB hC t ht) (Or.inr le_rfl)

theorem donor_order : StrictMono (donorFace I X attach hA hB hC t ht).map :=
  (old_order _ B C).comp (GrowthPaddedInstallation.donor_order I X attach hA hB hC t ht)

theorem private_order : StrictMono (privateFace I X attach hA hB hC t ht).map :=
  (old_order _ B C).comp (GrowthPaddedInstallation.private_order I X attach hA hB hC t ht)

/-- All actual plan scopes, mixed ones included, are occupied through the
installed height. No two-face coverage hypothesis remains. -/
theorem complete_through {V : Finset ι × ℕ} (hV : V ∈ Plan.gradedPlan R)
    (hv : V.2 ≤ t + 2) :
    ∃ d, (carrier (built I X attach hA hB hC t ht)).cell d = V := by
  classical
  let P := built I X attach hA hB hC t ht
  by_cases hside : V.1 ⊆ B ∨ V.1 ⊆ C
  · obtain ⟨d, hd⟩ := (I.occupied_iff hV).mpr hside
    refine ⟨old P (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) d)), ?_⟩
    exact (old_index _ B C _).trans ((P.base_index _).trans
      ((RelativeLadderLayer.old_index I.boundary (by omega) d).trans hd))
  · obtain ⟨c, hc⟩ := GrowthPaddedInstallation.full_occupied I X attach hA hB hC t ht
      V.2 (Plan.mem_gradedPlan.mp hV).2.1 hv
    have hs : P.carrier.scope c = A := congrArg Prod.fst hc
    have hg := congrArg Prod.snd hc
    change P.carrier.grade c = V.2 at hg
    have hm : V.1 = A ∨ Mixed B C V.1 := Or.inr
      ⟨fun h => hside (Or.inl h), fun h => hside (Or.inr h)⟩
    have hplan : V.1 ∈ P.carrier.plan := by
      rw [GrowthPaddedIteration.build_plan]; exact (Plan.mem_gradedPlan.mp hV).1
    refine ⟨atScope P.carrier B C V.1 hplan hm c hs
      (hg ▸ (Plan.mem_gradedPlan.mp hV).2.2), ?_⟩
    exact (atScope_index P.carrier B C _ _ _ _ _ _).trans (by rw [hg])

end Constructed

/-- At full installed height every graded-plan index is occupied, including
all mixed scopes. This is completeness, not bountifulness. -/
theorem complete :
    (carrier (built I X attach hA hB hC (A.card - 2) (by omega))).IsComplete := by
  intro V hV
  have hp : (carrier (built I X attach hA hB hC (A.card - 2) (by omega))).plan = R :=
    GrowthPaddedIteration.build_plan I X attach hA hB hC (A.card - 2) (by omega)
  have hV' : V ∈ Plan.gradedPlan R := by rwa [hp] at hV
  have hg := (Plan.mem_gradedPlan.mp hV').2.2
  have hs := I.boundary.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hV').1
  have hc := Finset.card_le_card hs
  exact complete_through I X attach hA hB hC (A.card - 2) (by omega) hV' (by omega)

/-- Targets inside either literal original face use that face's existing
bountifulness, with no mixed-target extension premise. -/
theorem inherited_lift (t : ℕ) (ht : t + 2 ≤ A.card) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CoatomBoundaryExtension.CappedLift (rows (built I X attach hA hB hC t ht)) h := by
  by_cases he : U = V
  · subst V; exact CoatomBoundaryExtension.lift_refl
  rcases hv with hb | hc
  · exact (donorFace I X attach hA hB hC t ht).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace I X attach hA hB hC t ht).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

end
end VaughtConjecture.Knight.GrowthReplicatedRows

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GrowthMixedLeafRecognition
section _Consolidated_007

/-! # Grade-two recognition directly on an actual mixed scope

Extract the maximal chart on the mixed lower domain itself. The old full-scope
carrier is used only to name source prototypes and reuse their row identities;
no lawful section or extension on that carrier is assumed. Hidden and future
fields are read through the complete physical shadow family at this scope.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthMixedLeafRecognition
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open SupportLadderRows LadderScalarRendering SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

abbrev layer := GrowthPaddedContract.initial I X T hA hB hC
abbrev carrier := GrowthReplicatedRows.carrier (layer I X T hA hB hC)
abbrev rows := GrowthReplicatedRows.rows (layer I X T hA hB hC)
abbrev erase := GrowthReplicatedRows.erase (layer I X T hA hB hC)

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U) (hu : 2 ≤ U.card)

def place (c : Cell (GrowthPaddedSuccessor.carrier I X T hA hB hC))
    (hc : (GrowthPaddedSuccessor.carrier I X T hA hB hC).scope c = A)
    (hg : (GrowthPaddedSuccessor.carrier I X T hA hB hC).grade c ≤ 2) :
    (carrier I X T hA hB hC).below (U, 2) :=
  ⟨ScopeReplicationCarrier.atScope (GrowthPaddedSuccessor.carrier I X T hA hB hC)
      B C U hU hm c hc (hg.trans hu),
    (ScopeReplicationCarrier.atScope_index (GrowthPaddedSuccessor.carrier I X T hA hB hC)
      B C U hU hm c hc (hg.trans hu)) ▸ ⟨le_rfl, hg⟩⟩

theorem at_index (c) (hc) (hg) :
    (carrier I X T hA hB hC).cell (place I X T hA hB hC U hU hm hu c hc hg).1 =
      (U, (GrowthPaddedSuccessor.carrier I X T hA hB hC).grade c) :=
  ScopeReplicationCarrier.atScope_index (GrowthPaddedSuccessor.carrier I X T hA hB hC)
    B C U hU hm c hc (hg.trans hu)

theorem erase_at (c) (hc) (hg) :
    erase I X T hA hB hC (place I X T hA hB hC U hU hm hu c hc hg).1 = c :=
  ScopeReplicationCarrier.erase_atScope (GrowthPaddedSuccessor.carrier I X T hA hB hC)
    B C U hU hm c hc (hg.trans hu)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "ceil" => RecursiveRungRendering.ceiling Fld 2
local notation "Occ" => CellScheme.below (carrier I X T hA hB hC) (U, 2)
local notation "Rows" => rows I X T hA hB hC

def ladderAt (v : Pt) : Occ :=
  place I X T hA hB hC U hU hm hu (GrowthLeafRecognition.ladderAt I X T hA hB hC v).1
    (congrArg Prod.fst (GrowthLeafRecognition.cell_ladderAt I X T hA hB hC v))
    ((GrowthLeafRecognition.grade_ladderAt I X T hA hB hC v).le.trans (by decide))

def leafAt (a : Catalogue X 2) : Occ :=
  place I X T hA hB hC U hU hm hu (GrowthPaddedSuccessor.leaf I X T hA hB hC a)
    (congrArg Prod.fst (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a))
    (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)).le

theorem ladder_index (v : Pt) :
    (carrier I X T hA hB hC).cell (ladderAt I X T hA hB hC U hU hm hu v).1 = (U, 1) := by
  exact (at_index I X T hA hB hC U hU hm hu _ _ _).trans
    (congrArg (fun j => (U, j)) (GrowthLeafRecognition.grade_ladderAt I X T hA hB hC v))

theorem leaf_index (a : Catalogue X 2) :
    (carrier I X T hA hB hC).cell (leafAt I X T hA hB hC U hU hm hu a).1 = (U, 2) := by
  exact (at_index I X T hA hB hC U hU hm hu _ _ _).trans
    (congrArg (fun j => (U, j))
      (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)))

theorem erase_ladder (v : Pt) :
    erase I X T hA hB hC (ladderAt I X T hA hB hC U hU hm hu v).1 =
      (GrowthLeafRecognition.ladderAt I X T hA hB hC v).1 := erase_at _ _ _ _ _ _ _ _ _ _ _ _ _

theorem erase_leaf (a : Catalogue X 2) :
    erase I X T hA hB hC (leafAt I X T hA hB hC U hU hm hu a).1 =
      GrowthPaddedSuccessor.leaf I X T hA hB hC a := erase_at _ _ _ _ _ _ _ _ _ _ _ _ _

def source (a : Catalogue X 2) (d : Cell (carrier I X T hA hB hC)) : ExtOrd :=
  GrowthPaddedSuccessor.source I X T hA hB hC a (erase I X T hA hB hC d)

theorem source_ladder (a : Catalogue X 2) (v : Pt) :
    source I X T hA hB hC a (ladderAt I X T hA hB hC U hU hm hu v).1 =
      SupportLadderRows.image ranks₁ (GrowthPaddedSuccessor.baseAnchor X a)
        (LadderScalarRendering.level (values (fields X 2 a)) ceil) v := by
  rw [source, erase_ladder]
  exact GrowthLeafRecognition.source_ladder I X T hA hB hC a v

theorem source_shadow_sup (a : Catalogue X 2) (f : Fld) :
    Finset.univ.sup (fun b : Catalogue X 1 =>
      source I X T hA hB hC a (ladderAt I X T hA hB hC U hU hm hu (shadow b f)).1) =
      fields X 2 a f := by
  simp only [source, erase_ladder]
  exact GrowthLeafRecognition.source_shadow_sup I X T hA hB hC a f

def ladderBelow (c v : Pt) : (carrier I X T hA hB hC).below
    ((carrier I X T hA hB hC).cell (ladderAt I X T hA hB hC U hU hm hu c).1) :=
  ⟨(ladderAt I X T hA hB hC U hU hm hu v).1,
    by rw [ladder_index, ladder_index]; exact GradedLe.refl _⟩

theorem row_ladder (c v : Pt) :
    Semantics.E Rows (ladderAt I X T hA hB hC U hU hm hu c).1
      (ladderBelow I X T hA hB hC U hU hm hu c v) = SupportLadderRows.row ranks₁ c v := by
  change (GrowthPaddedSuccessor.rows I X T hA hB hC).E _ _ = _
  exact ((GrowthPaddedSuccessor.rows I X T hA hB hC).E_congr
    (erase_ladder I X T hA hB hC U hU hm hu c)
    (erase_ladder I X T hA hB hC U hU hm hu v)).trans
      (GrowthLeafRecognition.row_ladder I X T hA hB hC c v)

variable (p : (carrier I X T hA hB hC).below (U, 2) → ExtOrd)

def shadowSup (f : Fld) : ExtOrd :=
  Finset.univ.sup fun b : Catalogue X 1 => p (ladderAt I X T hA hB hC U hU hm hu (shadow b f))

def leafSup : ExtOrd :=
  Finset.univ.sup fun a : Catalogue X 2 => p (leafAt I X T hA hB hC U hU hm hu a)

def spareSup : ExtOrd :=
  Finset.univ.sup fun b : Catalogue X 1 => p (ladderAt I X T hA hB hC U hU hm hu
    (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) b))

variable {p}

theorem ladder_lawful (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    SupportLadderRows.Lawful ranks₁ (fun v => p (ladderAt I X T hA hB hC U hU hm hu v)) := by
  constructor
  · intro v
    have hv := hp.orderly (ladderAt I X T hA hB hC U hU hm hu v)
    change p _ = extVisibilityReplace (p _)
      ((carrier I X T hA hB hC).cell _).2 ((carrier I X T hA hB hC).cell _).2 at hv
    rw [ladder_index] at hv
    exact hv.symm
  · intro c
    have ht := (hp.locality (ladderAt I X T hA hB hC U hU hm hu c)).reindex
      (ladderBelow I X T hA hB hC U hU hm hu c)
    exact transformsTo_congr
      (funext fun v => congrArg Prod.snd (ladder_index I X T hA hB hC U hU hm hu v))
      (funext fun v => row_ladder I X T hA hB hC U hU hm hu c v) rfl ht

/-- The maximal chart is extracted at `(U,2)`, not from a postulated full
extension. Its erased owner is an existing catalogue leaf. -/
theorem exists_leaf_chart (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    ∃ (a : Catalogue X 2) (σ : ExtOrd → ExtOrd), Witness (gTop 2) σ ∧
      p (leafAt I X T hA hB hC U hU hm hu a) = leafSup I X T hA hB hC U hU hm hu p ∧
      (∀ x, σ x ≤ leafSup I X T hA hB hC U hU hm hu p) ∧
      ∀ z : Occ, σ (source I X T hA hB hC a z.1) =
        min (p z) (leafSup I X T hA hB hC U hU hm hu p) := by
  obtain ⟨Ch⟩ := AmbientGradeCharts.exists_chart hp
    ⟨leafAt I X T hA hB hC U hU hm hu (GrowthLeafRecognition.zeroMember I X 2 (by decide)),
      leaf_index I X T hA hB hC U hU hm hu _⟩
  have hi := ScopeReplicationCharts.chart_prototype_index
    (GrowthPaddedSuccessor.carrier I X T hA hB hC) B C
    (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC))
    (GrowthPaddedSuccessor.rows I X T hA hB hC) Ch hm
  obtain ⟨a, ha⟩ := GrowthLeafRecognition.eq_leaf_of_index I X T hA hB hC _ hi
  have he : p Ch.owner = p (leafAt I X T hA hB hC U hU hm hu a) :=
    GrowthReplicatedRows.copy_eq (layer I X T hA hB hC) hp Ch.owner
      (leafAt I X T hA hB hC U hU hm hu a)
      (by change ((carrier I X T hA hB hC).cell Ch.owner.1).1 ⊆ _
          rw [Ch.index]; exact (congrArg Prod.fst (leaf_index I X T hA hB hC U hU hm hu a)).ge)
      (ha.trans (erase_leaf I X T hA hB hC U hU hm hu a).symm)
  have hmax : p Ch.owner = leafSup I X T hA hB hC U hU hm hu p := by
    apply le_antisymm
    · rw [he]; exact Finset.le_sup (f := fun b => p (leafAt I X T hA hB hC U hU hm hu b))
        (Finset.mem_univ a)
    · exact Finset.sup_le fun b _ => Ch.dominates _
        (congrArg Prod.snd (leaf_index I X T hA hB hC U hU hm hu b))
  refine ⟨a, Ch.shift, Ch.witness, he.symm.trans hmax,
    fun x => (Ch.bounded x).trans_eq hmax, fun z => ?_⟩
  have hr := ScopeReplicationCharts.read_erased
    (GrowthPaddedSuccessor.carrier I X T hA hB hC) B C
    (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC))
    (GrowthPaddedSuccessor.rows I X T hA hB hC) Ch z
  have hs := GrowthLeafRecognition.row_of_eq_leaf I X T hA hB hC a ha
    (ScopeReplicationCarrier.belowErase _ B C
      (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC)) Ch.owner.1
      (Ch.occurrence z z.2.2))
  exact (congrArg Ch.shift hs.symm).trans
    (hr.trans (congrArg (fun x => min (p z) x) hmax))

theorem source_spare (a : Catalogue X 2) :
    source I X T hA hB hC a (ladderAt I X T hA hB hC U hU hm hu
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I)
        (GrowthPaddedSuccessor.baseAnchor X a))).1 = ceil := by
  rw [source, erase_ladder]
  exact GrowthLeafRecognition.source_spare I X T hA hB hC a

theorem source_ceiling (a : Catalogue X 2) :
    source I X T hA hB hC a (leafAt I X T hA hB hC U hU hm hu a).1 = ceil := by
  rw [source, erase_leaf]
  exact GrowthPaddedSuccessor.source_ceiling I X T hA hB hC a

section Chart
variable {a : Catalogue X 2} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 2) σ)
  (hread : ∀ z : (carrier I X T hA hB hC).below (U, 2),
    σ (source I X T hA hB hC a z.1) =
      min (p z) (leafSup I X T hA hB hC U hU hm hu p))

include hσ hread
theorem recognition (f : Fld) :
    σ (fields X 2 a f) = min (shadowSup I X T hA hB hC U hU hm hu p f)
      (leafSup I X T hA hB hC U hU hm hu p) := by
  rw [← source_shadow_sup I X T hA hB hC U hU hm hu a f,
    Finset.apply_sup_eq_sup_comp_of_linearOrder σ hσ.mono hσ.bot, shadowSup,
    GrowthLeafRecognition.cap_sup]
  congr 1
  funext b
  exact hread _

omit hσ in
theorem read_ceiling
    (hmax : p (leafAt I X T hA hB hC U hU hm hu a) = leafSup I X T hA hB hC U hU hm hu p) :
    σ ceil = leafSup I X T hA hB hC U hU hm hu p := by
  have h := hread (leafAt I X T hA hB hC U hU hm hu a)
  rw [source_ceiling] at h
  rw [h, hmax, min_self]

omit hσ in
theorem leafSup_le_spareSup
    (hmax : p (leafAt I X T hA hB hC U hU hm hu a) = leafSup I X T hA hB hC U hU hm hu p) :
    leafSup I X T hA hB hC U hU hm hu p ≤ spareSup I X T hA hB hC U hU hm hu p := by
  have h := hread (ladderAt I X T hA hB hC U hU hm hu
    (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I)
      (GrowthPaddedSuccessor.baseAnchor X a)))
  rw [source_spare, read_ceiling I X T hA hB hC U hU hm hu hread hmax] at h
  exact (min_eq_right_iff.mp h.symm).trans
    (Finset.le_sup (f := fun b : Catalogue X 1 => p (ladderAt I X T hA hB hC U hU hm hu
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) b))) (Finset.mem_univ _))

/-- Reflection is proved on every complete field, using the actual mixed
ladder restriction and the birth spare. No global reflection is required. -/
theorem bottom_reflection (hp : RespectsSemanticsBelow Rows (U, 2) p)
    (hmax : p (leafAt I X T hA hB hC U hU hm hu a) = leafSup I X T hA hB hC U hU hm hu p)
    (hne : leafSup I X T hA hB hC U hU hm hu p ≠ ⊥) (f : Fld) :
    σ (fields X 2 a f) = ⊥ → fields X 2 a f = ⊥ := by
  have hCne : ceil ≠ ⊥ := fun hz =>
    hne (by rw [← read_ceiling I X T hA hB hC U hU hm hu hread hmax, hz, hσ.bot])
  have : Nonempty (Catalogue X 1) := ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl⟩
  have h0 : LadderScalarRendering.level (values (fields X 2 a)) ceil 0 = ⊥ := level_zero _ _
  have hf : ∀ i, 0 < i → i ≤ rungs →
      LadderScalarRendering.level (values (fields X 2 a)) ceil i ≠ ⊥ :=
    fun i hi _ => level_pos (bot_not_values _) (values_bound (anchor_bound X a)) hCne hi
  have hspare : σ (LadderScalarRendering.level (values (fields X 2 a)) ceil rungs) =
      leafSup I X T hA hB hC U hU hm hu p := by
    have h := source_spare I X T hA hB hC U hU hm hu a
    rw [source_ladder, SupportLadderRows.image, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl] at h
    rw [h]
    exact read_ceiling I X T hA hB hC U hU hm hu hread hmax
  have hread' : ∀ v : Pt,
      σ (SupportLadderRows.image ranks₁ (GrowthPaddedSuccessor.baseAnchor X a)
        (LadderScalarRendering.level (values (fields X 2 a)) ceil) v) =
      min (p (ladderAt I X T hA hB hC U hU hm hu v))
        (leafSup I X T hA hB hC U hU hm hu p) := fun v => by
    rw [← source_ladder]
    exact hread _
  have hrefl := SupportLadderRows.bottom_reflection_image (GrowthLeafRecognition.rank_le_rungs I X)
    (GrowthLeafRecognition.rungs_pos I) (ladder_lawful I X T hA hB hC U hU hm hu hp)
    (GrowthPaddedSuccessor.baseAnchor X a) h0 hf hne hread' hspare
    (shadow (GrowthPaddedSuccessor.baseAnchor X a) f)
  rw [SupportLadderRows.image, GrowthLeafRecognition.index_shadow_self,
    GrowthPaddedSuccessor.baseAnchor_ranks, field_readback] at hrefl
  exact hrefl.mp

/-- Any visible original occurrence is read correctly below the local grade-two
maximum. This deliberately does not clip a lower prescribed value literally. -/
theorem original_readback (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d) :
    min (p z) (leafSup I X T hA hB hC U hU hm hu p) =
      min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d))
        (leafSup I X T hA hB hC U hU hm hu p) := by
  rw [← recognition I X T hA hB hC U hU hm hu hσ hread, ← hread z]
  change σ (GrowthPaddedSuccessor.source I X T hA hB hC a (erase I X T hA hB hC z.1)) = _
  rw [hz, GrowthPaddedSuccessor.original_readback]

end Chart

/-- Every lawful mixed grade-two section has an admitted complete capped
shadow vector. The zero-maximum case is supplied independently. -/
theorem exists_admitted (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X 2 S ∧
      ∀ f, S.profile f = min (shadowSup I X T hA hB hC U hU hm hu p f)
        (leafSup I X T hA hB hC U hU hm hu p) := by
  by_cases hzero : leafSup I X T hA hB hC U hU hm hu p = ⊥
  · exact ⟨zero, zero_admitted X 2, fun f => by rw [hzero, min_bot_right]; cases f <;> rfl⟩
  obtain ⟨a, σ, hσ, hmax, -, hread⟩ := exists_leaf_chart I X T hA hB hC U hU hm hu hp
  refine ⟨(state X a).map σ, ?_, fun f => ?_⟩
  · refine Admitted.map_on_profile X (state_admitted X a) hσ (by decide) fun f hz => ?_
    rw [state_profile] at hz ⊢
    exact bottom_reflection I X T hA hB hC U hU hm hu hσ hread hp hmax hzero f hz
  · rw [State.profile_map, state_profile]
    exact recognition I X T hA hB hC U hU hm hu hσ hread f

/-- Availability bounds every actual grade-two value by the local leaf maximum,
including original occurrences and copies at smaller mixed scopes. -/
theorem grade_two_le (hp : RespectsSemanticsBelow Rows (U, 2) p) (z : Occ)
    (hz : (carrier I X T hA hB hC).grade z.1 = 2) :
    p z ≤ leafSup I X T hA hB hC U hU hm hu p := by
  let a₀ := GrowthLeafRecognition.zeroMember I X 2 (by decide)
  obtain ⟨w, hw, hzw⟩ := hp.availability z (leafAt I X T hA hB hC U hU hm hu a₀)
    (by
      change (carrier I X T hA hB hC).scope z.1 ⊆ ((carrier I X T hA hB hC).cell _).1
      rw [leaf_index]; exact z.2.1)
    (hz.trans (congrArg Prod.snd (leaf_index I X T hA hB hC U hU hm hu a₀)).symm)
  have hw' := hw.trans (leaf_index I X T hA hB hC U hU hm hu a₀)
  have hei := ScopeReplicationCharts.erase_index (GrowthPaddedSuccessor.carrier I X T hA hB hC)
    B C (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC)) hm w.1 hw'
  obtain ⟨b, hb⟩ := GrowthLeafRecognition.eq_leaf_of_index I X T hA hB hC _ hei
  have hew : p w = p (leafAt I X T hA hB hC U hU hm hu b) :=
    GrowthReplicatedRows.copy_eq (layer I X T hA hB hC) hp w _
      (by
        change ((carrier I X T hA hB hC).cell w.1).1 ⊆
          ((carrier I X T hA hB hC).cell _).1
        rw [hw', leaf_index])
      (hb.trans (erase_leaf I X T hA hB hC U hU hm hu b).symm)
  exact hzw.trans (hew.trans_le
    (Finset.le_sup (f := fun b => p (leafAt I X T hA hB hC U hU hm hu b)) (Finset.mem_univ b)))

/-- Exact original readback on grade two. Lower grades deliberately retain only
the capped conclusion of `original_readback`. -/
theorem original_readback_two (hp : RespectsSemanticsBelow Rows (U, 2) p)
    {a : Catalogue X 2} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 2) σ)
    (hread : ∀ z : Occ, σ (source I X T hA hB hC a z.1) =
      min (p z) (leafSup I X T hA hB hC U hU hm hu p))
    (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d)
    (hg : (carrier I X T hA hB hC).grade z.1 = 2) :
    p z = min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d))
      (leafSup I X T hA hB hC U hU hm hu p) := by
  have h := original_readback I X T hA hB hC U hU hm hu hσ hread z d hz
  rwa [min_eq_left (grade_two_le I X T hA hB hC U hU hm hu hp z hg)] at h

end
end VaughtConjecture.Knight.GrowthMixedLeafRecognition

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GrowthMixedSpareRecognition
section _Consolidated_008

/-! # Uncapped recognition on an actual mixed scope

The spare chart is extracted locally, before any hidden original is assigned
a value. Its rank-coded boundary is lawful on the whole ordered boundary.
Together with the independent grade-two leaf chart this gives lawful original
prefixes without a full-scope extension or an admission hypothesis on the input.
The one-scope argument is due to the V-C checkpoint d667dfd; the local assembly
follows growth3 and keeps the installed rows unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthMixedSpareRecognition
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources GrowthMixedLeafRecognition
open SupportLadderRows LadderScalarRendering SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "spare" => SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I)
local notation "Native" => GrowthPaddedSuccessor.carrier I X T hA hB hC
local notation "Carrier" => carrier I X T hA hB hC
local notation "Rows" => rows I X T hA hB hC

theorem eq_ladder_of_index (c : Cell Native) (hc : CellScheme.cell Native c = (A, 1)) :
    ∃ v : Pt, c = (GrowthLeafRecognition.ladderAt I X T hA hB hC v).1 := by
  rcases GrowthPaddedSuccessor.cell_cases I X T hA hB hC c with ⟨d, rfl⟩ | ⟨a, rfl⟩
  · rw [GrowthLeafRecognition.cell_old] at hc
    rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) d with
      ⟨e, rfl⟩ | ⟨v, rfl⟩
    · rw [RelativeLadderLayer.old_index] at hc
      exact (GrowthOrderedBase.proper I hB hC e (congrArg Prod.fst hc)).elim
    · exact ⟨v, rfl⟩
  · have h := (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)).symm.trans
      (congrArg Prod.snd hc)
    exact (by omega : False).elim

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U) (hu : 2 ≤ U.card)
local notation "Occ" => CellScheme.below (carrier I X T hA hB hC) (U, 2)
variable {p : CellScheme.below (carrier I X T hA hB hC) (U, 2) → ExtOrd}

theorem ladder_le_spareSup (hp : RespectsSemanticsBelow Rows (U, 2) p) (v : Pt) :
    p (ladderAt I X T hA hB hC U hU hm hu v) ≤ spareSup I X T hA hB hC U hU hm hu p :=
  ((ladder_lawful I X T hA hB hC U hU hm hu hp).le_parent
    (GrowthLeafRecognition.rank_le_rungs I X) (GrowthLeafRecognition.rungs_pos I) v).trans
    (Finset.le_sup (f := fun b => p (ladderAt I X T hA hB hC U hU hm hu (spare b)))
      (Finset.mem_univ _))

theorem grade_one_le (hp : RespectsSemanticsBelow Rows (U, 2) p) (z : Occ)
    (hz : CellScheme.grade Carrier z.1 = 1) : p z ≤ spareSup I X T hA hB hC U hU hm hu p := by
  let a₀ := GrowthLeafRecognition.zeroMember I X 1 le_rfl
  obtain ⟨w, hw, hzw⟩ := hp.availability z (ladderAt I X T hA hB hC U hU hm hu (spare a₀))
    (by change CellScheme.scope Carrier z.1 ⊆ (CellScheme.cell Carrier _).1
        rw [ladder_index]; exact z.2.1)
    (hz.trans (congrArg Prod.snd (ladder_index I X T hA hB hC U hU hm hu _)).symm)
  have hw' := hw.trans (ladder_index I X T hA hB hC U hU hm hu _)
  have hei := ScopeReplicationCharts.erase_index Native B C
    (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC)) hm w.1 hw'
  obtain ⟨v, hv⟩ := eq_ladder_of_index I X T hA hB hC _ hei
  have he : p w = p (ladderAt I X T hA hB hC U hU hm hu v) :=
    GrowthReplicatedRows.copy_eq (layer I X T hA hB hC) hp w _
      (by change (CellScheme.cell Carrier w.1).1 ⊆ (CellScheme.cell Carrier _).1
          rw [hw', ladder_index])
      (hv.trans (erase_ladder I X T hA hB hC U hU hm hu v).symm)
  exact hzw.trans (he.trans_le (ladder_le_spareSup I X T hA hB hC U hU hm hu hp v))

theorem row_ladder_original (v : Pt) (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d)
    (hg : CellScheme.grade Carrier z.1 ≤ 1) :
    Semantics.E Rows (ladderAt I X T hA hB hC U hU hm hu v).1
      ⟨z.1, by rw [ladder_index]; exact ⟨z.2.1, hg⟩⟩ =
      SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ v)
        (ranks₁ (SupportLadderRows.parent v) (GrowthOrderedBase.field I d)) := by
  have hgd : I.boundary.grade d ≤ 1 := by
    have he := ScopeReplicationCarrier.erase_grade Native B C z.1
    change CellScheme.grade Native (erase I X T hA hB hC z.1) = CellScheme.grade Carrier z.1 at he
    rw [hz] at he
    have hi := congrArg Prod.snd (GrowthPaddedSuccessor.original_index I X T hA hB hC d)
    exact hi.ge.trans (he.le.trans hg)
  let e : (GrowthPaddedContract.base I X T hA hB hC).below
      ((GrowthPaddedContract.base I X T hA hB hC).cell
        (RelativeLadderLayer.added I.boundary (GrowthLeafRecognition.card_pos hA) v)) :=
    ⟨RelativeLadderLayer.old I.boundary (GrowthLeafRecognition.card_pos hA) d, by
      rw [RelativeLadderLayer.old_index, RelativeLadderLayer.added_index]
      exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), hgd⟩⟩
  change (GrowthPaddedSuccessor.rows I X T hA hB hC).E _ _ = _
  refine ((GrowthPaddedSuccessor.rows I X T hA hB hC).E_congr
    (hd := by rw [GrowthPaddedSuccessor.original_index, GrowthLeafRecognition.cell_ladderAt]
              exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), hgd⟩)
    (erase_ladder I X T hA hB hC U hU hm hu v) hz).trans ?_
  refine (GrowthPaddedSuccessor.inherited_row I X T hA hB hC _ e).trans ?_
  rw [RelativeLadderLayer.row_added]
  change SupportLadderRows.source _ (RelativeLadderLayer.rankIndex _ _ _ _ _ _) = _
  rw [RelativeLadderLayer.rankIndex_old]
  rfl

/-- The actual maximal spare supplies an uncapped chart, directly at U. -/
theorem exists_spare_chart (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    ∃ (a : Catalogue X 1) (τ : ExtOrd → ExtOrd), Witness (gTop 1) τ ∧
      p (ladderAt I X T hA hB hC U hU hm hu (spare a)) =
        spareSup I X T hA hB hC U hU hm hu p ∧
      (∀ x, τ x ≤ spareSup I X T hA hB hC U hU hm hu p) ∧
      (∀ v : Pt, τ (SupportLadderRows.row ranks₁ (spare a) v) =
        p (ladderAt I X T hA hB hC U hU hm hu v)) ∧
      ∀ (z : Occ) (d : Cell I.boundary),
        erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d →
        CellScheme.grade Carrier z.1 = 1 →
        τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d))) = p z := by
  obtain ⟨a, -, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Catalogue X 1))
    (fun b => p (ladderAt I X T hA hB hC U hU hm hu (spare b)))
    ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl, Finset.mem_univ _⟩
  let c := ladderAt I X T hA hB hC U hU hm hu (spare a)
  have hpc : p c = spareSup I X T hA hB hC U hU hm hu p :=
    le_antisymm (Finset.le_sup (f := fun b => p (ladderAt I X T hA hB hC U hU hm hu (spare b)))
      (Finset.mem_univ a)) (Finset.sup_le hmax)
  let self : CellScheme.below Carrier (CellScheme.cell Carrier c.1) := ⟨c.1, GradedLe.refl _⟩
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) (hp.orderly c).symm (hp.locality c)
  have hgrade : CellScheme.grade Carrier c.1 = 1 :=
    congrArg Prod.snd (ladder_index I X T hA hB hC U hU hm hu _)
  refine ⟨a, τ, hgrade ▸ hτ, hpc, fun x => (hb x).trans_eq hpc, ?_, ?_⟩
  · intro v
    have h := hr (ladderBelow I X T hA hB hC U hU hm hu (spare a) v)
    rw [row_ladder] at h
    exact h.trans (min_eq_left
      ((ladder_le_spareSup I X T hA hB hC U hU hm hu hp v).trans_eq hpc.symm))
  · intro z d hz hg
    let e : CellScheme.below Carrier (CellScheme.cell Carrier c.1) :=
      ⟨z.1, by rw [ladder_index]; exact ⟨z.2.1, hg.le⟩⟩
    have h := hr e
    rw [row_ladder_original I X T hA hB hC U hU hm hu (spare a) z d hz hg.le,
      SupportLadderRows.ceiling_leaf] at h
    exact h.trans (min_eq_left ((grade_one_le I X T hA hB hC U hU hm hu hp z hg).trans_eq hpc.symm))

section Chart
variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC U hU hm hu v))

include hτ hread
theorem shadowSup_eq_spare (f : Fld) :
    shadowSup I X T hA hB hC U hU hm hu p f =
      τ (SupportLadderRows.source rungs (ranks₁ a f)) := by
  have he := SupportLadderRows.readout_image (H := rungs)
    (GrowthLeafRecognition.rank_le_rungs I X) a (SupportLadderRows.source_mono rungs) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1)) from
    Subsingleton.elim _ _] at he
  rw [← he, Finset.apply_sup_eq_sup_comp_of_linearOrder τ hτ.mono hτ.bot, shadowSup]
  congr 1
  funext b
  rw [Function.comp_apply, ← hread, GrowthSpareRecognition.row_spare]
  rfl

theorem spare_bottom_reflection (hp : RespectsSemanticsBelow Rows (U, 2) p)
    (hmax : p (ladderAt I X T hA hB hC U hU hm hu (spare a)) =
      spareSup I X T hA hB hC U hU hm hu p)
    (hne : spareSup I X T hA hB hC U hU hm hu p ≠ ⊥) (f : Fld) :
    τ (SupportLadderRows.source rungs (ranks₁ a f)) = ⊥ ↔
      SupportLadderRows.source rungs (ranks₁ a f) = ⊥ := by
  have : Nonempty (Catalogue X 1) := ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl⟩
  have hread' (v : Pt) : τ (SupportLadderRows.row ranks₁ (spare a) v) =
      min (p (ladderAt I X T hA hB hC U hU hm hu v))
        (spareSup I X T hA hB hC U hU hm hu p) := by
    rw [hread, min_eq_left (ladder_le_spareSup I X T hA hB hC U hU hm hu hp v)]
  have hdiag : τ (SupportLadderRows.row ranks₁ (spare a) (spare a)) =
      spareSup I X T hA hB hC U hU hm hu p := (hread _).trans hmax
  have h := SupportLadderRows.bottom_reflection (GrowthLeafRecognition.rank_le_rungs I X)
    (GrowthLeafRecognition.rungs_pos I) (ladder_lawful I X T hA hB hC U hU hm hu hp)
    (spare a) hτ.bot hne hread' hdiag (shadow a f)
  rwa [GrowthSpareRecognition.row_spare, GrowthLeafRecognition.index_shadow_self] at h
end Chart

theorem original_readback_one (hp : RespectsSemanticsBelow Rows (U, 2) p)
    (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d)
    (hg : CellScheme.grade Carrier z.1 = 1) :
    p z = shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d) := by
  obtain ⟨a, τ, hτ, -, -, hread, horig⟩ := exists_spare_chart I X T hA hB hC U hU hm hu hp
  exact (horig z d hz hg).symm.trans
    (shadowSup_eq_spare I X T hA hB hC U hU hm hu hτ hread _).symm

/-- Lawfulness on the whole literal original boundary, including hidden owners.
No activation bound or admitted completion of the physical section is required. -/
theorem boundary_one (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    RespectsSemanticsBelow I.rows (A, 1)
      (fun d => shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d.1)) := by
  obtain ⟨a, τ, hτ, hmax, hb, hread, -⟩ := exists_spare_chart I X T hA hB hC U hU hm hu hp
  have hl := RelativeLadderLayer.rank_respects I.boundary I.rows (GrowthOrderedBase.field I)
    (fields X 1) a (GrowthHigherSources.anchor_lawful_at I X T a) rungs
  have he : (fun d : I.boundary.below (A, 1) =>
      shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d.1)) =
      fun d => τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d.1))) :=
    funext fun d => shadowSup_eq_spare I X T hA hB hC U hU hm hu hτ hread _
  rw [he]
  by_cases hz : spareSup I X T hA hB hC U hU hm hu p = ⊥
  · have ht : ∀ x, τ x = ⊥ := fun x => le_bot_iff.mp ((hb x).trans_eq hz)
    simp only [ht]
    exact respectsBelow_bot I.rows (A, 1)
  · exact map_respects_of_bottom_reflection hl (fun d => d.2.2) (boundedMap_of_witness hτ)
      (fun d => spare_bottom_reflection I X T hA hB hC U hU hm hu
        hτ hread hp hmax hz (GrowthOrderedBase.field I d.1))

theorem boundary_two (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    RespectsSemanticsBelow I.rows (A, 2) (fun d =>
      min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d.1))
        (leafSup I X T hA hB hC U hU hm hu p)) := by
  obtain ⟨S, hs, he⟩ := exists_admitted I X T hA hB hC U hU hm hu hp
  have hl := GrowthHigherSources.boundary_lawful_at I X T hs
  simpa only [he] using hl

def height (p : Occ → ExtOrd) (j : ℕ) : ExtOrd :=
  if j ≤ 1 then ⊤ else leafSup I X T hA hB hC U hU hm hu p

theorem height_antitone (p : Occ → ExtOrd) : Antitone (height I X T hA hB hC U hU hm hu p) := by
  intro i j hij
  unfold height
  split_ifs with hj hi hi
  · exact le_rfl
  · exact absurd (hij.trans hj) hi
  · exact le_top
  · exact le_rfl

/-- One lawful original projection, retaining grade-one values above the leaf
maximum. The common root is already identified in the ordered boundary. -/
theorem boundary_projection (hp : RespectsSemanticsBelow Rows (U, 2) p) :
    RespectsSemanticsBelow I.rows (A, 2) (fun d =>
      min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d.1))
        (height I X T hA hB hC U hU hm hu p (I.boundary.grade d.1))) := by
  apply GradePrefixProjection.respectsBelow (sem := I.rows) (BJ := (A, 2))
    (ρ := fun d => shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d))
    (height_antitone I X T hA hB hC U hU hm hu p)
  intro j hj
  change j ≤ 2 at hj
  have hcases : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hcases with rfl | rfl | rfl
  · exact GrowthSpareRecognition.respectsBelow_zero I.rows _
  · simpa only [height, ite_eq_left (le_refl (1 : ℕ)), min_top_right] using
      boundary_one I X T hA hB hC U hU hm hu hp
  · exact boundary_two I X T hA hB hC U hU hm hu hp

theorem original_readback (hp : RespectsSemanticsBelow Rows (U, 2) p)
    (z : Occ) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC z.1 = GrowthPaddedSuccessor.original I X T hA hB hC d) :
    p z = min (shadowSup I X T hA hB hC U hU hm hu p (GrowthOrderedBase.field I d))
      (height I X T hA hB hC U hU hm hu p (I.boundary.grade d)) := by
  have hg : I.boundary.grade d = CellScheme.grade Carrier z.1 := by
    have he := ScopeReplicationCarrier.erase_grade Native B C z.1
    change CellScheme.grade Native (erase I X T hA hB hC z.1) =
      CellScheme.grade Carrier z.1 at he
    rw [hz] at he
    exact (congrArg Prod.snd (GrowthPaddedSuccessor.original_index I X T hA hB hC d)).symm.trans he
  have hc : CellScheme.grade Carrier z.1 = 1 ∨ CellScheme.grade Carrier z.1 = 2 := by
    have hpos := CellScheme.grade_pos Carrier z.1
    have hle := z.2.2
    change CellScheme.grade Carrier z.1 ≤ 2 at hle
    omega
  rcases hc with h1 | h2
  · rw [height, hg, h1, ite_eq_left le_rfl, min_top_right]
    exact original_readback_one I X T hA hB hC U hU hm hu hp z d hz h1
  · obtain ⟨a, σ, hσ, -, -, hread⟩ := exists_leaf_chart I X T hA hB hC U hU hm hu hp
    rw [height, hg, h2, ite_eq_right (by decide : ¬ (2 : ℕ) ≤ 1)]
    exact original_readback_two I X T hA hB hC U hU hm hu hp hσ hread z d hz h2

end
end VaughtConjecture.Knight.GrowthMixedSpareRecognition

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GrowthMixedRestriction
section _Consolidated_009

/-! # Injective restriction on the actual mixed grade-two growth carrier

Individual auxiliary copies determine the shadow and leaf maxima. Exact
original readback then determines every original coordinate. Thus two lawful
sections equal on a smaller eligible mixed scope are equal on the target.
Lawful capping yields every permitted-cap version without a new repair.
This does not assert existence of a lawful extension.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthMixedRestriction
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthMixedLeafRecognition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "Native" => GrowthPaddedSuccessor.carrier I X T hA hB hC
local notation "Carrier" => carrier I X T hA hB hC
local notation "Rows" => rows I X T hA hB hC

theorem original_or_full (c : Cell Native) :
    (∃ d : Cell I.boundary, c = GrowthPaddedSuccessor.original I X T hA hB hC d) ∨
      CellScheme.scope Native c = A := by
  rcases GrowthPaddedSuccessor.cell_cases I X T hA hB hC c with ⟨d, rfl⟩ | ⟨a, rfl⟩
  · rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) d with
      ⟨e, rfl⟩ | ⟨v, rfl⟩
    · exact Or.inl ⟨e, rfl⟩
    · exact Or.inr (congrArg Prod.fst (GrowthLeafRecognition.cell_added I X T hA hB hC v))
  · exact Or.inr (congrArg Prod.fst (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a))

variable (U V : Finset ι) (hU : U ∈ R) (hV : V ∈ R)
  (hmU : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (hmV : V = A ∨ ScopeReplicationCarrier.Mixed B C V)
  (hu : 2 ≤ U.card) (hv : 2 ≤ V.card) (hUV : U ⊆ V)
  {p q : CellScheme.below (carrier I X T hA hB hC) (V, 2) → ExtOrd}

include hU hV hmU hmV hu hv

/-- Equality on the whole prescribed lower domain, not merely field readouts,
determines a lawful target section. No extension premise occurs. -/
theorem eq_of_restriction (hp : RespectsSemanticsBelow Rows (V, 2) p)
    (hq : RespectsSemanticsBelow Rows (V, 2) q)
    (hag : ∀ d : CellScheme.below Carrier (U, 2),
      p (CellScheme.below.mono (show GradedLe (U, 2) (V, 2) from ⟨hUV, le_rfl⟩) d) =
      q (CellScheme.below.mono (show GradedLe (U, 2) (V, 2) from ⟨hUV, le_rfl⟩) d)) : p = q := by
  have haux (z : CellScheme.below Carrier (V, 2))
      (hz : CellScheme.scope Native (erase I X T hA hB hC z.1) = A) : p z = q z :=
    ScopeReplicationRestriction.auxiliary_eq Native B C
      (GrowthReplicatedRows.proper_covered (layer I X T hA hB hC))
      (GrowthPaddedSuccessor.rows I X T hA hB hC) hU hmU hu hV hmV hv hUV hp hq hag z hz
  have hshadow (f : Field I.right.scheme I.left.scheme) :
      shadowSup I X T hA hB hC V hV hmV hv p f =
        shadowSup I X T hA hB hC V hV hmV hv q f := by
    apply Finset.sup_congr rfl
    intro a _
    apply haux
    rw [erase_ladder]
    exact congrArg Prod.fst (GrowthLeafRecognition.cell_ladderAt I X T hA hB hC _)
  have hleaf : leafSup I X T hA hB hC V hV hmV hv p =
      leafSup I X T hA hB hC V hV hmV hv q := by
    apply Finset.sup_congr rfl
    intro a _
    apply haux
    rw [erase_leaf]
    exact congrArg Prod.fst (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)
  funext z
  rcases original_or_full I X T hA hB hC (erase I X T hA hB hC z.1) with ⟨d, hd⟩ | hz
  · rw [GrowthMixedSpareRecognition.original_readback I X T hA hB hC V hV hmV hv hp z d hd,
      GrowthMixedSpareRecognition.original_readback I X T hA hB hC V hV hmV hv hq z d hd,
      hshadow, GrowthMixedSpareRecognition.height, GrowthMixedSpareRecognition.height, hleaf]
  · exact haux z hz

/-- Capping preserves lawfulness, so restriction injectivity supplies all
permitted physical cap equations, bottom and literal top included. -/
theorem cap_eq_of_restriction (hp : RespectsSemanticsBelow Rows (V, 2) p)
    (hq : RespectsSemanticsBelow Rows (V, 2) q) {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ d : CellScheme.below Carrier (U, 2),
      min (p (CellScheme.below.mono (show GradedLe (U, 2) (V, 2) from ⟨hUV, le_rfl⟩) d)) γ =
      min (q (CellScheme.below.mono (show GradedLe (U, 2) (V, 2) from ⟨hUV, le_rfl⟩) d)) γ) :
    ∀ z, min (p z) γ = min (q z) γ :=
  congrFun (eq_of_restriction I X T hA hB hC U V hU hV hmU hmV hu hv hUV
    (hp.cap hγ) (hq.cap hγ) hag)

end
end VaughtConjecture.Knight.GrowthMixedRestriction

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.MaximalFullLayer
section _Consolidated_010

/-! # A coded, active maximal full-scope apex

The mute-base transport follows the integration lane's `MuteFullLayer` proof.
The actual output is not mute: the high-grade source constructor gives its
apex literal top while retaining the entire old lawful display and all old rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.MaximalFullLayer
open Transform Value ExtOrd AmalgamationPlan SourceLayerCarrier
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (D : CellScheme A)
  (sem : Semantics D) (K l : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K)
  (hKl : K < l) (hlA : l ≤ A.card)

abbrev positive : 0 < l := (Nat.zero_le K).trans_lt hKl
abbrev separated := HighLayerBountiful.separated D l K hK hKl
abbrev scheme := SourceLayerCarrier.scheme D Unit l (positive K l hKl) hlA
abbrev old (d : Cell D) := toCell D Unit l (positive K l hKl) hlA (.inl d)
abbrev apex : Cell (scheme D K l hKl hlA) :=
  toCell D Unit l (positive K l hKl) hlA (.inr ())
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv D Unit l
  (positive K l hKl) hlA (separated D K l hK hKl)
abbrev base := SeparatedSourceLayerCarrier.base D Unit l
  (positive K l hKl) hlA (separated D K l hK hKl) sem

theorem old_index (d : Cell D) : (scheme D K l hKl hlA).cell (old D K l hKl hlA d) =
    D.cell d := cell_toCell _ _ _ _ _ _
theorem apex_index : (scheme D K l hKl hlA).cell (apex D K l hKl hlA) = (A, l) :=
  cell_toCell _ _ _ _ _ _

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (base D sem K l hK hKl hlA).E (old D K l hKl hlA c)
      (ownerEquiv D K l hK hKl hlA c d) = sem.E c d :=
  SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem consistent (hs : sem.IsConsistent) : (base D sem K l hK hKl hlA).IsConsistent := by
  intro c
  obtain ⟨x, rfl⟩ := (enumeration D Unit l (positive K l hKl) hlA).surjective c
  change RespectsSemanticsBelow (base D sem K l hK hKl hlA)
    ((scheme D K l hKl hlA).cell (toCell D Unit l (positive K l hKl) hlA x))
    ((base D sem K l hK hKl hlA).E (toCell D Unit l (positive K l hKl) hlA x))
  cases x with
  | inl c =>
    apply (SeparatedSourceLayerCarrier.base_respects_iff D Unit l
      (positive K l hKl) hlA (separated D K l hK hKl) sem c _).mpr
    have he : (base D sem K l hK hKl hlA).E (old D K l hKl hlA c) ∘
        ownerEquiv D K l hK hKl hlA c = sem.E c :=
      funext (inherited_row D sem K l hK hKl hlA c)
    rw [he]
    exact hs c
  | inr u =>
    have he : (base D sem K l hK hKl hlA).E
        (toCell D Unit l (positive K l hKl) hlA (.inr u)) = fun _ => ⊥ := by
      funext d
      simp only [base, SeparatedSourceLayerCarrier.base, toOcc_toCell,
        SeparatedSourceLayerCarrier.oldTable]
    rw [he]
    refine ⟨fun _ => (extVisibilityReplace_bot _ _).symm, ?_,
      fun _ b _ _ => ⟨b, rfl, le_rfl⟩⟩
    intro b
    simpa only [min_self] using TransformsTo.to_bot ((base D sem K l hK hKl hlA).E b.1)

theorem bountiful (hpos : 0 < K) (hb : sem.IsBountiful) :
    (base D sem K l hK hKl hlA).IsBountiful :=
  HighLayerBountiful.bountiful D Unit l (positive K l hKl) hlA K hK hKl sem
    (base D sem K l hK hKl hlA) (inherited_row D sem K l hK hKl hlA) hpos hb

theorem coded (hc : sem.IsCoded) : (base D sem K l hK hKl hlA).IsCoded := by
  apply CanonicalCodingSupport.layer D Unit l (positive K l hKl) hlA
    (separated D K l hK hKl) sem _ hc (inherited_row D sem K l hK hKl hlA)
  intro u d
  apply Or.inl
  simp only [base, SeparatedSourceLayerCarrier.base, toOcc_toCell,
    SeparatedSourceLayerCarrier.oldTable]

theorem complete (hc : ∀ J ∈ Plan.gradedPlan D.plan, J ≠ (A, l) → ∃ d, D.cell d = J) :
    (scheme D K l hKl hlA).IsComplete := by
  intro J hJ
  by_cases he : J = (A, l)
  · exact ⟨apex D K l hKl hlA, (apex_index D K l hKl hlA).trans he.symm⟩
  · obtain ⟨d, hd⟩ := hc J hJ he
    exact ⟨old D K l hKl hlA d, (old_index D K l hKl hlA d).trans hd⟩

/-- All old labels, not just either face separately, remain literal. -/
theorem exists_active (hk : 1 ≤ K) (hc : sem.IsConsistent) (hb : sem.IsBountiful)
    (hcode : sem.IsCoded) {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    ∃ (out : Semantics (scheme D K l hKl hlA)) (q : Cell (scheme D K l hKl hlA) → ExtOrd),
      out.IsConsistent ∧ out.IsBountiful ∧ out.IsCoded ∧ RespectsSemantics out q ∧
      (∀ c d, out.E (old D K l hKl hlA c) (ownerEquiv D K l hK hKl hlA c d) = sem.E c d) ∧
      (∀ d, q (old D K l hKl hlA d) = p d) ∧ q (apex D K l hKl hlA) = ⊤ := by
  have hsep : ¬ GradedLe (A, l) (A, K) := fun h => (not_le_of_gt hKl) h.2
  let e := HighLayerBountiful.equiv D Unit l (positive K l hKl) hlA (A, K) hsep
  let low : (scheme D K l hKl hlA).below (A, K) → ExtOrd := fun d => p (e.symm d).1
  have hlaw : RespectsSemanticsBelow (base D sem K l hK hKl hlA) (A, K) low :=
    (HighLayerBountiful.respects_iff D Unit l (positive K l hKl) hlA K hK hKl sem
      (base D sem K l hK hKl hlA) (inherited_row D sem K l hK hKl hlA)
      (A, K) hsep (fun d => p d.1)).mp (hp.toBelow (A, K))
  have hg : (scheme D K l hKl hlA).grade (apex D K l hKl hlA) = l :=
    congrArg Prod.snd (apex_index D K l hKl hlA)
  have hs : (scheme D K l hKl hlA).scope (apex D K l hKl hlA) = A :=
    congrArg Prod.fst (apex_index D K l hKl hlA)
  obtain ⟨out, q, hoc, hob, hcod, hq, he, hread, htop⟩ :=
    HighGradeExtension.exists_extension (base D sem K l hK hKl hlA)
      (apex D K l hKl hlA) (by rw [hg]; exact hKl) hs low hlaw ⊤
      (by simp only [SelfVis, extVisibilityReplace_top]) hk
      (consistent D sem K l hK hKl hlA hc)
      (bountiful D sem K l hK hKl hlA (Nat.zero_lt_of_lt hk) hb)
      (coded D sem K l hK hKl hlA hcode)
  refine ⟨out, q, hoc, hob, hcod, hq, ?_, ?_, htop⟩
  · intro c d
    rw [he _ (by change ((scheme D K l hKl hlA).cell _).2 ≤ K
                 rw [old_index]; exact hK c)]
    exact inherited_row D sem K l hK hKl hlA c d
  · intro d
    let dlow : D.below (A, K) := ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hK d⟩
    have hh := hread (e dlow)
    dsimp only [low] at hh
    rw [e.symm_apply_apply] at hh
    exact hh

end
end VaughtConjecture.Knight.MaximalFullLayer

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.FinalGateApex
section _Consolidated_011

/-! # A mute apex above the final active gate layer

The only new occurrence has grade N+1 on a scope of size N+1. Every final-gate
row and occurrence remains literal; all proper faces are unchanged. A lawful
grade-N display extends by bottom and retains its stage bound. Consistency,
coding and completeness are constructed from the explicit predecessor
receipts. Bountifulness consumes the final-gate pair theorem, separately.

This uses the mute base of `MaximalFullLayer`, not its active-apex operation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateApex
open Transform Value ExtOrd AmalgamationPlan
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ}
variable (F : FinalGateLayer.Input D N X Q)
variable (hD : ∀ d : Cell D, D.grade d ≤ N) (hcard : A.card = N + 1)

abbrev scheme := MaximalFullLayer.scheme F.carrier N (N + 1) (Nat.lt_succ_self N) hcard.ge
abbrev old := MaximalFullLayer.old F.carrier N (N + 1) (Nat.lt_succ_self N) hcard.ge
abbrev apex := MaximalFullLayer.apex F.carrier N (N + 1) (Nat.lt_succ_self N) hcard.ge
abbrev rows := MaximalFullLayer.base F.carrier F.rows N (N + 1) (F.grade_bound hD)
  (Nat.lt_succ_self N) hcard.ge
abbrev ownerEquiv := MaximalFullLayer.ownerEquiv F.carrier N (N + 1) (F.grade_bound hD)
  (Nat.lt_succ_self N) hcard.ge

theorem old_index (d : Cell F.carrier) : (scheme F hcard).cell (old F hcard d) =
    F.carrier.cell d := MaximalFullLayer.old_index _ _ _ _ _ _

theorem apex_index : (scheme F hcard).cell (apex F hcard) = (A, N + 1) :=
  MaximalFullLayer.apex_index _ _ _ _ _

theorem old_order : StrictMono (old F hcard) := SourceLayerCarrier.old_order _ _ _ _ _

theorem old_row (c : Cell F.carrier) (d : F.carrier.below (F.carrier.cell c)) :
    (rows F hD hcard).E (old F hcard c) (ownerEquiv F hD hcard c d) = F.rows.E c d :=
  MaximalFullLayer.inherited_row _ _ _ _ _ _ _ c d

theorem complete (seed : Q)
    (hc : ∀ J ∈ Plan.gradedPlan D.plan, J.2 ≤ N → J ≠ (A, N) → ∃ d, D.cell d = J) :
    (scheme F hcard).IsComplete := by
  apply MaximalFullLayer.complete F.carrier N (N + 1) (Nat.lt_succ_self N) hcard.ge
  intro J hJ hne
  apply F.complete_through seed hc J hJ
  obtain ⟨hmem, _, hj⟩ := Plan.mem_gradedPlan.mp hJ
  have hs := F.carrier.isPlan.subset_of_mem hmem
  have hc' := Finset.card_le_card hs
  by_contra hn
  have hsz : J.1.card = A.card := by rw [hcard] at hc' ⊢; omega
  have he : J.1 = A := Finset.eq_of_subset_of_card_le hs hsz.ge
  apply hne
  apply Prod.ext he
  rw [hcard] at hc'
  omega

theorem consistent (hc : F.sem.IsConsistent) : (rows F hD hcard).IsConsistent :=
  MaximalFullLayer.consistent _ _ _ _ _ _ _ (F.consistent hc)

theorem coded (hc : F.rows.IsCoded) : (rows F hD hcard).IsCoded :=
  MaximalFullLayer.coded _ _ _ _ _ _ _ hc

/-- The final-layer pair theorem is consumed here, not assumed in a scope
operator or hidden in the selected display. -/
theorem bountiful (hb : F.rows.IsBountiful) : (rows F hD hcard).IsBountiful :=
  MaximalFullLayer.bountiful _ _ _ _ _ _ _ F.positive hb

abbrev lowerEquiv : F.carrier.below (A, N) ≃ (scheme F hcard).below (A, N) :=
  HighLayerBountiful.equiv F.carrier Unit (N + 1) (by omega) hcard.ge (A, N)
    (fun h => (Nat.not_succ_le_self N) h.2)

def display (p : F.carrier.below (A, N) → ExtOrd) : Cell (scheme F hcard) → ExtOrd :=
  CellScheme.zeroAbove (p ∘ (lowerEquiv F hcard).symm)

theorem display_old (p : F.carrier.below (A, N) → ExtOrd) (d : F.carrier.below (A, N)) :
    display F hcard p (old F hcard d.1) = p d := by
  change CellScheme.zeroAbove (p ∘ (lowerEquiv F hcard).symm)
    ((lowerEquiv F hcard) d).1 = p d
  rw [CellScheme.zeroAbove_low]
  exact congrArg p ((lowerEquiv F hcard).symm_apply_apply d)

theorem display_apex (p : F.carrier.below (A, N) → ExtOrd) :
    display F hcard p (apex F hcard) = ⊥ := by
  apply CellScheme.zeroAbove_high
  change ¬ ((scheme F hcard).cell (apex F hcard)).2 ≤ N
  rw [apex_index]
  exact Nat.not_succ_le_self N

theorem display_lawful {p : F.carrier.below (A, N) → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows (A, N) p) :
    RespectsSemantics (rows F hD hcard) (display F hcard p) := by
  apply RespectsSemanticsBelow.zeroAbove
  exact (HighLayerBountiful.respects_iff F.carrier Unit (N + 1) (by omega) hcard.ge N
    (F.grade_bound hD) (Nat.lt_succ_self N) F.rows (rows F hD hcard)
    (old_row F hD hcard) (A, N) (fun h => (Nat.not_succ_le_self N) h.2) p).mp hp

/-- Any lawful whole section restricts to the actual final active layer.
This applies to arbitrary ambients, not only constructed displays. -/
theorem restrict_lawful {q : Cell (scheme F hcard) → ExtOrd}
    (hq : RespectsSemantics (rows F hD hcard) q) :
    RespectsSemanticsBelow F.rows (A, N) (fun d => q (old F hcard d.1)) := by
  exact HighLayerBountiful.pullback_respects F.carrier Unit (N + 1) (by omega) hcard.ge N
    (F.grade_bound hD) (Nat.lt_succ_self N) F.rows (rows F hD hcard)
    (old_row F hD hcard) (fun h => (Nat.not_succ_le_self N) h.2) (hq.toBelow (A, N))

theorem display_bound {α : Ordinal.{0}} {p : F.carrier.below (A, N) → ExtOrd}
    (hp : ∀ d, p d < ofOrd α ∨ p d = ⊤) :
    ∀ d, display F hcard p d < ofOrd α ∨ display F hcard p d = ⊤ := by
  intro d
  by_cases hd : (scheme F hcard).grade d ≤ N
  · let d' : (scheme F hcard).below (A, N) :=
      ⟨d, (scheme F hcard).isPlan.subset_of_mem ((scheme F hcard).scope_mem_plan d), hd⟩
    change CellScheme.zeroAbove (p ∘ (lowerEquiv F hcard).symm) d'.1 < ofOrd α ∨
      CellScheme.zeroAbove (p ∘ (lowerEquiv F hcard).symm) d'.1 = ⊤
    rw [CellScheme.zeroAbove_low]
    exact hp ((lowerEquiv F hcard).symm d')
  · rw [display, CellScheme.zeroAbove_high _ hd]
    exact Or.inl (bot_lt_ofOrd _)

/-- Any proper original face survives the apex with every row and occurrence. -/
def properFace {S : Finset ι} {D₀ : CellScheme S} {sem₀ : Semantics D₀}
    (hS : ¬ A ⊆ S) (E : ExactSemanticFace sem₀ F.rows) :
    ExactSemanticFace sem₀ (rows F hD hcard) where
  map := ⟨old F hcard ∘ E.map, (old_order F hcard).injective.comp E.map.injective⟩
  index d := (old_index F hcard _).trans (E.index d)
  exhaustive z hz := by
    have hn : (scheme F hcard).cell z ≠ (A, N + 1) := fun he => hS (by
      change ((scheme F hcard).cell z).1 ⊆ S at hz
      simpa only [he] using hz)
    obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence F.carrier Unit (N + 1)
      (by omega) hcard.ge z hn
    have hs : F.carrier.scope x ⊆ S := by
      change ((scheme F hcard).cell z).1 ⊆ S at hz
      rw [hx, old_index] at hz
      exact hz
    obtain ⟨d, hd⟩ := E.exhaustive x hs
    exact ⟨d, (congrArg (old F hcard) hd).trans hx.symm⟩
  row c d := (old_row F hD hcard (E.map c) (E.belowMap c d)).trans (E.row c d)

theorem properFace_order {S : Finset ι} {D₀ : CellScheme S} {sem₀ : Semantics D₀}
    (hS : ¬ A ⊆ S) (E : ExactSemanticFace sem₀ F.rows) (hE : StrictMono E.map) :
    StrictMono (properFace F hD hcard hS E).map := (old_order F hcard).comp hE

end
end VaughtConjecture.Knight.FinalGateApex

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.OrdinaryScopeMute
section _Consolidated_012

/-! # Completing an ordinary scope with a mute highest owner

Use the existing zero-row high layer, not its active-apex modification. The
renderer is specified on every occurrence: old values remain literal and the
only new value is bottom. Thus one external grid and original support inventory
survive scope completion unchanged. The predecessor's bountifulness is consumed;
no bountifulness of a prospective output is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryScopeMute
open Transform Value ExtOrd SourceLayerCarrier SourcePrefixRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} (D : CellScheme A)
  (sem : Semantics D) (K l : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K)
  (hKl : K < l) (hlA : l ≤ A.card)

abbrev carrier := MaximalFullLayer.scheme D K l hKl hlA
abbrev old := MaximalFullLayer.old D K l hKl hlA
abbrev apex := MaximalFullLayer.apex D K l hKl hlA
abbrev rows := MaximalFullLayer.base D sem K l hK hKl hlA

def render (p : Cell D → ExtOrd) : Cell (carrier D K l hKl hlA) → ExtOrd :=
  fun d => Sum.elim p (fun _ => ⊥)
    (toOcc D Unit l (MaximalFullLayer.positive K l hKl) hlA d)

theorem render_old (p : Cell D → ExtOrd) (d : Cell D) :
    render D K l hKl hlA p (old D K l hKl hlA d) = p d := by
  simp only [render, old, MaximalFullLayer.old, toOcc_toCell, Sum.elim_inl]

theorem render_apex (p : Cell D → ExtOrd) :
    render D K l hKl hlA p (apex D K l hKl hlA) = ⊥ := by
  simp only [render, apex, MaximalFullLayer.apex, toOcc_toCell, Sum.elim_inr]

theorem covered (d : Cell (carrier D K l hKl hlA)) :
    (∃ c, d = old D K l hKl hlA c) ∨ d = apex D K l hKl hlA := by
  obtain ⟨x, rfl⟩ := (enumeration D Unit l (MaximalFullLayer.positive K l hKl) hlA).surjective d
  cases x with
  | inl c => exact Or.inl ⟨c, rfl⟩
  | inr u => cases u; exact Or.inr rfl

theorem render_lawful {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics (rows D sem K l hK hKl hlA) (render D K l hKl hlA p) := by
  obtain ⟨r, hr, hold, hnew⟩ := HighLayerBountiful.exists_zero_tail D Unit l
    (MaximalFullLayer.positive K l hKl) hlA K hK hKl sem
    (rows D sem K l hK hKl hlA) (MaximalFullLayer.inherited_row D sem K l hK hKl hlA) hp
  have he : render D K l hKl hlA p = r := by
    funext d
    rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
    · exact (render_old D K l hKl hlA p c).trans (hold c).symm
    · exact (render_apex D K l hKl hlA p).trans (hnew ()).symm
  exact he.symm ▸ hr

theorem render_bound {p : Cell D → ExtOrd} {θ : ExtOrd} (hp : ∀ d, p d ≤ θ)
    (d : Cell (carrier D K l hKl hlA)) : render D K l hKl hlA p d ≤ θ := by
  rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
  · rw [render_old]; exact hp c
  · rw [render_apex]; exact bot_le

theorem render_proper {p : Cell D → ExtOrd} (hp : ∀ d, p d ≠ ⊤)
    (d : Cell (carrier D K l hKl hlA)) : render D K l hKl hlA p d ≠ ⊤ := by
  rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
  · rw [render_old]; exact hp c
  · rw [render_apex]; exact bot_ne_top

/-- All cut equations survive, not just equations at represented fields. -/
theorem render_agreement {p q : Cell D → ExtOrd} {γ : ExtOrd} (hpq : Agree p q γ) :
    Agree (render D K l hKl hlA p) (render D K l hKl hlA q) γ := by
  intro d
  rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
  · simp only [render_old]; exact hpq c
  · simp only [render_apex]

/-- No new grid point or supporting original field is introduced. -/
theorem render_supported {X : Type*} {v : X → ExtOrd} {k : ℕ} {G : Set ExtOrd}
    {p : Cell D → ExtOrd} (hp : ∀ d, OrbitPrefixSupport.Supported k G v (p d))
    (d : Cell (carrier D K l hKl hlA)) :
    OrbitPrefixSupport.Supported k G v (render D K l hKl hlA p d) := by
  rcases covered D K l hKl hlA d with ⟨c, rfl⟩ | rfl
  · rw [render_old]; exact hp c
  · rw [render_apex]; exact Or.inl rfl

theorem apex_row (d : (carrier D K l hKl hlA).below
    ((carrier D K l hKl hlA).cell (apex D K l hKl hlA))) :
    (rows D sem K l hK hKl hlA).E (apex D K l hKl hlA) d = ⊥ := by
  simp only [rows, MaximalFullLayer.base, apex, MaximalFullLayer.apex,
    SeparatedSourceLayerCarrier.base, toOcc_toCell, SeparatedSourceLayerCarrier.oldTable]

theorem apex_short (d : (carrier D K l hKl hlA).below
    ((carrier D K l hKl hlA).cell (apex D K l hKl hlA))) :
    SharpWitnessComposition.Short l ((rows D sem K l hK hKl hlA).E
      (apex D K l hKl hlA) d) := by
  rw [apex_row]
  exact Or.inl rfl

/-- Inactivity follows from the installed zero row for every lawful section,
not just for the selected renderer. -/
theorem apex_inactive {p : Cell (carrier D K l hKl hlA) → ExtOrd}
    (hp : RespectsSemantics (rows D sem K l hK hKl hlA) p) :
    p (apex D K l hKl hlA) = ⊥ := by
  obtain ⟨g, σ, _, _, hb, _, _, hr⟩ := hp.locality (apex D K l hKl hlA)
  have hh := hr ⟨apex D K l hKl hlA, GradedLe.refl _⟩
  simpa only [rows, MaximalFullLayer.base, apex, MaximalFullLayer.apex,
    SeparatedSourceLayerCarrier.base, toOcc_toCell, SeparatedSourceLayerCarrier.oldTable,
    min_self, hb, min_bot_left] using hh

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D sem K l hK hKl hlA).E (old D K l hKl hlA c)
      (MaximalFullLayer.ownerEquiv D K l hK hKl hlA c d) = sem.E c d :=
  MaximalFullLayer.inherited_row D sem K l hK hKl hlA c d

/-- Existing short-row receipts transport, but inherited long rows are allowed. -/
theorem inherited_short (c : Cell D)
    (hc : ∀ d : D.below (D.cell c), SharpWitnessComposition.Short (D.grade c) (sem.E c d))
    (d : (carrier D K l hKl hlA).below
      ((carrier D K l hKl hlA).cell (old D K l hKl hlA c))) :
    SharpWitnessComposition.Short ((carrier D K l hKl hlA).grade (old D K l hKl hlA c))
      ((rows D sem K l hK hKl hlA).E (old D K l hKl hlA c) d) := by
  obtain ⟨e, rfl⟩ := (MaximalFullLayer.ownerEquiv D K l hK hKl hlA c).surjective d
  rw [inherited_row]
  simpa only [CellScheme.grade, old, MaximalFullLayer.old, cell_toCell, index] using hc e

theorem consistent (hs : sem.IsConsistent) : (rows D sem K l hK hKl hlA).IsConsistent :=
  MaximalFullLayer.consistent D sem K l hK hKl hlA hs

theorem coded (hs : sem.IsCoded) : (rows D sem K l hK hKl hlA).IsCoded :=
  MaximalFullLayer.coded D sem K l hK hKl hlA hs

theorem bountiful (hpos : 0 < K) (hs : sem.IsBountiful) :
    (rows D sem K l hK hKl hlA).IsBountiful :=
  MaximalFullLayer.bountiful D sem K l hK hKl hlA hpos hs

theorem complete (hs : ∀ J ∈ AmalgamationPlan.Plan.gradedPlan D.plan,
    J ≠ (A, l) → ∃ d, D.cell d = J) : (carrier D K l hKl hlA).IsComplete :=
  MaximalFullLayer.complete D K l hKl hlA hs

/-- When the one missing level is the scope cardinality, there are no missing
proper indices at that level. This discharges the apex-completeness ledger. -/
theorem complete_last (hcard : A.card = l) (hnext : l = K + 1)
    (hs : ∀ J ∈ AmalgamationPlan.Plan.gradedPlan D.plan, J.2 ≤ K → ∃ d, D.cell d = J) :
    (carrier D K l hKl hlA).IsComplete := by
  apply complete D K l hKl hlA
  intro J hJ hne
  apply hs J hJ
  have hmem := AmalgamationPlan.Plan.mem_gradedPlan.mp hJ
  have hgrade := hmem.2.2
  have hsub := D.isPlan.subset_of_mem hmem.1
  have hc := Finset.card_le_card hsub
  by_contra hn
  have hj : J.2 = l := by omega
  have he : J.1 = A := Finset.eq_of_subset_of_card_le hsub (by omega)
  exact hne (Prod.ext he hj)

end
end VaughtConjecture.Knight.OrdinaryScopeMute

end

end _Consolidated_012
