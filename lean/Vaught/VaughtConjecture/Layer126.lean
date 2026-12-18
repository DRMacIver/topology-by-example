/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer091
public import VaughtConjecture.Layer092
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer122

/-!
# `VaughtConjecture.Layer126`

DAG-level consolidated bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CanonicalOriginalLift
section _Consolidated_001

/-! # All-cap lifting of original faces into the canonical two-grade target

Bottom cap uses independent section supply. At a positive cap, inactive upper
data use lower lifting and a bounded tail; active upper data use the maximal
prescribed owner and literal lower restoration. Empty scopes and grade zero
require no owner. Every target controller cap is retained.

This is the original-face ledger, not the full-scope grade-one to grade-two
pair whose prescription includes the newly added lower controllers.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalOriginalLift
open Transform Value ExtOrd CanonicalMixedGradeLayers CanonicalMixedOwnerLift
open CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 2)

/-- Unrestricted original-face lifting at every permitted cap. The owner
incidences are ordinary OLD completeness data, only at possible grades. All
section and lifting premises concern the two old faces, never the output.
No properness, owner domination, or active-owner assumption on labels remains. -/
theorem exists_lift {C : Finset ι} {n : ℕ} (hn : n ≤ 2)
    (hfull₁ : C.Nonempty → ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    (hfull₂ : 2 ≤ C.card → ∃ c : D.below (C, 2), D.cell c.1 = (C, 2))
    {p : D.below (C, n) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, n) p)
    {q : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd}
    (hq : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ)
    (hag : ∀ e : D.below (C, n), min (p e) γ =
      min (q (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1)) γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, n) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 2) (hV : V.2 ≤ 2)
    {U₁ V₁ O₁ : Finset ι × ℕ}
    (hcover₁ : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U₁ ∨ GradedLe (D.cell d) V₁)
    (hCU₁ : GradedLe (C, 1) U₁) (hOU₁ : GradedLe O₁ U₁) (hOV₁ : GradedLe O₁ V₁)
    (hinter₁ : ∀ d : Cell D, GradedLe (D.cell d) U₁ → GradedLe (D.cell d) V₁ →
      GradedLe (D.cell d) O₁)
    (hleft₁ : CappedLift sem hCU₁) (hright₁ : CappedLift sem hOV₁)
    (hU₁ : U₁.2 ≤ 1) (hV₁ : V₁.2 ≤ 1) :
    ∃ r : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) r ∧
      (∀ e : D.below (C, n), r (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hne : C.Nonempty
  swap
  · refine ⟨q, hq, ?_, fun _ => rfl⟩
    intro e
    have hcard : 0 < C.card := (D.grade_pos e.1).trans_le
      ((D.grade_le_card_scope e.1).trans (Finset.card_le_card e.2.1))
    exact (hne (Finset.card_pos.mp hcard)).elim
  by_cases hn0 : n = 0
  · refine ⟨q, hq, ?_, fun _ => rfl⟩
    intro e
    have he : D.grade e.1 ≤ 0 := e.2.2.trans hn0.le
    exact (not_le_of_gt (D.grade_pos e.1) he).elim
  have hn1 : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr hn0
  by_cases hγb : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := CanonicalSections.exists_section sem 1 (by decide) (by omega)
      hproper 2 hg (by decide) hA (by decide) hcover hCU hOU hOV hinter hleft hright hp
    exact ⟨r, hr, hread, fun _ => by simp only [hγb, min_bot_right]⟩
  by_cases hactive : ∃ d : D.below (C, n), D.grade d.1 = 2 ∧ γ < p d
  · have hn2 : n = 2 := by
      obtain ⟨d, hd, _⟩ := hactive
      have he := d.2.2
      change D.grade d.1 ≤ n at he
      omega
    subst n
    have hcard : 2 ≤ C.card := by
      obtain ⟨d, hd, _⟩ := hactive
      exact hd ▸ (D.grade_le_card_scope d.1).trans (Finset.card_le_card d.2.1)
    exact CanonicalTwoGradeLift.exists_lift sem hA hproper hg (hfull₂ hcard) (hfull₁ hne)
      hp hq hγ hγb hag hactive hcover hCU hOU hOV hinter hleft hright hU hV
      hcover₁ hCU₁ hOU₁ hOV₁ hinter₁ hleft₁ hright₁ hU₁ hV₁
  · exact CanonicalInactiveLift.exists_lift sem hA hproper hg hn1 (Or.inr (hfull₁ hne))
      hp hq hγ hγb hag (fun d hd => not_lt.mp (fun h => hactive ⟨d, hd, h⟩))
      hcover₁ hCU₁ hOU₁ hOV₁ hinter₁ hleft₁ hright₁ hU₁ hV₁

end
end VaughtConjecture.Knight.CanonicalOriginalLift

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CanonicalCoatomBountiful
section _Consolidated_002

/-! # Bountifulness of the fixed canonical two-grade coatom carrier

The inputs are old proper-face lifting, old grade-one/two completeness, and
the two-face plan geometry. No completion, locality, serving controller, or
lifting theorem for the output is supplied. Nominal higher grades are handled
at the actual grade ceiling, retaining their original permitted caps.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalCoatomBountiful
open Transform Value ExtOrd CanonicalMixedGradeLayers CoatomBoundaryExtension AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 2)

/-- The old proper-target clauses, including equality of indices. This is
supplied by the two inherited schemes, not by prospective output bountifulness. -/
def OldLifts : Prop :=
  ∀ I J, I ∈ Plan.gradedPlan D.plan → J ∈ Plan.gradedPlan D.plan → J.1 ≠ A →
    (h : GradedLe I J) → CappedLift sem h

variable (hold : OldLifts sem)

include hold in
private theorem overlap_lift {L R : Finset ι} (hR : R ∈ D.plan) (hRA : R ≠ A)
    (hO : L ∩ R ∈ D.plan) {n : ℕ} (hn : 0 < n) (hnR : n ≤ R.card) :
    CappedLift sem (target_le_right (U := (L, n)) (V := (R, n))) := by
  by_cases hne : (L ∩ R).Nonempty
  · exact hold _ _ (target_mem_gradedPlan hO hn hn hne)
      (Plan.mem_gradedPlan.mpr ⟨hR, hn, hnR⟩) hRA target_le_right
  · let := target_empty (D := D) (U := (L, n)) (V := (R, n))
      (Finset.not_nonempty_iff_eq_empty.mp hne)
    exact lift_empty target_le_right

include hold in
/-- Complete the full-index same-grade pair when the original face lies
on the designated left input. All numerical inputs remain arbitrary. -/
private theorem full_lift_left {L R C : Finset ι}
    (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
    (hLc : 2 ≤ L.card) (hRc : 2 ≤ R.card) (hO : L ∩ R ∈ D.plan)
    (hcover : ∀ d : Cell D, D.scope d ⊆ L ∨ D.scope d ⊆ R)
    (hC : C ∈ D.plan) (hCA : C ≠ A) (hCL : C ⊆ L)
    (hfull₁ : C.Nonempty → ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    (hfull₂ : 2 ≤ C.card → ∃ c : D.below (C, 2), D.cell c.1 = (C, 2))
    {n : ℕ} (hn : 0 < n) (hn2 : n ≤ 2) (hnC : n ≤ C.card)
    (h : GradedLe (C, n) (A, n)) :
    CappedLift (rows sem 1 (by decide) (by omega) hproper 2 hg
      (by decide) hA (by decide)) h := by
  have hCn : (C, n) ∈ Plan.gradedPlan D.plan := Plan.mem_gradedPlan.mpr ⟨hC, hn, hnC⟩
  have hC1 : (C, 1) ∈ Plan.gradedPlan D.plan :=
    Plan.mem_gradedPlan.mpr ⟨hC, (by decide : 0 < 1), (Nat.one_le_of_lt hn).trans hnC⟩
  have hCnot : ¬ A ⊆ C := fun ha => hCA (Finset.Subset.antisymm h.1 ha)
  have cover₂ (d : Cell D) : GradedLe (D.cell d) (L, 2) ∨ GradedLe (D.cell d) (R, 2) :=
    (hcover d).imp (fun hd => ⟨hd, hg d⟩) (fun hd => ⟨hd, hg d⟩)
  have cover₁ (d : Cell D) (hd : D.grade d ≤ 1) :
      GradedLe (D.cell d) (L, 1) ∨ GradedLe (D.cell d) (R, 1) :=
    (hcover d).imp (fun hs => ⟨hs, hd⟩) (fun hs => ⟨hs, hd⟩)
  have left₂ : CappedLift sem (show GradedLe (C, n) (L, 2) from ⟨hCL, hn2⟩) :=
    hold _ _ hCn (Plan.mem_gradedPlan.mpr ⟨hL, (by decide : 0 < 2), hLc⟩) hLA ⟨hCL, hn2⟩
  have left₁ : CappedLift sem (show GradedLe (C, 1) (L, 1) from ⟨hCL, le_rfl⟩) :=
    hold (C, 1) (L, 1) hC1 (Plan.mem_gradedPlan.mpr
      ⟨hL, (by decide : 0 < 1), (by decide : 1 ≤ 2).trans hLc⟩)
      hLA ⟨hCL, le_rfl⟩
  have right₂ := overlap_lift sem hold hR hRA hO (by decide : 0 < 2) hRc
  have right₁ := overlap_lift sem hold hR hRA hO (by decide : 0 < 1) (by omega)
  have inter (m : ℕ) (d : Cell D) (hl : GradedLe (D.cell d) (L, m))
      (hr : GradedLe (D.cell d) (R, m)) :
      GradedLe (D.cell d) (overlapTarget (L, m) (R, m)) := below_target_iff d |>.mpr ⟨hl, hr⟩
  intro p q γ hp hq hγ hag
  let e := CanonicalProperDomain.equiv sem 1 (by decide) (by omega) 2 (by decide) hA
    (C, n) hCnot
  have hp' := CanonicalProperDomain.pullback_respects sem 1 (by decide) (by omega) hproper
    2 hg (by decide) hA (by decide) hCnot hp
  have hncase : n = 1 ∨ n = 2 := by omega
  rcases hncase with rfl | rfl
  · obtain ⟨r, hr, hread, hcap⟩ := CanonicalLowerAllCaps.exists_lift sem hA hproper hg hfull₁
      hp' hq hγ (fun d => (hag (e d)).symm)
      cover₂ ⟨hCL, (by decide : 1 ≤ 2)⟩ target_le_left target_le_right (inter 2) left₂ right₂
      cover₁ ⟨hCL, le_rfl⟩ target_le_left target_le_right (inter 1) left₁ right₁ le_rfl le_rfl
    refine ⟨r, hr, hcap, fun d => ?_⟩
    have hh := hread (e.symm d)
    change r (CellScheme.below.mono h (e (e.symm d))) = p (e (e.symm d)) at hh
    simpa only [Equiv.apply_symm_apply] using hh
  · obtain ⟨r, hr, hread, hcap⟩ := CanonicalOriginalLift.exists_lift sem hA hproper hg le_rfl
      hfull₁ hfull₂ hp' hq hγ (fun d => (hag (e d)).symm)
      cover₂ ⟨hCL, le_rfl⟩ target_le_left target_le_right (inter 2) left₂ right₂ le_rfl le_rfl
      cover₁ ⟨hCL, le_rfl⟩ target_le_left target_le_right (inter 1) left₁ right₁ le_rfl le_rfl
    refine ⟨r, hr, hcap, fun d => ?_⟩
    have hh := hread (e.symm d)
    change r (CellScheme.below.mono h (e (e.symm d))) = p (e (e.symm d)) at hh
    simpa only [Equiv.apply_symm_apply] using hh

include hold in
/-- Whole-scheme bountifulness on the unchanged two-grade rows. The proper
input faces have room for grade two. Only their actual bountiful clauses,
grade-one/two owner incidences, and two-face geometry are premises.
This does not assert all-grade completeness, coding, or ordered installation. -/
theorem bountiful {L R : Finset ι}
    (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
    (hLc : 2 ≤ L.card) (hRc : 2 ≤ R.card) (hO : L ∩ R ∈ D.plan)
    (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 2 →
      ∃ d : Cell D, D.cell d = (C, i)) :
    (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (fun d => (data sem 1 (by decide) (by omega) hproper 2 hg
      (by decide) hA (by decide)).max_grade d) (by decide : 0 < 2)
  intro C B i hCi hBi hi hCB
  change (C, i) ∈ Plan.gradedPlan D.plan at hCi
  change (B, i) ∈ Plan.gradedPlan D.plan at hBi
  by_cases hBA : B = A
  · subst B
    by_cases hCA : C = A
    · subst C; exact lift_refl
    have hc := Plan.mem_gradedPlan.mp hCi
    have hfull₁ (hne : C.Nonempty) : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1) := by
      obtain ⟨c, he⟩ := hcomplete C hc.1 hCA 1 (by decide) (Finset.card_pos.mpr hne)
        (by decide)
      exact ⟨⟨c, by rw [he]; exact GradedLe.refl _⟩, he⟩
    have hfull₂ (hcard : 2 ≤ C.card) : ∃ c : D.below (C, 2), D.cell c.1 = (C, 2) := by
      obtain ⟨c, he⟩ := hcomplete C hc.1 hCA 2 (by decide) hcard le_rfl
      exact ⟨⟨c, by rw [he]; exact GradedLe.refl _⟩, he⟩
    have cells (d : Cell D) : D.scope d ⊆ L ∨ D.scope d ⊆ R :=
      hcover (D.scope d) (D.scope_mem_plan d) (hproper d)
    rcases hcover C hc.1 hCA with hl | hr
    · exact full_lift_left sem hA hproper hg hold hL hR hLA hRA hLc hRc hO cells
        hc.1 hCA hl hfull₁ hfull₂ hc.2.1 hi hc.2.2 ⟨hCB, le_rfl⟩
    · exact full_lift_left sem hA hproper hg hold hR hL hRA hLA hRc hLc
        (Finset.inter_comm L R ▸ hO) (fun d => (cells d).symm)
        hc.1 hCA hr hfull₁ hfull₂ hc.2.1 hi hc.2.2 ⟨hCB, le_rfl⟩
  · have hBnot : ¬ A ⊆ B := fun hb => hBA (Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hBi).1) hb)
    exact CanonicalProperDomain.lift sem 1 (by decide) (by omega) hproper 2 hg (by decide)
      hA (by decide) (I := (C, i)) (J := (B, i)) ⟨hCB, le_rfl⟩ hBnot
      (hold _ _ hCi hBi hBA ⟨hCB, le_rfl⟩)

end
end VaughtConjecture.Knight.CanonicalCoatomBountiful

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalPairLowerLifting
section _Consolidated_003

/-! # Actual two-grade restoration with higher proper owners retained

The lower carrier is the proved canonical two-grade output, not an assumed
future completion. Its arbitrary single-face lifts transport to the enlarged
carrier through grade two. This includes all controller coordinates and literal
top. No simultaneous prescription of independent old faces is asserted, and no
conclusion about the grade-three tail is inferred from the lower lift.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairLowerLifting
open Transform Value ExtOrd CanonicalPairBoundary CoatomBoundaryExtension AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j k : ℕ)
variable (hj : 0 < j) (hjA : j ≤ A.card) (hk : 0 < k) (hkA : k ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (hjk : j < k)

theorem transport_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 ≤ k)
    (hl : CappedLift (lowerRows sem j k hj hjA hk hkA hp hjk) h) :
    CappedLift (rows sem j k hj hjA hk hkA hp hjk) h := by
  let eI := GradeCutPairCarrier.belowEquiv D (firstProfiles sem j k) (secondProfiles sem k)
    j k hj hjA hk hkA I (h.2.trans hJ)
  let eJ := GradeCutPairCarrier.belowEquiv D (firstProfiles sem j k) (secondProfiles sem k)
    j k hj hjA hk hkA J hJ
  have respect (B : Finset ι × ℕ) (hB : B.2 ≤ k)
      (q : (scheme sem j k hj hjA hk hkA).below B → ExtOrd)
      (hq : RespectsSemanticsBelow (rows sem j k hj hjA hk hkA hp hjk) B q) :
      RespectsSemanticsBelow (lowerRows sem j k hj hjA hk hkA hp hjk) B
        (q ∘ GradeCutPairCarrier.belowEquiv D _ _ j k hj hjA hk hkA B hB) := by
    apply (GradeCutPairRows.lower_respects_iff D _ _ j k hj hjA hk hkA hp hjk.le sem _
      (overlap sem j k hj hjA hk hkA hp hjk) B hB _).mpr
    simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq
  have hm (d : (lower sem j k hj hjA hk hkA).below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  intro p q γ hpr hqr hγ hag
  obtain ⟨r, hr, hcap, hread⟩ := hl (p ∘ eI) (q ∘ eJ) γ
    (respect I (h.2.trans hJ) p hpr) (respect J hJ q hqr) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm,
    (GradeCutPairRows.lower_respects_iff D _ _ j k hj hjA hk hkA hp hjk.le sem _
      (overlap sem j k hj hjA hk hkA hp hjk) J hJ r).mp hr,
    fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have he : eJ.symm (CellScheme.below.mono h d) = CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, he, hread]
    exact congrArg p (eI.apply_symm_apply d)

include hk in
/-- Grade restriction obtains its proper-target clauses from the old schemes.
Nominal indices above the cut are handled at the effective grade, without
changing the external cap. -/
theorem cut_oldLifts (hold : CanonicalCoatomBountiful.OldLifts sem) :
    CanonicalCoatomBountiful.OldLifts (boundaryRows sem k) := by
  intro I J hI hJ hJA h
  apply EffectiveGradeLifting.lift (GradeCutBoundary.grade_bound D k) h
  apply CanonicalLowerLift.cut_lift (EffectiveGradeLifting.cut_le h) (min_le_right _ _)
  have mem (B : Finset ι × ℕ) (hB : B ∈ Plan.gradedPlan D.plan) :
      EffectiveGradeLifting.cut (K := k) B ∈ Plan.gradedPlan D.plan := by
    obtain ⟨hs, hi, hc⟩ := Plan.mem_gradedPlan.mp hB
    exact Plan.mem_gradedPlan.mpr ⟨hs, lt_min hi hk, (min_le_left _ _).trans hc⟩
  exact hold _ _ (mem I hI) (mem J hJ) hJA (EffectiveGradeLifting.cut_le h)

variable (hA : 2 ≤ A.card) (hold : CanonicalCoatomBountiful.OldLifts sem)
variable {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
variable (hLc : 2 ≤ L.card) (hRc : 2 ≤ R.card) (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
variable (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 2 →
  ∃ d : Cell D, D.cell d = (C, i))

include hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
/-- Bountifulness of the actual grade-one/two lower carrier is constructed
from the two old schemes' clauses even when their proper owners have grade three
or higher. All original occurrences through grade two are retained. -/
theorem lower_bountiful :
    (lowerRows sem 1 2 (by decide) ((by decide : 1 ≤ 2).trans hA)
      (by decide) hA hp (by decide)).IsBountiful := by
  apply CanonicalCoatomBountiful.bountiful (boundaryRows sem 2) hA
    (GradeCutBoundary.proper D 2 hp) (GradeCutBoundary.grade_bound D 2)
    (cut_oldLifts sem 2 (by decide) hold) hL hR hLA hRA hLc hRc hO hcover
  intro C hC hCA i hi hiC hi2
  obtain ⟨d, hd⟩ := hcomplete C hC hCA i hi hiC hi2
  have hg : D.grade d ≤ 2 := by change (D.cell d).2 ≤ 2; rw [hd]; exact hi2
  refine ⟨GradeCutBoundary.fromCell D 2 d hg, ?_⟩
  exact (congrArg D.cell (GradeCutBoundary.to_from D 2 d hg)).trans hd

include hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
/-- One arbitrary lawful prescribed face, one arbitrary lawful lower ambient,
and the original permitted cap. The conclusion preserves the entire auxiliary
vector through grade two; no conditions on a future grade-three row are inputs. -/
theorem lower_lift {I J : Finset ι × ℕ}
    (hI : I ∈ Plan.gradedPlan D.plan) (hJ : J ∈ Plan.gradedPlan D.plan)
    (h : GradedLe I J) (hJ2 : J.2 ≤ 2) :
    CappedLift (rows sem 1 2 (by decide) ((by decide : 1 ≤ 2).trans hA)
      (by decide) hA hp (by decide)) h := by
  apply transport_lift sem 1 2 (by decide) ((by decide : 1 ≤ 2).trans hA)
    (by decide) hA hp (by decide) h hJ2
  have hb := lower_bountiful sem hp hA hold hL hR hLA hRA hLc hRc hO hcover hcomplete
  by_cases he : I = J
  · subst J; exact lift_refl
  · exact hb I J hI hJ h he

end
end VaughtConjecture.Knight.CanonicalPairLowerLifting

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CanonicalProperOwnerLayer
section _Consolidated_004

/-! # An active upper layer retaining proper owners of its own grade

The lower pair is constructed over the grade-two cut and spliced with all old
proper owners. The new upper sources are its supported selected sections, at
one fixed outer grid and ceiling. No arbitrary positive continuation of a
lower physical section is required.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalProperOwnerLayer
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding PairedSlotComparison
open SharpWitnessComposition
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ) (h2k : 2 < k) (hkA : k ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ k)

abbrev two_le := h2k.le.trans hkA
abbrev one_le := (by decide : 1 ≤ 2).trans (two_le k h2k hkA)
abbrev lowerScheme := CanonicalPairBoundary.scheme sem 1 2 (by decide)
  (one_le k h2k hkA) (by decide) (two_le k h2k hkA)
abbrev lowerSem := CanonicalPairBoundary.rows sem 1 2 (by decide)
  (one_le k h2k hkA) (by decide) (two_le k h2k hkA) hp (by decide)
abbrev boundaryCell := CanonicalPairBoundary.old sem 1 2 (by decide)
  (one_le k h2k hkA) (by decide) (two_le k h2k hkA)
abbrev Profile := CanonicalFieldLayer.Profile sem k (Cell D) id
abbrev grid := sourceGrid k (Fintype.card (Cell D))
abbrev ceiling := PairedBoundarySections.ceiling (D := D) k

include hg in
theorem lower_grade (d : Cell (lowerScheme sem k h2k hkA)) :
    (lowerScheme sem k h2k hkA).grade d ≤ k := by
  obtain ⟨x, rfl⟩ := (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le k h2k hkA) (by decide) (two_le k h2k hkA)).surjective d
  change (lowerScheme sem k h2k hkA).grade (GradeCutPairCarrier.cell _ _ _ _ _ _ _ _ _ x) ≤ k
  rw [CellScheme.grade, GradeCutPairCarrier.cell_idx]
  rcases x with (c | q) | q
  · exact hg c
  · exact (by decide : 1 ≤ 2).trans h2k.le
  · exact h2k.le

include hp in
theorem separated (d : Cell (lowerScheme sem k h2k hkA)) :
    ¬ GradedLe (A, k) ((lowerScheme sem k h2k hkA).cell d) := by
  obtain ⟨x, rfl⟩ := (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
    (one_le k h2k hkA) (by decide) (two_le k h2k hkA)).surjective d
  change ¬ GradedLe (A, k)
    ((lowerScheme sem k h2k hkA).cell (GradeCutPairCarrier.cell _ _ _ _ _ _ _ _ _ x))
  rw [GradeCutPairCarrier.cell_idx]
  rcases x with (c | q) | q
  · exact fun h => GradeCutLayerRows.proper_scope D hp c h.1
  · exact fun h => (not_le_of_gt ((by decide : 1 < 2).trans h2k)) h.2
  · exact fun h => (not_le_of_gt h2k) h.2

abbrev lowerSection (q : Profile sem k) :=
  CanonicalPairBoundary.sectionOf sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) q.property.1 q.property.2.2
    (grid (D := D) k) (ceiling (D := D) k)

theorem lower_lawful (q : Profile sem k) :
    RespectsSemantics (lowerSem sem k h2k hkA hp) (lowerSection sem k h2k hkA hp q) :=
  CanonicalPairBoundary.section_lawful sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) q.property.1 q.property.2.2
    (fun _ hh => selfVis_mono (sourceGrid_visible hh) h2k.le)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) h2k.le)

theorem lower_bound (q : Profile sem k) (d : Cell (lowerScheme sem k h2k hkA)) :
    lowerSection sem k h2k hkA hp q d ≤ ceiling (D := D) k :=
  CanonicalPairBoundary.section_bound sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) q.property.1 q.property.2.2
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) h2k.le)
    (CanonicalFieldLayer.profile_bound sem k (Cell D) id q) d

theorem lower_supported (q : Profile sem k) (d : Cell (lowerScheme sem k h2k hkA)) :
    OrbitPrefixSupport.Supported k (grid (D := D) k : Set ExtOrd) q.val
      (lowerSection sem k h2k hkA hp q d) :=
  CanonicalPairBoundary.section_supported sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) q.property.1 q.property.2.2
    h2k.le (sourceGrid_endpoint le_rfl) d

theorem lower_agreement (p q : Profile sem k) {h : ExtOrd}
    (hh : h ∈ grid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (lowerSection sem k h2k hkA hp p) (lowerSection sem k h2k hkA hp q) h :=
  CanonicalPairBoundary.section_agreement sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) p.property.1 p.property.2.2
    q.property.1 q.property.2.2
    (fun _ hz => selfVis_mono (sourceGrid_visible hz) h2k.le)
    (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) h2k.le)
    hh (PairedBoundarySections.grid_bound k hh) hag

abbrev positive := (by decide : 0 < 2).trans h2k
abbrev scheme := SourceLayerCarrier.scheme (lowerScheme sem k h2k hkA)
  (Profile sem k) k (positive k h2k) hkA
abbrev old (d : Cell (lowerScheme sem k h2k hkA)) :=
  SourceLayerCarrier.toCell (lowerScheme sem k h2k hkA) (Profile sem k)
    k (positive k h2k) hkA (.inl d)
abbrev controller := SourceLayerCarrier.controller (lowerScheme sem k h2k hkA)
  (Profile sem k) k (positive k h2k) hkA
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv (lowerScheme sem k h2k hkA)
  (Profile sem k) k (positive k h2k) hkA (separated sem k h2k hkA hp)
abbrev controllerEquiv := SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem k h2k hkA)
  (Profile sem k) k (positive k h2k) hkA (separated sem k h2k hkA hp)
abbrev member := (controllerEquiv sem k h2k hkA hp).symm

theorem member_controller (q : Profile sem k) :
    member sem k h2k hkA hp (controller sem k h2k hkA q) = q :=
  (controllerEquiv sem k h2k hkA hp).symm_apply_apply q

def lower (q : Profile sem k) (d : Cell (scheme sem k h2k hkA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (lowerScheme sem k h2k hkA) (Profile sem k)
      k (positive k h2k) hkA d with
  | .inl x => lowerSection sem k h2k hkA hp q x
  | .inr _ => ⊥

theorem lower_old (q : Profile sem k) (d : Cell (lowerScheme sem k h2k hkA)) :
    lower sem k h2k hkA hp q (old sem k h2k hkA d) = lowerSection sem k h2k hkA hp q d := by
  simp only [lower, old, SourceLayerCarrier.toOcc_toCell]

def data : SourcePrefixLayer.Data (scheme sem k h2k hkA) k (Cell D) where
  base := SeparatedSourceLayerCarrier.base (lowerScheme sem k h2k hkA) (Profile sem k)
    k (positive k h2k) hkA (separated sem k h2k hkA hp) (lowerSem sem k h2k hkA hp)
  max_grade d := by
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases SourceLayerCarrier.toOcc (lowerScheme sem k h2k hkA) (Profile sem k)
        k (positive k h2k) hkA d with
    | inl x => exact lower_grade sem k h2k hkA hg x
    | inr q => exact le_rfl
  grid := grid (D := D) k
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling (D := D) k
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := PairedBoundarySections.grid_bound k hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem k h2k hkA hp c).val
  lower c := lower sem k h2k hkA hp (member sem k h2k hkA hp c)
  lower_bound c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA d hd
    rw [lower_old]
    exact lower_bound sem k h2k hkA hp _ x
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA (separated sem k h2k hkA hp)
      (lowerSem sem k h2k hkA hp) x _).mpr
    change RespectsSemanticsBelow (lowerSem sem k h2k hkA hp) _
      (fun d => lower sem k h2k hkA hp _ (old sem k h2k hkA d.1))
    simpa only [lower_old] using (lower_lawful sem k h2k hkA hp _).toBelow _
  grid_agreement p q h hh hag d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA d hd
    simpa only [lower_old] using lower_agreement sem k h2k hkA hp _ _ hh hag x

abbrev rows := (data sem k h2k hkA hp hg).rows
abbrev source (q : Profile sem k) :=
  (data sem k h2k hkA hp hg).profile (controller sem k h2k hkA q)
abbrev boundary (d : Cell D) := old sem k h2k hkA (boundaryCell sem k h2k hkA d)

theorem boundary_index (d : Cell D) :
    (scheme sem k h2k hkA).cell (boundary sem k h2k hkA d) = D.cell d :=
  (SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl _)).trans
    (GradeCutPairCarrier.cell_idx _ _ _ _ _ _ _ _ _ (.inl (.inl d)))

theorem source_lower (q : Profile sem k) (d : Cell (lowerScheme sem k h2k hkA)) :
    source sem k h2k hkA hp hg q (old sem k h2k hkA d) =
      lowerSection sem k h2k hkA hp q d := by
  rw [source, SourcePrefixLayer.Data.profile_old _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separated sem k h2k hkA hp) d)]
  change lower sem k h2k hkA hp
    (member sem k h2k hkA hp (controller sem k h2k hkA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : Profile sem k) (d : Cell D) :
    source sem k h2k hkA hp hg q (boundary sem k h2k hkA d) = q.val d := by
  rw [source_lower]
  exact CanonicalPairBoundary.section_old sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) q.property.1 q.property.2.2 d

theorem inherited_row (c : Cell (lowerScheme sem k h2k hkA))
    (d : (lowerScheme sem k h2k hkA).below ((lowerScheme sem k h2k hkA).cell c)) :
    (rows sem k h2k hkA hp hg).E (old sem k h2k hkA c)
      (ownerEquiv sem k h2k hkA hp c d) = (lowerSem sem k h2k hkA hp).E c d := by
  rw [SourcePrefixLayer.Data.row_old _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ (separated sem k h2k hkA hp) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem source_lawful (q : Profile sem k) :
    RespectsSemantics (rows sem k h2k hkA hp hg) (source sem k h2k hkA hp hg q) :=
  (data sem k h2k hkA hp hg).profile_respects _

theorem source_agreement (p q : Profile sem k) {h : ExtOrd}
    (hh : h ∈ grid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (source sem k h2k hkA hp hg p) (source sem k h2k hkA hp hg q) h := by
  apply (data sem k h2k hkA hp hg).profile_prefix hh
  change Agree (member sem k h2k hkA hp (controller sem k h2k hkA p)).val
    (member sem k h2k hkA hp (controller sem k h2k hkA q)).val h
  simpa only [member_controller] using hag

theorem source_supported (q : Profile sem k) (d : Cell (scheme sem k h2k hkA)) :
    OrbitPrefixSupport.Supported k (grid (D := D) k : Set ExtOrd) q.val
      (source sem k h2k hkA hp hg q d) := by
  by_cases hd : (scheme sem k h2k hkA).cell d = (A, k)
  · exact Or.inr (Or.inl (by
      change (data sem k h2k hkA hp hg).profile _ d ∈ _
      rw [show d = (⟨d, hd⟩ : SourcePrefixLayer.Controller _ k).1 from rfl,
        SourcePrefixLayer.Data.profile_new]
      exact cut_mem (sourceGrid_bot _ _) _ _))
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA d hd
    rw [source_lower]
    exact lower_supported sem k h2k hkA hp q x

theorem source_short (q : Profile sem k) (d : Cell (scheme sem k h2k hkA)) :
    Short k (source sem k h2k hkA hp hg q d) :=
  PairedCoupledSections.supported_short (fun _ hh => PairedBoundarySections.grid_short k hh)
    (CanonicalFieldLayer.profile_short sem k (Cell D) id q)
    (source_supported sem k h2k hkA hp hg q d)

theorem consistent (hs : sem.IsConsistent) : (rows sem k h2k hkA hp hg).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
    (Profile sem k) k (positive k h2k) hkA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem k h2k hkA)
    (Profile sem k) k (positive k h2k) hkA (separated sem k h2k hkA hp)
    (lowerSem sem k h2k hkA hp) x _).mpr
  have he : (data sem k h2k hkA hp hg).base.E (old sem k h2k hkA x) ∘
      ownerEquiv sem k h2k hkA hp x = (lowerSem sem k h2k hkA hp).E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact CanonicalPairBoundary.consistent sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) hs x

end
end VaughtConjecture.Knight.CanonicalProperOwnerLayer

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CanonicalProperOwnerAmbient
section _Consolidated_005

/-! # Arbitrary ambients on the proper-owner three-layer carrier

Availability on the new canonical rows chooses an actual canonical upper source
profile. Its clipped locality
witness reads the complete ambient cap vector, including all three controller
layers. No hypothesis identifies the ambient with a constructed section.
The first reaching grid cut is produced, but prescribed-owner retuning at
that cut is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalProperOwnerAmbient

open Transform Value ExtOrd SourcePrefixRows CanonicalProperOwnerLayer
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ) (h2k : 2 < k) (hkA : k ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ k)

private def seed : CanonicalFieldLayer.Profile sem k (Cell D) id :=
  CanonicalFieldLayer.encode sem k (Cell D) id hg (p := fun _ => ⊥)
    (RespectsSemantics.bot sem) (fun _ => bot_ne_top)

abbrev target := (scheme sem k h2k hkA).below (A, k)

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem k h2k hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem k h2k hkA hproper hg) (A, k) q)
    (d : target sem k h2k hkA)
    (hd : (scheme sem k h2k hkA).grade d.1 = k)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : CanonicalFieldLayer.Profile sem k (Cell D) id) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
      Witness (gTop k) τ ∧ (∀ x, τ x ≤ γ) ∧
      τ (ceiling (D := D) k) = γ ∧
      h ∈ grid (D := D) k ∧ SelfVis k h ∧ ⊥ < h ∧
      h ≤ ceiling (D := D) k ∧ τ h = γ ∧
      (∀ z ∈ grid (D := D) k, z < h → τ z < γ) ∧
      (∀ x : target sem k h2k hkA,
        τ (source sem k h2k hkA hproper hg a x.1) = min (q x) γ) ∧
      RespectsSemanticsBelow (rows sem k h2k hkA hproper hg) (A, k)
        (fun x => τ (source sem k h2k hkA hproper hg a x.1)) := by
  let F := data sem k h2k hkA hproper hg
  obtain ⟨c, τ, _, hτ, hbound, hC, hread⟩ := SourcePrefixAmbient.exists_active_source F
    (controller sem k h2k hkA (seed sem k hg)) hq d hd hγ hactive
  let a := member sem k h2k hkA hproper c
  have ha : controller sem k h2k hkA a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem k h2k hkA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k (positive k h2k) hkA
      (separated sem k h2k hkA hproper)).apply_symm_apply c
  have hr (x : target sem k h2k hkA) :
      τ (source sem k h2k hkA hproper hg a x.1) = min (q x) γ := by
    change τ (F.profile (controller sem k h2k hkA a) x.1) = _
    rw [ha]
    exact hread x
  obtain ⟨h, hh, hv, hp, hc, he, hm⟩ :=
    SourcePrefixAmbient.exists_first_cut F hτ hb hbound hC
  refine ⟨a, τ, h, hτ, hbound, hC, hh, hv, hp, hc, he, hm, hr, ?_⟩
  have hf : (fun x : target sem k h2k hkA =>
      τ (source sem k h2k hkA hproper hg a x.1)) =
      (fun x => min (q x) γ) := funext hr
  rw [hf]
  exact hq.cap hγ

/-- Cap agreement with a prescribed owner above the cap supplies activation.
This uses the actual inclusion of the prescribed lower domain. -/
theorem prescribed_owner_active {CI : Finset ι × ℕ} (hCI : GradedLe CI (A, k))
    {p : (scheme sem k h2k hkA).below CI → ExtOrd}
    {q : target sem k h2k hkA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ x : (scheme sem k h2k hkA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (scheme sem k h2k hkA).below CI) (hp : γ < p d) :
    γ ≤ q ⟨d.1, d.2.trans hCI⟩ :=
  (AmbientGradeCharts.cap_reaches_iff (hag d)).mp hp.le

/-- The active prescribed-high branch of Plan 29 supplies its capped ambient
normal form without a chosen controller, chosen witness, or ambient completion.
Only the CAPPED prescription is recovered; literal restoration above the cap
is the separate alignment problem. -/
theorem exists_source_of_prescribed_owner {CI : Finset ι × ℕ}
    (hCI : GradedLe CI (A, k))
    {p : (scheme sem k h2k hkA).below CI → ExtOrd}
    {q : target sem k h2k hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem k h2k hkA hproper hg) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥)
    (hag : ∀ x : (scheme sem k h2k hkA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (scheme sem k h2k hkA).below CI)
    (hd : (scheme sem k h2k hkA).grade d.1 = k) (hp : γ < p d) :
    ∃ (a : CanonicalFieldLayer.Profile sem k (Cell D) id) (τ : ExtOrd → ExtOrd),
      Witness (gTop k) τ ∧ (∀ x, τ x ≤ γ) ∧
      (∀ x : target sem k h2k hkA,
        τ (source sem k h2k hkA hproper hg a x.1) = min (q x) γ) ∧
      (∀ x : (scheme sem k h2k hkA).below CI,
        τ (source sem k h2k hkA hproper hg a x.1) = min (p x) γ) ∧
      RespectsSemanticsBelow (rows sem k h2k hkA hproper hg) (A, k)
        (fun x => τ (source sem k h2k hkA hproper hg a x.1)) := by
  have hactive := prescribed_owner_active sem k h2k hkA hCI hag d hp
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hr, hl⟩ :=
    exists_capped_source sem k h2k hkA hproper hg hq
      ⟨d.1, d.2.trans hCI⟩ hd hγ hb hactive
  refine ⟨a, τ, hτ, hbound, hr, ?_, hl⟩
  intro x
  exact (hr ⟨x.1, x.2.trans hCI⟩).trans (hag x).symm

end
end VaughtConjecture.Knight.CanonicalProperOwnerAmbient

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CanonicalProperOwnerLower
section _Consolidated_006

/-! # The retained pair supplies actual lower restoration

The new upper row is absent from every grade-two target. Its lower lift is
therefore the proved two-grade lift transported across literal rows. Proper
original faces retain their exact local semantics, including long rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalProperOwnerLower
open Transform Value ExtOrd CanonicalProperOwnerLayer CoatomBoundaryExtension
open AmalgamationPlan
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ) (h2k : 2 < k) (hkA : k ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ k)

abbrev equiv (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, k) J) :=
  HighLayerBountiful.equiv (lowerScheme sem k h2k hkA) (Profile sem k)
    k (positive k h2k) hkA J hJ

theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, k) J)
    (p : (lowerScheme sem k h2k hkA).below J → ExtOrd) :
    RespectsSemanticsBelow (lowerSem sem k h2k hkA hp) J p ↔
      RespectsSemanticsBelow (rows sem k h2k hkA hp hg) J
        (p ∘ (equiv sem k h2k hkA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv sem k h2k hkA J hJ)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell
      (lowerScheme sem k h2k hkA) (Profile sem k) k (positive k h2k) hkA J hJ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, equiv, HighLayerBountiful.equiv_cell]
  · exact (inherited_row sem k h2k hkA hp hg b.1 d).symm

theorem pullback_respects {J : Finset ι × ℕ} (hJ : ¬ GradedLe (A, k) J)
    {q : (scheme sem k h2k hkA).below J → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem k h2k hkA hp hg) J q) :
    RespectsSemanticsBelow (lowerSem sem k h2k hkA hp) J
      (q ∘ equiv sem k h2k hkA J hJ) := by
  apply (respects_iff sem k h2k hkA hp hg J hJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

theorem transport_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, k) J) (hb : CappedLift (lowerSem sem k h2k hkA hp) h) :
    CappedLift (rows sem k h2k hkA hp hg) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ GradedLe (A, k) I := fun hI => hJ (hI.trans h)
  let eI := equiv sem k h2k hkA I hI
  let eJ := equiv sem k h2k hkA J hJ
  have hm (d : (lowerScheme sem k h2k hkA).below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hb (p ∘ eI) (q ∘ eJ) γ
    (pullback_respects sem k h2k hkA hp hg hI hpr)
    (pullback_respects sem k h2k hkA hp hg hJ hqr) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm,
    (respects_iff sem k h2k hkA hp hg J hJ r).mp hr, fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

def properEquiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :
    D.below J ≃ (scheme sem k h2k hkA).below J :=
  (GradeCutPairCarrier.properEquiv D
    (CanonicalPairBoundary.firstProfiles sem 1 2) (CanonicalPairBoundary.secondProfiles sem 2)
    1 2 (by decide) (one_le k h2k hkA) (by decide) (two_le k h2k hkA) J hJ).trans
    (equiv sem k h2k hkA J (fun h => hJ h.1))

theorem proper_respects_iff (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow (rows sem k h2k hkA hp hg) J
        (p ∘ (properEquiv sem k h2k hkA J hJ).symm) := by
  exact (GradeCutPairRows.proper_respects_iff D _ _ 1 2 (by decide)
    (one_le k h2k hkA) (by decide) (two_le k h2k hkA) hp (by decide) sem
    (CanonicalPairBoundary.lowerRows sem 1 2 (by decide) (one_le k h2k hkA)
      (by decide) (two_le k h2k hkA) hp (by decide)) J hJ p).trans
    (respects_iff sem k h2k hkA hp hg J (fun h => hJ h.1) _)

variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
variable (hLc : 2 ≤ L.card) (hRc : 2 ≤ R.card) (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
variable (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 2 →
  ∃ d : Cell D, D.cell d = (C, i))

include hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
/-- Arbitrary lower prescriptions and ambients, with every actual auxiliary
cap retained. The lower carrier's lifting is proved from old-face clauses. -/
theorem lower_lift {I J : Finset ι × ℕ}
    (hI : I ∈ Plan.gradedPlan D.plan) (hJ : J ∈ Plan.gradedPlan D.plan)
    (h : GradedLe I J) (hJ2 : J.2 ≤ 2) :
    CappedLift (rows sem k h2k hkA hp hg) h := by
  apply transport_lift sem k h2k hkA hp hg h
    (fun hnew => (not_le_of_gt h2k) (hnew.2.trans hJ2))
  exact CanonicalPairLowerLifting.lower_lift sem hp (two_le k h2k hkA) hold
    hL hR hLA hRA hLc hRc hO hcover hcomplete hI hJ h hJ2

end
end VaughtConjecture.Knight.CanonicalProperOwnerLower

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CanonicalProperOwnerPrefix
section _Consolidated_007

/-! # Source-prefix completion on the proper-owner upper carrier

A lawful proper old-boundary repair agreeing with a canonical source at a
positive source-grid cut extends over all three controller layers. Normalization,
the supported inverse, output lawfulness and every auxiliary source cap are
constructed here. This is source-prefix completion, not yet decoding against
an arbitrary ambient at an unrelated external cap.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalProperOwnerPrefix
open Transform Value ExtOrd SourcePrefixRows CanonicalProperOwnerLayer
open CanonicalPairedInverse PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ) (h2k : 2 < k) (hkA : k ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ k)

/-- No supported inverse, coded completion, or output lawfulness is assumed.
The proper repaired old boundary is the input produced by ordinary old-face
amalgamation. Every actual controller coordinate retains its source cap. -/
theorem exists_section
    (a : CanonicalFieldLayer.Profile sem k (Cell D) id)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val d) (CanonicalPairedInverse.grid k B) =
      min (p d) (CanonicalPairedInverse.grid k B)) :
    ∃ r : Cell (scheme sem k h2k hkA) → ExtOrd,
      RespectsSemantics (rows sem k h2k hkA hproper hg) r ∧
      (∀ d, r (boundary sem k h2k hkA d) = p d) ∧
      (∀ d, min (r d) (CanonicalPairedInverse.grid k B) =
        min (source sem k h2k hkA hproper hg a d) (CanonicalPairedInverse.grid k B)) := by
  let F := data sem k h2k hkA hproper hg
  let b := CanonicalFieldLayer.encode sem k (Cell D) id hg hp ht
  have hb : ∀ d, min (b.val d) (CanonicalPairedInverse.grid k B) =
      min (a.val d) (CanonicalPairedInverse.grid k B) :=
    CanonicalPairedProfiles.normalize_cap (Cell D) k a.property.2 hag
  have hgrid : CanonicalPairedInverse.grid k B ∈ CanonicalProperOwnerLayer.grid (D := D) k :=
    PairedSlotComparison.sourceGrid_endpoint hB
  have hsource := source_agreement sem k h2k hkA hproper hg
    b a hgrid hb
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    CanonicalPairedInverse.exists_supported_inverse a.property.2 ht hag
  have hfixGrid : ∀ z ∈ CanonicalProperOwnerLayer.grid (D := D) k,
      z < CanonicalPairedInverse.grid k B → κ z = z := by
    classical
    intro z hz hzB
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hw.bot
    · obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hz
      apply hfix n
      by_contra hn
      have hBn : B ≤ n := Nat.le_of_not_gt hn
      have he : CanonicalPairedInverse.grid k B ≤ CanonicalPairedInverse.grid k n :=
        ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
      exact (not_le_of_gt hzB) he
  have hfixBoundary : ∀ d, a.val d < CanonicalPairedInverse.grid k B → κ (a.val d) = a.val d := by
    intro d hd
    have hba : a.val d = b.val d := eq_of_cap_eq_lt (hb d).symm hd
    have hpa : a.val d = p d := eq_of_cap_eq_lt (hag d) hd
    calc
      κ (a.val d) = κ (b.val d) := congrArg κ hba
      _ = p d := hread d
      _ = a.val d := hpa.symm
  have hguard : CanonicalPairedInverse.grid k B ≤ gTop k k := by
    rw [gTop_of_le le_rfl]
    exact le_top
  have hcaps := OrbitPrefixSupport.decode_agree hw (grid_visible k B) hguard hreach
    hfixGrid hfixBoundary (source_supported sem k h2k hkA hproper hg a)
    hsource
  have hpos : CanonicalPairedInverse.grid k B ≠ ⊥ := ofOrd_ne_bot _
  have hwhole := SharpWitnessComposition.map_respects_of_positive_cap_agreement
    ((F.profile_respects (controller sem k h2k hkA b)).toBelow (A, k))
    ((F.profile_respects (controller sem k h2k hkA a)).toBelow (A, k))
    (fun d => F.max_grade d.1) (SharpWitnessComposition.boundedMap_of_witness hw)
    hpos (fun d => hcaps d.1)
  refine ⟨fun d => κ (source sem k h2k hkA hproper hg b d),
    hwhole.toRespects (fun d => ⟨(scheme sem k h2k hkA).isPlan.subset_of_mem
      ((scheme sem k h2k hkA).scope_mem_plan d), F.max_grade d⟩), ?_, hcaps⟩
  intro d
  dsimp only
  rw [source_boundary]
  exact hread d

end
end VaughtConjecture.Knight.CanonicalProperOwnerPrefix

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CanonicalProperOwnerLift
section _Consolidated_008

/-! # An arbitrary-ambient active-owner lift on the canonical carrier

Availability constructs the ambient source; owner locality constructs alignment;
the two old faces construct a boundary completion. A finite clipping ceiling
makes that coded boundary proper without changing its prescription or source
caps. The canonical supported-prefix operator extends it over ALL THREE controller
layers, then retuned decoding preserves every original ambient cap.

The conclusion reads the prescribed face capped at its owner. Literal readback
therefore follows when that owner dominates the face. Prescribed grade-one/two
values above that owner require lower restoration on the retained pair.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalProperOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CanonicalProperOwnerLayer
open CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ) (h2k : 2 < k) (hkA : k ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ k)

abbrev oldTarget (d : Cell D) : CanonicalProperOwnerAmbient.target sem k h2k hkA :=
  SourcePrefixAmbient.occurrence (data sem k h2k hkA hproper hg)
    (boundary sem k h2k hkA d)

theorem oldTarget_grade (d : Cell D) :
    (scheme sem k h2k hkA).grade
      (oldTarget sem k h2k hkA hproper hg d).1 = D.grade d :=
  congrArg Prod.snd (boundary_index sem k h2k hkA d)

theorem exists_owner_capped_lift (c : Cell D) (hc : D.grade c = k)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {q : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem k h2k hkA hproper hg) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (D.cell c), min (p e) γ =
      min (q (oldTarget sem k h2k hkA hproper hg e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ k) (hV : V.2 ≤ k) :
    ∃ r : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem k h2k hkA hproper hg) (A, k) r ∧
      (∀ e : D.below (D.cell c),
        r (oldTarget sem k h2k hkA hproper hg e.1) =
          min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite (D.below (D.cell c))
  subst k
  let F := data sem (D.grade c) h2k hkA hproper hg
  let M := p ⟨c, GradedLe.refl _⟩
  let pp : D.below (D.cell c) → ExtOrd := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem (D.grade c) h2k hkA hproper hg c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hambient, _⟩ :=
    CanonicalProperOwnerAmbient.exists_capped_source sem (D.grade c) h2k hkA hproper hg hq
      (oldTarget sem (D.grade c) h2k hkA hproper hg c)
      (oldTarget_grade sem (D.grade c) h2k hkA hproper hg c) hγ hγb hactive
  have hface (e : D.below (D.cell c)) : τ (a.val e.1) = min (p e) γ := by
    have he := hambient (oldTarget sem (D.grade c) h2k hkA hproper hg e.1)
    change τ (source sem (D.grade c) h2k hkA hproper hg a
      (boundary sem (D.grade c) h2k hkA e.1)) = _ at he
    rw [source_boundary] at he
    exact he.trans (hag e).symm
  obtain ⟨h, ρ, δ, u, hhpos, hvis, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ :=
    CanonicalOwnerBoundary.exists_completion c a.property.2 id a.property.1 hp
      hcover hcU hOU hOV hinter hleft hright hU hV hτ hγ
      (bot_lt_iff_ne_bot.mpr hγb) hbound hface hpc
  let tail := 2 * Fintype.card (Cell D) + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := ofOrd (Ordinal.omega0 * (T + 1 : ℕ) + D.grade c)
  have hC : SelfVis (D.grade c) C := CanonicalPairedInverse.grid_visible _ _
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp [T]; omega) le_self_add))
  have hfC (e : D.below (D.cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val e.1) pp (D.grade c) tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S (D.grade c) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp [T]; omega)) n).le.trans le_self_add)
  let v : Cell D → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics sem v :=
    ((hu.toBelow (A, D.grade c)).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell D) : min (v d) h = min (a.val d) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalProperOwnerPrefix.exists_section
    sem (D.grade c) h2k hkA hproper hg a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h = min (source sem (D.grade c) h2k hkA hproper hg a d) h := by
    rw [hBeq]
    exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem (D.grade c) h2k hkA hproper hg a d.1)
    pp (fun e => oldTarget sem (D.grade c) h2k hkA hproper hg e.1)
    ((F.profile_respects (controller sem (D.grade c) h2k hkA a)).toBelow _)
    (hw.toBelow _) hq (fun d => F.max_grade d.1) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem (D.grade c) h2k hkA hproper hg a d.1)).trans
      ((min_eq_left (hbound _)).trans (hambient d))
  · intro e
    change min (pp e) δ = min (ρ (source sem (D.grade c) h2k hkA hproper hg a
      (boundary sem (D.grade c) h2k hkA e.1))) δ
    rw [source_boundary]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem (D.grade c) h2k hkA hproper hg a d.1) ∘
        fun e : D.below (D.cell c) => oldTarget sem (D.grade c) h2k hkA hproper hg e.1) =
        fun e => a.val e.1 := by
      funext e
      exact source_boundary sem (D.grade c) h2k hkA hproper hg a e.1
    rw [hs]
    change w (boundary sem (D.grade c) h2k hkA e.1) = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]
    rfl

/-- A genuine original-cap lift for arbitrary lawful ambients, when the
prescribed owner dominates its face. The domination is explicit, not claimed
to follow from arbitrary lower-grade legality. No alignment or completion is
an input. Literal top on the prescribed face is allowed. -/
theorem exists_lift (c : Cell D) (hc : D.grade c = k)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hdom : ∀ e, p e ≤ p ⟨c, GradedLe.refl _⟩)
    {q : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem k h2k hkA hproper hg) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (D.cell c), min (p e) γ =
      min (q (oldTarget sem k h2k hkA hproper hg e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ k) (hV : V.2 ≤ k) :
    ∃ r : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem k h2k hkA hproper hg) (A, k) r ∧
      (∀ e : D.below (D.cell c),
        r (oldTarget sem k h2k hkA hproper hg e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := exists_owner_capped_lift sem k h2k hkA hproper hg c hc
    hp hq hγ hγb hag hpc hcover hcU hOU hOV hinter hleft hright hU hV
  exact ⟨r, hr, fun e => (hread e).trans (min_eq_left (hdom e)), hcap⟩

end
end VaughtConjecture.Knight.CanonicalProperOwnerLift

end

end _Consolidated_008
