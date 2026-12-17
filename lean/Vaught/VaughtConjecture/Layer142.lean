/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer003
public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer118
public import VaughtConjecture.Layer132
public import VaughtConjecture.Layer139
public import VaughtConjecture.Layer140

/-!
# `VaughtConjecture.Layer142`

DAG-level consolidated bundle of 21 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.LowOnlyPaddedPairLift
section _Consolidated_001

/-! # Exhaustive lifting through target grade two on the padded LOW carrier

A proper plan scope must be contained in an original face. This hypothesis is
proved below for a binary two-coface plan; no mixed-prescription theorem is
inferred from the two original-face endpoints.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedPairLift
open Transform Value ExtOrd CappedDonor LowOnly AmalgamationPlan CoatomBoundaryExtension
open LowOnlyPaddedSuccessor LowOnlyPaddedFaces LowOnlyPaddedCharts
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem donor_two : CappedLift (rows I F hroot hA hB hC)
    (show GradedLe (B, 2) (A, 2) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace I F hroot hA hB hC) 2
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedOriginalLifts.donor_lift I F hroot hA hB hC
    ((full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace I F hroot hA hB hC) 2 p).mp hp) hq hγ (fun d => hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  exact hread x

theorem donor_one : CappedLift (rows I F hroot hA hB hC)
    (show GradedLe (B, 1) (A, 1) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := lowerEquiv I F hroot hA hB hC
  let f := fullEquiv I.left I.placeLeft I.imageLeft (donorFace I F hroot hA hB hC) 1
  have hq' : RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows
      (A, 1) (q ∘ e) := by
    apply (lower_respects_iff I F hroot hA hB hC _).mpr
    simpa only [e, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyOrderedLadder.donor_lift I F hroot (by omega) hB hC
    ((full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace I F hroot hA hB hC) 1 p).mp hp) hq' hγ (fun d => hag (f d))
  refine ⟨r ∘ e.symm, (lower_respects_iff I F hroot hA hB hC r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (e.symm d)
  · intro d
    obtain ⟨x, rfl⟩ := f.surjective d
    change r (e.symm (e (Family.donorAt F I.boundary (by omega)
      (LowOnlyOrderedLadder.donorIncl I) x))) = p (f x)
    rw [Equiv.symm_apply_apply]
    exact hread x

theorem private_two : CappedLift (rows I F hroot hA hB hC)
    (show GradedLe (C, 2) (A, 2) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace I F hroot hA hB hC) 2
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedOriginalLifts.private_lift I F hroot hA hB hC
    ((full_respects_iff I.right I.placeRight I.imageRight
      (privateFace I F hroot hA hB hC) 2 p).mp hp) hq hγ (fun d => hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  exact hread x

theorem private_one : CappedLift (rows I F hroot hA hB hC)
    (show GradedLe (C, 1) (A, 1) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := lowerEquiv I F hroot hA hB hC
  let f := fullEquiv I.right I.placeRight I.imageRight (privateFace I F hroot hA hB hC) 1
  have hq' : RespectsSemanticsBelow (input I F hroot hA hB hC).lowerRows
      (A, 1) (q ∘ e) := by
    apply (lower_respects_iff I F hroot hA hB hC _).mpr
    simpa only [e, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyOrderedLadder.private_lift I F hroot (by omega) hB hC
    ((full_respects_iff I.right I.placeRight I.imageRight
      (privateFace I F hroot hA hB hC) 1 p).mp hp) hq' hγ (fun d => hag (f d))
  refine ⟨r ∘ e.symm, (lower_respects_iff I F hroot hA hB hC r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (e.symm d)
  · intro d
    obtain ⟨x, rfl⟩ := f.surjective d
    change r (e.symm (e (Family.privateAt F I.boundary (by omega)
      (LowOnlyOrderedLadder.privateIncl I) x))) = p (f x)
    rw [Equiv.symm_apply_apply]
    exact hread x

variable (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

include hcover in
theorem same_grade {S T : Finset ι} {j : ℕ}
    (hS : (S, j) ∈ Plan.gradedPlan R) (hT : (T, j) ∈ Plan.gradedPlan R)
    (hj : j ≤ 2) (hST : S ⊆ T) :
    CappedLift (rows I F hroot hA hB hC)
      (show GradedLe (S, j) (T, j) from ⟨hST, le_rfl⟩) := by
  by_cases ht : T = A
  · subst T
    by_cases hs : S = A
    · subst S; exact lift_refl
    have hjpos := (Plan.mem_gradedPlan.mp hS).2.1
    have hcases : j = 1 ∨ j = 2 := by omega
    rcases hcover S (Plan.mem_gradedPlan.mp hS).1 hs with hb | hc
    · have hBj : (B, j) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
        ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, hjpos,
          (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hb)⟩
      have hl := inherited_lift I F hroot hA hB hC hS hBj
        (show GradedLe (S, j) (B, j) from ⟨hb, le_rfl⟩) (Or.inl (Finset.Subset.refl _))
      have hu : CappedLift (rows I F hroot hA hB hC)
          (show GradedLe (B, j) (A, j) from ⟨hB.subset, le_rfl⟩) := by
        rcases hcases with rfl | rfl
        · exact donor_one I F hroot hA hB hC
        · exact donor_two I F hroot hA hB hC
      exact hl.comp hu
    · have hCj : (C, j) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
        ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, hjpos,
          (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hc)⟩
      have hl := inherited_lift I F hroot hA hB hC hS hCj
        (show GradedLe (S, j) (C, j) from ⟨hc, le_rfl⟩) (Or.inr (Finset.Subset.refl _))
      have hu : CappedLift (rows I F hroot hA hB hC)
          (show GradedLe (C, j) (A, j) from ⟨hC.subset, le_rfl⟩) := by
        rcases hcases with rfl | rfl
        · exact private_one I F hroot hA hB hC
        · exact private_two I F hroot hA hB hC
      exact hl.comp hu
  · exact inherited_lift I F hroot hA hB hC hS hT ⟨hST, le_rfl⟩
      (hcover T (Plan.mem_gradedPlan.mp hT).1 ht)

include hcover in
/-- Every permitted pair through target grade two, including equal indices
and grade changes. No completeness at any unfilled higher index is claimed. -/
theorem lift {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hgrade : V.2 ≤ 2) :
    CappedLift (rows I F hroot hA hB hC) h := by
  rcases U with ⟨S, i⟩
  rcases V with ⟨T, j⟩
  have hTi : (T, i) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
    ⟨(Plan.mem_gradedPlan.mp hV).1, (Plan.mem_gradedPlan.mp hU).2.1,
      h.2.trans (Plan.mem_gradedPlan.mp hV).2.2⟩
  exact (same_grade I F hroot hA hB hC hcover hU hTi (h.2.trans hgrade) h.1).raise_target
    (h := h.1) h.2

/-- The intended binary coface plan supplies coverage by construction.
This does not assert coverage for a larger plan containing new mixed scopes. -/
theorem cover_two_cofaces (s : AmalgamatedBoundaryPlan.Step A)
    (hR : R = s.plan) (hleft : B = A.erase s.a) (hright : C = A.erase s.b) :
    ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C := by
  intro S hS hs
  rw [hR] at hS
  rcases Finset.mem_union.mp hS with hS | hS
  · rcases Finset.mem_union.mp hS with hl | hr
    · exact Or.inl (hleft ▸ s.left_plan.subset_of_mem hl)
    · exact Or.inr (hright ▸ s.right_plan.subset_of_mem hr)
  · exact False.elim (hs (Finset.mem_singleton.mp hS))

theorem lift_two_cofaces (s : AmalgamatedBoundaryPlan.Step A)
    (hR : R = s.plan) (hleft : B = A.erase s.a) (hright : C = A.erase s.b)
    {U V : Finset ι × ℕ} (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hgrade : V.2 ≤ 2) :
    CappedLift (rows I F hroot hA hB hC) h :=
  lift I F hroot hA hB hC (cover_two_cofaces s hR hleft hright) hU hV h hgrade

include hcover in
/-- Completeness only through the installed height; retained proper owners
at higher grades are not removed or bounded by two. -/
theorem complete_through_two {J : Finset ι × ℕ}
    (hJ : J ∈ Plan.gradedPlan R) (hj : J.2 ≤ 2) :
    ∃ d, (carrier I F hroot hA hB hC).cell d = J := by
  rcases J with ⟨T, j⟩
  by_cases ht : T = A
  · subst T
    have hp := (Plan.mem_gradedPlan.mp hJ).2.1
    have hc : j = 1 ∨ j = 2 := by omega
    rcases hc with rfl | rfl
    · obtain ⟨a, _⟩ := F.exists_rank_anchor (by decide : 1 ≤ 1) (F.zero_admissible 1)
      let v : RelativeLadderLayer.Point (X := Field I.left I.right) (Q := F.Anchor 1) :=
        (a, .inl ⟨0, Nat.succ_pos _⟩)
      refine ⟨old I F hroot hA hB hC (RelativeLadderLayer.added I.boundary (by omega) v), ?_⟩
      exact (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans
        (RelativeLadderLayer.added_index I.boundary (by omega) v)
    · obtain ⟨a, _⟩ := F.exists_rank_anchor (by decide : 1 ≤ 2) (F.zero_admissible 2)
      exact ⟨leaf I F hroot hA hB hC a, leaf_index I F hroot hA hB hC a⟩
  · obtain ⟨d, hd⟩ := (I.occupied_iff hJ).mpr (hcover T (Plan.mem_gradedPlan.mp hJ).1 ht)
    exact ⟨original I F hroot hA hB hC d, (original_index I F hroot hA hB hC d).trans hd⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedPairLift

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyPaddedInstallation
section _Consolidated_002

/-! # Coding and literal ordered faces of the recursive padded LOW carrier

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
namespace VaughtConjecture.Knight.LowOnlyPaddedInstallation
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedStepRows
open AmalgamationPlan CoatomBoundaryExtension
noncomputable section

section Fields
variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

theorem field_coded {j : ℕ} (a : F.Anchor j) (d : Field P C) :
    IsCodedLabel j (F.fields j a d) := by
  rcases mem_codedAlphabet_iff.mp
      (CanonicalPairedProfiles.inventory_coded (Field P C) j a.property.1 d)
      with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, hi, he⟩
end Fields

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem initial_coded : (initial I F hroot hA hB hC).rows.IsCoded := by
  let J := LowOnlyPaddedSuccessor.input I F hroot hA hB hC
  apply CanonicalCodingSupport.layer J.lower
    (LadderWeightedSuccessor.Input.Node (U := F.Anchor 2) (V := Empty))
    2 (by decide) hA J.separation J.lowerRows J.rows
    (RelativeLadderLayer.coded I.boundary I.rows (by omega)
      (field I) (F.fields 1) (proper I hB hC) I.coded) J.inherited_row
  rintro ⟨a, v⟩ d
  cases v with
  | some v => exact Empty.elim v
  | none =>
    change IsCodedLabel 2 ((LowOnlyPaddedSuccessor.rows I F hroot hA hB hC).E
      (LowOnlyPaddedSuccessor.leaf I F hroot hA hB hC a) d)
    rw [LowOnlyPaddedSuccessor.leaf_row]
    exact CanonicalCodingSupport.supported
      (fun _ hz => CanonicalCodingSupport.grid _ _ hz) (field_coded F a)
      (LowOnlyPaddedSuccessor.source_supported I F hroot hA hB hC a d.1)

section Successor
variable {I F hroot hA hB hC} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem successor_coded (hc : P.rows.IsCoded) : (successor P hk hnext).rows.IsCoded := by
  apply CanonicalCodingSupport.layer P.carrier (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
    P.rows (rows P hk hnext) hc (inherited_row P hk hnext)
  intro a d
  change IsCodedLabel (k + 1) ((rows P hk hnext).E (controller P hnext a).1 d)
  have he := (data P hk hnext).row_new (controller P hnext a) d
  exact he.symm ▸ CanonicalCodingSupport.supported
    (fun _ hz => CanonicalCodingSupport.grid _ _ hz) (field_coded F a)
    (source_supported P hk hnext a d.1)

def successor_face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows P.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows (successor P hk hnext).rows :=
  SeparatedLayerFace.face P.carrier (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
    P.rows (rows P hk hnext) (inherited_row P hk hnext) G hT

end Successor

theorem build_coded (t : ℕ) (ht : t + 2 ≤ A.card) :
    (build I F hroot hA hB hC t ht).rows.IsCoded := by
  induction t with
  | zero => exact initial_coded I F hroot hA hB hC
  | succ t ih => exact successor_coded _ _ _ (ih (by omega))

def face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    (t : ℕ) → (ht : t + 2 ≤ A.card) →
      ExactSemanticFace oldRows (build I F hroot hA hB hC t ht).rows
  | 0, _ => LowOnlyPaddedFaces.face I F hroot hA hB hC G hT
  | t + 1, ht => successor_face (build I F hroot hA hB hC t (by omega))
      (by omega) ht (face G hT t (by omega)) hT

theorem face_map {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T)
    (t : ℕ) (ht : t + 2 ≤ A.card) (d : Cell E) :
    (face I F hroot hA hB hC G hT t ht).map d =
      (build I F hroot hA hB hC t ht).baseMap
        (RelativeLadderLayer.old I.boundary (by omega) (G.map d)) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    exact congrArg (old (build I F hroot hA hB hC t (by omega)) (by omega)) (ih (by omega))

def donorFace (t : ℕ) (ht : t + 2 ≤ A.card) :
    ExactSemanticFace I.leftRows (build I F hroot hA hB hC t ht).rows :=
  face I F hroot hA hB hC I.leftFace hB.not_ge t ht

def privateFace (t : ℕ) (ht : t + 2 ≤ A.card) :
    ExactSemanticFace I.rightRows (build I F hroot hA hB hC t ht).rows :=
  face I F hroot hA hB hC I.rightFace hC.not_ge t ht

theorem donor_order (t : ℕ) (ht : t + 2 ≤ A.card) :
    StrictMono (donorFace I F hroot hA hB hC t ht).map := by
  have he := funext (face_map I F hroot hA hB hC I.leftFace hB.not_ge t ht)
  change StrictMono (face I F hroot hA hB hC I.leftFace hB.not_ge t ht).map
  rw [he]
  exact (build I F hroot hA hB hC t ht).base_mono.comp
    ((SourceLayerCarrier.old_order _ _ _ _ _).comp I.left_order)

theorem private_order (t : ℕ) (ht : t + 2 ≤ A.card) :
    StrictMono (privateFace I F hroot hA hB hC t ht).map := by
  have he := funext (face_map I F hroot hA hB hC I.rightFace hC.not_ge t ht)
  change StrictMono (face I F hroot hA hB hC I.rightFace hC.not_ge t ht).map
  rw [he]
  exact (build I F hroot hA hB hC t ht).base_mono.comp
    ((SourceLayerCarrier.old_order _ _ _ _ _).comp I.right_order)

/-- Every installed full-scope grade has an actual owner, obtained from the
constructed ceiling receipt rather than an assumed completeness contract. -/
theorem full_occupied (t : ℕ) (ht : t + 2 ≤ A.card) (j : ℕ)
    (hj : 1 ≤ j) (hjt : j ≤ t + 2) :
    ∃ d, (build I F hroot hA hB hC t ht).carrier.cell d = (A, j) := by
  obtain ⟨a, _⟩ := F.exists_rank_anchor (show 1 ≤ t + 2 by omega) (F.zero_admissible (t + 2))
  obtain ⟨d, hd, _⟩ := (build I F hroot hA hB hC t ht).ceiling_at le_rfl
    (state F a) (state_admissible F a) (state_proper F a)
    (G := ∅) (H := ⊤) (by simp) (by simp [SelfVis]) (fun _ => le_top) j hj hjt
  exact ⟨d, hd⟩

theorem complete_through (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)
    (t : ℕ) (ht : t + 2 ≤ A.card) {J : Finset ι × ℕ}
    (hJ : J ∈ Plan.gradedPlan R) (hj : J.2 ≤ t + 2) :
    ∃ d, (build I F hroot hA hB hC t ht).carrier.cell d = J := by
  rcases J with ⟨T, j⟩
  by_cases hT : T = A
  · subst T
    exact full_occupied I F hroot hA hB hC t ht j (Plan.mem_gradedPlan.mp hJ).2.1 hj
  · obtain ⟨d, hd⟩ := (I.occupied_iff hJ).mpr (hcover T (Plan.mem_gradedPlan.mp hJ).1 hT)
    refine ⟨(build I F hroot hA hB hC t ht).baseMap
      (RelativeLadderLayer.old I.boundary (by omega) d), ?_⟩
    exact ((build I F hroot hA hB hC t ht).base_index _).trans
      ((RelativeLadderLayer.old_index I.boundary (by omega) d).trans hd)

/-- At the full available height every graded-plan index is occupied. This
packages completeness, not the still separate bountifulness assertion. -/
theorem complete (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C) :
    (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier.IsComplete := by
  intro J hJ
  have hp := build_plan I F hroot hA hB hC (A.card - 2) (by omega)
  have hJ' : J ∈ Plan.gradedPlan R := by rwa [hp] at hJ
  have hg := (Plan.mem_gradedPlan.mp hJ').2.2
  have hs := I.boundary.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hJ').1
  have hc := Finset.card_le_card hs
  exact complete_through I F hroot hA hB hC hcover (A.card - 2) (by omega) hJ' (by omega)

/-- The literal face transport also preserves the original bountiful clauses
for targets contained in either input, at all grades. -/
theorem inherited_lift (t : ℕ) (ht : t + 2 ≤ A.card) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift (build I F hroot hA hB hC t ht).rows h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace I F hroot hA hB hC t ht).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace I F hroot hA hB hC t ht).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

end
end VaughtConjecture.Knight.LowOnlyPaddedInstallation

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyPaddedLiftingReady
section _Consolidated_003

/-! # Checked lower lifting and incoming rendering on the same padded carrier

The renderer is ported unchanged from integration commit
49f4d94eb2b5fca4a0232e3f96a80f629441b109. Both the lifting invariant and the
incoming semantic contract are now proved on its actual predecessor, not
fields of an assumed successor record. No grade-three layer is installed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedLiftingReady
open Transform Value ExtOrd CappedDonor LowOnly AmalgamationPlan
open LowOnlyPaddedSuccessor LowOnlyPaddedRendering
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

include hcover

theorem through_two : TargetGradeLifting.Through (rows I F hroot hA hB hC) 2 :=
  fun hU hV h hj => LowOnlyPaddedPairLift.lift I F hroot hA hB hC hcover hU hV h hj

/-- Only the actual grade cut is bountiful. This neither fills nor asserts
completeness at higher indices of the full carrier. -/
theorem grade_two_bountiful :
    (GradeCutBoundary.rows (carrier I F hroot hA hB hC) 2
      (rows I F hroot hA hB hC)).IsBountiful :=
  TargetGradeLifting.gradeCut_bountiful _ (by decide)
    (through_two I F hroot hA hB hC hcover)

/-- Integration's selected incoming section and the complete lower lifting
invariant coexist on these exact rows. Properness is required only for the
selected source profile, not for arbitrary physical lifting prescriptions. -/
theorem incoming_ready {j : ℕ} (hj : 2 ≤ j) (S : State I.left I.right)
    (hS : F.Admissible j S) (hp : ∀ d, S.profile d ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H) (hHG : H ∈ G)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, j)
      (fun d => render I F hroot hA hB hC hj S hS hp G H d.1) ∧
    TargetGradeLifting.Through (rows I F hroot hA hB hC) 2 ∧
    (∀ d, render I F hroot hA hB hC hj S hS hp G H d ≤ H) ∧
    (∀ d, OrbitPrefixSupport.Supported j (G : Set ExtOrd) S.profile
      (render I F hroot hA hB hC hj S hS hp G H d)) ∧
    ∀ d : Cell I.boundary,
      render I F hroot hA hB hC hj S hS hp G H (original I F hroot hA hB hC d) =
        S.profile (LowOnlyOrderedLadder.field I d) :=
  ⟨render_lawful I F hroot hA hB hC hj S hS hp hG hH hb,
    through_two I F hroot hA hB hC hcover,
    render_bound I F hroot hA hB hC hj S hS hp hH hb,
    render_supported I F hroot hA hB hC hj S hS hp hj hHG,
    render_original I F hroot hA hB hC hj S hS hp hG hH⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedLiftingReady

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepChart
section _Consolidated_004

/-! # Arbitrary-section charts on the higher installed LOW rows

Availability and actual owner locality construct a serving catalogue member
and a faithful chart on the whole current lower set. No selected-display,
synchronization or supplied chart hypothesis is used. When a current-grade
coordinate is top the chart is uncapped everywhere in that lower set.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepChart
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyPaddedStepDecode
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

def leafAt (a : F.Anchor (k + 1)) : (carrier P hnext).below (A, k + 1) :=
  ⟨(controller P hnext a).1, (controller P hnext a).2.symm ▸ GradedLe.refl _⟩

theorem exists_chart {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q) :
    ∃ a : F.Anchor (k + 1), ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop (k + 1)) σ ∧
      (∀ d, (carrier P hnext).grade d.1 = k + 1 → q d ≤ M) ∧
      ∀ d, σ (source P hk hnext a d.1) = min (q d) M := by
  obtain ⟨a₀, _⟩ := F.exists_rank_anchor (Nat.succ_pos k) (F.zero_admissible (k + 1))
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨leafAt P hnext a₀, (controller P hnext a₀).2⟩
  let a := member P hk hnext ⟨H.owner.1, H.index⟩
  have ha : (controller P hnext a).1 = H.owner.1 := congrArg Subtype.val
    ((SeparatedSourceLayerCarrier.controllerEquiv P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext
      (P.separated I F hroot hA hB hC (by omega))).apply_symm_apply ⟨H.owner.1, H.index⟩)
  refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
  intro d
  have hr := H.read_capped d d.2.2
  have he : ∀ e : (carrier P hnext).below ((carrier P hnext).cell H.owner.1),
      (rows P hk hnext).E H.owner.1 e = source P hk hnext a e.1 := by
    rw [← ha]
    exact leaf_row P hk hnext a
  rwa [he] at hr

theorem exists_top_chart {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    (htop : ∃ d, (carrier P hnext).grade d.1 = k + 1 ∧ q d = ⊤) :
    ∃ a : F.Anchor (k + 1), ∃ σ : ExtOrd → ExtOrd,
      Witness (gTop (k + 1)) σ ∧ ∀ d, σ (source P hk hnext a d.1) = q d := by
  obtain ⟨a, σ, M, hσ, hM, hread⟩ := exists_chart P hk hnext hq
  obtain ⟨d, hd, htop⟩ := htop
  have hMt : M = ⊤ := top_le_iff.mp (htop ▸ hM d hd)
  exact ⟨a, σ, hσ, fun d => (hread d).trans (by rw [hMt, min_top_right])⟩

theorem private_grade (d : I.right.scheme.below (effC n (k + 1))) :
    (carrier P hnext).grade (privateAt P hnext d).1 = I.right.scheme.grade d.1 :=
  congrArg Prod.snd ((original_index P hnext (I.rightFace.map d.1)).trans
    (I.rightFace.index d.1))

theorem source_private (a : F.Anchor (k + 1))
    (d : I.right.scheme.below (effC n (k + 1))) :
    source P hk hnext a (privateAt P hnext d).1 = (state F a).v d.1 :=
  (source_original P hk hnext a (I.rightFace.map d.1)).trans
    ((congrFun (state_profile F a).symm _).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega)
          (state_admissible F a)) d.1))

theorem source_donor (a : F.Anchor (k + 1))
    (d : I.left.scheme.below (effC n (k + 1))) :
    source P hk hnext a (donorAt P hnext d).1 = (state F a).u d.1 :=
  (source_original P hk hnext a (I.leftFace.map d.1)).trans
    ((congrFun (state_profile F a).symm _).trans
      ((field_read I (state F a) (I.leftFace.map d.1)).trans
        (I.paste_left (state F a).u (state F a).v d.1)))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepChart

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepCharts
section _Consolidated_005

/-! # Actual serving charts on higher padded rows

Locality and availability select an installed native leaf from an arbitrary
lawful target-local ambient. Its chart reads every physical coordinate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepCharts
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedDecode (grid_fixed_below)
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- Locality and availability choose an actual installed native leaf. -/
theorem exists_chart
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q) :
    ∃ a : F.Anchor (k + 1), ∃ σ : ExtOrd → ExtOrd, ∃ M : ExtOrd,
      Witness (gTop (k + 1)) σ ∧
      (∀ d, (carrier P hnext).grade d.1 = k + 1 → q d ≤ M) ∧
      ∀ d, σ (source P hk hnext a d.1) = min (q d) M := by
  obtain ⟨a₀, _⟩ := F.exists_rank_anchor (by omega : 1 ≤ k + 1)
    (F.zero_admissible (k + 1))
  obtain ⟨H⟩ := AmbientGradeCharts.exists_chart hq
    ⟨⟨(controller P hnext a₀).1, (controller P hnext a₀).2.symm ▸ GradedLe.refl _⟩,
      (controller P hnext a₀).2⟩
  let c : SourcePrefixLayer.Controller (carrier P hnext) (k + 1) := ⟨H.owner.1, H.index⟩
  let a := member P hk hnext c
  have ha : controller P hnext a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (F.Anchor (k + 1))
      (k + 1) (Nat.succ_pos k) hnext
      (P.separated I F hroot hA hB hC (by omega))).apply_symm_apply c
  refine ⟨a, H.shift, q H.owner, H.witness, H.dominates, ?_⟩
  intro d
  have hr := H.read_capped d d.2.2
  have he : (rows P hk hnext).E H.owner.1 (H.occurrence d d.2.2) =
      source P hk hnext a d.1 := by
    change (data P hk hnext).rows.E c.1 _ = (data P hk hnext).profile _ _
    rw [ScopedSourcePrefixLayer.Data.row_new _ c]
    rw [ha]
    rfl
  rwa [he] at hr

end
end VaughtConjecture.Knight.LowOnlyPaddedStepCharts

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepDonorRepair
section _Consolidated_006

/-! # Constructed higher donor owner-capped repair

The actual chart supplies lawful source-cut factorization. The donor fibre
is used explicitly; LOW is not exchanged between faces. Supported decoding
retains every physical coordinate's external cap.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepDonorRepair
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepCharts SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem donor_grade (d : I.left.scheme.below (effC n (k + 1))) :
    (carrier P hnext).grade (donorAt P hnext d).1 =
      I.left.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index P hnext
    (I.leftFace.map d.1))).trans (congrArg Prod.snd (I.leftFace.index d.1))

/-- A supplied original owner identifies the actual donor lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.left.scheme.below (effC n (k + 1)))
    (hc : I.left.scheme.cell c.1 = effC n (k + 1)) (hg : I.left.scheme.grade c.1 = (k + 1))
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) u ∧
      (∀ d, u (donorAt P hnext d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := LowOnlyPaddedStepCharts.exists_chart P hk hnext hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((donor_grade P hnext c).trans hg))
  have hchart (d) : min (σ (source P hk hnext a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) (k + 1) :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : F.Anchor (k + 1)) = a := Subtype.ext he
  have hdonor (d : I.left.scheme.below (effC n (k + 1))) :
      source P hk hnext a (donorAt P hnext d).1 = S.lowerP (k + 1) d := by
    change source P hk hnext a
      (original P hnext (I.leftFace.map d.1)) = _
    rw [source_original]
    change a.val (LowOnlyOrderedLadder.field I (I.leftFace.map d.1)) = S.u d.1
    rw [← he]
    exact LowOnlyOrderedLadder.field_donor I S d.1
  let toEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (I.left.scheme.cell c.1) (effC n (k + 1)) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.left.scheme)
    (show GradedLe (effC n (k + 1)) (I.left.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := S.lowerP (k + 1) ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) s := hS.lawfulP.mono _
  have hp' : RespectsSemanticsBelow I.left.rows (I.left.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.left I.right)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inl d.1))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inl d.1))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.lowerP (k + 1) (toEff d))) γ = min (p (toEff d)) γ
      rw [← hdonor]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change CanonicalPairedInverse.grid (k + 1) b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.left I.right) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := donor_source_repair P hk hnext hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.left.scheme.grade c.1) (source P hk hnext a d.1) := by
      simpa only [hg] using source_short P hk hnext a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop (k + 1)) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepDonorRepair

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepFaces
section _Consolidated_007

/-! # Literal original faces through the padded tower

Each original face retains its entire old domain and rows. Lower target-grade
lifting transports through the actual installation, without a global grade
bound on retained proper owners.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepFaces
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedDecode (grid_fixed_below)
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- Literal faces survive the entire installed tower, not just its field readings. -/
def layerFace {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows P.rows := by
  let L := SeparatedLayerFace.face I.boundary
    (RelativeLadderLayer.Point (X := Field I.left I.right) (Q := F.Anchor 1))
    1 Nat.one_pos (by omega) (RelativeLadderLayer.separated I.boundary
      (LowOnlyOrderedLadder.proper I hB hC)) I.rows (baseRows I F hroot hA hB hC)
    (RelativeLadderLayer.inherited_row I.boundary I.rows (by omega)
      (field I) (F.fields 1) (LowOnlyOrderedLadder.proper I hB hC)) G hT
  exact {
    map := L.map.trans ⟨P.baseMap, P.base_mono.injective⟩
    index := fun d => (P.base_index _).trans (L.index d)
    exhaustive := fun z hz => by
      rcases P.cases z with ⟨d, rfl⟩ | ⟨hs, _, _⟩
      · obtain ⟨c, rfl⟩ := L.exhaustive d (by
          change (P.carrier.cell (P.baseMap d)).1 ⊆ T at hz
          rwa [P.base_index] at hz)
        exact ⟨c, rfl⟩
      · exact False.elim (hT (hs ▸ hz))
    row := fun c d => (P.base_row (L.map c)
      ⟨L.map d.1, by rw [L.index, L.index]; exact d.2⟩).trans (L.row c d) }

def face {T : Finset ι} {E : CellScheme T} {oldRows : Semantics E}
    (G : ExactSemanticFace oldRows I.rows) (hT : ¬ A ⊆ T) :
    ExactSemanticFace oldRows (rows P hk hnext) :=
  SeparatedLayerFace.face P.carrier (F.Anchor (k + 1)) (k + 1) (Nat.succ_pos k) hnext
    (P.separated I F hroot hA hB hC (by omega)) P.rows (rows P hk hnext)
    (inherited_row P hk hnext) (layerFace P G hT) hT

def privateFace : ExactSemanticFace I.rightRows (rows P hk hnext) :=
  face P hk hnext I.rightFace hC.not_ge

def donorFace : ExactSemanticFace I.leftRows (rows P hk hnext) :=
  face P hk hnext I.leftFace hB.not_ge

theorem private_map (d : Cell I.right.scheme) :
    (privateFace P hk hnext).map d =
      LowOnlyPaddedStepDecode.original P hnext (I.rightFace.map d) := rfl

theorem donor_map (d : Cell I.left.scheme) :
    (donorFace P hk hnext).map d =
      LowOnlyPaddedStepDecode.original P hnext (I.leftFace.map d) := rfl

/-- Every lower pair transfers through these actual installed rows. -/
theorem lower_lifting (hprev : TargetGradeLifting.Through P.rows k) :
    TargetGradeLifting.Through (rows P hk hnext) k :=
  TargetGradeLifting.through_separated P.rows (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
    (rows P hk hnext) (inherited_row P hk hnext) (Nat.lt_succ_self k) hprev

end
end VaughtConjecture.Knight.LowOnlyPaddedStepFaces

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepDonorLift
section _Consolidated_008

/-! # Higher active donor lifting from the lower invariant

Donor source repair and independent lower lifting restore the entire donor
prescription, including distinct lower values above the owner and literal top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepDonorLift
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepFaces LowOnlyPaddedStepDonorRepair
open LowOnlyPaddedFaces (fullEquiv full_respects_iff)
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem active_donor_lift
    (hplan : P.carrier.plan = R) (hprev : TargetGradeLifting.Through P.rows k)
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.left.scheme.grade d.1 = (k + 1) ∧ γ < p d)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : (k + 1) ≤ n := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.left.complete (effC n (k + 1))
    (CappedDonor.effC_mem (by omega) (by omega))
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      by simpa only [effC, min_eq_left hn] using hc₀⟩
  have hg : I.left.scheme.grade c.1 = (k + 1) := congrArg Prod.snd hc
  have hci : I.left.scheme.cell c.1 = effC n (k + 1) := by
    simpa only [effC, min_eq_left hn] using hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped P hk hnext c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis (k + 1) (p c) := by simpa only [hg] using (hp.orderly c).symm
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P hk hnext) (k + 1)
  let p' := p ∘ e.symm
  have hid (d) : CellScheme.below.mono
      (show GradedLe (B, k + 1) (A, k + 1) from ⟨hB.subset, le_rfl⟩) (e d) =
      donorAt P hnext d := by
    apply Subtype.ext
    rfl
  have hp' : RespectsSemanticsBelow (rows P hk hnext) (B, k + 1) p' := by
    apply (full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace P hk hnext) (k + 1) p').mpr
    change RespectsSemanticsBelow I.left.rows (effC n (k + 1)) ((p ∘ e.symm) ∘ e)
    simpa only [Function.comp_def, Equiv.symm_apply_apply] using hp
  have hcard : B.card = n := by
    rw [← I.imageLeft, Finset.card_image_of_injective _ I.placeLeft.injective]
    simp only [Finset.card_univ, Fintype.card_fin]
  have hCmem : (B, k) ∈ Plan.gradedPlan (carrier P hnext).plan := by
    change (B, k) ∈ Plan.gradedPlan P.carrier.plan
    rw [hplan]
    exact Plan.mem_gradedPlan.mpr
      ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, by omega, by change k ≤ B.card; omega⟩
  have hAmem : (A, k) ∈ Plan.gradedPlan (carrier P hnext).plan :=
    Plan.mem_gradedPlan.mpr
      ⟨(carrier P hnext).isPlan.domain_mem, by omega, by change k ≤ A.card; omega⟩
  obtain ⟨r, hr, hrc, hrr⟩ := TargetGradeLifting.restore (rows P hk hnext)
    (lower_lifting P hk hnext hprev) hCmem hAmem hB.subset hp' hu hM hpc.le
    (fun d => by
      obtain ⟨x, rfl⟩ := e.surjective d
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hread x)
    (fun d hd => by
      obtain ⟨x, rfl⟩ := e.surjective d
      have hg' : I.left.scheme.grade x.1 = k + 1 :=
        (congrArg Prod.snd ((donorFace P hk hnext).index x.1)).symm.trans hd
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply] using hmax x hg')
    hcap
  refine ⟨r, hr, ?_, hrc⟩
  intro d
  simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hrr (e d)

end
end VaughtConjecture.Knight.LowOnlyPaddedStepDonorLift

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepPrivateRepair
section _Consolidated_009

/-! # Constructed higher private owner-capped repair

The actual chart supplies lawful source-cut factorization. The private fibre
and supported decoder construct the replacement and every external-cap receipt.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepPrivateRepair
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepCharts SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem private_grade (d : I.right.scheme.below (effC n (k + 1))) :
    (carrier P hnext).grade (privateAt P hnext d).1 =
      I.right.scheme.grade d.1 := by
  exact (congrArg Prod.snd (original_index P hnext
    (I.rightFace.map d.1))).trans (congrArg Prod.snd (I.rightFace.index d.1))

/-- A supplied original owner identifies the actual private lower domain.
The final lifting theorem chooses a maximal such owner from the prescription. -/
theorem owner_capped
    (c : I.right.scheme.below (effC n (k + 1)))
    (hc : I.right.scheme.cell c.1 = effC n (k + 1)) (hg : I.right.scheme.grade c.1 = (k + 1))
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ) (hactive : γ < p c)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ u, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) u ∧
      (∀ d, u (privateAt P hnext d) = min (p d) (p c)) ∧
      (∀ d, min (u d) γ = min (q d) γ) ∧ (∀ d, u d ≤ p c) := by
  classical
  obtain ⟨a, σ, H, hσ, hmax, hread⟩ := LowOnlyPaddedStepCharts.exists_chart P hk hnext hq
  have hreach : γ ≤ H := by
    have he := hag c
    rw [min_eq_right hactive.le] at he
    exact (he.ge.trans (min_le_left _ _)).trans
      (hmax _ ((private_grade P hnext c).trans hg))
  have hchart (d) : min (σ (source P hk hnext a d.1)) γ = min (q d) γ := by
    rw [hread, min_assoc, min_eq_right hreach]
  obtain ⟨S, hS, he⟩ := a.property.2
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) (k + 1) :=
    he.symm ▸ a.property.1
  have ha : (⟨S.profile, hcanon, S, hS, rfl⟩ : F.Anchor (k + 1)) = a := Subtype.ext he
  have hprivate (d : I.right.scheme.below (effC n (k + 1))) :
      source P hk hnext a (privateAt P hnext d).1 = S.lowerC (k + 1) d := by
    change source P hk hnext a
      (original P hnext (I.rightFace.map d.1)) = _
    rw [source_original]
    change a.val (LowOnlyOrderedLadder.field I (I.rightFace.map d.1)) = S.v d.1
    rw [← he]
    exact LowOnlyOrderedLadder.field_private I F hroot
      (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d.1
  let toEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (I.right.scheme.cell c.1) (effC n (k + 1)) from by
      rw [hc]; exact GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := I.right.scheme)
    (show GradedLe (effC n (k + 1)) (I.right.scheme.cell c.1) from by
      rw [hc]; exact GradedLe.refl _)
  let s := S.lowerC (k + 1) ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) s := hS.lawfulC.mono _
  have hp' : RespectsSemanticsBelow I.right.rows (I.right.scheme.cell c.1) p' := hp.mono _
  obtain ⟨δ, hδ, hδpos, _, _, ⟨fac⟩⟩ := PrivateRowFactorization.exists_factorization c.1
    (Fintype.card (Field I.left I.right)) hs' hp'
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_coded _ _ hcanon (.inr (.inl d.1)))
    (fun d => by
      rw [hg]
      exact CanonicalPairedProfiles.inventory_short _ _ hcanon (.inr (.inl d.1)))
    (by simpa only [hg] using hσ) (by simpa only [hg] using hγ) hpos hactive (fun d => by
      change min (σ (S.lowerC (k + 1) (toEff d))) γ = min (p (toEff d)) γ
      rw [← hprivate]
      exact (hchart _).trans (hag _))
  rw [hg] at hδ
  rcases Finset.mem_insert.mp hδ with hz | hd
  · exact False.elim (not_lt_of_ge (le_of_eq hz) hδpos)
  obtain ⟨b, hb, hbδ⟩ := Finset.mem_image.mp hd
  change CanonicalPairedInverse.grid (k + 1) b = δ at hbδ
  subst δ
  have hb' : b ≤ 2 * Fintype.card (Field I.left I.right) + 1 := by
    have := Finset.mem_range.mp hb
    omega
  let v := fac.source ∘ fromEff
  have hv : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) v := fac.lawful.mono _
  obtain ⟨w, hw, hwread, hwcap⟩ := private_source_repair P hk hnext hS hcanon hb' hv
    (fun d => fac.prefix_eq (fromEff d))
  have hcap (d) : min (fac.outgoing (w d)) γ = min (q d) γ := by
    have hpre := hwcap d
    rw [ha] at hpre
    have hs : Short (I.right.scheme.grade c.1) (source P hk hnext a d.1) := by
      simpa only [hg] using source_short P hk hnext a d.1
    exact (AmbientGradeCharts.map_cap_agreement fac.witness.mono hpre fac.reaches).trans
      ((fac.caps _ hs).trans (hchart d))
  have hν : Witness (gTop (k + 1)) fac.outgoing := by simpa only [hg] using fac.witness
  refine ⟨fun d => fac.outgoing (w d),
    map_respects_of_positive_cap_agreement hw hq (fun d => d.2.2)
      (boundedMap_of_witness hν) (ne_of_gt hpos) hcap, ?_, hcap, fun _ => fac.bounded _⟩
  intro d
  exact (congrArg fac.outgoing (hwread d)).trans (fac.readback (fromEff d))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepPrivateRepair

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepPrivateLift
section _Consolidated_010

/-! # Higher active private lifting from the lower invariant

The installed repair is composed with independently proved lower lifting.
The generic induction input is discharged in the concrete grade-three endpoint.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepPrivateLift
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepFaces LowOnlyPaddedStepPrivateRepair
open LowOnlyPaddedFaces (fullEquiv full_respects_iff)
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

theorem active_private_lift
    (hplan : P.carrier.plan = R) (hprev : TargetGradeLifting.Through P.rows k)
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ) (hpos : ⊥ < γ)
    (hactive : ∃ d, I.right.scheme.grade d.1 = (k + 1) ∧ γ < p d)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, (k + 1)) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨d, hd, hpd⟩ := hactive
  have hn : (k + 1) ≤ n := by simpa only [hd] using gradeC_le d.1
  obtain ⟨c₀, hc₀⟩ := I.right.complete (effC n (k + 1))
    (CappedDonor.effC_mem (by omega) (by omega))
  obtain ⟨c, hc, hmax⟩ := AmbientGradeCharts.exists_maximizer hp
    ⟨⟨c₀, by rw [hc₀]; exact GradedLe.refl _⟩,
      by simpa only [effC, min_eq_left hn] using hc₀⟩
  have hg : I.right.scheme.grade c.1 = (k + 1) := congrArg Prod.snd hc
  have hci : I.right.scheme.cell c.1 = effC n (k + 1) := by
    simpa only [effC, min_eq_left hn] using hc
  have hpc : γ < p c := hpd.trans_le (hmax d hd)
  obtain ⟨u, hu, hread, hcap, hbound⟩ :=
    owner_capped P hk hnext c hci hg hp hq hγ hpos hpc hag
  have hM : SelfVis (k + 1) (p c) := by simpa only [hg] using (hp.orderly c).symm
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P hk hnext) (k + 1)
  let p' := p ∘ e.symm
  have hid (d) : CellScheme.below.mono
      (show GradedLe (C, k + 1) (A, k + 1) from ⟨hC.subset, le_rfl⟩) (e d) =
      privateAt P hnext d := by
    apply Subtype.ext
    rfl
  have hp' : RespectsSemanticsBelow (rows P hk hnext) (C, k + 1) p' := by
    apply (full_respects_iff I.right I.placeRight I.imageRight
      (privateFace P hk hnext) (k + 1) p').mpr
    change RespectsSemanticsBelow I.right.rows (effC n (k + 1)) ((p ∘ e.symm) ∘ e)
    simpa only [Function.comp_def, Equiv.symm_apply_apply] using hp
  have hcard : C.card = n := by
    rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
    simp only [Finset.card_univ, Fintype.card_fin]
  have hCmem : (C, k) ∈ Plan.gradedPlan (carrier P hnext).plan := by
    change (C, k) ∈ Plan.gradedPlan P.carrier.plan
    rw [hplan]
    exact Plan.mem_gradedPlan.mpr
      ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, by omega, by change k ≤ C.card; omega⟩
  have hAmem : (A, k) ∈ Plan.gradedPlan (carrier P hnext).plan :=
    Plan.mem_gradedPlan.mpr
      ⟨(carrier P hnext).isPlan.domain_mem, by omega, by change k ≤ A.card; omega⟩
  obtain ⟨r, hr, hrc, hrr⟩ := TargetGradeLifting.restore (rows P hk hnext)
    (lower_lifting P hk hnext hprev) hCmem hAmem hC.subset hp' hu hM hpc.le
    (fun d => by
      obtain ⟨x, rfl⟩ := e.surjective d
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hread x)
    (fun d hd => by
      obtain ⟨x, rfl⟩ := e.surjective d
      have hg' : I.right.scheme.grade x.1 = k + 1 :=
        (congrArg Prod.snd ((privateFace P hk hnext).index x.1)).symm.trans hd
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply] using hmax x hg')
    hcap
  refine ⟨r, hr, ?_, hrc⟩
  intro d
  simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hrr (e d)

end
end VaughtConjecture.Knight.LowOnlyPaddedStepPrivateLift

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepReadback
section _Consolidated_011

/-! # The paired LOW separator on the actual higher rows

For native grades at least three, an arbitrary lawful section that keeps the
private gap owner and low source top and strictly separates the two specified
leaves reads every donor top literally. The serving member and chart are
constructed from that section. The strict physical separator is still an
explicit premise; no model realization or bountifulness is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepReadback
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyPaddedStepDecode
open LowOnlyPaddedStepChart
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n k : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n}
  {F : LowOnly.Family I.left I.right (k + 1)}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)
  (S : State I.left I.right) (hS : F.Admissible (k + 1) S)
  (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) (k + 1))
  (hlt : LowSeparator.cutoffCut (k + 1) (LowSeparator.donorField F) S.profile < S.b)

def selectedAnchor : F.Anchor (k + 1) := ⟨S.profile, hcan, S, hS, rfl⟩

def partnerAnchor : F.Anchor (k + 1) :=
  ⟨(LowSeparator.partnerState F S).profile, LowSeparator.partnerState_mem F hcan,
    LowSeparator.partnerState F S,
    LowSeparator.partnerState_admissible F hS hlt (Nat.succ_pos k), rfl⟩

def donorTopAt (d : Cell I.left.scheme) (hd : F.p d = ⊤) :
    (carrier P hnext).below (A, k + 1) :=
  donorAt P hnext ⟨d, Finset.subset_univ _, le_min (F.top_grade d hd) (gradeC_le d)⟩

/-- The raw selected row really separates the two installed leaves. This
does not assert the additional literal-top receipts of a realized display. -/
theorem selected_separates :
    source P hk hnext (selectedAnchor S hS hcan)
        (leafAt P hnext (partnerAnchor S hS hcan hlt)).1 <
      source P hk hnext (selectedAnchor S hS hcan)
        (leafAt P hnext (selectedAnchor S hS hcan)).1 := by
  change source P hk hnext (selectedAnchor S hS hcan)
      (controller P hnext (partnerAnchor S hS hcan hlt)).1 <
    source P hk hnext (selectedAnchor S hS hcan)
      (controller P hnext (selectedAnchor S hS hcan)).1
  rw [source_new, source_ceiling]
  change SourcePrefixRows.cut (LowSeparator.grid (k + 1)) S.profile
    (LowSeparator.partnerState F S).profile < LowSeparator.ceiling (k + 1)
  rw [LowSeparator.partnerState_profile, LowSeparator.cut_partner (k + 1)
    (LowSeparator.donorField F) LowSeparator.cutoffField hcan hlt]
  exact LowSeparator.cutoffCut_lt_ceiling (k + 1) (LowSeparator.donorField F) hcan

/-- All chart receipts are derived from lawfulness on the installed carrier.
Only the two original top receipts and the named-leaf comparison are supplied. -/
theorem donor_top_of_separator
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    (hc : q (privateAt P hnext (F.gap.cC le_rfl)) = ⊤)
    (hr : q (privateAt P hnext (F.gap.rC le_rfl)) = ⊤)
    (hsep : q (leafAt P hnext (partnerAnchor S hS hcan hlt)) <
      q (leafAt P hnext (selectedAnchor S hS hcan)))
    (d : Cell I.left.scheme) (hd : F.p d = ⊤) : q (donorTopAt P hnext d hd) = ⊤ := by
  obtain ⟨a, σ, hσ, hread⟩ := exists_top_chart P hk hnext hq
    ⟨privateAt P hnext (F.gap.cC le_rfl),
      (private_grade P hnext (F.gap.cC le_rfl)).trans F.gap.c_grade, hc⟩
  have hc' : σ ((state F a).v F.gap.c) = ⊤ := by
    have he := hread (privateAt P hnext (F.gap.cC le_rfl))
    rw [source_private] at he
    exact he.trans hc
  have hr' : σ ((state F a).v F.gap.r.1) = ⊤ := by
    have he := hread (privateAt P hnext (F.gap.rC le_rfl))
    rw [source_private] at he
    exact he.trans hr
  have hs' := hread (leafAt P hnext (selectedAnchor S hS hcan))
  have ht' := hread (leafAt P hnext (partnerAnchor S hS hcan hlt))
  change σ (source P hk hnext a (controller P hnext (selectedAnchor S hS hcan)).1) = _ at hs'
  change σ (source P hk hnext a (controller P hnext (partnerAnchor S hS hcan hlt)).1) = _ at ht'
  rw [source_new] at hs' ht'
  have hsep' : σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) (k + 1))
      (state F a).profile (LowSeparator.partnerState F S).profile) <
      σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) (k + 1))
        (state F a).profile S.profile) := by
    simpa only [state_profile, Family.fields, selectedAnchor, partnerAnchor] using
      ht'.trans_lt (hsep.trans_eq hs'.symm)
  have htop := LowSeparator.serving_readback F (state_admissible F a) hcan hlt
    hσ hsep' hc' hr' d hd
  have he := hread (donorTopAt P hnext d hd)
  exact he.symm.trans ((congrArg σ (source_donor P hk hnext a
    ⟨d, Finset.subset_univ _, le_min (F.top_grade d hd) (gradeC_le d)⟩)).trans htop)

end
end VaughtConjecture.Knight.LowOnlyPaddedStepReadback

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepSupply
section _Consolidated_012

/-! # Literal-top section supply on the recursive padded LOW rows

Terminal insertion supplies finite bottom reflection on the complete field
vector. The exact padded-base table then transports long-row lawfulness;
higher full-scope rows use short-row composition. No positive external cap,
predecessor lift or bountifulness of the new output is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepSupply
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyPaddedStepDecode
open LowOnlyPaddedStepRendering SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

def birth (a : F.Anchor (k + 1)) : F.Anchor 1 :=
  P.birth (Nat.le_succ k) (state F a) (state_admissible F a) (state_proper F a)

theorem birth_ranks (a : F.Anchor (k + 1)) (d : Field I.left I.right) :
    RelativeLadderLayer.ranks (F.fields 1) (birth P a) d =
      LadderScalarRendering.fieldRank (F.fields (k + 1) a) d := by
  rw [birth, P.birth_ranks, state_profile]

theorem source_base (a : F.Anchor (k + 1)) (d : Cell (base I F hroot hA hB hC)) :
    source P hk hnext a (baseMap P hnext d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (F.fields 1) (birth P a) (F.fields (k + 1) a) (ceiling P) d := by
  rw [baseMap, source_old]
  have he := P.render_base (Nat.le_succ k) (state F a) (state_admissible F a)
    (state_proper F a) (G := grid P) (H := ceiling P)
    (fun _ hz => (PairedSlotComparison.sourceGrid_visible hz).mono (Nat.le_succ k))
    ((PairedSlotComparison.sourceGrid_visible
      (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    (fun f => by rw [state_profile]; exact LowOnlyRecursiveCharts.anchor_bound F a f) d
  simpa only [selected, birth, state_profile] using he

theorem decoded_base (a : F.Anchor (k + 1)) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop (k + 1)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (baseRows I F hroot hA hB hC) (A, k + 1)
      (fun d => δ (source P hk hnext a (baseMap P hnext d.1))) := by
  simp only [source_base]
  by_cases hz : δ (ceiling P) = ⊥
  · have he (d : Cell (base I F hroot hA hB hC)) :
        δ (RelativeLadderLayer.renderWith I.boundary (by omega) (field I) (F.fields 1)
          (birth P a) (F.fields (k + 1) a) (ceiling P) d) = ⊥ := by
      rw [← source_base P hk hnext a d]
      exact le_bot_iff.mp ((hδ.mono (source_bound P hk hnext a _)).trans_eq hz)
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((baseRows I F hroot hA hB hC).E c.1),
      fun _ c _ _ => ⟨c, rfl, le_rfl⟩⟩
  · let f := fun i => δ (LadderScalarRendering.level
      (LadderScalarRendering.values (F.fields (k + 1) a)) (ceiling P) i)
    apply RelativeLadderLayer.image_respects I.boundary I.rows (by omega : 0 < A.card)
      (field I) (F.fields 1) (proper I hB hC) (birth P a) f
      (hδ.mono.comp (LadderScalarRendering.level_mono
        (LadderScalarRendering.values_bound (LowOnlyRecursiveCharts.anchor_bound F a))))
      (by simp only [f, LadderScalarRendering.level_zero, hδ.bot])
    · intro i
      have hv := LadderScalarRendering.level_visible (C := ceiling P)
        (LowOnlyRecursiveCharts.profile_visible_one F (Nat.succ_pos k) (state_admissible F a))
        ((PairedSlotComparison.sourceGrid_visible
          (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.succ_pos k)) i
      rw [state_profile] at hv
      have he := hδ.clause5
        (LadderScalarRendering.level (LadderScalarRendering.values (F.fields (k + 1) a))
          (ceiling P) i) 1
        (by rw [gTop_of_le (Nat.succ_pos k)]; exact le_top) 1 le_rfl
      change SelfVis 1 (δ _)
      rw [hv] at he
      exact he.symm
    · intro i hi _
      have hp := LadderScalarRendering.level_pos
        (LadderScalarRendering.bot_not_values (F.fields (k + 1) a))
        (LadderScalarRendering.values_bound (LowOnlyRecursiveCharts.anchor_bound F a))
        (fun h => hz (h ▸ hδ.bot)) hi
      rcases LadderScalarRendering.level_supported
          (LadderScalarRendering.values (F.fields (k + 1) a)) (ceiling P) i with he | he | he
      · exact (hp he).elim
      · obtain ⟨_, x, hx⟩ := LadderScalarRendering.mem_values.mp he
        intro h
        have hb := hreflect x ((congrArg δ hx).trans h)
        exact hp (hx.symm.trans hb)
      · exact fun h => hz (he ▸ h)
    · simpa only [f, birth_ranks, LadderScalarRendering.field_readback,
        Family.fields] using horiginal

theorem decoded_lawful (a : F.Anchor (k + 1)) {δ : ExtOrd → ExtOrd}
    (hδ : Witness (gTop (k + 1)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => δ (source P hk hnext a d.1)) := by
  have hs := source_lawful P hk hnext a
  have hl := decoded_base P hk hnext a hδ hreflect horiginal
  apply map_respects_of_short_or_local hs (fun d => d.2.2) hδ
  intro c
  rcases LowOnlyPaddedStepRendering.cell_cases P hk hnext c.1 with
    ⟨b, he⟩ | ⟨hscope, hgrade, _⟩
  · right
    have hb : GradedLe ((base I F hroot hA hB hC).cell b) (A, k + 1) := by
      simpa only [he, base_index] using c.2
    have hr : RespectsSemanticsBelow (rows P hk hnext)
        ((carrier P hnext).cell (baseMap P hnext b))
        (fun d => δ (source P hk hnext a d.1)) :=
      (base_respects P hk hnext b (fun d => δ (source P hk hnext a d))).mpr (hl.mono hb)
    rcases c with ⟨c, hc⟩
    dsimp only at he
    subst c
    exact hr.locality ⟨_, GradedLe.refl _⟩
  · exact Or.inl (higher_short P hk hnext c.1 hscope hgrade)

/-- Native section supply for every admitted state, with literal-top fields.
No external positive cap or lower-layer lifting theorem is used. -/
theorem exists_section {S : State I.left I.right} (hS : F.Admissible (k + 1) S) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d : I.boundary.below (A, k + 1),
        w ⟨original P hnext d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (field I d.1) := by
  obtain ⟨S₀, Q, _, _, hcap, hQeq, hQ, hcanon, δ, hδ, hread⟩ :=
    F.terminal_insertion (Nat.succ_pos k) hS 0
  let a : F.Anchor (k + 1) := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have hreflect (f) (hf : δ (a.val f) = ⊥) : a.val f = ⊥ := by
    have hSf : S.profile f = ⊥ := (hread f).symm.trans hf
    have he := State.capEq_iff_profile.mp hcap f
    rw [hSf, min_bot_left] at he
    have hS₀ : S₀.profile f = ⊥ := (min_eq_bot.mp he).resolve_right (ofOrd_ne_bot 0)
    change Q.profile f = ⊥
    rw [hQeq, State.profile_normalize]
    exact (PairedSlotEncoding.normalize_bot_iff (k + 1) S₀.profile f).mpr hS₀
  have horiginal : RespectsSemanticsBelow I.rows (A, k + 1)
      (fun d => δ (a.val (field I d.1))) := by
    simpa only [a, hread] using LowOnlyOrderedSources.boundary_lawful_at I F hroot (k + 1) S hS
  refine ⟨_, decoded_lawful P hk hnext a hδ hreflect horiginal, ?_⟩
  intro d
  change δ (source P hk hnext a (original P hnext d.1)) = _
  rw [source_original]
  exact hread _

theorem private_bottom_supply
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d, w (privateAt P hnext d) = p d := by
  obtain ⟨S, hS, hr, _, _⟩ := F.private_bottom_supply hp
  obtain ⟨w, hw, hread⟩ := exists_section P hk hnext hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.rightFace.map d.1)) (A, k + 1) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.rightFace.index d.1)
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))
  exact (hread ⟨_, hd⟩).trans
    ((field_private I F hroot
      (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d.1).trans
      (congrFun hr d))

theorem donor_bottom_supply
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p) :
    ∃ w, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) w ∧
      ∀ d, w (donorAt P hnext d) = p d := by
  obtain ⟨S, hS, hr, _, _⟩ := F.donor_bottom_supply hp
  obtain ⟨w, hw, hread⟩ := exists_section P hk hnext hS
  refine ⟨w, hw, fun d => ?_⟩
  have hd : GradedLe (I.boundary.cell (I.leftFace.map d.1)) (A, k + 1) := by
    refine ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan _), ?_⟩
    have hg := congrArg Prod.snd (I.leftFace.index d.1)
    exact hg.le.trans (d.2.2.trans (min_le_left _ _))
  exact (hread ⟨_, hd⟩).trans ((field_read I S (I.leftFace.map d.1)).trans
    ((I.paste_left S.u S.v d.1).trans (congrFun hr d)))

end
end VaughtConjecture.Knight.LowOnlyPaddedStepSupply

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.LowOnlyPaddedEndpoints
section _Consolidated_013

/-! # Closed recursive LOW installation endpoints

The actual recursive outputs preserve KVC's checked grade-two lifting ledger.
They also admit native sections, including literal top, at every constructed
height. At full height this supplies a lawful whole display on the coded,
consistent, complete carrier, with both original faces literal. Higher lifting
and the separator readback remain separate; no legal probe is packaged here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedEndpoints
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedInstallation
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

section Step
variable {I F hroot hA hB hC} {k r : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

/-- The actual row identities discharge all generic transport premises. -/
theorem successor_through (hr : r ≤ k) (hl : TargetGradeLifting.Through P.rows r) :
    TargetGradeLifting.Through (successor P hk hnext).rows r :=
  TargetGradeLifting.through_separated P.rows (F.Anchor (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I F hroot hA hB hC (by omega))
    (LowOnlyPaddedStepRows.rows P hk hnext)
    (LowOnlyPaddedStepRows.inherited_row P hk hnext) (by omega) hl
end Step

theorem through_two (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)
    (t : ℕ) (ht : t + 2 ≤ A.card) :
    TargetGradeLifting.Through (build I F hroot hA hB hC t ht).rows 2 := by
  induction t with
  | zero => exact LowOnlyPaddedLiftingReady.through_two I F hroot hA hB hC hcover
  | succ t ih =>
    exact successor_through (build I F hroot hA hB hC t (by omega))
      (by omega) ht (by omega) (ih (by omega))

theorem grade_two_bountiful (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)
    (t : ℕ) (ht : t + 2 ≤ A.card) :
    (GradeCutBoundary.rows (build I F hroot hA hB hC t ht).carrier 2
      (build I F hroot hA hB hC t ht).rows).IsBountiful :=
  TargetGradeLifting.gradeCut_bountiful (build I F hroot hA hB hC t ht).rows (r := 2) (by decide)
    (through_two I F hroot hA hB hC hcover t ht)

def original (t : ℕ) (ht : t + 2 ≤ A.card) (d : Cell I.boundary) :
    Cell (build I F hroot hA hB hC t ht).carrier :=
  (build I F hroot hA hB hC t ht).baseMap
    (RelativeLadderLayer.old I.boundary (by omega) d)

theorem original_index (t : ℕ) (ht : t + 2 ≤ A.card) (d : Cell I.boundary) :
    (build I F hroot hA hB hC t ht).carrier.cell (original I F hroot hA hB hC t ht d) =
      I.boundary.cell d :=
  ((build I F hroot hA hB hC t ht).base_index _).trans
    (RelativeLadderLayer.old_index I.boundary (by omega) d)

theorem exists_native_section (t : ℕ) (ht : t + 2 ≤ A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + 2) S) :
    ∃ w, RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2) w ∧
      ∀ d : I.boundary.below (A, t + 2),
        w ⟨original I F hroot hA hB hC t ht d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (field I d.1) := by
  cases t with
  | zero => exact LowOnlyPaddedSupply.exists_section I F hroot hA hB hC hS
  | succ t =>
    exact LowOnlyPaddedStepSupply.exists_section
      (build I F hroot hA hB hC t (by omega)) (by omega) ht hS

/-- Literal whole displays on the full-height output. This is an existence
theorem for sections, not arbitrary-ambient cap lifting or a stage-bound claim. -/
theorem exists_whole_section {S : State I.left I.right} (hS : F.Admissible A.card S) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      ∀ d : Cell I.boundary,
        w (original I F hroot hA hB hC (A.card - 2) (by omega) d) = S.profile (field I d) := by
  have hn : A.card - 2 + 2 = A.card := by omega
  obtain ⟨w, hw, hread⟩ := exists_native_section I F hroot hA hB hC
    (A.card - 2) (by omega) (hn.symm ▸ hS)
  let D := (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier
  have hall (d : Cell D) : GradedLe (D.cell d) (A, A.card - 2 + 2) := by
    have hs := D.isPlan.subset_of_mem (D.scope_mem_plan d)
    exact ⟨hs, ((D.grade_le_card_scope d).trans (Finset.card_le_card hs)).trans_eq hn.symm⟩
  refine ⟨fun d => w ⟨d, hall d⟩, hw.toRespects hall, ?_⟩
  intro d
  have hd : GradedLe (I.boundary.cell d) (A, A.card - 2 + 2) := by
    have hs := I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d)
    exact ⟨hs, ((I.boundary.grade_le_card_scope d).trans
      (Finset.card_le_card hs)).trans_eq hn.symm⟩
  exact hread ⟨d, hd⟩

/-- Both actual ordered faces, not merely numerical readout functions, retain
the selected original labels in the whole display. -/
theorem exists_whole_faces {S : State I.left I.right} (hS : F.Admissible A.card S) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      (∀ d, w ((donorFace I F hroot hA hB hC (A.card - 2) (by omega)).map d) = S.u d) ∧
      ∀ d, w ((privateFace I F hroot hA hB hC (A.card - 2) (by omega)).map d) = S.v d := by
  obtain ⟨w, hw, hread⟩ := exists_whole_section I F hroot hA hB hC hS
  refine ⟨w, hw, ?_, ?_⟩
  · intro d
    rw [donorFace, face_map]
    exact (hread (I.leftFace.map d)).trans
      ((field_read I S (I.leftFace.map d)).trans (I.paste_left S.u S.v d))
  · intro d
    rw [privateFace, face_map]
    exact (hread (I.rightFace.map d)).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d)

end
end VaughtConjecture.Knight.LowOnlyPaddedEndpoints

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.LowOnlyPaddedRestriction
section _Consolidated_014

/-! # Exact earlier lower sets inside every later recursive LOW layer

New full-scope owners have strictly larger grades. Thus every earlier lower
set is literally inherited, with a constructed occurrence equivalence and
lawfulness transport. These are row facts, independent of higher lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedRestriction
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card) (J : Finset ι × ℕ) (hJ : J.2 ≤ t + 2)

def belowEquiv : (r : ℕ) → (hr : t + r + 2 ≤ A.card) →
    (build I F hroot hA hB hC t ht).carrier.below J ≃
      (build I F hroot hA hB hC (t + r) hr).carrier.below J
  | 0, _ => Equiv.refl _
  | r + 1, hr =>
    (belowEquiv r (by omega)).trans
      (HighLayerBountiful.equiv (build I F hroot hA hB hC (t + r) (by omega)).carrier
        (F.Anchor (t + r + 2 + 1)) (t + r + 2 + 1) (by omega) (by omega) J
        (fun h => by have := h.2; omega))

theorem belowEquiv_index (r : ℕ) (hr : t + r + 2 ≤ A.card)
    (d : (build I F hroot hA hB hC t ht).carrier.below J) :
    (build I F hroot hA hB hC (t + r) hr).carrier.cell
        (belowEquiv I F hroot hA hB hC t ht J hJ r hr d).1 =
      (build I F hroot hA hB hC t ht).carrier.cell d.1 := by
  induction r with
  | zero => rfl
  | succ r ih =>
    exact (HighLayerBountiful.equiv_cell
      (build I F hroot hA hB hC (t + r) (by omega)).carrier
      (F.Anchor (t + r + 2 + 1)) (t + r + 2 + 1) (by omega) (by omega)
      J (fun h => by have := h.2; omega) _).trans (ih (by omega))

/-- Pullback of an arbitrary lawful section along the actual occurrence map.
No agreement of independently selected renderings is used. -/
theorem pullback (r : ℕ) (hr : t + r + 2 ≤ A.card)
    {q : (build I F hroot hA hB hC (t + r) hr).carrier.below J → ExtOrd}
    (hq : RespectsSemanticsBelow (build I F hroot hA hB hC (t + r) hr).rows J q) :
    RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows J
      (q ∘ belowEquiv I F hroot hA hB hC t ht J hJ r hr) := by
  induction r with
  | zero => exact hq
  | succ r ih =>
    let P := build I F hroot hA hB hC (t + r) (by omega)
    have hnot : ¬ GradedLe (A, t + r + 2 + 1) J := fun h => by have := h.2; omega
    let e := HighLayerBountiful.equiv P.carrier (F.Anchor (t + r + 2 + 1))
      (t + r + 2 + 1) (by omega) (by omega) J hnot
    have hp : RespectsSemanticsBelow P.rows J (q ∘ e) := by
      apply (SeparatedLayerFace.respects_iff P.carrier (F.Anchor (t + r + 2 + 1))
        (t + r + 2 + 1) (by omega) (by omega)
        (P.separated I F hroot hA hB hC (by omega)) P.rows
        (LowOnlyPaddedStepRows.rows P (by omega) (by omega))
        (LowOnlyPaddedStepRows.inherited_row P (by omega) (by omega)) J hnot _).mpr
      change RespectsSemanticsBelow (LowOnlyPaddedStepRows.rows P (by omega) (by omega))
        J (fun x => q (e (e.symm x)))
      simp only [Equiv.apply_symm_apply]
      exact hq
    exact ih (by omega) hp

/-- A whole lawful section restricts lawfully to every earlier native target. -/
theorem whole_pullback (r : ℕ) (hr : t + r + 2 ≤ A.card)
    {q : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd}
    (hq : RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows q) :
    RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows J
      (fun d => q (belowEquiv I F hroot hA hB hC t ht J hJ r hr d).1) :=
  pullback I F hroot hA hB hC t ht J hJ r hr (hq.toBelow J)

variable {t ht J hJ}

/-- Earlier original occurrences remain the same original occurrences after
transport through all later layers. -/
theorem belowEquiv_original (t : ℕ) (ht : t + 2 ≤ A.card) (J : Finset ι × ℕ)
    (hJ : J.2 ≤ t + 2) (r : ℕ) (hr : t + r + 2 ≤ A.card)
    (d : I.boundary.below J) :
    (belowEquiv I F hroot hA hB hC t ht J hJ r hr
      ⟨LowOnlyPaddedEndpoints.original I F hroot hA hB hC t ht d.1,
        by rw [LowOnlyPaddedEndpoints.original_index]; exact d.2⟩).1 =
      LowOnlyPaddedEndpoints.original I F hroot hA hB hC (t + r) hr d.1 := by
  induction r with
  | zero => rfl
  | succ r ih =>
    change LowOnlyPaddedStepRows.old (build I F hroot hA hB hC (t + r) (by omega))
      (by omega) (belowEquiv I F hroot hA hB hC t ht J hJ r (by omega)
        ⟨LowOnlyPaddedEndpoints.original I F hroot hA hB hC t ht d.1,
          by rw [LowOnlyPaddedEndpoints.original_index]; exact d.2⟩).1 = _
    exact congrArg (LowOnlyPaddedStepRows.old
      (build I F hroot hA hB hC (t + r) (by omega)) (by omega)) (ih (by omega))

/-- The retained long grade-one base of any constructed layer is lawful on
restriction. Availability is supplied by an actual full-scope base tip. -/
theorem base_pullback {k : ℕ} (P : Layer I F hroot hA hB hC k)
    {q : Cell P.carrier → ExtOrd} (hq : RespectsSemantics P.rows q) :
    RespectsSemanticsBelow (baseRows I F hroot hA hB hC) (A, 1)
      (fun d => q (P.baseMap d.1)) := by
  obtain ⟨a, _⟩ := F.exists_rank_anchor le_rfl (F.zero_admissible 1)
  let c : Cell (base I F hroot hA hB hC) :=
    RelativeLadderLayer.added I.boundary (by omega) (SupportLadderRows.leaf (Nat.succ_pos _) a)
  have hc : (base I F hroot hA hB hC).cell c = (A, 1) :=
    RelativeLadderLayer.added_index I.boundary (by omega) _
  have hp := (P.base_respects c q).mp (hq.toBelow _)
  exact GradeCutLayerRows.cast_respects (base I F hroot hA hB hC)
    (baseRows I F hroot hA hB hC) hc hp

end
end VaughtConjecture.Knight.LowOnlyPaddedRestriction

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.LowOnlyPaddedRenderChart
section _Consolidated_015

/-! # Native source charts through later selected LOW renderings

Later selected renderings need not restrict to independently selected earlier
renderings. They do restrict to a numerical image of one native source. The
composite map is proved bounded through that native grade; it is not asserted
to be a faithful witness on long rows. All complete fields and the reserved
ceiling are read through the same map.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedRenderChart
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedRestriction
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- The actual native source on the seed or a constructed successor. -/
def nativeSource : (t : ℕ) → (ht : t + 2 ≤ A.card) → F.Anchor (t + 2) →
    Cell (build I F hroot hA hB hC t ht).carrier → ExtOrd
  | 0, _, a => LowOnlyPaddedSuccessor.source I F hroot hA hB hC a
  | t + 1, ht, a => LowOnlyPaddedStepRows.source
      (build I F hroot hA hB hC t (by omega)) (by omega) ht a

/-- At its own height, the renderer is the decoder of one admitted source. -/
theorem native_chart (t : ℕ) (ht : t + 2 ≤ A.card) {j : ℕ} (hj : t + 2 ≤ j)
    (S : State I.left I.right) (hS : F.Admissible j S) (hp : ∀ f, S.profile f ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd} (hG : ∀ z ∈ G, SelfVis (t + 2) z)
    (hH : SelfVis (t + 2) H) (hb : ∀ f, S.profile f ≤ H) :
    ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
      BoundedMap (t + 2) σ ∧
      (∀ f, σ (a.val f) = S.profile f) ∧
      σ (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) = H ∧
      ∀ d, (build I F hroot hA hB hC t ht).render hj S hS hp G H d =
        σ (nativeSource I F hroot hA hB hC t ht a d) := by
  let a := LowOnlyRecursiveCoverage.normalizedAnchor F (by omega) hj hS hp
  let σ := PairedSlotDecoder.decode (t + 2) (PairedSlotEncoding.values S.profile) G H
  refine ⟨a, σ, boundedMap_of_witness (PairedSlotDecoder.decode_witness hG hH), ?_,
    decode_reserved_ceiling hH hb, ?_⟩
  · intro f
    have ha := LowOnlyRecursiveCoverage.normalizedAnchor_fields F (by omega) hj hS hp
    change σ (F.fields (t + 2) a f) = _
    rw [show F.fields (t + 2) a = PairedSlotEncoding.normalize (t + 2) S.profile from ha]
    exact PairedSlotDecoder.decode_normalize hG hH hp f
  · intro d
    cases t <;> rfl

/-- One native source chart survives any number of later rendering steps.
The field receipts include future fields, not only current physical reads. -/
theorem later_chart (t : ℕ) (ht : t + 2 ≤ A.card) (r : ℕ)
    (hr : t + r + 2 ≤ A.card) {j : ℕ} (hj : t + r + 2 ≤ j)
    (S : State I.left I.right) (hS : F.Admissible j S) (hp : ∀ f, S.profile f ≠ ⊤)
    {G : Finset ExtOrd} {H : ExtOrd} (hG : ∀ z ∈ G, SelfVis (t + r + 2) z)
    (hH : SelfVis (t + r + 2) H) (hb : ∀ f, S.profile f ≤ H) :
    ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
      BoundedMap (t + 2) σ ∧
      (∀ f, σ (a.val f) = S.profile f) ∧
      σ (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) = H ∧
      ∀ d : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2),
        (build I F hroot hA hB hC (t + r) hr).render hj S hS hp G H
          (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr d).1 =
            σ (nativeSource I F hroot hA hB hC t ht a d.1) := by
  induction r generalizing j S G H with
  | zero =>
    obtain ⟨a, σ, hσ, hf, hc, hd⟩ := native_chart I F hroot hA hB hC t ht hj S hS hp hG hH hb
    exact ⟨a, σ, hσ, hf, hc, fun d => hd d.1⟩
  | succ r ih =>
    let P := build I F hroot hA hB hC (t + r) (by omega)
    let a₁ := LowOnlyPaddedStepRendering.normalized hj S hS hp
    let T := state F a₁
    have hT := state_admissible F a₁
    have hpT := state_proper F a₁
    have hG₁ : ∀ z ∈ LowOnlyPaddedStepRows.grid P, SelfVis (t + r + 2) z :=
      fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ _)
    have hH₁ : SelfVis (t + r + 2) (LowOnlyPaddedStepRows.ceiling P) :=
      (sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ _)
    have hb₁ : ∀ f, T.profile f ≤ LowOnlyPaddedStepRows.ceiling P := by
      intro f
      rw [show T.profile = F.fields (t + r + 2 + 1) a₁ from state_profile F a₁]
      exact LowOnlyRecursiveCharts.anchor_bound F a₁ f
    obtain ⟨a, τ, hτ, hf, hc, hd⟩ := ih (by omega) (Nat.le_succ _) T hT hpT hG₁ hH₁ hb₁
    let δ := PairedSlotDecoder.decode (t + r + 2 + 1)
      (PairedSlotEncoding.values S.profile) G H
    have hδ := PairedSlotDecoder.decode_witness
      (S := PairedSlotEncoding.values S.profile) hG hH
    have hδb : BoundedMap (t + r + 2 + 1) δ := boundedMap_of_witness hδ
    have hcomp : BoundedMap (t + 2) (δ ∘ τ) :=
      ⟨by simp only [Function.comp_apply, hτ.bot, hδb.bot], hδb.mono.comp hτ.mono,
        fun x k i hk hi => by
          simp only [Function.comp_apply]
          rw [hτ.comm x k i hk hi, hδb.comm _ k i (by omega) hi]⟩
    have hfields (f : Field I.left I.right) : δ (T.profile f) = S.profile f := by
      change δ ((state F a₁).profile f) = _
      rw [state_profile, LowOnlyPaddedStepRendering.normalized_fields]
      exact PairedSlotDecoder.decode_normalize hG hH hp f
    refine ⟨a, δ ∘ τ, hcomp, fun f => (congrArg δ (hf f)).trans (hfields f),
      (congrArg δ hc).trans (decode_reserved_ceiling hH hb), ?_⟩
    intro d
    change δ (LowOnlyPaddedStepRows.source P (by omega) (by omega) a₁
      (LowOnlyPaddedStepRows.old P (by omega)
        (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r (by omega) d).1)) = _
    rw [LowOnlyPaddedStepRows.source_old]
    exact congrArg δ (hd d)

/-- The same chart for a later raw source, before its final decoder. -/
theorem source_chart (t : ℕ) (ht : t + 2 ≤ A.card) (r : ℕ)
    (hr : t + r + 2 ≤ A.card) (b : F.Anchor (t + r + 2)) :
    ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
      BoundedMap (t + 2) σ ∧
      (∀ f, σ (a.val f) = b.val f) ∧
      σ (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) =
        CanonicalFieldLayer.ceiling (t + r + 2) (Field I.left I.right) ∧
      ∀ d : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2),
        nativeSource I F hroot hA hB hC (t + r) hr b
          (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr d).1 =
            σ (nativeSource I F hroot hA hB hC t ht a d.1) := by
  cases r with
  | zero => exact ⟨b, id, ⟨rfl, monotone_id, fun _ _ _ _ _ => rfl⟩,
      fun _ => rfl, rfl, fun _ => rfl⟩
  | succ r =>
    let P := build I F hroot hA hB hC (t + r) (by omega)
    have hG : ∀ z ∈ LowOnlyPaddedStepRows.grid P, SelfVis (t + r + 2) z :=
      fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ _)
    have hH : SelfVis (t + r + 2) (LowOnlyPaddedStepRows.ceiling P) :=
      (sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ _)
    have hb : ∀ f, (state F b).profile f ≤ LowOnlyPaddedStepRows.ceiling P := by
      intro f
      rw [state_profile]
      exact LowOnlyRecursiveCharts.anchor_bound F b f
    obtain ⟨a, σ, hσ, hf, hc, hd⟩ := later_chart I F hroot hA hB hC t ht r
      (by omega) (Nat.le_succ _) (state F b) (state_admissible F b)
      (state_proper F b) hG hH hb
    refine ⟨a, σ, hσ, ?_, hc, ?_⟩
    · intro f
      exact (hf f).trans (congrFun (state_profile F b) f)
    · intro d
      change LowOnlyPaddedStepRows.source P (by omega) (by omega) b
        (LowOnlyPaddedStepRows.old P (by omega)
          (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r (by omega) d).1) = _
      rw [LowOnlyPaddedStepRows.source_old]
      exact hd d

end
end VaughtConjecture.Knight.LowOnlyPaddedRenderChart

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStage
section _Consolidated_016

/-! # Stage-bounded displays on the actual recursive LOW carrier

Supported terminal decoding controls every physical coordinate, not only the
two original faces. Literal top is permitted. Neither higher bountifulness nor
the model's realization of the separator is assumed or asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStage
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedInstallation
open LowOnlyPaddedEndpoints
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Native section supply with support at every installed coordinate. -/
theorem exists_native_supported (t : ℕ) (ht : t + 2 ≤ A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + 2) S) :
    ∃ w, RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2) w ∧
      (∀ d : I.boundary.below (A, t + 2),
        w ⟨original I F hroot hA hB hC t ht d.1, by rw [original_index]; exact d.2⟩ =
          S.profile (field I d.1)) ∧
      ∀ d, OrbitPrefixSupport.Supported (t + 2) ({⊤} : Set ExtOrd) S.profile (w d) := by
  obtain ⟨Q, hQ, hcanon, δ, hδ, hread, hreflect, hsupp⟩ :=
    F.exists_supported_decoder (by omega : 1 ≤ t + 2) hS
  let a : F.Anchor (t + 2) := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have horiginal : RespectsSemanticsBelow I.rows (A, t + 2)
      (fun d => δ (a.val (field I d.1))) := by
    simpa only [a, hread] using LowOnlyOrderedSources.boundary_lawful_at I F hroot (t + 2) S hS
  cases t with
  | zero =>
    refine ⟨_, LowOnlyPaddedSupply.decoded_lawful I F hroot hA hB hC a hδ
      hreflect horiginal, ?_, fun d => hsupp _⟩
    intro d
    change δ (LowOnlyPaddedSuccessor.source I F hroot hA hB hC a
      (LowOnlyPaddedSuccessor.original I F hroot hA hB hC d.1)) = _
    rw [LowOnlyPaddedSuccessor.original_readback]
    exact hread _
  | succ t =>
    let P := build I F hroot hA hB hC t (by omega)
    refine ⟨_, LowOnlyPaddedStepSupply.decoded_lawful P (by omega) ht a hδ
      hreflect horiginal, ?_, fun d => hsupp _⟩
    intro d
    change δ (LowOnlyPaddedStepRows.source P (by omega) ht a
      (LowOnlyPaddedStepDecode.original P ht d.1)) = _
    rw [LowOnlyPaddedStepDecode.source_original]
    exact hread _

/-- Full-height support, with every original label retained literally. -/
theorem exists_whole_supported {S : State I.left I.right} (hS : F.Admissible A.card S) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      (∀ d : Cell I.boundary,
        w (original I F hroot hA hB hC (A.card - 2) (by omega) d) = S.profile (field I d)) ∧
      ∀ d, OrbitPrefixSupport.Supported A.card ({⊤} : Set ExtOrd) S.profile (w d) := by
  have hn : A.card - 2 + 2 = A.card := by omega
  obtain ⟨w, hw, hread, hsupp⟩ := exists_native_supported I F hroot hA hB hC
    (A.card - 2) (by omega) (hn.symm ▸ hS)
  let D := (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier
  have hall (d : Cell D) : GradedLe (D.cell d) (A, A.card - 2 + 2) := by
    have hs := D.isPlan.subset_of_mem (D.scope_mem_plan d)
    exact ⟨hs, ((D.grade_le_card_scope d).trans (Finset.card_le_card hs)).trans_eq hn.symm⟩
  refine ⟨fun d => w ⟨d, hall d⟩, hw.toRespects hall, ?_, ?_⟩
  · intro d
    have hd : GradedLe (I.boundary.cell d) (A, A.card - 2 + 2) := by
      have hs := I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d)
      exact ⟨hs, ((I.boundary.grade_le_card_scope d).trans
        (Finset.card_le_card hs)).trans_eq hn.symm⟩
    exact hread ⟨d, hd⟩
  · intro d
    simpa only [hn] using hsupp ⟨d, hall d⟩

/-- A whole lawful display bounded by the same limit as the proper original
fields. Auxiliary values cannot escape that limit through unused codes. -/
theorem exists_whole_lt_limit {S : State I.left I.right} (hS : F.Admissible A.card S)
    {l : Ordinal.{0}} (hl : limitPart l = l)
    (hbound : ∀ f, S.profile f ≠ ⊤ → S.profile f < ofOrd l) :
    ∃ w : Cell (build I F hroot hA hB hC (A.card - 2) (by omega)).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (A.card - 2) (by omega)).rows w ∧
      (∀ d, w ((donorFace I F hroot hA hB hC (A.card - 2) (by omega)).map d) = S.u d) ∧
      (∀ d, w ((privateFace I F hroot hA hB hC (A.card - 2) (by omega)).map d) = S.v d) ∧
      ∀ d, w d ≠ ⊤ → w d < ofOrd l := by
  obtain ⟨w, hw, hread, hsupp⟩ := exists_whole_supported I F hroot hA hB hC hS
  refine ⟨w, hw, ?_, ?_, fun d hd =>
    CappedDonor.Ref.supported_top_lt_limit hl hbound (hsupp d) hd⟩
  · intro d
    rw [donorFace, face_map]
    exact (hread (I.leftFace.map d)).trans
      ((field_read I S (I.leftFace.map d)).trans (I.paste_left S.u S.v d))
  · intro d
    rw [privateFace, face_map]
    exact (hread (I.rightFace.map d)).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d)

end
end VaughtConjecture.Knight.LowOnlyPaddedStage

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.LowOnlyPaddedSelectedChart
section _Consolidated_017

/-! # A whole LOW display with a simultaneous native chart

Supported terminal decoding constructs the whole display. Descent through
the actual later rendering steps retains a single numerical native chart,
including all future fields and its ceiling. No exact cross-grade identity
of selected renderings and no lifting hypothesis is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedSelectedChart
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedInstallation
open LowOnlyPaddedEndpoints
open LowOnlyPaddedRestriction LowOnlyPaddedRenderChart SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

theorem native_source_original (t : ℕ) (ht : t + 2 ≤ A.card)
    (a : F.Anchor (t + 2)) (d : Cell I.boundary) :
    nativeSource I F hroot hA hB hC t ht a (original I F hroot hA hB hC t ht d) =
      a.val (field I d) := by
  cases t with
  | zero => exact LowOnlyPaddedSuccessor.original_readback I F hroot hA hB hC a d
  | succ t => exact LowOnlyPaddedStepDecode.source_original _ _ _ a d

theorem native_decoded_lawful (t : ℕ) (ht : t + 2 ≤ A.card)
    (a : F.Anchor (t + 2)) {δ : ExtOrd → ExtOrd} (hδ : Witness (gTop (t + 2)) δ)
    (hreflect : ∀ f, δ (a.val f) = ⊥ → a.val f = ⊥)
    (horiginal : RespectsSemanticsBelow I.rows (A, t + 2)
      (fun d => δ (a.val (field I d.1)))) :
    RespectsSemanticsBelow (build I F hroot hA hB hC t ht).rows (A, t + 2)
      (fun d => δ (nativeSource I F hroot hA hB hC t ht a d.1)) := by
  cases t with
  | zero => exact LowOnlyPaddedSupply.decoded_lawful I F hroot hA hB hC a hδ hreflect horiginal
  | succ t => exact LowOnlyPaddedStepSupply.decoded_lawful _ _ _ a hδ hreflect horiginal

/-- Every native source has the same complete padded-base rank table,
with a constructed admitted rank anchor. -/
theorem native_source_base (t : ℕ) (ht : t + 2 ≤ A.card) (a : F.Anchor (t + 2)) :
    ∃ b : F.Anchor 1,
      RelativeLadderLayer.ranks (F.fields 1) b = LadderScalarRendering.fieldRank a.val ∧
      ∀ d : Cell (base I F hroot hA hB hC),
        nativeSource I F hroot hA hB hC t ht a
          ((build I F hroot hA hB hC t ht).baseMap d) =
        RelativeLadderLayer.renderWith I.boundary (by omega) (field I) (F.fields 1)
          b a.val (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) d := by
  cases t with
  | zero =>
    refine ⟨LowOnlyPaddedSuccessor.baseAnchor F a,
      funext (LowOnlyPaddedSuccessor.baseAnchor_ranks F a), ?_⟩
    intro d
    exact (LowOnlyPaddedSuccessor.input I F hroot hA hB hC).source_old a d
  | succ t =>
    let P := build I F hroot hA hB hC t (by omega)
    exact ⟨LowOnlyPaddedStepSupply.birth P a,
      funext (LowOnlyPaddedStepSupply.birth_ranks P a),
      LowOnlyPaddedStepSupply.source_base P (by omega) ht a⟩

/-- The native chart and the whole supported display are produced together.
One top complete field makes the chart's reserved ceiling top. -/
theorem exists_whole_chart (t : ℕ) (ht : t + 2 ≤ A.card) (r : ℕ)
    (hr : t + r + 2 ≤ A.card) (hfull : t + r + 2 = A.card)
    {S : State I.left I.right} (hS : F.Admissible (t + r + 2) S)
    (htop : ∃ f, S.profile f = ⊤) :
    ∃ w : Cell (build I F hroot hA hB hC (t + r) hr).carrier → ExtOrd,
      RespectsSemantics (build I F hroot hA hB hC (t + r) hr).rows w ∧
      (∀ d, w (original I F hroot hA hB hC (t + r) hr d) = S.profile (field I d)) ∧
      (∀ d, OrbitPrefixSupport.Supported (t + r + 2) ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∃ a : F.Anchor (t + 2), ∃ σ : ExtOrd → ExtOrd,
        BoundedMap (t + 2) σ ∧
        (∀ f, σ (a.val f) = S.profile f) ∧
        σ (CanonicalFieldLayer.ceiling (t + 2) (Field I.left I.right)) = ⊤ ∧
        ∀ d : (build I F hroot hA hB hC t ht).carrier.below (A, t + 2),
          w (belowEquiv I F hroot hA hB hC t ht (A, t + 2) le_rfl r hr d).1 =
            σ (nativeSource I F hroot hA hB hC t ht a d.1) := by
  obtain ⟨Q, hQ, hcanon, δ, hδ, hread, hreflect, hsupp⟩ :=
    F.exists_supported_decoder (by omega) hS
  let b : F.Anchor (t + r + 2) := ⟨Q.profile, hcanon, Q, hQ, rfl⟩
  have horiginal : RespectsSemanticsBelow I.rows (A, t + r + 2)
      (fun d => δ (b.val (field I d.1))) := by
    simpa only [b, hread] using
      LowOnlyOrderedSources.boundary_lawful_at I F hroot (t + r + 2) S hS
  have hw := native_decoded_lawful I F hroot hA hB hC (t + r) hr b hδ hreflect horiginal
  have hall (d : Cell (build I F hroot hA hB hC (t + r) hr).carrier) :
      GradedLe ((build I F hroot hA hB hC (t + r) hr).carrier.cell d) (A, t + r + 2) := by
    let D := (build I F hroot hA hB hC (t + r) hr).carrier
    have hs := D.isPlan.subset_of_mem (D.scope_mem_plan d)
    exact ⟨hs, ((D.grade_le_card_scope d).trans (Finset.card_le_card hs)).trans_eq hfull.symm⟩
  obtain ⟨a, τ, hτ, hf, hc, hd⟩ := source_chart I F hroot hA hB hC t ht r hr b
  have hcomp : BoundedMap (t + 2) (δ ∘ τ) :=
    ⟨by simp only [Function.comp_apply, hτ.bot, hδ.bot], hδ.mono.comp hτ.mono,
      fun x k i hk hi => by
        simp only [Function.comp_apply]
        rw [hτ.comm x k i hk hi,
          (boundedMap_of_witness hδ).comm _ k i (by omega) hi]⟩
  have hceiling : δ (CanonicalFieldLayer.ceiling (t + r + 2) (Field I.left I.right)) = ⊤ := by
    obtain ⟨f, hf⟩ := htop
    apply top_le_iff.mp
    exact (hf.symm.trans (hread f).symm).le.trans
      (hδ.mono (LowOnlyRecursiveCharts.anchor_bound F b f))
  refine ⟨fun d => δ (nativeSource I F hroot hA hB hC (t + r) hr b d),
    hw.toRespects hall, ?_, fun d => hsupp _, a, δ ∘ τ, hcomp, ?_,
    (congrArg δ hc).trans hceiling, ?_⟩
  · intro d
    exact (congrArg δ (native_source_original I F hroot hA hB hC (t + r) hr b d)).trans
      (hread _)
  · intro f
    exact (congrArg δ (hf f)).trans (hread f)
  · intro d
    exact congrArg δ (hd d)

end
end VaughtConjecture.Knight.LowOnlyPaddedSelectedChart

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepOriginalLifts
section _Consolidated_018

/-! # Both all-cap original-face successor lifts

Independent bottom supply, asymmetric active repairs, and inactive pasting
cover all caps. The lower target-grade invariant is the induction input.
The face-height condition is derived from plan membership in the pair ledger.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepOriginalLifts
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepFaces
open LowOnlyPaddedFaces (fullEquiv full_respects_iff)
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

variable (hplan : P.carrier.plan = R) (hprev : TargetGradeLifting.Through P.rows k)
include hplan hprev

theorem private_inactive (hface : k ≤ n)
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hinactive : ∀ d, I.right.scheme.grade d.1 = k + 1 → p d ≤ γ)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P hk hnext) (k + 1)
  let p' := p ∘ e.symm
  have hid (d) : CellScheme.below.mono
      (show GradedLe (C, k + 1) (A, k + 1) from ⟨hC.subset, le_rfl⟩) (e d) =
      privateAt P hnext d := by
    apply Subtype.ext
    rfl
  have hp' : RespectsSemanticsBelow (rows P hk hnext) (C, k + 1) p' := by
    apply (full_respects_iff I.right I.placeRight I.imageRight
      (privateFace P hk hnext) (k + 1) p').mpr
    change RespectsSemanticsBelow I.right.rows (effC n (k + 1)) ((p ∘ e.symm) ∘ e)
    simpa only [Function.comp_def, Equiv.symm_apply_apply] using hp
  have hcard : C.card = n := by
    rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
    simp only [Finset.card_univ, Fintype.card_fin]
  have hCmem : (C, k) ∈ Plan.gradedPlan (carrier P hnext).plan := by
    change (C, k) ∈ Plan.gradedPlan P.carrier.plan
    rw [hplan]
    exact Plan.mem_gradedPlan.mpr
      ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, by omega, by change k ≤ C.card; omega⟩
  have hAmem : (A, k) ∈ Plan.gradedPlan (carrier P hnext).plan :=
    Plan.mem_gradedPlan.mpr
      ⟨(carrier P hnext).isPlan.domain_mem, by omega, by change k ≤ A.card; omega⟩
  obtain ⟨r, hr, hrc, hrr⟩ := SingleFaceTailRestoration.exists_inactive
    (rows P hk hnext) hC.subset
    (lower_lifting P hk hnext hprev hCmem hAmem ⟨hC.subset, le_rfl⟩ le_rfl)
    hp' hq hγ
    (fun d => by
      obtain ⟨x, rfl⟩ := e.surjective d
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hag x)
    (fun d hd => by
      obtain ⟨x, rfl⟩ := e.surjective d
      have hg' : I.right.scheme.grade x.1 = k + 1 :=
        (congrArg Prod.snd ((privateFace P hk hnext).index x.1)).symm.trans hd
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply] using hinactive x hg')
  refine ⟨r, hr, ?_, hrc⟩
  intro d
  simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hrr (e d)

theorem private_lift (hface : k ≤ n)
    {p : I.right.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.right.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (privateAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (privateAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := LowOnlyPaddedStepSupply.private_bottom_supply P hk hnext hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.right.scheme.grade d.1 = k + 1 ∧ γ < p d
  · exact LowOnlyPaddedStepPrivateLift.active_private_lift P hk hnext hplan hprev hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact private_inactive P hk hnext hplan hprev hface hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

theorem donor_inactive (hface : k ≤ n)
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hinactive : ∀ d, I.left.scheme.grade d.1 = k + 1 → p d ≤ γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P hk hnext) (k + 1)
  let p' := p ∘ e.symm
  have hid (d) : CellScheme.below.mono
      (show GradedLe (B, k + 1) (A, k + 1) from ⟨hB.subset, le_rfl⟩) (e d) =
      donorAt P hnext d := by
    apply Subtype.ext
    rfl
  have hp' : RespectsSemanticsBelow (rows P hk hnext) (B, k + 1) p' := by
    apply (full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace P hk hnext) (k + 1) p').mpr
    change RespectsSemanticsBelow I.left.rows (effC n (k + 1)) ((p ∘ e.symm) ∘ e)
    simpa only [Function.comp_def, Equiv.symm_apply_apply] using hp
  have hcard : B.card = n := by
    rw [← I.imageLeft, Finset.card_image_of_injective _ I.placeLeft.injective]
    simp only [Finset.card_univ, Fintype.card_fin]
  have hCmem : (B, k) ∈ Plan.gradedPlan (carrier P hnext).plan := by
    change (B, k) ∈ Plan.gradedPlan P.carrier.plan
    rw [hplan]
    exact Plan.mem_gradedPlan.mpr
      ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, by omega, by change k ≤ B.card; omega⟩
  have hAmem : (A, k) ∈ Plan.gradedPlan (carrier P hnext).plan :=
    Plan.mem_gradedPlan.mpr
      ⟨(carrier P hnext).isPlan.domain_mem, by omega, by change k ≤ A.card; omega⟩
  obtain ⟨r, hr, hrc, hrr⟩ := SingleFaceTailRestoration.exists_inactive
    (rows P hk hnext) hB.subset
    (lower_lifting P hk hnext hprev hCmem hAmem ⟨hB.subset, le_rfl⟩ le_rfl)
    hp' hq hγ
    (fun d => by
      obtain ⟨x, rfl⟩ := e.surjective d
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hag x)
    (fun d hd => by
      obtain ⟨x, rfl⟩ := e.surjective d
      have hg' : I.left.scheme.grade x.1 = k + 1 :=
        (congrArg Prod.snd ((donorFace P hk hnext).index x.1)).symm.trans hd
      simpa only [p', Function.comp_apply, Equiv.symm_apply_apply] using hinactive x hg')
  refine ⟨r, hr, ?_, hrc⟩
  intro d
  simpa only [p', Function.comp_apply, Equiv.symm_apply_apply, hid] using hrr (e d)

theorem donor_lift (hface : k ≤ n)
    {p : I.left.scheme.below (effC n (k + 1)) → ExtOrd}
    {q : (carrier P hnext).below (A, k + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow I.left.rows (effC n (k + 1)) p)
    (hq : RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) q)
    {γ : ExtOrd} (hγ : SelfVis (k + 1) γ)
    (hag : ∀ d, min (q (donorAt P hnext d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow (rows P hk hnext) (A, k + 1) r ∧
      (∀ d, r (donorAt P hnext d) = p d) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hz : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := LowOnlyPaddedStepSupply.donor_bottom_supply P hk hnext hp
    exact ⟨r, hr, hread, fun _ => by simp only [hz, min_bot_right]⟩
  by_cases ha : ∃ d, I.left.scheme.grade d.1 = k + 1 ∧ γ < p d
  · exact LowOnlyPaddedStepDonorLift.active_donor_lift P hk hnext hplan hprev hp hq hγ
      (bot_lt_iff_ne_bot.mpr hz) ha hag
  · exact donor_inactive P hk hnext hplan hprev hface hp hq hγ
      (fun d hd => le_of_not_gt (fun h => ha ⟨d, hd, h⟩)) hag

end
end VaughtConjecture.Knight.LowOnlyPaddedStepOriginalLifts

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.LowOnlyPaddedStepLedger
section _Consolidated_019

/-! # Exhaustive all-cap successor lifting ledger

The actual two-face scope cover reduces proper prescriptions through an
inherited original face. It is not a simultaneous two-history assertion or a
mixed-prescription lift on an arbitrary larger plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedStepLedger
open Transform Value ExtOrd CappedDonor LowOnly CanonicalPairedInverse
open LowOnlyPaddedContract LowOnlyPaddedStepRows LowOnlyOrderedLadder
open LowOnlyPaddedStepDecode LowOnlyPaddedStepFaces
open LowOnlyPaddedFaces (fullEquiv full_respects_iff)
open AmalgamationPlan CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n K : ℕ}
  {I : WholeDonorBoundary.Input A B C R m n n} {F : LowOnly.Family I.left I.right K}
  {hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I F hroot hA hB hC k) (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)

variable (hplan : P.carrier.plan = R) (hprev : TargetGradeLifting.Through P.rows k)
  (hcover : ∀ S ∈ R, S ≠ A → S ⊆ B ∨ S ⊆ C)

theorem inherited_lift {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V) (hv : V.1 ⊆ B ∨ V.1 ⊆ C) :
    CappedLift (rows P hk hnext) h := by
  by_cases he : U = V
  · subst V; exact lift_refl
  rcases hv with hb | hc
  · exact (donorFace P hk hnext).lift hb
      (I.left_mem hU (h.1.trans hb)) (I.left_mem hV hb) h he
      (PointImageSemantics.bountiful _ _ _ _ I.left.complete I.left.bountiful)
  · exact (privateFace P hk hnext).lift hc
      (I.right_mem hU (h.1.trans hc)) (I.right_mem hV hc) h he
      (PointImageSemantics.bountiful _ _ _ _ I.right.complete I.right.bountiful)

include hplan hprev in
theorem private_clause (hface : k ≤ n) : CappedLift (rows P hk hnext)
    (show GradedLe (C, k + 1) (A, k + 1) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P hk hnext) (k + 1)
  have hid (d) : CellScheme.below.mono
      (show GradedLe (C, k + 1) (A, k + 1) from ⟨hC.subset, le_rfl⟩) (e d) =
      privateAt P hnext d := by apply Subtype.ext; rfl
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedStepOriginalLifts.private_lift
    P hk hnext hplan hprev hface
    ((full_respects_iff I.right I.placeRight I.imageRight
      (privateFace P hk hnext) (k + 1) p).mp hp) hq hγ
    (fun d => by
      change min (q (privateAt P hnext d)) γ = min (p (e d)) γ
      simpa only [hid] using hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  rw [hid]
  exact hread x

include hplan hprev in
theorem donor_clause (hface : k ≤ n) : CappedLift (rows P hk hnext)
    (show GradedLe (B, k + 1) (A, k + 1) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P hk hnext) (k + 1)
  have hid (d) : CellScheme.below.mono
      (show GradedLe (B, k + 1) (A, k + 1) from ⟨hB.subset, le_rfl⟩) (e d) =
      donorAt P hnext d := by apply Subtype.ext; rfl
  obtain ⟨r, hr, hread, hcap⟩ := LowOnlyPaddedStepOriginalLifts.donor_lift
    P hk hnext hplan hprev hface
    ((full_respects_iff I.left I.placeLeft I.imageLeft
      (donorFace P hk hnext) (k + 1) p).mp hp) hq hγ
    (fun d => by
      change min (q (donorAt P hnext d)) γ = min (p (e d)) γ
      simpa only [hid] using hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  rw [hid]
  exact hread x

include hplan hprev hcover in
theorem same_grade {S T : Finset ι}
    (hS : (S, k + 1) ∈ Plan.gradedPlan R) (hT : (T, k + 1) ∈ Plan.gradedPlan R)
    (hST : S ⊆ T) :
    CappedLift (rows P hk hnext)
      (show GradedLe (S, k + 1) (T, k + 1) from ⟨hST, le_rfl⟩) := by
  by_cases ht : T = A
  · subst T
    by_cases hs : S = A
    · subst S; exact lift_refl
    have hjpos := (Plan.mem_gradedPlan.mp hS).2.1
    rcases hcover S (Plan.mem_gradedPlan.mp hS).1 hs with hb | hc
    · have hBj : (B, k + 1) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
        ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, hjpos,
          (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hb)⟩
      have hcard : B.card = n := by
        rw [← I.imageLeft, Finset.card_image_of_injective _ I.placeLeft.injective]
        simp only [Finset.card_univ, Fintype.card_fin]
      have hface : k ≤ n := by
        have ht := (Plan.mem_gradedPlan.mp hBj).2.2
        change k + 1 ≤ B.card at ht
        omega
      exact (inherited_lift P hk hnext hS hBj
        (show GradedLe (S, k + 1) (B, k + 1) from ⟨hb, le_rfl⟩)
        (Or.inl (Finset.Subset.refl _))).comp (donor_clause P hk hnext hplan hprev hface)
    · have hCj : (C, k + 1) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
        ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, hjpos,
          (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hc)⟩
      have hcard : C.card = n := by
        rw [← I.imageRight, Finset.card_image_of_injective _ I.placeRight.injective]
        simp only [Finset.card_univ, Fintype.card_fin]
      have hface : k ≤ n := by
        have ht := (Plan.mem_gradedPlan.mp hCj).2.2
        change k + 1 ≤ C.card at ht
        omega
      exact (inherited_lift P hk hnext hS hCj
        (show GradedLe (S, k + 1) (C, k + 1) from ⟨hc, le_rfl⟩)
        (Or.inr (Finset.Subset.refl _))).comp (private_clause P hk hnext hplan hprev hface)
  · exact inherited_lift P hk hnext hS hT ⟨hST, le_rfl⟩
      (hcover T (Plan.mem_gradedPlan.mp hT).1 ht)

include hplan hprev hcover in
/-- Unrestricted all-cap lifting through the next installed grade. -/
theorem through_successor : TargetGradeLifting.Through (rows P hk hnext) (k + 1) := by
  apply TargetGradeLifting.successor (rows P hk hnext) (lower_lifting P hk hnext hprev)
  intro S T hS hT hST
  apply same_grade P hk hnext hplan hprev hcover _ _ hST
  · change (S, k + 1) ∈ Plan.gradedPlan P.carrier.plan at hS
    rwa [hplan] at hS
  · change (T, k + 1) ∈ Plan.gradedPlan P.carrier.plan at hT
    rwa [hplan] at hT

end
end VaughtConjecture.Knight.LowOnlyPaddedStepLedger

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.LowOnlyPaddedTwoReadback
section _Consolidated_020

/-! # Paired-separator readback on the unchanged grade-two seed

The grade-two installer has weighted-source rows with an empty weighted-node
type. Its actual leaf equations supply the same paired readback as the higher
recursive steps. The strict physical separator remains an explicit premise.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedTwoReadback
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedSuccessor LowOnlyPaddedDecode LowOnlyPaddedContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n) (F : LowOnly.Family I.left I.right 2)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

def leafAt (a : F.Anchor 2) : (carrier I F hroot hA hB hC).below (A, 2) :=
  ⟨leaf I F hroot hA hB hC a, by rw [leaf_index]; exact GradedLe.refl _⟩

theorem source_leaf (a b : F.Anchor 2) :
    source I F hroot hA hB hC a (leafAt I F hroot hA hB hC b).1 =
      SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) 2) a.val b.val := by
  let J := input I F hroot hA hB hC
  change WeightedSourcePrefixLayer.master J.data J.weight
    (J.controller (a, none)) (J.controller (b, none)).1 = _
  rw [WeightedSourcePrefixLayer.master_new]
  simp only [LadderWeightedSuccessor.Input.data, LadderWeightedSuccessor.Input.weight,
    LadderWeightedSuccessor.Input.member_controller, LadderWeightedSuccessor.Input.nodeWeight]
  exact min_eq_left (SourcePrefixRows.cut_le
    (fun z hz => CanonicalFieldLayer.grid_bound 2 (Field I.left I.right) hz) _ _)

theorem exists_top_chart {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    (htop : ∃ d, (carrier I F hroot hA hB hC).grade d.1 = 2 ∧ q d = ⊤) :
    ∃ a : F.Anchor 2, ∃ σ : ExtOrd → ExtOrd,
      Witness (gTop 2) σ ∧ ∀ d, σ (source I F hroot hA hB hC a d.1) = q d := by
  obtain ⟨a, σ, M, hσ, hM, hread⟩ := LowOnlyPaddedCharts.exists_chart I F hroot hA hB hC hq
  obtain ⟨d, hd, htop⟩ := htop
  have hMt : M = ⊤ := top_le_iff.mp (htop ▸ hM d hd)
  exact ⟨a, σ, hσ, fun d => (hread d).trans (by rw [hMt, min_top_right])⟩

theorem source_private (a : F.Anchor 2) (d : I.right.scheme.below (effC n 2)) :
    source I F hroot hA hB hC a (privateAt I F hroot hA hB hC d).1 = (state F a).v d.1 :=
  (original_readback I F hroot hA hB hC a (I.rightFace.map d.1)).trans
    ((congrFun (state_profile F a).symm _).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by decide) (by decide)
          (state_admissible F a)) d.1))

theorem source_donor (a : F.Anchor 2) (d : I.left.scheme.below (effC n 2)) :
    source I F hroot hA hB hC a (donorAt I F hroot hA hB hC d).1 = (state F a).u d.1 :=
  (original_readback I F hroot hA hB hC a (I.leftFace.map d.1)).trans
    ((congrFun (state_profile F a).symm _).trans
      ((field_read I (state F a) (I.leftFace.map d.1)).trans
        (I.paste_left (state F a).u (state F a).v d.1)))

variable (S : State I.left I.right) (hS : F.Admissible 2 S)
  (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) 2)
  (hlt : LowSeparator.cutoffCut 2 (LowSeparator.donorField F) S.profile < S.b)

def selectedAnchor : F.Anchor 2 := ⟨S.profile, hcan, S, hS, rfl⟩
def partnerAnchor : F.Anchor 2 :=
  ⟨(LowSeparator.partnerState F S).profile, LowSeparator.partnerState_mem F hcan,
    LowSeparator.partnerState F S, LowSeparator.partnerState_admissible F hS hlt (by decide), rfl⟩

theorem selected_separates :
    source I F hroot hA hB hC (selectedAnchor I F S hS hcan)
        (leafAt I F hroot hA hB hC (partnerAnchor I F S hS hcan hlt)).1 <
      source I F hroot hA hB hC (selectedAnchor I F S hS hcan)
        (leafAt I F hroot hA hB hC (selectedAnchor I F S hS hcan)).1 := by
  rw [source_leaf, source_leaf, SourcePrefixRows.cut_refl
    (PairedSlotComparison.sourceGrid_endpoint le_rfl)
    (fun z hz => CanonicalFieldLayer.grid_bound 2 (Field I.left I.right) hz)]
  change SourcePrefixRows.cut (LowSeparator.grid 2) S.profile
    (LowSeparator.partnerState F S).profile < LowSeparator.ceiling 2
  rw [LowSeparator.partnerState_profile, LowSeparator.cut_partner 2
    (LowSeparator.donorField F) LowSeparator.cutoffField hcan hlt]
  exact LowSeparator.cutoffCut_lt_ceiling 2 (LowSeparator.donorField F) hcan

/-- Arbitrary lawful grade-two sections supply their own admitted serving
source and chart. No synchronization or selected-ambient assumption is used. -/
theorem donor_top_of_separator
    {q : (carrier I F hroot hA hB hC).below (A, 2) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows I F hroot hA hB hC) (A, 2) q)
    (hc : q (privateAt I F hroot hA hB hC (F.gap.cC le_rfl)) = ⊤)
    (hr : q (privateAt I F hroot hA hB hC (F.gap.rC le_rfl)) = ⊤)
    (hsep : q (leafAt I F hroot hA hB hC (partnerAnchor I F S hS hcan hlt)) <
      q (leafAt I F hroot hA hB hC (selectedAnchor I F S hS hcan)))
    (d : I.left.scheme.below (effC n 2)) (hd : F.p d.1 = ⊤) :
    q (donorAt I F hroot hA hB hC d) = ⊤ := by
  have hg : (carrier I F hroot hA hB hC).grade
      (privateAt I F hroot hA hB hC (F.gap.cC le_rfl)).1 = 2 :=
    (congrArg Prod.snd ((original_index I F hroot hA hB hC _).trans
      (I.rightFace.index _))).trans F.gap.c_grade
  obtain ⟨a, σ, hσ, hread⟩ := exists_top_chart I F hroot hA hB hC hq ⟨_, hg, hc⟩
  have hc' : σ ((state F a).v F.gap.c) = ⊤ := by
    have he := hread (privateAt I F hroot hA hB hC (F.gap.cC le_rfl))
    rw [source_private] at he
    exact he.trans hc
  have hr' : σ ((state F a).v F.gap.r.1) = ⊤ := by
    have he := hread (privateAt I F hroot hA hB hC (F.gap.rC le_rfl))
    rw [source_private] at he
    exact he.trans hr
  have hs' := hread (leafAt I F hroot hA hB hC (selectedAnchor I F S hS hcan))
  have ht' := hread (leafAt I F hroot hA hB hC (partnerAnchor I F S hS hcan hlt))
  rw [source_leaf] at hs' ht'
  have hsep' : σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) 2)
      (state F a).profile (LowSeparator.partnerState F S).profile) <
      σ (SourcePrefixRows.cut (LowSeparator.grid (X := Field I.left I.right) 2)
        (state F a).profile S.profile) := by
    simpa only [state_profile, Family.fields, selectedAnchor, partnerAnchor] using
      ht'.trans_lt (hsep.trans_eq hs'.symm)
  have htop := LowSeparator.serving_readback F (state_admissible F a) hcan hlt
    hσ hsep' hc' hr' d.1 hd
  exact (hread (donorAt I F hroot hA hB hC d)).symm.trans
    ((congrArg σ (source_donor I F hroot hA hB hC a d)).trans htop)

end
end VaughtConjecture.Knight.LowOnlyPaddedTwoReadback

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.LowOnlyPaddedReadbackTransport
section _Consolidated_021

/-! # Native LOW readback retained through later installed layers

Actual occurrence maps and literal inherited rows transfer the three native
readback cases to arbitrary whole lawful sections of later carriers. These
are not identities between renderings at different construction grades.
The physical separator and the two private top receipts remain explicit.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedReadbackTransport
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedContract LowOnlyPaddedIteration LowOnlyPaddedRestriction
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n : ℕ}
  (I : WholeDonorBoundary.Input A B C R m n n)

section Rank
variable (F : LowOnly.Family I.left I.right 1)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  {k : ℕ} (P : Layer I F hroot hA hB hC k)

theorem rank_readback {S : State I.left I.right}
    (hlt : LowSeparator.donorMax (LowSeparator.donorField F) S.profile < S.b)
    {qs qt : F.Anchor 1}
    (hqs : RelativeLadderLayer.ranks (F.fields 1) qs = LadderScalarRendering.fieldRank S.profile)
    (hqt : RelativeLadderLayer.ranks (F.fields 1) qt = LadderScalarRendering.fieldRank
      (LowSeparatorRank.rankPartner (LowSeparator.donorField F) LowSeparator.cutoffField S.profile))
    {q : Cell P.carrier → ExtOrd} (hq : RespectsSemantics P.rows q)
    (hsep : q (P.baseMap (RelativeLadderLayer.leafOccurrence I.boundary (by omega) qt).1) <
      q (P.baseMap (RelativeLadderLayer.leafOccurrence I.boundary (by omega) qs).1))
    (hc : q (P.baseMap (RelativeLadderLayer.old I.boundary (by omega)
      (I.rightFace.map F.gap.c))) = ⊤)
    (hr : q (P.baseMap (RelativeLadderLayer.old I.boundary (by omega)
      (I.rightFace.map F.gap.r.1))) = ⊤)
    (d : I.left.scheme.below (effC n 1)) (hd : F.p d.1 = ⊤) :
    q (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) (I.leftFace.map d.1))) = ⊤ :=
  LowOnlyPaddedRankReadback.donor_top_of_separator I F hroot (by omega) hB hC
    hlt hqs hqt (base_pullback I F hroot hA hB hC P hq) hsep hc hr d hd
end Rank

section Two
variable (F : LowOnly.Family I.left I.right 2)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (r : ℕ) (hheight : 0 + r + 2 ≤ A.card)

abbrev twoAt := belowEquiv I F hroot hA hB hC 0 hA (A, 2) le_rfl r hheight

open LowOnlyPaddedTwoReadback in
theorem two_readback (S : State I.left I.right) (hS : F.Admissible 2 S)
    (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (Field I.left I.right) 2)
    (hlt : LowSeparator.cutoffCut 2 (LowSeparator.donorField F) S.profile < S.b)
    {q : Cell (build I F hroot hA hB hC (0 + r) hheight).carrier → ExtOrd}
    (hq : RespectsSemantics (build I F hroot hA hB hC (0 + r) hheight).rows q)
    (hc : q (twoAt I F hroot hA hB hC r hheight
      (LowOnlyPaddedDecode.privateAt I F hroot hA hB hC (F.gap.cC le_rfl))).1 = ⊤)
    (hr : q (twoAt I F hroot hA hB hC r hheight
      (LowOnlyPaddedDecode.privateAt I F hroot hA hB hC (F.gap.rC le_rfl))).1 = ⊤)
    (hsep : q (twoAt I F hroot hA hB hC r hheight
        (leafAt I F hroot hA hB hC (partnerAnchor I F S hS hcan hlt))).1 <
      q (twoAt I F hroot hA hB hC r hheight
        (leafAt I F hroot hA hB hC (selectedAnchor I F S hS hcan))).1)
    (d : I.left.scheme.below (effC n 2)) (hd : F.p d.1 = ⊤) :
    q (twoAt I F hroot hA hB hC r hheight
      (LowOnlyPaddedDecode.donorAt I F hroot hA hB hC d)).1 = ⊤ :=
  donor_top_of_separator I F hroot hA hB hC S hS hcan hlt
    (whole_pullback I F hroot hA hB hC 0 hA (A, 2) le_rfl r hheight hq) hc hr hsep d hd
end Two

section Higher
variable (t : ℕ) (F : LowOnly.Family I.left I.right (t + 2 + 1))
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (ht : (t + 1) + 2 ≤ A.card) (r : ℕ) (hheight : (t + 1) + r + 2 ≤ A.card)

abbrev higherAt :=
  belowEquiv I F hroot hA hB hC (t + 1) ht (A, t + 2 + 1) le_rfl r hheight

open LowOnlyPaddedStepReadback LowOnlyPaddedStepChart in
theorem higher_readback (S : State I.left I.right) (hS : F.Admissible (t + 2 + 1) S)
    (hcan : S.profile ∈ CanonicalPairedProfiles.inventory
      (Field I.left I.right) (t + 2 + 1))
    (hlt : LowSeparator.cutoffCut (t + 2 + 1) (LowSeparator.donorField F) S.profile < S.b)
    {q : Cell (build I F hroot hA hB hC ((t + 1) + r) hheight).carrier → ExtOrd}
    (hq : RespectsSemantics (build I F hroot hA hB hC ((t + 1) + r) hheight).rows q)
    (hc : q (higherAt I t F hroot hA hB hC ht r hheight
      (LowOnlyPaddedStepDecode.privateAt (build I F hroot hA hB hC t (by omega)) ht
        (F.gap.cC le_rfl))).1 = ⊤)
    (hr : q (higherAt I t F hroot hA hB hC ht r hheight
      (LowOnlyPaddedStepDecode.privateAt (build I F hroot hA hB hC t (by omega)) ht
        (F.gap.rC le_rfl))).1 = ⊤)
    (hsep : q (higherAt I t F hroot hA hB hC ht r hheight
        (leafAt (build I F hroot hA hB hC t (by omega)) ht
          (partnerAnchor S hS hcan hlt))).1 <
      q (higherAt I t F hroot hA hB hC ht r hheight
        (leafAt (build I F hroot hA hB hC t (by omega)) ht
          (selectedAnchor S hS hcan))).1)
    (d : Cell I.left.scheme) (hd : F.p d = ⊤) :
    q (higherAt I t F hroot hA hB hC ht r hheight
      (donorTopAt (build I F hroot hA hB hC t (by omega)) ht d hd)).1 = ⊤ :=
  donor_top_of_separator (build I F hroot hA hB hC t (by omega)) (by omega) ht
    S hS hcan hlt
    (whole_pullback I F hroot hA hB hC (t + 1) ht (A, t + 2 + 1) le_rfl r hheight hq)
    hc hr hsep d hd
end Higher

end
end VaughtConjecture.Knight.LowOnlyPaddedReadbackTransport

end

end _Consolidated_021
