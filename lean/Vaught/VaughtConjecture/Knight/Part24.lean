/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part17
public import VaughtConjecture.Knight.Part20
public import VaughtConjecture.Knight.Part21
public import VaughtConjecture.Knight.Part22
public import VaughtConjecture.Knight.Part23

/-!
# `VaughtConjecture.Knight.Part24`

Consolidated from 29 module(s) to reduce build overhead.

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

-- Source: VaughtConjecture.Knight.CanonicalProperOwnerSections
section _Consolidated_009

/-! # Independent section supply through the three canonical layers

Full-controller rows are short at their own grades; proper long rows are
retained literally. Decoding can therefore reconstruct an arbitrary lawful
old boundary, including top, without any positive-cap lifting assumption.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalProperOwnerSections
open Transform Value ExtOrd CanonicalProperOwnerLayer CanonicalProperOwnerLift
open SharpWitnessComposition CoatomBoundaryExtension PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ) (h2k : 2 < k) (hkA : k ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ k)

theorem lower_full_short (c : Cell (lowerScheme sem k h2k hkA))
    (hc : (lowerScheme sem k h2k hkA).scope c = A)
    (d : (lowerScheme sem k h2k hkA).below ((lowerScheme sem k h2k hkA).cell c)) :
    Short ((lowerScheme sem k h2k hkA).grade c) ((lowerSem sem k h2k hkA hp).E c d) := by
  have hc2 : (lowerScheme sem k h2k hkA).grade c ≤ 2 := by
    obtain ⟨x, rfl⟩ := (GradeCutPairCarrier.occEquiv D _ _ 1 2 (by decide)
      (one_le k h2k hkA) (by decide) (two_le k h2k hkA)).surjective c
    change (lowerScheme sem k h2k hkA).grade (GradeCutPairCarrier.cell _ _ _ _ _ _ _ _ _ x) ≤ 2
    change ((lowerScheme sem k h2k hkA).cell
      (GradeCutPairCarrier.cell _ _ _ _ _ _ _ _ _ x)).1 = A at hc
    rw [GradeCutPairCarrier.cell_idx] at hc
    rw [CellScheme.grade, GradeCutPairCarrier.cell_idx]
    rcases x with (c | q) | q
    · exact (hp c hc).elim
    · exact (by decide : 1 ≤ 2)
    · exact le_rfl
  obtain ⟨a, rfl⟩ := GradeCutPairCarrier.exhaustive D _ _ 1 2 (by decide)
    (one_le k h2k hkA) (by decide) (two_le k h2k hkA) c hc2
  obtain ⟨e, rfl⟩ := (GradeCutPairCarrier.belowEquiv D _ _ 1 2 (by decide)
    (one_le k h2k hkA) (by decide) (two_le k h2k hkA) _ hc2).surjective d
  have he := CanonicalPairBoundary.lower_row sem 1 2 (by decide) (one_le k h2k hkA)
    (by decide) (two_le k h2k hkA) hp (by decide) a
    ⟨e.1, by simpa only [GradeCutPairCarrier.embed_index] using e.2⟩
  have hv := CanonicalMixedGradeLayers.full_source_short
    (CanonicalPairBoundary.boundaryRows sem 2) 1 (by decide) (one_le k h2k hkA)
    (GradeCutBoundary.proper D 2 hp) 2 (GradeCutBoundary.grade_bound D 2)
    (by decide) (two_le k h2k hkA) (by decide) a
    (by simpa only [CellScheme.scope, GradeCutPairCarrier.embed_index] using hc)
    ⟨e.1, by simpa only [GradeCutPairCarrier.embed_index] using e.2⟩
  rw [← he] at hv
  exact (congrArg (fun i => Short i _) (congrArg Prod.snd
    (GradeCutPairCarrier.embed_index D _ _ 1 2 (by decide) (one_le k h2k hkA)
      (by decide) (two_le k h2k hkA) a))).mpr hv

theorem full_source_short (c : Cell (scheme sem k h2k hkA))
    (hc : (scheme sem k h2k hkA).scope c = A)
    (d : (scheme sem k h2k hkA).below ((scheme sem k h2k hkA).cell c)) :
    Short ((scheme sem k h2k hkA).grade c) ((rows sem k h2k hkA hp hg).E c d) := by
  apply (data sem k h2k hkA hp hg).full_source_short
    (fun _ hh => PairedBoundarySections.grid_short k hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA x hx
    change Short k (lower sem k h2k hkA hp _ (old sem k h2k hkA y))
    rw [lower_old]
    exact PairedCoupledSections.supported_short
      (fun _ hh => PairedBoundarySections.grid_short k hh)
      (CanonicalFieldLayer.profile_short sem k (Cell D) id _)
      (lower_supported sem k h2k hkA hp _ y)
  · intro x hs hx e
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA x hx
    obtain ⟨z, rfl⟩ := (ownerEquiv sem k h2k hkA hp y).surjective e
    have he := SeparatedSourceLayerCarrier.base_old (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA (separated sem k h2k hkA hp)
      (lowerSem sem k h2k hkA hp) y z
    change (data sem k h2k hkA hp hg).base.E _ _ = _ at he
    rw [he]
    have hi := SourceLayerCarrier.cell_toCell (lowerScheme sem k h2k hkA)
      (Profile sem k) k (positive k h2k) hkA (.inl y)
    change Short ((scheme sem k h2k hkA).grade (old sem k h2k hkA y)) _
    rw [show (scheme sem k h2k hkA).grade (old sem k h2k hkA y) =
      (lowerScheme sem k h2k hkA).grade y from congrArg Prod.snd hi]
    exact lower_full_short sem k h2k hkA hp y ((congrArg Prod.fst hi).symm.trans hs) z

theorem proper_lawful {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p)
    {r : Cell (scheme sem k h2k hkA) → ExtOrd}
    (hread : ∀ d, r (boundary sem k h2k hkA d) = p d)
    (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :
    RespectsSemanticsBelow (rows sem k h2k hkA hp hg) J (fun d => r d.1) := by
  let e := CanonicalProperOwnerLower.properEquiv sem k h2k hkA J hJ
  have he : (fun d : (scheme sem k h2k hkA).below J => r d.1) =
      (fun d : D.below J => p d.1) ∘ e.symm := by
    funext d
    obtain ⟨a, rfl⟩ := e.surjective d
    simp only [Function.comp_apply, Equiv.symm_apply_apply]
    exact hread a.1
  rw [he]
  exact (CanonicalProperOwnerLower.proper_respects_iff sem k h2k hkA hp hg J hJ _).mp
    (hpr.toBelow J)

theorem exists_proper_whole {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) :
    ∃ r : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem k h2k hkA hp hg) (A, k) r ∧
      ∀ d, r (oldTarget sem k h2k hkA hp hg d) = p d := by
  let F := data sem k h2k hkA hp hg
  let a := CanonicalFieldLayer.encode sem k (Cell D) id hg hpr ht
  let ν := PairedSlotDecoder.decode k (values p) ∅ ⊤
  have hν : Witness (gTop k) ν :=
    PairedSlotDecoder.decode_witness (by simp) (extVisibilityReplace_top k k)
  have hread (d : Cell D) : ν (F.profile (controller sem k h2k hkA a)
      (boundary sem k h2k hkA d)) = p d := by
    rw [show F.profile (controller sem k h2k hkA a) _ = a.val d from
      source_boundary sem k h2k hkA hp hg a d]
    exact PairedSlotDecoder.decode_normalize (by simp) (extVisibilityReplace_top k k) ht d
  have hr := F.decoded_respects (controller sem k h2k hkA a) le_rfl hν
    (fun c hc => ?_) (full_source_short sem k h2k hkA hp hg)
  · exact ⟨_, hr.toBelow _, hread⟩
  have hc' : (scheme sem k h2k hkA).cell c ≠ (A, k) := fun he => hc (congrArg Prod.fst he)
  have hnot : ¬ A ⊆ (scheme sem k h2k hkA).scope c := fun ha => hc (Finset.Subset.antisymm
    ((scheme sem k h2k hkA).isPlan.subset_of_mem ((scheme sem k h2k hkA).scope_mem_plan c)) ha)
  have hv := (F.old_respects_iff hc').mp
    (proper_lawful sem k h2k hkA hp hg hpr
      (r := fun d => ν (F.profile (controller sem k h2k hkA a) d)) hread _ hnot)
  simpa only [F.profile_old _ (SourcePrefixLayer.below_old F.max_grade hc' _)] using hv

/-- Finite outer coding handles top independently of positive-cap transport. -/
theorem exists_whole {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p) :
    ∃ r : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem k h2k hkA hp hg) (A, k) r ∧
      ∀ d, r (oldTarget sem k h2k hkA hp hg d) = p d := by
  classical
  let all (d : Cell D) : D.below (A, k) :=
    ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩
  obtain ⟨S, u, hu, _, hcode, hdecode⟩ :=
    (hpr.toBelow (A, k)).exists_coded_representative (fun d => hg d.1)
      (le_refl (Nat.card (D.below (A, k))))
  have ht (d : Cell D) : u (all d) ≠ ⊤ := by
    rcases mem_codedAlphabet_iff.mp (hcode (all d)) with hb | ⟨b, i, _, _, he⟩
    · exact hb.trans_ne bot_ne_top
    · exact he.trans_ne (ofOrd_ne_top _)
  obtain ⟨r, hr, hread⟩ := exists_proper_whole sem k h2k hkA hp hg
    (hu.toRespects (fun d => (all d).2)) ht
  exact ⟨fun d => canonicalDecoder S k (r d), hr.decoded S (fun d => d.2.2),
    fun d => (congrArg (canonicalDecoder S k) (hread d)).trans (hdecode (all d))⟩

theorem exists_section {I U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hIU) (hright : CappedLift sem hOV)
    {p : D.below I → ExtOrd} (hpr : RespectsSemanticsBelow sem I p) :
    ∃ r : CanonicalProperOwnerAmbient.target sem k h2k hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem k h2k hkA hp hg) (A, k) r ∧
      ∀ d : D.below I, r (oldTarget sem k h2k hkA hp hg d.1) = p d := by
  obtain ⟨b, hread⟩ := section_left hIU hOU hOV hinter hleft hright p hpr
  obtain ⟨r, hr, hold⟩ := exists_whole sem k h2k hkA hp hg (b.whole_respects hcover)
  exact ⟨r, hr, fun d => (hold d.1).trans (hread d)⟩

end
end VaughtConjecture.Knight.CanonicalProperOwnerSections

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.PrivateRowFactorization
section _Consolidated_010

/-! # Private-row factorization with frozen source receipts

This adapter concerns an actual original owner's lower domain. It constructs
the lawful replacement section and its bounded outgoing witness from the old
source and actual prescribed lawfulness. It does not install a receiving
catalogue or assume that arbitrary physical sections are source states.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PrivateRowFactorization
open Transform Value ExtOrd SharpWitnessComposition OwnerLocalEndpoint
noncomputable section

theorem coded_proper {m j : ℕ} {x : ExtOrd} (hx : x ∈ ExtOrd.codedAlphabet m j) :
    x ≠ ⊤ := by
  rcases ExtOrd.mem_codedAlphabet_iff.mp hx with rfl | ⟨b, i, _, _, rfl⟩
  · exact bot_ne_top
  · exact ofOrd_ne_top _

theorem code_spec {m j : ℕ} {x : ExtOrd}
    (hc : x ∈ ExtOrd.codedAlphabet m j) (hs : Short j x) :
    x = ⊥ ∨ ∃ b i : ℕ, b ≤ m ∧ i ≤ j ∧ x = ofOrd (Ordinal.omega0 * b + i) := by
  rcases ExtOrd.mem_codedAlphabet_iff.mp hc with hb | ⟨b, i, hb, _, he⟩
  · exact Or.inl hb
  · refine Or.inr ⟨b, i, hb, ?_, he⟩
    rcases hs with hz | ht | ⟨u, hu, hj⟩
    · exact (ofOrd_ne_bot _ (he.symm.trans hz)).elim
    · exact (ofOrd_ne_top _ (he.symm.trans ht)).elim
    have heq := ofOrd_inj.mp (he.symm.trans hu)
    simpa only [← heq, finitePart_mul_add] using hj

theorem code_bound {m j : ℕ} {x : ExtOrd}
    (hc : x ∈ ExtOrd.codedAlphabet m j) (hs : Short j x) :
    x ≤ ofOrd (Ordinal.omega0 * m + j) := by
  rcases code_spec hc hs with rfl | ⟨b, i, hb, hi, rfl⟩
  · exact bot_le
  · apply ofOrd_le_ofOrd.mpr
    apply add_le_add
    · gcongr
    · exact Nat.cast_le.mpr hi

theorem endpoint_grid {m j : ℕ} {x : ExtOrd}
    (hc : x ∈ ExtOrd.codedAlphabet (2 * m) j) (hs : Short j x) :
    endpoint j x ∈ PairedSlotComparison.sourceGrid j m := by
  rcases code_spec hc hs with rfl | ⟨b, i, hb, hi, rfl⟩
  · exact PairedSlotComparison.sourceGrid_bot j m
  · have he : endpoint j (ofOrd (Ordinal.omega0 * b + i)) =
        ofOrd (Ordinal.omega0 * b + j) := by
      by_cases hij : i < j
      · rw [endpoint, extVisibilityReplace_of_finitePart_lt (by
          rw [finitePart_mul_add]; exact hij), limitPart_mul_add]
      · have hi' : i = j := by omega
        subst i
        apply endpoint_of_selfVis
        apply selfVis_ofOrd_iff.mpr
        rw [finitePart_mul_add]
    rw [he]
    exact PairedSlotComparison.sourceGrid_endpoint (hb.trans (Nat.le_succ _))

theorem short_replace {j k i : ℕ} {x : ExtOrd} (hx : Short j x)
    (hk : k ≤ j) (hi : i ≤ k) : Short j (extVisibilityReplace x k i) := by
  rcases hx with rfl | rfl | ⟨u, rfl, hu⟩
  · exact Or.inl (extVisibilityReplace_bot _ _)
  · exact Or.inr (Or.inl (extVisibilityReplace_top _ _))
  · by_cases hut : finitePart u < k
    · rw [extVisibilityReplace_of_finitePart_lt hut]
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_limitPart_add_nat]; exact hi.trans hk⟩)
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hut)]
      exact Or.inr (Or.inr ⟨u, rfl, hu⟩)

theorem encoded_proper {X : Type*} [Fintype X] {s p : X → ExtOrd}
    {j b : ℕ} {h δ : ExtOrd} (hs : ∀ d, s d ≠ ⊤)
    (hroom : h < ofOrd (Ordinal.omega0 * b)) (d : X) :
    AlignedCutEncoding.encode s p j b h δ d ≠ ⊤ := by
  by_cases hd : p d ≤ δ
  · rw [AlignedCutEncoding.encode_of_le s p j b h δ d hd]
    intro ht
    exact hs d (top_le_iff.mp (ht ▸ min_le_left (s d) h))
  · rw [AlignedCutEncoding.encode_of_gt s p hroom d (not_le.mp hd)]
    exact coded_proper (PaddedSourceDecoder.encode_mem _ j b _)

/-- Retuning and tail decoding retain the external cap on every short source,
not only represented fields. The final owner clip allows literal-top targets. -/
theorem outgoing_cap {j b : ℕ} {σ ρ : ExtOrd → ExtOrd} {h δ γ M : ExtOrd}
    (S : Finset Ordinal.{0}) (hσ : Monotone σ)
    (hρ : Witness (gTop j) ρ) (hδ : SelfVis j δ) (hM : SelfVis j M)
    (hroom : h < ofOrd (Ordinal.omega0 * b)) (hread : ρ h = δ)
    (hγδ : γ ≤ δ) (hδM : δ ≤ M) (hreach : γ ≤ σ h)
    (hcap : ∀ x, Short j x → min (ρ x) γ = min (σ x) γ)
    {x : ExtOrd} (hx : Short j x) :
    min (min (PaddedSourceDecoder.extend S j b ρ δ x) M) γ = min (σ x) γ := by
  by_cases hlow : x < ofOrd (Ordinal.omega0 * b)
  · rw [PaddedSourceDecoder.extend_before S hlow, min_assoc, min_eq_right (hγδ.trans hδM),
      min_assoc, min_eq_right hγδ]
    exact hcap x hx
  · have hhx : h ≤ x := hroom.le.trans (not_lt.mp hlow)
    have hν := FreeDiagonal.clip_witness (PaddedSourceDecoder.extend_witness (b := b) S hρ hδ) hM
    have hat : min (PaddedSourceDecoder.extend S j b ρ δ h) M = δ := by
      rw [PaddedSourceDecoder.extend_before S hroom, hread, min_self, min_eq_left hδM]
    have hνx : γ ≤ min (PaddedSourceDecoder.extend S j b ρ δ x) M :=
      hγδ.trans (hat.ge.trans (hν.mono hhx))
    rw [min_eq_right hνx, min_eq_right (hreach.trans (hσ hhx))]

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D}

/-- Output receipts, all constructed by `at_first_cut` below. The source is
proper but need not be normalized: it is the input to the scalar fibre and
supported inverse, not a new row added to the frozen catalogue. -/
structure Factorization (c : Cell D) (s p : D.below (D.cell c) → ExtOrd)
    (σ : ExtOrd → ExtOrd) (γ δ : ExtOrd) where
  source : D.below (D.cell c) → ExtOrd
  outgoing : ExtOrd → ExtOrd
  lawful : RespectsSemanticsBelow sem (D.cell c) source
  proper : ∀ d, source d ≠ ⊤
  witness : Witness (gTop (D.grade c)) outgoing
  bounded : ∀ x, outgoing x ≤ p ⟨c, GradedLe.refl _⟩
  readback : ∀ d, outgoing (source d) = min (p d) (p ⟨c, GradedLe.refl _⟩)
  prefix_eq : ∀ d, min (source d) δ = min (s d) δ
  reaches : γ ≤ outgoing δ
  caps : ∀ x, Short (D.grade c) x → min (outgoing x) γ = min (σ x) γ

/-- Arbitrary lawful original rows, with no chain/private-shape restriction.
The fixed first grid cut is not identified with the owner-local endpoint.
The latter may be larger; its stronger preserved prefix implies the required
original prefix. Alignment, repaired lawfulness and the outgoing map are outputs. -/
theorem at_first_cut (c : Cell D)
    {s p : D.below (D.cell c) → ExtOrd} (m : ℕ)
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hcoded : ∀ e, s e ∈ ExtOrd.codedAlphabet (2 * m) (D.grade c))
    (hshort : ∀ e, Short (D.grade c) (s e))
    {σ : ExtOrd → ExtOrd} {γ δ : ExtOrd}
    (hσ : Witness (gTop (D.grade c)) σ) (hγ : SelfVis (D.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    (hface : ∀ e, min (σ (s e)) γ = min (p e) γ)
    (hδ : δ ∈ PairedSlotComparison.sourceGrid (D.grade c) m) (hreach : γ ≤ σ δ)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) m, z < δ → σ z < γ) :
    Nonempty (Factorization (sem := sem) c s p σ γ δ) := by
  classical
  let := Fintype.ofFinite (D.below (D.cell c))
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  let M := p self
  let τ := fun x => min (σ x) γ
  have hτ : Witness (gTop (D.grade c)) τ := FreeDiagonal.clip_witness hσ hγ
  have hτbound : ∀ x, τ x ≤ γ := fun _ => min_le_right _ _
  have htface : ∀ e, τ (s e) = min (p e) γ := hface
  have hproper : ∀ e, s e ≠ ⊤ := fun e => coded_proper (hcoded e)
  have hbudget := code_bound (hcoded self) (hshort self)
  obtain ⟨η, ρ, β, f, H, _, _, _, hroom, hρ, hγβ, hβM, hβvis, hρη,
      hf, hfprefix, hfdef, hfread, _, hρcap⟩ :=
    OwnerLocalAlignment.exists_coded_face c hs hp hproper hshort m hbudget
      hτ hγ hpos hτbound htface hpc
  have sat : Saturation (D.grade c) s p self τ γ :=
    Saturation.of_witness hτ hτbound hpos hpc htface hproper (hs.orderly self).symm
  have hηreach : γ ≤ σ η := (H.reach sat).ge.trans (min_le_left _ _)
  have hηgrid : η ∈ PairedSlotComparison.sourceGrid (D.grade c) m := by
    obtain ⟨e, _, he⟩ := H.exists_witness
    rw [← he]
    exact endpoint_grid (hcoded e) (hshort e)
  have hδη : δ ≤ η := by
    by_contra hn
    exact (not_lt_of_ge hηreach) (hfirst η hηgrid (not_le.mp hn))
  let S := RelativePrefixEncoding.inventory (fun e => min (p e) M) β
  let ν := fun x => min (PaddedSourceDecoder.extend S (D.grade c) (2 * m + 1) ρ β x) M
  have hMvis : SelfVis (D.grade c) M := (hp.orderly self).symm
  have hν : Witness (gTop (D.grade c)) ν :=
    FreeDiagonal.clip_witness (PaddedSourceDecoder.extend_witness S hρ hβvis) hMvis
  have hcaps : ∀ x, Short (D.grade c) x → min (ν x) γ = min (σ x) γ := by
    intro x hx
    apply outgoing_cap S hσ.mono hρ hβvis hMvis hroom hρη hγβ hβM hηreach
      (fun z hz => ?_) hx
    simpa only [τ, min_assoc, min_self] using hρcap z hz
  refine ⟨{
    source := f
    outgoing := ν
    lawful := hf
    proper := ?_
    witness := hν
    bounded := fun _ => min_le_right _ _
    readback := ?_
    prefix_eq := ?_
    reaches := ?_
    caps := hcaps }⟩
  · intro e
    rw [hfdef]
    exact encoded_proper hproper hroom e
  · intro e
    change min (PaddedSourceDecoder.extend S (D.grade c) (2 * m + 1) ρ β (f e)) M = _
    rw [hfread e, min_assoc, min_self]
  · intro e
    have he := congrArg (fun x => min x δ) (hfprefix e)
    simpa only [min_assoc, min_eq_right hδη] using he
  · have hδshort : Short (D.grade c) δ := by
      rcases Finset.mem_insert.mp hδ with rfl | he
      · exact Or.inl rfl
      · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp he
        exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
    have he := hcaps δ hδshort
    rw [min_eq_right hreach] at he
    exact he.ge.trans (min_le_left _ _)

namespace Factorization
variable {c : Cell D} {s p : D.below (D.cell c) → ExtOrd}
variable {σ : ExtOrd → ExtOrd} {γ δ : ExtOrd}
variable (F : Factorization (sem := sem) c s p σ γ δ)

/-- Every low grid reading is literal once first-cut minimality supplies its
strict output inequality. No claim is made that every smaller invisible source
has such an inequality. -/
theorem low_read {x : ExtOrd} (hx : Short (D.grade c) x) (hl : σ x < γ) :
    F.outgoing x = σ x :=
  AmbientGradeCharts.eq_of_cap_below (F.caps x hx) hl

theorem high_read {x : ExtOrd} (hx : δ ≤ x) : γ ≤ F.outgoing x :=
  F.reaches.trans (F.witness.mono hx)

/-- Frozen finite-part receipts cover unused orbit points as well as original
observations. Only capped output is fixed on a saturated invisible plateau. -/
theorem orbit_caps {x : ExtOrd} (hx : Short (D.grade c) x) {k i : ℕ}
    (hk : k ≤ D.grade c) (hi : i ≤ k) :
    min (F.outgoing (extVisibilityReplace x k i)) γ =
      min (σ (extVisibilityReplace x k i)) γ :=
  F.caps _ (short_replace hx hk hi)

end Factorization

/-- The reaching cut is constructed in the fixed complete-field grid.
The input supplies the old source, actual chart, and lawful prescription;
no replacement source, alignment, retuning or coded completion is assumed. -/
theorem exists_factorization (c : Cell D) {s p : D.below (D.cell c) → ExtOrd} (m : ℕ)
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hcoded : ∀ e, s e ∈ ExtOrd.codedAlphabet (2 * m) (D.grade c))
    (hshort : ∀ e, Short (D.grade c) (s e))
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop (D.grade c)) σ) (hγ : SelfVis (D.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    (hface : ∀ e, min (σ (s e)) γ = min (p e) γ) :
    ∃ δ ∈ PairedSlotComparison.sourceGrid (D.grade c) m, ⊥ < δ ∧ γ ≤ σ δ ∧
      (∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) m, z < δ → σ z < γ) ∧
      Nonempty (Factorization (sem := sem) c s p σ γ δ) := by
  classical
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  let G := PairedSlotComparison.sourceGrid (D.grade c) m
  let R := G.filter (fun z => γ ≤ σ z)
  have howner : s self ∈ G := by
    have he := endpoint_grid (hcoded self) (hshort self)
    rwa [endpoint_of_selfVis (hs.orderly self).symm] at he
  have hownerread : γ ≤ σ (s self) := by
    have he := hface self
    rw [min_eq_right hpc.le] at he
    exact he.ge.trans (min_le_left _ _)
  have hn : R.Nonempty := ⟨s self, Finset.mem_filter.mpr ⟨howner, hownerread⟩⟩
  let δ := R.min' hn
  have hd := Finset.mem_filter.mp (Finset.min'_mem R hn)
  have hfirst : ∀ z ∈ G, z < δ → σ z < γ := by
    intro z hz hzd
    by_contra hl
    have hm : z ∈ R := Finset.mem_filter.mpr ⟨hz, not_lt.mp hl⟩
    exact (not_le_of_gt hzd) (Finset.min'_le R z hm)
  have hδpos : ⊥ < δ := by
    apply bot_lt_iff_ne_bot.mpr
    intro hbot
    have hreach := hd.2
    change γ ≤ σ δ at hreach
    rw [hbot, hσ.bot] at hreach
    exact not_le_of_gt hpos hreach
  exact ⟨δ, hd.1, hδpos, hd.2, hfirst,
    at_first_cut c m hs hp hcoded hshort hσ hγ hpos hpc hface hd.1 hd.2 hfirst⟩

/-- The source alphabet is counted on the complete field inventory, not the
owner's lower domain. Actual occurrence maps may repeat fields. Canonicality
supplies the code and shortness hypotheses; old source lawfulness is still the
original scheme's actual semantic condition. -/
theorem of_canonical_fields {X : Type*} [Fintype X] (c : Cell D)
    (occ : D.below (D.cell c) → X) {a : X → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory X (D.grade c))
    {p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) (a ∘ occ))
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop (D.grade c)) σ) (hγ : SelfVis (D.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    (hface : ∀ e, min (σ (a (occ e))) γ = min (p e) γ) :
    ∃ δ ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card X),
      ⊥ < δ ∧ γ ≤ σ δ ∧
      (∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card X),
        z < δ → σ z < γ) ∧
      Nonempty (Factorization (sem := sem) c (a ∘ occ) p σ γ δ) :=
  exists_factorization c (Fintype.card X) hs hp
    (fun e => CanonicalPairedProfiles.inventory_coded X (D.grade c) ha (occ e))
    (fun e => CanonicalPairedProfiles.inventory_short X (D.grade c) ha (occ e))
    hσ hγ hpos hpc hface

end
end VaughtConjecture.Knight.PrivateRowFactorization

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.PrivateCatalogueRepair
section _Consolidated_011

/-! # Owner factorization followed by LOW/HIGH catalogue repair

The old source is a catalogue state, not the arbitrary physical ambient. Its
actual chart and a lawful private prescription construct the repaired source,
the same-grade fibre, canonical insertion, and outgoing bounded decoder.
No new source rows are added to the catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PrivateCatalogueRepair
open Transform Value ExtOrd CappedDonor CappedDonor.Ref CanonicalPairedInverse
open SharpWitnessComposition ReceivingSupportedRepair
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K j : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  {L : R.LowRef K}

/-- A full-scope actual owner has exactly the effective private lower domain.
The arity bound follows from the old scheme, not an extra geometry premise. -/
theorem owner_index (c : Cell C.scheme) (hc : C.scheme.scope c = Finset.univ) :
    C.scheme.cell c = effC J (C.scheme.grade c) := by
  apply Prod.ext
  · exact hc
  · exact (min_eq_left (gradeC_le c)).symm

/-- Numerical readback at every actual present private occurrence. -/
theorem profile_private (S : R.TState j) (d : C.scheme.below (effC J j)) :
    S.profile (.field (.priv d.1)) = S.st.v d := by
  change S.st.sourceProfile (.priv d.1) = _
  rw [State.sourceProfile_of_present _ ((present_priv_iff j d.1).mp d.2)]
  rfl

/-- Push an equal source prefix through the outgoing map, retaining the
external cap. In particular the source cut need not equal the output cap. -/
theorem cap_of_prefix {ν : ExtOrd → ExtOrd} (hν : Monotone ν)
    {δ γ x y : ExtOrd} (hr : γ ≤ ν δ) (he : min y δ = min x δ) :
    min (ν y) γ = min (ν x) γ := by
  have h (z) : min (ν (min z δ)) γ = min (ν z) γ := by
    rw [hν.map_min, min_assoc, min_eq_right hr]
  exact (h y).symm.trans ((congrArg (fun z => min (ν z) γ) he).trans (h x))

/-- Constructed source-level output. Physical rendering and literal lower
restoration are separate: this decoder reads the prescription capped at `M`. -/
structure Result (S : R.TState j) (p : C.scheme.below (effC J j) → ExtOrd)
    (σ : ExtOrd → ExtOrd) (γ M : ExtOrd) where
  original_canonical : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j
  cap_pos : ⊥ < γ
  cap_lt_owner : γ < M
  owner_visible : SelfVis j M
  block : ℕ
  cut_mem : grid j block ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C))
  first_reach : γ ≤ σ (grid j block)
  first_minimal : ∀ z ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)),
    z < grid j block → σ z < γ
  repaired : R.TState j
  admitted : L.TAdmissible repaired
  synchronized : Synchronized repaired.st
  field_caps : ∀ f, min (repaired.profile f) (grid j block) =
    min (S.profile f) (grid j block)
  insertion : Repair L S.profile repaired block
  outer : ExtOrd → ExtOrd
  outer_witness : Witness (gTop j) outer
  outer_bound : ∀ x, outer x ≤ M
  private_readback : ∀ d, outer (repaired.st.v d) = min (p d) M
  outer_reaches : γ ≤ outer (grid j block)
  outer_caps : ∀ x, Short j x → min (outer x) γ = min (σ x) γ

namespace Result
variable {S : R.TState j} {p : C.scheme.below (effC J j) → ExtOrd}
  {σ : ExtOrd → ExtOrd} {γ M : ExtOrd}
  (r : Result (L := L) S p σ γ M)

def decoder : ExtOrd → ExtOrd := r.outer ∘ r.insertion.decoder

theorem decoder_bounded : BoundedMap j r.decoder :=
  bounded_comp r.insertion.witness r.outer_witness le_rfl

theorem decoder_bound (x : ExtOrd) : r.decoder x ≤ M := r.outer_bound _

theorem catalogue : r.insertion.encoded.profile ∈ Catalogue (j := j) L :=
  r.insertion.catalogue

theorem readback (d : C.scheme.below (effC J j)) :
    r.decoder (r.insertion.encoded.st.v d) = min (p d) M := by
  rw [← profile_private r.insertion.encoded d]
  change r.outer (r.insertion.decoder _) = _
  rw [r.insertion.readback, profile_private]
  exact r.private_readback d

theorem readback_of_le (d : C.scheme.below (effC J j)) (hd : p d ≤ M) :
    r.decoder (r.insertion.encoded.st.v d) = p d := by
  rw [r.readback, min_eq_left hd]

/-- Whole-vector scalar consequence for the physical renderer. Both hypotheses
concern actual source coordinates; neither is an assumed cap equation for the
outgoing decoder. Unsupported invisible values are deliberately excluded. -/
theorem auxiliary_caps {Y : Type*} {u v : Y → ExtOrd}
    (hs : ∀ y, OrbitPrefixSupport.Supported j
      (PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)) : Set ExtOrd)
      S.profile (u y))
    (hshort : ∀ y, Short j (u y))
    (he : ∀ y, min (v y) (grid j r.block) = min (u y) (grid j r.block)) :
    ∀ y, min (r.decoder (v y)) γ = min (σ (u y)) γ := by
  intro y
  exact (cap_of_prefix r.outer_witness.mono r.outer_reaches
    (r.insertion.auxiliary_caps hs he y)).trans (r.outer_caps _ (hshort y))

/-- Every complete-field cap survives insertion and outgoing decoding. This
includes future fields, gate and cutoff, not merely the private prescription. -/
theorem complete_field_caps (f : TField P C) :
    min (r.decoder (r.insertion.encoded.profile f)) γ = min (σ (S.profile f)) γ := by
  change min (r.outer (r.insertion.decoder _)) γ = _
  rw [r.insertion.readback]
  exact (cap_of_prefix r.outer_witness.mono r.outer_reaches (r.field_caps f)).trans
    (r.outer_caps _ (CanonicalPairedProfiles.inventory_short _ _ r.original_canonical f))

/-- All designated grid points, including unused ones, retain their original
external-cap readings through the composite decoder. -/
theorem grid_caps {x : ExtOrd}
    (hx : x ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C))) :
    min (r.decoder x) γ = min (σ x) γ := by
  have hs : Short j x := by
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact Or.inl rfl
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hx
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
  exact r.auxiliary_caps (u := fun _ : Unit => x) (v := fun _ => x)
    (fun _ => Or.inr (Or.inl hx)) (fun _ => hs) (fun _ => rfl) ()

/-- Hosted finite-part orbit points need not themselves be used as fields.
Only capped readings, not uncapped invisible plateau readings, are retained. -/
theorem orbit_caps (f : TField P C) {i : ℕ} (hi : i ≤ j) :
    min (r.decoder (extVisibilityReplace (S.profile f) j i)) γ =
      min (σ (extVisibilityReplace (S.profile f) j i)) γ := by
  have hs := PrivateRowFactorization.short_replace
    (CanonicalPairedProfiles.inventory_short _ _ r.original_canonical f) le_rfl hi
  exact r.auxiliary_caps
    (u := fun _ : Unit => extVisibilityReplace (S.profile f) j i) (v := fun _ => _)
    (fun _ => Or.inr (Or.inr ⟨f, i, hi, rfl⟩)) (fun _ => hs) (fun _ => rfl) ()

/-- The composite need not be globally faithful. A faithful witness with the
same readings on all short sources is nevertheless constructed. -/
theorem exists_short_witness : ∃ τ, Witness (gTop j) τ ∧
    ∀ x, Short j x → τ x = r.decoder x := by
  exact comp_read (σ := r.insertion.decoder) (ν := r.outer)
    r.insertion.witness r.outer_witness le_rfl

end Result

/-- Owner-local factorization, the private LOW/HIGH fibre, normalization and
protected inversion, starting from the actual old source and lawful input.
The owner need only be full-scope; it need not be the distinguished receiving
owner. Literal top and long original semantic rows are permitted. -/
theorem exists_repair (c : Cell C.scheme) (hc : C.scheme.scope c = Finset.univ)
    {S : R.TState (C.scheme.grade c)} (hS : L.TAdmissible S)
    (hs : Synchronized S.st)
    (ha : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) (C.scheme.grade c))
    {p : C.scheme.below (effC J (C.scheme.grade c)) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC J (C.scheme.grade c)) p)
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop (C.scheme.grade c)) σ) (hγ : SelfVis (C.scheme.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p (privCell c le_rfl))
    (hag : ∀ d, min (σ (S.st.v d)) γ = min (p d) γ) :
    Nonempty (Result (L := L) S p σ γ (p (privCell c le_rfl))) := by
  classical
  have hi := owner_index c hc
  let toEff := CellScheme.below.mono (D := C.scheme) (show GradedLe (C.scheme.cell c)
    (effC J (C.scheme.grade c)) from hi ▸ GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := C.scheme) (show GradedLe (effC J (C.scheme.grade c))
    (C.scheme.cell c) from hi ▸ GradedLe.refl _)
  let s := S.st.v ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow C.rows (C.scheme.cell c) s :=
    hS.adm.v_respects.mono _
  have hp' : RespectsSemanticsBelow C.rows (C.scheme.cell c) p' := hp.mono _
  have hsread (e : C.scheme.below (C.scheme.cell c)) :
      s e = S.profile (.field (.priv e.1)) := (profile_private S (toEff e)).symm
  obtain ⟨δ, hδ, hδpos, hreach, hfirst, ⟨F⟩⟩ :=
    PrivateRowFactorization.exists_factorization c (Fintype.card (TField P C)) hs' hp'
      (fun e => by rw [hsread]; exact CanonicalPairedProfiles.inventory_coded _ _ ha _)
      (fun e => by rw [hsread]; exact CanonicalPairedProfiles.inventory_short _ _ ha _)
      hσ hγ hpos hpc (fun e => hag (toEff e))
  rcases Finset.mem_insert.mp hδ with hδbot | hδgrid
  · exact (not_lt_of_ge (le_of_eq hδbot) hδpos).elim
  obtain ⟨B, hBmem, hB⟩ := Finset.mem_image.mp hδgrid
  change grid (C.scheme.grade c) B = δ at hB
  subst δ
  let v := F.source ∘ fromEff
  have hv : RespectsSemanticsBelow C.rows (effC J (C.scheme.grade c)) v := F.lawful.mono _
  have hvprefix (d) : min (v d) (grid (C.scheme.grade c) B) =
      min (S.st.v d) (grid (C.scheme.grade c) B) := F.prefix_eq (fromEff d)
  obtain ⟨T, hT, hsT, hvT, hTcap, ⟨ins⟩⟩ :=
    ReceivingCatalogueFibres.exists_private_repair (C.scheme.grade_pos c) hS hs ha hv hvprefix
  refine ⟨{
    original_canonical := ha
    cap_pos := hpos
    cap_lt_owner := hpc
    owner_visible := (hp.orderly (privCell c le_rfl)).symm
    block := B
    cut_mem := Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨B, hBmem, rfl⟩)
    first_reach := hreach
    first_minimal := hfirst
    repaired := T
    admitted := hT
    synchronized := hsT
    field_caps := hTcap
    insertion := ins
    outer := F.outgoing
    outer_witness := F.witness
    outer_bound := F.bounded
    private_readback := ?_
    outer_reaches := F.reaches
    outer_caps := F.caps }⟩
  intro d
  rw [hvT]
  exact F.readback (fromEff d)

end
end VaughtConjecture.Knight.PrivateCatalogueRepair

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.RecursiveSourceCarrier
section _Consolidated_012

/-! # A recursive full-layer inventory over one unchanged proper boundary

Stage n contains the complete old boundary and every controller inventory
at grades 1 through n. Old higher-grade proper owners are never discarded.
This module constructs geometry, not consistent source rows or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RecursiveSourceCarrier
open Transform Value ExtOrd
open scoped BigOperators
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : ℕ → Type*) [∀ j, Fintype (Q j)]

def scheme : (n : ℕ) → n ≤ A.card → CellScheme A
  | 0, _ => D
  | n + 1, hn => SourceLayerCarrier.scheme (scheme n (Nat.le_of_succ_le hn))
      (Q (n + 1)) (n + 1) (Nat.succ_pos n) hn

def step (n : ℕ) (hn : n + 1 ≤ A.card) :
    Cell (scheme D Q n (Nat.le_of_succ_le hn)) ↪o Cell (scheme D Q (n + 1) hn) :=
  OrderEmbedding.ofStrictMono
    (fun d => SourceLayerCarrier.toCell (scheme D Q n (Nat.le_of_succ_le hn))
      (Q (n + 1)) (n + 1) (Nat.succ_pos n) hn (.inl d))
    (SourceLayerCarrier.old_order _ _ _ _ _)

theorem step_cell (n : ℕ) (hn : n + 1 ≤ A.card)
    (d : Cell (scheme D Q n (Nat.le_of_succ_le hn))) :
    (scheme D Q (n + 1) hn).cell (step D Q n hn d) =
      (scheme D Q n (Nat.le_of_succ_le hn)).cell d :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d)

def embed (m : ℕ) (hm : m ≤ A.card) : (t : ℕ) → (h : m + t ≤ A.card) →
    Cell (scheme D Q m hm) ↪o Cell (scheme D Q (m + t) h)
  | 0, _ => OrderEmbedding.ofStrictMono id strictMono_id
  | t + 1, h => (embed m hm t (by omega)).trans (step D Q (m + t) h)

theorem embed_cell (m : ℕ) (hm : m ≤ A.card) (t : ℕ) (h : m + t ≤ A.card)
    (d : Cell (scheme D Q m hm)) :
    (scheme D Q (m + t) h).cell (embed D Q m hm t h d) = (scheme D Q m hm).cell d := by
  induction t with
  | zero => rfl
  | succ t ih => exact (step_cell D Q (m + t) h _).trans (ih (by omega))

def boundary : (n : ℕ) → (hn : n ≤ A.card) → Cell D ↪o Cell (scheme D Q n hn)
  | 0, _ => OrderEmbedding.ofStrictMono id strictMono_id
  | n + 1, hn => (boundary n (Nat.le_of_succ_le hn)).trans (step D Q n hn)

theorem boundary_cell (n : ℕ) (hn : n ≤ A.card) (d : Cell D) :
    (scheme D Q n hn).cell (boundary D Q n hn d) = D.cell d := by
  induction n with
  | zero => rfl
  | succ n ih => exact (step_cell D Q n hn _).trans (ih (Nat.le_of_succ_le hn))

abbrev controller (n : ℕ) (hn : n + 1 ≤ A.card) (q : Q (n + 1)) :=
  SourceLayerCarrier.controller (scheme D Q n (Nat.le_of_succ_le hn))
    (Q (n + 1)) (n + 1) (Nat.succ_pos n) hn q

theorem controller_cell (n : ℕ) (hn : n + 1 ≤ A.card) (q : Q (n + 1)) :
    (scheme D Q (n + 1) hn).cell (controller D Q n hn q).1 = (A, n + 1) :=
  (controller D Q n hn q).2

/-- A controller remains a distinct actual occurrence at every later stage. -/
def retained (n t : ℕ) (h : n + 1 + t ≤ A.card) (q : Q (n + 1)) :
    Cell (scheme D Q (n + 1 + t) h) :=
  embed D Q (n + 1) (by omega) t h (controller D Q n (by omega) q).1

theorem retained_cell (n t : ℕ) (h : n + 1 + t ≤ A.card) (q : Q (n + 1)) :
    (scheme D Q (n + 1 + t) h).cell (retained D Q n t h q) = (A, n + 1) :=
  (embed_cell D Q (n + 1) (by omega) t h _).trans (controller_cell D Q n (by omega) q)

theorem classify (n : ℕ) (hn : n ≤ A.card) (d : Cell (scheme D Q n hn)) :
    (∃ c : Cell D, boundary D Q n hn c = d) ∨
      ∃ j, 0 < j ∧ j ≤ n ∧ (scheme D Q n hn).cell d = (A, j) := by
  induction n with
  | zero => exact Or.inl ⟨d, rfl⟩
  | succ n ih =>
    obtain ⟨x, rfl⟩ := (SourceLayerCarrier.enumeration
      (scheme D Q n (Nat.le_of_succ_le hn)) (Q (n + 1)) (n + 1) (Nat.succ_pos n) hn).surjective d
    cases x with
    | inl d =>
      rcases ih (Nat.le_of_succ_le hn) d with ⟨c, hc⟩ | ⟨j, hj, hjn, hd⟩
      · exact Or.inl ⟨c, congrArg (step D Q n hn) hc⟩
      · exact Or.inr ⟨j, hj, hjn.trans (Nat.le_succ n), (step_cell D Q n hn d).trans hd⟩
    | inr q => exact Or.inr ⟨n + 1, Nat.succ_pos n, le_rfl, controller_cell D Q n hn q⟩

theorem full_grade (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hn : n ≤ A.card) (d : Cell (scheme D Q n hn))
    (hd : (scheme D Q n hn).scope d = A) : (scheme D Q n hn).grade d ≤ n := by
  rcases classify D Q n hn d with ⟨c, rfl⟩ | ⟨j, _, hj, he⟩
  · exact (hp c ((congrArg Prod.fst (boundary_cell D Q n hn c)).symm.trans hd)).elim
  · change ((scheme D Q n hn).cell d).2 ≤ n
    rw [he]
    exact hj

/-- Proper old owners may be higher than the next layer. Separation comes
from their scope, not an incorrect whole-predecessor grade bound. -/
theorem separated (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hn : n ≤ A.card) (d : Cell (scheme D Q n hn)) :
    ¬ GradedLe (A, n + 1) ((scheme D Q n hn).cell d) := by
  intro h
  have hs : (scheme D Q n hn).scope d = A := Finset.Subset.antisymm
    ((scheme D Q n hn).isPlan.subset_of_mem ((scheme D Q n hn).scope_mem_plan d)) h.1
  exact (Nat.not_succ_le_self n) (h.2.trans (full_grade D Q hp n hn d hs))

def properEquiv (n : ℕ) (hn : n ≤ A.card) (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) :
    D.below J ≃ (scheme D Q n hn).below J :=
  Equiv.ofBijective (fun d => ⟨boundary D Q n hn d.1, by
    rw [boundary_cell]; exact d.2⟩) ⟨by
      intro a b he
      exact Subtype.ext ((boundary D Q n hn).injective (congrArg Subtype.val he)), by
      intro d
      rcases classify D Q n hn d.1 with ⟨c, hc⟩ | ⟨j, _, _, hj⟩
      · refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
        simpa only [← hc, boundary_cell] using d.2
      · exact (hJ (by simpa only [hj] using d.2.1)).elim⟩

def belowEquiv (m : ℕ) (hm : m ≤ A.card) : (t : ℕ) → (h : m + t ≤ A.card) →
    (J : Finset ι × ℕ) → J.2 ≤ m →
    (scheme D Q m hm).below J ≃ (scheme D Q (m + t) h).below J
  | 0, _, _, _ => Equiv.refl _
  | t + 1, h, J, hJ => (belowEquiv m hm t (by omega) J hJ).trans
      (HighLayerBountiful.equiv (scheme D Q (m + t) (by omega))
        (Q (m + t + 1)) (m + t + 1) (Nat.succ_pos _) h J (fun he => by
          have := he.2
          omega))

theorem belowEquiv_val (m : ℕ) (hm : m ≤ A.card) (t : ℕ) (h : m + t ≤ A.card)
    (J : Finset ι × ℕ) (hJ : J.2 ≤ m) (d : (scheme D Q m hm).below J) :
    (belowEquiv D Q m hm t h J hJ d).1 = embed D Q m hm t h d.1 := by
  induction t with
  | zero => rfl
  | succ t ih => exact congrArg (step D Q (m + t) h) (ih (by omega))

theorem card_eq (n : ℕ) (hn : n ≤ A.card) :
    (scheme D Q n hn).card = D.card + ∑ i ∈ Finset.range n, Fintype.card (Q (i + 1)) := by
  induction n with
  | zero => simp [scheme]
  | succ n ih =>
    change (scheme D Q n _).card + Fintype.card (Q (n + 1)) = _
    rw [ih, Finset.sum_range_succ, Nat.add_assoc]

end
end VaughtConjecture.Knight.RecursiveSourceCarrier

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.CanonicalRecursiveInventory
section _Consolidated_013

/-! # Canonical catalogues on a genuinely recursive occurrence inventory

The first two catalogues are exactly the checked seed pair. Higher catalogues
use the entire original field inventory, including future proper-boundary
fields. Lawfulness is checked on the grade actually present.
No completed output is passed back as a proper boundary. Row coupling and
successor bountifulness remain separate from this constructed geometry.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveInventory
open Transform Value ExtOrd SourcePrefixRows PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

abbrev UpperProfile (j : ℕ) := CanonicalFieldLayer.Profile (GradeCutBoundary.rows D j sem)
  j (Cell D) (GradeCutBoundary.toCell D j)

def Profile : ℕ → Type 1
  | 0 => PUnit
  | 1 => CanonicalPairBoundary.firstProfiles sem 1 2
  | 2 => CanonicalPairBoundary.secondProfiles sem 2
  | n + 3 => UpperProfile sem (n + 3)

instance (j : ℕ) : Fintype (Profile sem j) := by
  rcases j with _ | _ | _ | j <;> dsimp only [Profile] <;> infer_instance

abbrev scheme (n : ℕ) (hn : n ≤ A.card) := RecursiveSourceCarrier.scheme D (Profile sem) n hn
abbrev boundary (n : ℕ) (hn : n ≤ A.card) :=
  RecursiveSourceCarrier.boundary D (Profile sem) n hn
abbrev step (n : ℕ) (hn : n + 1 ≤ A.card) :=
  RecursiveSourceCarrier.step D (Profile sem) n hn

/-- The recursion starts with the actual checked pair, without enlarging or
renormalizing its two controller inventories. -/
theorem seed_pair (hA : 2 ≤ A.card) :
    scheme sem 2 hA = CanonicalPairBoundary.scheme sem 1 2 (by decide)
      ((by decide : 1 ≤ 2).trans hA) (by decide) hA := rfl

theorem boundary_cell (n : ℕ) (hn : n ≤ A.card) (d : Cell D) :
    (scheme sem n hn).cell (boundary sem n hn d) = D.cell d :=
  RecursiveSourceCarrier.boundary_cell D (Profile sem) n hn d

theorem step_cell (n : ℕ) (hn : n + 1 ≤ A.card)
    (d : Cell (scheme sem n (Nat.le_of_succ_le hn))) :
    (scheme sem (n + 1) hn).cell (step sem n hn d) =
      (scheme sem n (Nat.le_of_succ_le hn)).cell d :=
  RecursiveSourceCarrier.step_cell D (Profile sem) n hn d

/-- Normalize from the actual current old lower domain; future fields are
retained in the vector but are not required to be lawful at absent owners. -/
def encode (n : ℕ) {p : Cell D → ExtOrd}
    (hp : RespectsSemanticsBelow sem (A, n + 3) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤) :
    Profile sem (n + 3) := by
  let j := n + 3
  have hr := GradeCutBoundary.pullback_respects D j sem le_rfl hp
  apply CanonicalFieldLayer.encode (GradeCutBoundary.rows D j sem) j (Cell D)
    (GradeCutBoundary.toCell D j) (GradeCutBoundary.grade_bound D j) _ ht
  exact hr.toRespects (fun d =>
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), GradeCutBoundary.grade_bound D j d⟩)

theorem encode_val (n : ℕ) {p : Cell D → ExtOrd}
    (hp : RespectsSemanticsBelow sem (A, n + 3) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤) :
    (encode sem n hp ht).val = normalize (n + 3) p := rfl

theorem decoded_fields (n : ℕ) {p : Cell D → ExtOrd}
    (hp : RespectsSemanticsBelow sem (A, n + 3) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)
    {G : Finset ExtOrd} {C : ExtOrd} (hG : ∀ z ∈ G, SelfVis (n + 3) z)
    (hC : SelfVis (n + 3) C)
    (d : Cell D) :
    PairedSlotDecoder.decode (n + 3) (values p) G C ((encode sem n hp ht).val d) = p d :=
  PairedSlotDecoder.decode_normalize hG hC ht d

theorem separated (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hn : n ≤ A.card) (d : Cell (scheme sem n hn)) :
    ¬ GradedLe (A, n + 1) ((scheme sem n hn).cell d) :=
  RecursiveSourceCarrier.separated D (Profile sem) hp n hn d

/-- The recursive grade-four inventory contains every grade-three controller
unchanged, rather than appending grade four directly to a grade-one/two pair. -/
theorem grade_three_retained_at_four (hA : 4 ≤ A.card) (q : Profile sem 3) :
    (scheme sem 4 hA).cell (RecursiveSourceCarrier.retained D (Profile sem) 2 1 hA q) =
      (A, 3) :=
  RecursiveSourceCarrier.retained_cell D (Profile sem) 2 1 hA q

theorem proper_four_retained (hA : 4 ≤ A.card) (d : Cell D) (hd : D.grade d = 4) :
    (scheme sem 4 hA).grade (boundary sem 4 hA d) = 4 :=
  (congrArg Prod.snd (boundary_cell sem 4 hA d)).trans hd

theorem all_four_layers (hA : 4 ≤ A.card) (i : Fin 4) (q : Profile sem (i.val + 1)) :
    ∃ c : Cell (scheme sem 4 hA), (scheme sem 4 hA).cell c = (A, i.val + 1) := by
  have hi : i.val + 1 + (3 - i.val) = 4 := by have := i.isLt; omega
  have h := RecursiveSourceCarrier.retained_cell D (Profile sem)
    i.val (3 - i.val) (by omega : i.val + 1 + (3 - i.val) ≤ A.card) q
  have hex : ∃ c : Cell (scheme sem (i.val + 1 + (3 - i.val)) (by omega)),
      (scheme sem (i.val + 1 + (3 - i.val)) (by omega)).cell c = (A, i.val + 1) :=
    ⟨RecursiveSourceCarrier.retained D (Profile sem) i.val (3 - i.val) (by omega) q, h⟩
  have transport (m : ℕ) (hm : m ≤ A.card) (he : m = 4)
      (hx : ∃ c : Cell (scheme sem m hm),
        (scheme sem m hm).cell c = (A, i.val + 1)) :
      ∃ c : Cell (scheme sem 4 hA), (scheme sem 4 hA).cell c = (A, i.val + 1) := by
    subst m
    exact hx
  exact transport _ _ hi hex

end
end VaughtConjecture.Knight.CanonicalRecursiveInventory

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.RequestCatalogueRepair
section _Consolidated_014

/-! # Owner factorization followed by LOW/HIGH catalogue repair

The old source is a catalogue state, not the arbitrary physical ambient. Its
actual chart and a lawful request prescription construct the repaired source,
the same-grade fibre, canonical insertion, and outgoing bounded decoder.
This consumes the proved request fibre; LOW/HIGH is not assumed invariant
under exchanging the two faces. No new source rows are added to the catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RequestCatalogueRepair
open Transform Value ExtOrd CappedDonor CappedDonor.Ref CanonicalPairedInverse
open SharpWitnessComposition ReceivingSupportedRepair
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K j : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  {L : R.LowRef K}

/-- A full-scope actual owner has exactly the effective request lower domain.
The arity bound follows from the old scheme, not an extra geometry premise. -/
theorem owner_index (c : Cell P.scheme) (hc : P.scheme.scope c = Finset.univ) :
    P.scheme.cell c = effP nP (P.scheme.grade c) := by
  apply Prod.ext
  · exact hc
  · exact (min_eq_left (gradeP_le c)).symm

/-- Numerical readback at every actual present request occurrence. -/
theorem profile_request (S : R.TState j) (d : P.scheme.below (effP nP j)) :
    S.profile (.field (.req d.1)) = S.st.u d := by
  change S.st.sourceProfile (.req d.1) = _
  rw [State.sourceProfile_of_present _ ((present_req_iff j d.1).mp d.2)]
  rfl

/-- Constructed source-level output. Physical rendering and literal lower
restoration are separate: this decoder reads the prescription capped at `M`. -/
structure Result (S : R.TState j) (p : P.scheme.below (effP nP j) → ExtOrd)
    (σ : ExtOrd → ExtOrd) (γ M : ExtOrd) where
  original_canonical : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j
  cap_pos : ⊥ < γ
  cap_lt_owner : γ < M
  owner_visible : SelfVis j M
  block : ℕ
  cut_mem : grid j block ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C))
  first_reach : γ ≤ σ (grid j block)
  first_minimal : ∀ z ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)),
    z < grid j block → σ z < γ
  repaired : R.TState j
  admitted : L.TAdmissible repaired
  synchronized : Synchronized repaired.st
  field_caps : ∀ f, min (repaired.profile f) (grid j block) =
    min (S.profile f) (grid j block)
  insertion : Repair L S.profile repaired block
  outer : ExtOrd → ExtOrd
  outer_witness : Witness (gTop j) outer
  outer_bound : ∀ x, outer x ≤ M
  request_readback : ∀ d, outer (repaired.st.u d) = min (p d) M
  outer_reaches : γ ≤ outer (grid j block)
  outer_caps : ∀ x, Short j x → min (outer x) γ = min (σ x) γ

namespace Result
variable {S : R.TState j} {p : P.scheme.below (effP nP j) → ExtOrd}
  {σ : ExtOrd → ExtOrd} {γ M : ExtOrd}
  (r : Result (L := L) S p σ γ M)

def decoder : ExtOrd → ExtOrd := r.outer ∘ r.insertion.decoder

theorem decoder_bounded : BoundedMap j r.decoder :=
  bounded_comp r.insertion.witness r.outer_witness le_rfl

theorem decoder_bound (x : ExtOrd) : r.decoder x ≤ M := r.outer_bound _

theorem catalogue : r.insertion.encoded.profile ∈ Catalogue (j := j) L :=
  r.insertion.catalogue

theorem readback (d : P.scheme.below (effP nP j)) :
    r.decoder (r.insertion.encoded.st.u d) = min (p d) M := by
  rw [← profile_request r.insertion.encoded d]
  change r.outer (r.insertion.decoder _) = _
  rw [r.insertion.readback, profile_request]
  exact r.request_readback d

theorem readback_of_le (d : P.scheme.below (effP nP j)) (hd : p d ≤ M) :
    r.decoder (r.insertion.encoded.st.u d) = p d := by
  rw [r.readback, min_eq_left hd]

/-- Whole-vector scalar consequence for the physical renderer. Both hypotheses
concern actual source coordinates; neither is an assumed cap equation for the
outgoing decoder. Unsupported invisible values are deliberately excluded. -/
theorem auxiliary_caps {Y : Type*} {u v : Y → ExtOrd}
    (hs : ∀ y, OrbitPrefixSupport.Supported j
      (PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)) : Set ExtOrd)
      S.profile (u y))
    (hshort : ∀ y, Short j (u y))
    (he : ∀ y, min (v y) (grid j r.block) = min (u y) (grid j r.block)) :
    ∀ y, min (r.decoder (v y)) γ = min (σ (u y)) γ := by
  intro y
  exact (PrivateCatalogueRepair.cap_of_prefix r.outer_witness.mono r.outer_reaches
    (r.insertion.auxiliary_caps hs he y)).trans (r.outer_caps _ (hshort y))

/-- Every complete-field cap survives insertion and outgoing decoding. This
includes future fields, gate and cutoff, not merely the request prescription. -/
theorem complete_field_caps (f : TField P C) :
    min (r.decoder (r.insertion.encoded.profile f)) γ = min (σ (S.profile f)) γ := by
  change min (r.outer (r.insertion.decoder _)) γ = _
  rw [r.insertion.readback]
  exact (PrivateCatalogueRepair.cap_of_prefix r.outer_witness.mono r.outer_reaches
    (r.field_caps f)).trans
    (r.outer_caps _ (CanonicalPairedProfiles.inventory_short _ _ r.original_canonical f))

/-- All designated grid points, including unused ones, retain their original
external-cap readings through the composite decoder. -/
theorem grid_caps {x : ExtOrd}
    (hx : x ∈ PairedSlotComparison.sourceGrid j (Fintype.card (TField P C))) :
    min (r.decoder x) γ = min (σ x) γ := by
  have hs : Short j x := by
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact Or.inl rfl
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hx
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)
  exact r.auxiliary_caps (u := fun _ : Unit => x) (v := fun _ => x)
    (fun _ => Or.inr (Or.inl hx)) (fun _ => hs) (fun _ => rfl) ()

/-- Hosted finite-part orbit points need not themselves be used as fields.
Only capped readings, not uncapped invisible plateau readings, are retained. -/
theorem orbit_caps (f : TField P C) {i : ℕ} (hi : i ≤ j) :
    min (r.decoder (extVisibilityReplace (S.profile f) j i)) γ =
      min (σ (extVisibilityReplace (S.profile f) j i)) γ := by
  have hs := PrivateRowFactorization.short_replace
    (CanonicalPairedProfiles.inventory_short _ _ r.original_canonical f) le_rfl hi
  exact r.auxiliary_caps
    (u := fun _ : Unit => extVisibilityReplace (S.profile f) j i) (v := fun _ => _)
    (fun _ => Or.inr (Or.inr ⟨f, i, hi, rfl⟩)) (fun _ => hs) (fun _ => rfl) ()

/-- The composite need not be globally faithful. A faithful witness with the
same readings on all short sources is nevertheless constructed. -/
theorem exists_short_witness : ∃ τ, Witness (gTop j) τ ∧
    ∀ x, Short j x → τ x = r.decoder x := by
  exact comp_read (σ := r.insertion.decoder) (ν := r.outer)
    r.insertion.witness r.outer_witness le_rfl

end Result

/-- Owner-local factorization, the request LOW/HIGH fibre, normalization and
protected inversion, starting from the actual old source and lawful input.
The owner need only be full-scope; it need not be the distinguished receiving
owner. Literal top and long original semantic rows are permitted. -/
theorem exists_repair (c : Cell P.scheme) (hc : P.scheme.scope c = Finset.univ)
    {S : R.TState (P.scheme.grade c)} (hS : L.TAdmissible S)
    (hs : Synchronized S.st)
    (ha : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) (P.scheme.grade c))
    {p : P.scheme.below (effP nP (P.scheme.grade c)) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effP nP (P.scheme.grade c)) p)
    {σ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hσ : Witness (gTop (P.scheme.grade c)) σ) (hγ : SelfVis (P.scheme.grade c) γ)
    (hpos : ⊥ < γ) (hpc : γ < p (CappedDonor.Ref.reqCell c le_rfl))
    (hag : ∀ d, min (σ (S.st.u d)) γ = min (p d) γ) :
    Nonempty (Result (L := L) S p σ γ (p (CappedDonor.Ref.reqCell c le_rfl))) := by
  classical
  have hi := owner_index c hc
  let toEff := CellScheme.below.mono (D := P.scheme) (show GradedLe (P.scheme.cell c)
    (effP nP (P.scheme.grade c)) from hi ▸ GradedLe.refl _)
  let fromEff := CellScheme.below.mono (D := P.scheme) (show GradedLe (effP nP (P.scheme.grade c))
    (P.scheme.cell c) from hi ▸ GradedLe.refl _)
  let s := S.st.u ∘ toEff
  let p' := p ∘ toEff
  have hs' : RespectsSemanticsBelow P.rows (P.scheme.cell c) s :=
    hS.adm.u_respects.mono _
  have hp' : RespectsSemanticsBelow P.rows (P.scheme.cell c) p' := hp.mono _
  have hsread (e : P.scheme.below (P.scheme.cell c)) :
      s e = S.profile (.field (.req e.1)) := (profile_request S (toEff e)).symm
  obtain ⟨δ, hδ, hδpos, hreach, hfirst, ⟨F⟩⟩ :=
    PrivateRowFactorization.exists_factorization c (Fintype.card (TField P C)) hs' hp'
      (fun e => by rw [hsread]; exact CanonicalPairedProfiles.inventory_coded _ _ ha _)
      (fun e => by rw [hsread]; exact CanonicalPairedProfiles.inventory_short _ _ ha _)
      hσ hγ hpos hpc (fun e => hag (toEff e))
  rcases Finset.mem_insert.mp hδ with hδbot | hδgrid
  · exact (not_lt_of_ge (le_of_eq hδbot) hδpos).elim
  obtain ⟨B, hBmem, hB⟩ := Finset.mem_image.mp hδgrid
  change grid (P.scheme.grade c) B = δ at hB
  subst δ
  let v := F.source ∘ fromEff
  have hv : RespectsSemanticsBelow P.rows (effP nP (P.scheme.grade c)) v := F.lawful.mono _
  have hvprefix (d) : min (v d) (grid (P.scheme.grade c) B) =
      min (S.st.u d) (grid (P.scheme.grade c) B) := F.prefix_eq (fromEff d)
  obtain ⟨T, hT, hsT, hvT, hTcap, ⟨ins⟩⟩ :=
    ReceivingCatalogueFibres.exists_request_repair (P.scheme.grade_pos c) hS hs ha hv hvprefix
  refine ⟨{
    original_canonical := ha
    cap_pos := hpos
    cap_lt_owner := hpc
    owner_visible := (hp.orderly (CappedDonor.Ref.reqCell c le_rfl)).symm
    block := B
    cut_mem := Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨B, hBmem, rfl⟩)
    first_reach := hreach
    first_minimal := hfirst
    repaired := T
    admitted := hT
    synchronized := hsT
    field_caps := hTcap
    insertion := ins
    outer := F.outgoing
    outer_witness := F.witness
    outer_bound := F.bounded
    request_readback := ?_
    outer_reaches := F.reaches
    outer_caps := F.caps }⟩
  intro d
  rw [hvT]
  exact F.readback (fromEff d)

end
end VaughtConjecture.Knight.RequestCatalogueRepair

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.ReceivingBottomCatalogue
section _Consolidated_015

/-! # Independent bottom-cap catalogue supply on both original faces

At bottom cap no source prefix is protected. Use the proved bottom fibres,
resynchronize the source state, and construct terminal-block decoding into the
same canonical catalogue. This does not use positive-cap transport and does
not assert lawfulness of decoding a still-unconstructed physical renderer.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingBottomCatalogue
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingSupportedRepair
noncomputable section
variable {I : Type*} [Fintype I] {nP N J K j : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  {L : R.LowRef K}

/-- Constructed exact decoding of an entire source state. Unlike active repair,
there is no preserved grid cut or owner clipping in this bottom-cap output. -/
structure Insertion (T : R.TState j) where
  encoded : R.TState j
  admitted : L.TAdmissible encoded
  synchronized : Synchronized encoded.st
  canonical : encoded.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j
  decoder : ExtOrd → ExtOrd
  witness : Witness (gTop j) decoder
  readback : ∀ f, decoder (encoded.profile f) = T.profile f

/-- Literal-top handling moves tops into a fresh terminal block before
normalization and collapses the whole block afterward. No protected extra grid
is needed here: the external cap is bottom. -/
theorem exists_insertion (hj : 1 ≤ j) {T : R.TState j}
    (hT : L.TAdmissible T) (hs : Synchronized T.st) : Nonempty (Insertion (L := L) T) := by
  obtain ⟨l, β, _, hβdef, hβ, hcap, hproper, _, δ, hδ, hread⟩ :=
    L.exists_terminal_decoding hj hT 0
  let V := mapT (fun x => min x β) T
  have hbot : β ≠ ⊥ := by rw [hβdef]; exact ofOrd_ne_bot _
  have hsV : Synchronized V.st := hs.map (capWitness hβ hbot) hj
  refine ⟨{
    encoded := normalizeT V
    admitted := L.normalizeT_tadmissible hj hcap
    synchronized := normalizeT_synchronized hj hsV
    canonical := ?_
    decoder := δ
    witness := hδ
    readback := hread }⟩
  have he : (normalizeT V).profile = PairedSlotEncoding.normalize j V.profile :=
    funext (profile_normalizeT V)
  rw [he]
  exact CanonicalPairedProfiles.normalize_mem_inventory _ _ hproper

namespace Insertion
variable {T : R.TState j} (r : Insertion (L := L) T)

theorem catalogue : r.encoded.profile ∈ Catalogue (j := j) L :=
  ⟨r.canonical, r.encoded, r.admitted, r.synchronized, rfl⟩

theorem private_readback (d : C.scheme.below (effC J j)) :
    r.decoder (r.encoded.st.v d) = T.st.v d := by
  rw [← PrivateCatalogueRepair.profile_private r.encoded d, r.readback,
    PrivateCatalogueRepair.profile_private]

theorem request_readback (d : P.scheme.below (effP nP j)) :
    r.decoder (r.encoded.st.u d) = T.st.u d := by
  rw [← RequestCatalogueRepair.profile_request r.encoded d, r.readback,
    RequestCatalogueRepair.profile_request]

/-- Persistent observations are recovered on source states, not identified
with the numerical labels of arbitrary physical sections. -/
theorem persistent_readback (hj : 1 ≤ j) (hs : Synchronized T.st) (f : Field P C) :
    r.decoder (r.encoded.st.persistent f) = T.st.persistent f := by
  rw [r.synchronized f, hs f,
    r.witness.clause5 _ 1 (by rw [gTop_of_le hj]; exact le_top) 1 le_rfl]
  exact congrArg (fun x => extVisibilityReplace x 1 1) (r.readback (.field f))

end Insertion

/-- Independent private-face section supply, including active owner values and
literal top. No canonical old source or source-placement premise is needed. -/
theorem exists_private_section (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) {p : C.scheme.below (effC J j) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC J j) p) :
    ∃ T : R.TState j, T.st.v = p ∧ L.TAdmissible T ∧ Synchronized T.st ∧
      Nonempty (Insertion (L := L) T) := by
  obtain ⟨T, hT, hread, _⟩ := L.exists_private_lift_bot hS hp
  let U : R.TState j := ⟨resync T.st, T.b⟩
  have hU : L.TAdmissible U := hT.resync
  have hsU : Synchronized U.st := resync_synchronized hT.adm
  exact ⟨U, hread, hU, hsU, exists_insertion hj hU hsU⟩

/-- The request direction consumes its own proved bottom fibre, not a face
exchange. The complete encoded inventory remains `TField P C`. -/
theorem exists_request_section (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) {p : P.scheme.below (effP nP j) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (effP nP j) p) :
    ∃ T : R.TState j, T.st.u = p ∧ L.TAdmissible T ∧ Synchronized T.st ∧
      Nonempty (Insertion (L := L) T) := by
  obtain ⟨T, hT, hread, _⟩ := L.exists_request_lift_bot hS hp
  let U : R.TState j := ⟨resync T.st, T.b⟩
  have hU : L.TAdmissible U := hT.resync
  have hsU : Synchronized U.st := resync_synchronized hT.adm
  exact ⟨U, hread, hU, hsU, exists_insertion hj hU hsU⟩

end
end VaughtConjecture.Knight.ReceivingBottomCatalogue

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.ReceivingCatalogueSources
section _Consolidated_016

/-! # Admitted receiving catalogues on the fixed mixed carrier

The complete field inventory, finite controllers, rank anchors, grid and reserved
ceiling are constructed from the LOW/HIGH catalogue. Admission supplies the
lawful private restriction; no source-lawfulness field is assumed. This module
specializes the committed physical rows without claiming probe bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueSources
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
open ReceivingLadderCarrier
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  (L : R.LowRef K)

/-- Controllers are precisely admitted canonical profiles, not added repairs. -/
abbrev Controller := ↥(ReceivingSupportedRepair.Catalogue (j := 2) L)

instance : Fintype (Controller L) := (ReceivingSupportedRepair.catalogue_finite L).fintype

/-- Even literal tops in the actual receiving state supply a proper catalogue
controller, through the already constructed terminal-block insertion. -/
instance : Nonempty (Controller L) := by
  have h := (L.actual_tadmissible 2).resync
  obtain ⟨r⟩ := ReceivingBottomCatalogue.exists_insertion (by omega : 1 ≤ 2) h
    (resync_synchronized (L.actual_tadmissible 2).adm)
  exact ⟨⟨r.encoded.profile, r.catalogue⟩⟩

def fields (a : Controller L) : TField P C → ExtOrd := a.val

def state (a : Controller L) : R.TState 2 := a.property.2.choose

theorem state_admitted (a : Controller L) : L.TAdmissible (state L a) :=
  a.property.2.choose_spec.1

theorem state_synchronized (a : Controller L) : Synchronized (state L a).st :=
  a.property.2.choose_spec.2.1

theorem state_profile (a : Controller L) : (state L a).profile = fields L a :=
  a.property.2.choose_spec.2.2

def ranks (a : Controller L) (f : TField P C) : ℕ :=
  LadderScalarRendering.fieldRank (fields L a) f

def rungs : ℕ := Fintype.card (TField P C) + 1

def grid : Finset ExtOrd := PairedSlotComparison.sourceGrid 2 (Fintype.card (TField P C))

def ceiling : ExtOrd :=
  ofOrd (Ordinal.omega0 * (2 * Fintype.card (TField P C) + 1 : ℕ) + 2)

theorem rank_bound (a : Controller L) (f : TField P C) : ranks L a f < rungs (P := P) (C := C) :=
  Nat.lt_succ_of_le (LadderScalarRendering.fieldRank_le _ _)

theorem grid_bot : ⊥ ∈ grid (P := P) (C := C) := PairedSlotComparison.sourceGrid_bot _ _

theorem ceiling_mem : ceiling (P := P) (C := C) ∈ grid (P := P) (C := C) :=
  PairedSlotComparison.sourceGrid_endpoint le_rfl

theorem grid_visible {x : ExtOrd} (hx : x ∈ grid (P := P) (C := C)) : SelfVis 2 x :=
  PairedSlotComparison.sourceGrid_visible hx

theorem ceiling_visible : SelfVis 2 (ceiling (P := P) (C := C)) := grid_visible ceiling_mem

theorem grid_bound {x : ExtOrd} (hx : x ∈ grid (P := P) (C := C)) :
    x ≤ ceiling (P := P) (C := C) := by
  classical
  rcases Finset.mem_insert.mp hx with rfl | hx
  · exact bot_le
  · obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hx
    have hb' : b ≤ 2 * Fintype.card (TField P C) + 1 := by
      have := Finset.mem_range.mp hb
      omega
    apply ofOrd_le_ofOrd.mpr
    exact add_le_add (by gcongr) le_rfl

theorem grid_coded {x : ExtOrd} (hx : x ∈ grid (P := P) (C := C)) : IsCodedLabel 2 x := by
  classical
  rcases Finset.mem_insert.mp hx with rfl | hx
  · exact Or.inl rfl
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hx
    exact Or.inr ⟨b, 2, by omega, rfl⟩

theorem fields_bound (a : Controller L) (f : TField P C) :
    fields L a f ≤ ceiling (P := P) (C := C) := by
  refine (CanonicalPairedProfiles.inventory_bound _ _ a.property.1 f).trans ?_
  apply ofOrd_le_ofOrd.mpr
  exact add_le_add (by gcongr; omega) le_rfl

theorem fields_coded (a : Controller L) (f : TField P C) : IsCodedLabel 2 (fields L a f) := by
  rcases PrivateRowFactorization.code_spec
    (CanonicalPairedProfiles.inventory_coded _ _ a.property.1 f)
    (CanonicalPairedProfiles.inventory_short _ _ a.property.1 f) with hb | ⟨b, i, _, hi, he⟩
  · exact Or.inl hb
  · exact Or.inr ⟨b, i, by omega, he⟩

theorem field_grade_pos (f : Field P C) : 1 ≤ f.grade := by
  cases f with
  | req d => exact P.scheme.grade_pos d
  | priv d => exact C.scheme.grade_pos d
  | gate => exact le_rfl

theorem fields_visible (a : Controller L) (f : TField P C) : SelfVis 1 (fields L a f) := by
  rw [← state_profile L a]
  cases f with
  | cutoff => exact (state_admitted L a).b_vis
  | field f =>
      change SelfVis 1 ((state L a).st.sourceProfile f)
      by_cases hf : f.grade ≤ 2
      · rw [State.sourceProfile_of_present _ hf]
        exact ((state_admitted L a).adm.numeric_selfVis f hf).mono (field_grade_pos f)
      · rw [State.sourceProfile_of_future _ hf]
        exact (state_admitted L a).adm.persistent_selfVis f

/-- The map uses actual private occurrences, not a recoded private display. -/
def privateField (c : Cell C.scheme) : TField P C := .field (.priv c)

theorem private_read (a : Controller L) (c : Cell C.scheme) (hc : C.scheme.grade c ≤ 2) :
    fields L a (privateField c) = (state L a).st.v (privCell c hc) := by
  rw [← state_profile L a]
  exact PrivateCatalogueRepair.profile_private (state L a) (privCell c hc)

theorem private_visible (a : Controller L) (c : Cell C.scheme) (hc : C.scheme.grade c ≤ 2) :
    SelfVis (C.scheme.grade c) (fields L a (privateField c)) := by
  rw [private_read L a c hc]
  exact ((state_admitted L a).adm.v_respects.orderly (privCell c hc)).symm

section FixedCarrier
variable {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

def high : TField P C := privateField R.cap

theorem high_visible (a : Controller L) : SelfVis 2 (fields L a (high (R := R))) := by
  have h := private_visible L a R.cap (by rw [R.grade_cap])
  simpa only [high, R.grade_cap] using h

theorem private_lawful (a : Controller L) :
    RespectsSemantics C.rows (fun c => fields L a (privateField c)) := by
  have h := (state_admitted L a).adm.v_respects.toRespects
    (fun c => (present_priv_iff 2 c).mpr (gradeC_le c))
  convert h using 1
  funext c
  exact private_read L a c (gradeC_le c)

/-- The existing physical plan, with actual admitted controllers and their
rank anchors. Repeated anchors are not quotiented. -/
abbrev carrier := scheme (L := rungs (P := P) (C := C))
  (X := TField P C) (Q := Controller L) (U := Controller L) C.scheme hC

theorem complete : (carrier L hC).IsComplete :=
  ReceivingLadderCarrier.complete C.scheme hC (Nat.succ_pos _) C.complete

local notation "G" => grid (P := P) (C := C)
local notation "H" => ceiling (P := P) (C := C)

def source (a : Controller L) : Cell (carrier L hC) → ExtOrd :=
  ReceivingLadderSources.source C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H a

/-- Every physical auxiliary, including unused rungs and both mixed copies,
inherits its prefix equation from the complete field vector. -/
theorem source_prefix {a b : Controller L} {δ : ExtOrd} (hδ : δ ∈ grid (P := P) (C := C))
    (he : ∀ f, min (fields L a f) δ = min (fields L b f) δ)
    (d : Cell (carrier L hC)) :
    min (source L hC request a d) δ = min (source L hC request b d) δ :=
  ReceivingLadderSources.source_prefix C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H grid_bot le_rfl
    (fun _ _ => rfl) (fields_bound L) (fun _ => grid_bound) hδ he d

theorem source_supported (a : Controller L) (d : Cell (carrier L hC)) :
    SourcePrefixRows.Supported G 2 (fields L a) (source L hC request a d) :=
  ReceivingLadderSources.source_supported C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H grid_bot ceiling_mem 2 a d

def semantics : Semantics (carrier L hC) :=
  ReceivingLadderSemantics.semantics C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H C.rows grid_bot
    (fun _ => grid_visible) ceiling_visible (fields_visible L)
    (fun a c => private_visible L a c (gradeC_le c)) (high_visible L)

theorem coded : (semantics L hC request).IsCoded :=
  ReceivingLadderSemantics.coded C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H C.rows grid_bot
    (fun _ => grid_visible) ceiling_visible (fields_visible L)
    (fun a c => private_visible L a c (gradeC_le c)) (high_visible L)
    C.rows_coded (fun _ => grid_coded) (grid_coded ceiling_mem) (fields_coded L)

/-- Every original-private incidence follows from admission, including long
original rows; private lawfulness is no longer a premise of this theorem. -/
theorem private_incidence (a : Controller L) (node : Bool) (c : Cell C.scheme) :
    TransformsTo
      (fun d : (carrier L hC).below ((carrier L hC).cell (old C.scheme hC c)) =>
        (carrier L hC).grade d.1)
      ((semantics L hC request).E (old C.scheme hC c))
      (fun d => min
        (ReceivingLadderUpperRows.row (L := rungs (P := P) (C := C))
          C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node d.1)
        (ReceivingLadderUpperRows.row (L := rungs (P := P) (C := C))
          C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node (old C.scheme hC c))) :=
  ReceivingLadderSemantics.private_incidence C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H C.rows grid_bot
    (fun _ => grid_visible) ceiling_visible (fields_visible L)
    (fun b d => private_visible L b d (gradeC_le d)) (high_visible L)
    (private_lawful L) a node c

end FixedCarrier
end
end VaughtConjecture.Knight.ReceivingCatalogueSources

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.ReceivingCatalogueAdmission
section _Consolidated_017

/-! # Admission and the actual canonical receiving catalogue

V-C's scalar `SourceAdmitted` and KVC's catalogue use the same complete field
inventory, including the stored cutoff. Catalogue membership is exactly scalar
admission plus a proper canonical fixed point. Restriction and normalization
produce lower-grade catalogue members, not upper-grade replacements.

The admission module is ported unchanged from V-C's `cf78464`. These adapters
change neither the fixed catalogue nor any physical row.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueAdmission
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingSupportedRepair
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  (L : R.LowRef K)

/-- The two lane definitions coincide, with canonicality and properness explicit. -/
theorem mem_catalogue_iff {j : ℕ} {a : TField P C → ExtOrd} :
    a ∈ Catalogue (j := j) L ↔
      a ∈ CanonicalPairedProfiles.inventory (TField P C) j ∧ L.SourceAdmitted j a := Iff.rfl

/-- Scalar normalization is a catalogue member only when literal tops are
excluded; terminal properization remains a separate producer. -/
theorem normalize_mem {j : ℕ} (hj : 1 ≤ j) {a : TField P C → ExtOrd}
    (ha : L.SourceAdmitted j a) (hp : ∀ f, a f ≠ ⊤) :
    PairedSlotEncoding.normalize j a ∈ Catalogue (j := j) L :=
  (mem_catalogue_iff L).mpr
    ⟨CanonicalPairedProfiles.normalize_mem_inventory _ _ hp, ha.normalize L hj⟩

/-- A higher catalogue supplies a lower admitted profile with every field
retained before normalization. This implication has no upward converse here. -/
theorem restrict_admitted {i j : ℕ} (hij : i ≤ j) {a : TField P C → ExtOrd}
    (ha : a ∈ Catalogue (j := j) L) : L.SourceAdmitted i a :=
  ((mem_catalogue_iff L).mp ha).2.restrict L hij

/-- Downward normalization lands in the actual lower canonical catalogue.
Properness is derived from the original catalogue rather than added as a premise. -/
theorem restrict_normalize_mem {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j)
    {a : TField P C → ExtOrd} (ha : a ∈ Catalogue (j := j) L) :
    PairedSlotEncoding.normalize i a ∈ Catalogue (j := i) L :=
  normalize_mem L hi (restrict_admitted L hij ha) ha.1.2

/-- The frozen carrier's grade-two controller has a constructed grade-one
catalogue image. No grade-one repair is promoted back to a grade-two controller. -/
theorem controller_predecessor (a : ReceivingCatalogueSources.Controller L) :
    PairedSlotEncoding.normalize 1 a.val ∈ Catalogue (j := 1) L :=
  restrict_normalize_mem L le_rfl (by omega) a.property

end
end VaughtConjecture.Knight.ReceivingCatalogueAdmission

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.ReceivingCatalogueIncidences
section _Consolidated_018

/-! # Rank-row incidences with retained private owners

Rank compression preserves the source-block bottom condition at grade one.
Consequently the admitted private section supplies faithful locality for the
long lower ladder rows against original owners, not just upper-row locality.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueIncidences
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources LadderScalarRendering
noncomputable section

/-- Visible postprocessing needs bottom reflection only on the actual target
table. This is a constructed faithful witness, not transformation transitivity. -/
theorem postprocess {Y : Type*} [Finite Y] {E t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) E t) (hE : ∀ d, SelfVis 1 (E d))
    {f : ExtOrd → ExtOrd} (hm : Monotone f) (h0 : f ⊥ = ⊥)
    (hv : ∀ d, SelfVis 1 (f (t d))) (hb : ∀ d, f (t d) = ⊥ ↔ t d = ⊥) :
    TransformsTo (fun _ : Y => 1) E (fun d => f (t d)) := by
  apply LongGuardRows.transforms_of_visible_table hE hv
  · intro d e he
    obtain ⟨g, σ, _, _, _, hσ, _, hr⟩ := h
    apply hm
    rw [hr d, hr e]
    exact min_le_min (hσ he) le_rfl
  · intro d hd
    obtain ⟨g, σ, _, _, hσ, _, _, hr⟩ := h
    rw [hr d, hd, hσ, min_bot_left, h0]
  · intro d e he hd
    exact (hb e).mpr (LongGuardRows.bottom_of_same_block h he ((hb d).mp hd))

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)

theorem rank_zero_iff (a : Controller L) (f : TField P C) :
    ranks L a f = 0 ↔ fields L a f = ⊥ := by
  constructor
  · intro hz
    by_contra hn
    have hp := rank_pos (mem_values.mpr ⟨hn, f, rfl⟩)
    change 0 < ranks L a f at hp
    omega
  · intro hz
    change rank (values (fields L a)) (fields L a f) = 0
    rw [hz]
    exact rank_bot (bot_not_values (fields L a))

/-- All original grade-one rows, including long rows, admit the lower
rank-coded source restriction of every catalogue controller. -/
theorem private_rank_locality (a : Controller L) (t : ℕ) (c : Cell C.scheme)
    (hc : C.scheme.grade c = 1) :
    TransformsTo (fun d : C.scheme.below (C.scheme.cell c) => C.scheme.grade d.1)
      (C.rows.E c)
      (fun d => min (SupportLadderRows.source t (ranks L a (privateField d.1)))
        (SupportLadderRows.source t (ranks L a (privateField c)))) := by
  have hg (d : C.scheme.below (C.scheme.cell c)) : C.scheme.grade d.1 = 1 :=
    le_antisymm (d.2.2.trans_eq hc) (C.scheme.grade_pos d.1)
  have hgrade : (fun d : C.scheme.below (C.scheme.cell c) => C.scheme.grade d.1) =
      (fun _ => 1) := funext hg
  rw [hgrade]
  by_cases ht : t = 0
  · subst t
    have hz (i : ℕ) : SupportLadderRows.source 0 i = ⊥ :=
      (SupportLadderRows.source_bot_iff _ _).mpr (Nat.min_zero i)
    simp only [hz, min_self]
    exact TransformsTo.to_bot _
  let f : ExtOrd → ExtOrd := fun x => SupportLadderRows.source t (rank (values (fields L a)) x)
  have hm : Monotone f := (SupportLadderRows.source_mono t).comp (rank_mono _)
  have h0 : f ⊥ = ⊥ := by simp only [f, rank_bot (bot_not_values _), SupportLadderRows.source_zero]
  have hz (d : TField P C) : f (fields L a d) = ⊥ ↔ fields L a d = ⊥ := by
    change SupportLadderRows.source t (ranks L a d) = ⊥ ↔ _
    rw [SupportLadderRows.source_bot_iff, Nat.min_eq_zero_iff, or_iff_left ht]
    exact rank_zero_iff L a d
  have hp := (private_lawful L a).locality c
  rw [hgrade] at hp
  have he (d : C.scheme.below (C.scheme.cell c)) :
      f (min (fields L a (privateField d.1)) (fields L a (privateField c))) =
        min (SupportLadderRows.source t (ranks L a (privateField d.1)))
          (SupportLadderRows.source t (ranks L a (privateField c))) := hm.map_min
  have hout := postprocess hp
    (fun d => by simpa only [hg d] using (C.rows.orderly c d).symm) hm h0
    (fun _ => SupportLadderRows.source_visible _ _)
    (fun d => by rw [hm.map_min, min_eq_bot, hz, hz, min_eq_bot])
  simpa only [he] using hout

variable (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

/-- The rank-coded locality transported to the literal physical lower domain
of an inherited owner. Both mixed copies use this same incidence. -/
theorem ladder_private_incidence
    (v : SupportLadderRows.Point (rungs (P := P) (C := C)) (TField P C) (Controller L))
    (c : Cell C.scheme) (hc : C.scheme.grade c = 1) :
    TransformsTo
      (fun d : (carrier L hC).below ((carrier L hC).cell (old C.scheme hC c)) =>
        (carrier L hC).grade d.1)
      ((semantics L hC request).E (old C.scheme hC c))
      (fun d => min
        (ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
          (ranks L) v d.1)
        (ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
          (ranks L) v (old C.scheme hC c))) := by
  have ht := (private_rank_locality L (SupportLadderRows.parent v)
    (SupportLadderRows.ceiling (ranks L) v) c hc).reindex
      (oldArg (L := rungs (P := P) (C := C)) (X := TField P C)
        (Q := Controller L) (U := Controller L) C.scheme hC c)
  have hg : (fun d : (carrier L hC).below ((carrier L hC).cell (old C.scheme hC c)) =>
      C.scheme.grade (oldArg C.scheme hC c d).1) = (fun d => (carrier L hC).grade d.1) :=
    funext (oldArg_grade C.scheme hC c)
  simp only [Function.comp_def] at ht
  rw [hg] at ht
  convert ht using 1
  · funext d
    exact ReceivingLadderSemantics.inherited C.scheme hC privateField (.field (.req request))
      (high (R := R)) (ranks L) (fields L) id (grid (P := P) (C := C))
      (ReceivingCatalogueSources.ceiling (P := P) (C := C)) C.rows grid_bot
      (fun _ => grid_visible) ceiling_visible (fields_visible L)
      (fun a e => private_visible L a e (gradeC_le e)) (high_visible L) c d
  · funext d
    obtain ⟨e, rfl⟩ := below_old C.scheme hC c d
    rw [ReceivingLadderCarrier.oldArg_oldBelow]
    simp only [ReceivingLadderCarrier.oldBelow, ladderRow_old]

/-- A positive monotone rank table gives faithful locality on the entire
physical grade-one lower domain, including original cells and both copies. -/
theorem lowerImage_locality (a : Controller L) (f : ℕ → ExtOrd)
    (hf : Monotone f) (h0 : f 0 = ⊥) (hv : ∀ i, SelfVis 1 (f i))
    (hp : ∀ i, 0 < i → i ≤ rungs (P := P) (C := C) → f i ≠ ⊥)
    (b : Bool)
    (v : SupportLadderRows.Point (rungs (P := P) (C := C)) (TField P C) (Controller L)) :
    TransformsTo
      (fun d : (carrier L hC).below ((carrier L hC).cell (added C.scheme hC (.ladder b v))) =>
        (carrier L hC).grade d.1)
      ((semantics L hC request).E (added C.scheme hC (.ladder b v)))
      (fun d => min
        (lowerImage C.scheme hC privateField (.field (.req request)) (ranks L) a f d.1)
        (f (SupportLadderRows.index (ranks L) a v))) := by
  let e := SupportLadderRows.index (ranks L) a v
  have hec : e ≤ SupportLadderRows.ceiling (ranks L) v := min_le_right _ _
  have hel : e ≤ rungs (P := P) (C := C) := SupportLadderRows.index_le a v
  have he (d : Cell (carrier L hC)) :
      min (lowerImage C.scheme hC privateField (.field (.req request)) (ranks L) a f d)
        (f e) = f (min (lowerIndex C.scheme hC privateField (.field (.req request))
          (ranks L) (SupportLadderRows.parent v) d) e) := by
    change min (f _) (f e) = _
    rw [← hf.map_min]
    apply congrArg f
    have hag := lowerIndex_agreement C.scheme hC privateField (.field (.req request))
      (ranks L) a (SupportLadderRows.parent v) d
    dsimp only [e, SupportLadderRows.index]
    grind
  have hgrade : (fun d : (carrier L hC).below
      ((carrier L hC).cell (added C.scheme hC (.ladder b v))) => (carrier L hC).grade d.1) =
      (fun _ => 1) := funext (below_ladder_grade C.scheme hC b v)
  rw [hgrade]
  have htarget : (fun d : (carrier L hC).below
      ((carrier L hC).cell (added C.scheme hC (.ladder b v))) =>
      min (lowerImage C.scheme hC privateField (.field (.req request)) (ranks L) a f d.1)
        (f (SupportLadderRows.index (ranks L) a v))) =
      (fun d => f (min (lowerIndex C.scheme hC privateField (.field (.req request))
        (ranks L) (SupportLadderRows.parent v) d.1) e)) := funext (fun d => he d.1)
  rw [htarget]
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added]
  by_cases hz : e = 0
  · simp only [hz, Nat.min_zero, h0]
    exact TransformsTo.to_bot _
  · have ht := SupportLadderRows.transforms_positive
      (fun d : (carrier L hC).below
        ((carrier L hC).cell (added C.scheme hC (.ladder b v))) =>
        lowerIndex C.scheme hC privateField (.field (.req request)) (ranks L)
          (SupportLadderRows.parent v) d.1)
      (SupportLadderRows.ceiling (ranks L) v) (fun i => f (min i e))
      (fun _ _ h => hf (min_le_min_right _ h)) (by simpa using h0) (fun _ => hv _)
      (fun i hi _ => hp _ (by omega) ((min_le_right _ _).trans hel))
    simpa only [ladderRow, min_assoc, min_eq_right hec] using ht

local notation "H" => ReceivingCatalogueSources.ceiling (P := P) (C := C)
local notation "G" => grid (P := P) (C := C)
local notation "D" => carrier L hC
local notation "T" => SupportLadderRows.Point (rungs (P := P) (C := C))
  (TField P C) (Controller L)

/-- The rendered upper source and rank table coincide on every actual
grade-one occurrence, not merely on the abstract ladder table. -/
theorem source_lower (a : Controller L) (d : Cell D) (hd : (D).grade d = 1) :
    source L hC request a d =
      lowerImage C.scheme hC privateField (.field (.req request)) (ranks L) a
        (LadderScalarRendering.level (values (fields L a)) H) d := by
  rcases ReceivingLadderCarrier.cell_cases C.scheme hC d with ⟨c, rfl⟩ | ⟨z, rfl⟩
  · simp only [source, ReceivingLadderSources.source_old, lowerImage, lowerIndex, view_old]
    exact (field_readback _ _ _).symm
  · cases z with
    | request =>
        simp only [source, ReceivingLadderSources.source_request, lowerImage, lowerIndex,
          view_added]
        exact (field_readback _ _ _).symm
    | ladder b v =>
        simp only [source, ReceivingLadderSources.source_ladder, lowerImage, lowerIndex,
          view_added, render, SupportLadderRows.image, id_eq]
    | upper b c node =>
        change (scheme C.scheme hC).grade (added C.scheme hC (.upper b c node)) = 1 at hd
        rw [ReceivingLadderCarrier.upper_grade] at hd
        exact (by decide : (2 : ℕ) ≠ 1) hd |>.elim
    | apex =>
        have hg : (D).grade (added C.scheme hC .apex) = 3 :=
          congrArg Prod.snd (added_index C.scheme hC .apex)
        omega

/-- Every weighted upper source has a faithful incidence with every lower
ladder owner on its complete actual lower domain. -/
theorem upper_ladder_incidence (a : Controller L) (node b : Bool) (v : T) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC (.ladder b v))) => (D).grade d.1)
      ((semantics L hC request).E (added C.scheme hC (.ladder b v)))
      (fun d => min
        (ReceivingLadderUpperRows.row C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node d.1)
        (ReceivingLadderUpperRows.row (L := rungs (P := P) (C := C))
          C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node
            (added C.scheme hC (.ladder b v)))) := by
  have hb := values_bound (fields_bound L a)
  have ht := lowerImage_locality L hC request a
    (LadderScalarRendering.level (values (fields L a)) H)
    (level_mono hb) (level_zero _ _) (level_visible (fields_visible L a)
      (ceiling_visible.mono (by omega : 1 ≤ 2)))
    (fun _ hi _ => level_pos (bot_not_values _) hb (ofOrd_ne_bot _) hi) b v
  have hw := ReceivingLadderUpperRows.weight_visible (high (R := R)) (fields L) H
    (high_visible L) ceiling_visible a node
  have hcap := ht.cap (K := 2)
    (fun d => (below_ladder_grade C.scheme hC b v d).le.trans (by omega : 1 ≤ 2)) hw
  convert hcap using 1
  funext d
  have he := source_lower L hC request a d.1 (below_ladder_grade C.scheme hC b v d)
  have hv : source L hC request a (added C.scheme hC (.ladder b v)) =
      LadderScalarRendering.level (values (fields L a)) H
        (SupportLadderRows.index (ranks L) a v) := by
    simp only [source, ReceivingLadderSources.source_ladder, render, SupportLadderRows.image,
      id_eq]
  change min (min (source L hC request a d.1) _)
    (min (source L hC request a (added C.scheme hC (.ladder b v))) _) = _
  rw [he, hv]
  grind

/-- Incidences between lower ladder rows also hold on original occurrences,
not just between their auxiliary columns. -/
theorem ladder_ladder_incidence (w v : T) (b : Bool) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC (.ladder b v))) => (D).grade d.1)
      ((semantics L hC request).E (added C.scheme hC (.ladder b v)))
      (fun d => min
        (ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
          (ranks L) w d.1)
        (ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
          (ranks L) w (added C.scheme hC (.ladder b v)))) := by
  by_cases hz : SupportLadderRows.ceiling (ranks L) w = 0
  · have he (d : Cell D) : ladderRow C.scheme hC privateField (.field (.req request))
        (ranks L) w d = ⊥ := by
      apply (SupportLadderRows.source_bot_iff _ _).mpr
      simp only [hz, Nat.min_zero]
    simp only [he, min_self]
    exact TransformsTo.to_bot _
  · have ht := lowerImage_locality L hC request (SupportLadderRows.parent w)
      (SupportLadderRows.source (SupportLadderRows.ceiling (ranks L) w))
      (SupportLadderRows.source_mono _) (SupportLadderRows.source_zero _)
      (SupportLadderRows.source_visible _)
      (fun i hi _ hb => by have := (SupportLadderRows.source_bot_iff _ _).mp hb; omega) b v
    simpa only [lowerImage, ladderRow, lowerIndex, view_added] using ht

/-- The catalogue-derived grid and rank hypotheses also discharge every
incidence between weighted upper owners on the actual physical domains. -/
theorem upper_upper_incidence (a c : Controller L) (node full other : Bool) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC (.upper full c other))) =>
        (D).grade d.1)
      ((semantics L hC request).E (added C.scheme hC (.upper full c other)))
      (fun d => min
        (ReceivingLadderUpperRows.row C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node d.1)
        (ReceivingLadderUpperRows.row (L := rungs (P := P) (C := C))
          C.scheme hC privateField (.field (.req request))
          (high (R := R)) (ranks L) (fields L) id G H a node
            (added C.scheme hC (.upper full c other)))) := by
  simpa only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added] using
    ReceivingLadderUpperRows.upper_locality (L := rungs (P := P) (C := C))
      C.scheme hC privateField (.field (.req request))
      (high (R := R)) (ranks L) (fields L) id G H grid_bot (fun _ => grid_visible)
      ceiling_visible (high_visible L) le_rfl (fun _ _ => rfl) (fields_bound L)
      (fun _ => grid_bound) a c node full other

end
end VaughtConjecture.Knight.ReceivingCatalogueIncidences

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.ReceivingCatalogueAvailability
section _Consolidated_019

/-! # Actual mixed-index availability witnesses

The spare terminal rung reaches the reserved ceiling. Parent leaves therefore
dominate every coordinate of a weighted upper row. The witnesses below are
actual occurrences inside the requested lower domain, at either mixed scope.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueAvailability
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources
noncomputable section

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

local notation "D" => carrier L hC
local notation "H" => ReceivingCatalogueSources.ceiling (P := P) (C := C)
local notation "G" => grid (P := P) (C := C)
local notation "T" => SupportLadderRows.Point (rungs (P := P) (C := C))
  (TField P C) (Controller L)

abbrev upperRow (a : Controller L) (node : Bool) : Cell D → ExtOrd :=
  ReceivingLadderUpperRows.row C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H a node

def terminal (a : Controller L) : T :=
  SupportLadderRows.leaf (show 0 < rungs (P := P) (C := C) from Nat.succ_pos _) a

theorem terminal_source (a : Controller L) (b : Bool) :
    source L hC request a (added C.scheme hC (.ladder b (terminal L a))) = H := by
  simp only [source, ReceivingLadderSources.source_ladder, LadderScalarRendering.render,
    SupportLadderRows.image, id_eq, terminal]
  rw [SupportLadderRows.index_leaf, FiniteProfileControllers.cut_refl]
  apply ite_eq_left
  exact Nat.lt_succ_of_le (LadderScalarRendering.values_card_le (fields L a))

theorem upper_terminal (a : Controller L) (node b : Bool) :
    upperRow L hC request a node (added C.scheme hC (.ladder b (terminal L a))) =
      ReceivingLadderUpperRows.weight (high (R := R)) (fields L) H a node := by
  change min (source L hC request a _) _ = _
  rw [terminal_source]
  exact min_eq_right (ReceivingLadderUpperRows.weight_le (high (R := R)) (fields L) H
    (fields_bound L) a node)

theorem upper_parent (a : Controller L) (node b : Bool) :
    upperRow L hC request a node (added C.scheme hC (.upper b a false)) =
      ReceivingLadderUpperRows.weight (high (R := R)) (fields L) H a node :=
  ReceivingLadderUpperRows.parent_read C.scheme hC privateField (.field (.req request))
    (high (R := R)) (ranks L) (fields L) id G H ceiling_mem (fun _ => grid_bound)
    (fields_bound L) a node b

/-- Grade-one mixed availability for a weighted upper row, with the spare
rung as the explicit witness in the actual owner domain. -/
theorem upper_available_one (a : Controller L) (node full b : Bool)
    (hs : scope b ⊆ scope full)
    (d : (D).below ((D).cell (added C.scheme hC (.upper full a node)))) :
    ∃ e : (D).below ((D).cell (added C.scheme hC (.upper full a node))),
      (D).cell e.1 = (scope b, 1) ∧
      upperRow L hC request a node d.1 ≤ upperRow L hC request a node e.1 := by
  refine ⟨⟨added C.scheme hC (.ladder b (terminal L a)), ?_⟩, added_index _ _ _, ?_⟩
  · rw [added_index, added_index]
    exact ⟨hs, by change 1 ≤ 2; omega⟩
  · rw [upper_terminal]
    exact min_le_right _ _

/-- Grade-two mixed availability, with the same profile's leaf, not an
assumed active controller and not a maximum of numerical readouts. -/
theorem upper_available_two (a : Controller L) (node full b : Bool)
    (hs : scope b ⊆ scope full)
    (d : (D).below ((D).cell (added C.scheme hC (.upper full a node)))) :
    ∃ e : (D).below ((D).cell (added C.scheme hC (.upper full a node))),
      (D).cell e.1 = (scope b, 2) ∧
      upperRow L hC request a node d.1 ≤ upperRow L hC request a node e.1 := by
  refine ⟨⟨added C.scheme hC (.upper b a false), ?_⟩, added_index _ _ _, ?_⟩
  · rw [added_index, added_index]
    exact ⟨hs, le_rfl⟩
  · rw [upper_parent]
    exact min_le_right _ _

theorem ladder_terminal (v : T) (b : Bool) :
    ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request))
      (ranks L) v (added C.scheme hC (.ladder b (terminal L (SupportLadderRows.parent v)))) =
      SupportLadderRows.source (SupportLadderRows.ceiling (ranks L) v)
        (rungs (P := P) (C := C)) := by
  rw [ladderRow_ladder]
  simp only [SupportLadderRows.row, terminal]
  rw [SupportLadderRows.index_leaf, FiniteProfileControllers.cut_refl]

/-- Every lower row has its own parent terminal rung in each permitted
mixed lower domain, including shadows of rank zero. -/
theorem ladder_available (v : T) (full b : Bool) (hs : scope b ⊆ scope full)
    (d : (D).below ((D).cell (added C.scheme hC (.ladder full v)))) :
    ∃ e : (D).below ((D).cell (added C.scheme hC (.ladder full v))),
      (D).cell e.1 = (scope b, 1) ∧
      ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v d.1 ≤
        ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v e.1 := by
  refine ⟨⟨added C.scheme hC (.ladder b (terminal L (SupportLadderRows.parent v))), ?_⟩,
    added_index _ _ _, ?_⟩
  · rw [added_index, added_index]
    exact ⟨hs, le_rfl⟩
  · rw [ladder_terminal]
    apply (SupportLadderRows.source_le_iff _ _ _).mpr
    have ht := SupportLadderRows.ceiling_le (fun a f => (rank_bound L a f).le) v
    rw [min_eq_right ht]
    exact min_le_right _ _

/-- Availability at inherited indices is supplied by the admitted private
section, and the witness remains in the actual upper owner's lower domain. -/
theorem upper_available_old (a : Controller L) (node full : Bool)
    (d e : Cell C.scheme) (hs : C.scheme.scope d ⊆ C.scheme.scope e)
    (hg : C.scheme.grade d = C.scheme.grade e)
    (he : GradedLe ((D).cell (old C.scheme hC e))
      ((D).cell (added C.scheme hC (.upper full a node)))) :
    ∃ w : (D).below ((D).cell (added C.scheme hC (.upper full a node))),
      (D).cell w.1 = (D).cell (old C.scheme hC e) ∧
      upperRow L hC request a node (old C.scheme hC d) ≤
        upperRow L hC request a node w.1 := by
  obtain ⟨c, hc, hle⟩ := (private_lawful L a).availability d e hs hg
  have hi : (D).cell (old C.scheme hC c) = (D).cell (old C.scheme hC e) := by
    simp only [old_index, CellScheme.scope, CellScheme.grade, hc]
  refine ⟨⟨old C.scheme hC c, hi.symm ▸ he⟩, hi, ?_⟩
  simpa only [upperRow, ReceivingLadderUpperRows.row, ReceivingLadderSources.source_old] using
    min_le_min_right (ReceivingLadderUpperRows.weight (high (R := R)) (fields L) H a node) hle

/-- The same original availability witness survives rank compression, with
no requirement that different original readings be identified. -/
theorem ladder_available_old (v : T) (full : Bool)
    (d e : Cell C.scheme) (hs : C.scheme.scope d ⊆ C.scheme.scope e)
    (hg : C.scheme.grade d = C.scheme.grade e)
    (he : GradedLe ((D).cell (old C.scheme hC e))
      ((D).cell (added C.scheme hC (.ladder full v)))) :
    ∃ w : (D).below ((D).cell (added C.scheme hC (.ladder full v))),
      (D).cell w.1 = (D).cell (old C.scheme hC e) ∧
      ladderRow (U := Controller L) C.scheme hC privateField (.field (.req request)) (ranks L) v
        (old C.scheme hC d) ≤
      ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v w.1 := by
  obtain ⟨c, hc, hle⟩ := (private_lawful L (SupportLadderRows.parent v)).availability d e hs hg
  have hi : (D).cell (old C.scheme hC c) = (D).cell (old C.scheme hC e) := by
    simp only [old_index, CellScheme.scope, CellScheme.grade, hc]
  refine ⟨⟨old C.scheme hC c, hi.symm ▸ he⟩, hi, ?_⟩
  simp only [ladderRow_old]
  exact (SupportLadderRows.source_mono _)
    (LadderScalarRendering.rank_mono
      (LadderScalarRendering.values (fields L (SupportLadderRows.parent v))) hle)

end
end VaughtConjecture.Knight.ReceivingCatalogueAvailability

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.ReceivingCatalogueConsistency
section _Consolidated_020

/-! # Consistency of the catalogue-derived fixed receiving carrier

The rows are unchanged. This closes the incidence and availability ledger;
bountifulness, and hence packaging a legal scheme, remain separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueConsistency
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources ReceivingCatalogueIncidences ReceivingCatalogueAvailability
noncomputable section

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

local notation "D" => carrier L hC
local notation "E" => semantics L hC request
local notation "T" => SupportLadderRows.Point (rungs (P := P) (C := C))
  (TField P C) (Controller L)

@[simp] theorem row_old (a : Cell C.scheme)
    (d : (D).below ((D).cell (old C.scheme hC a))) :
    (E).E (old C.scheme hC a) d = C.rows.E a (oldArg C.scheme hC a d) :=
  ReceivingLadderSemantics.inherited _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

@[simp] theorem row_request
    (d : (D).below ((D).cell (added C.scheme hC .request))) :
    (E).E (added C.scheme hC .request) d = SupportLadderRows.source 1 1 := by
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added]

@[simp] theorem row_ladder (b : Bool) (v : T)
    (d : (D).below ((D).cell (added C.scheme hC (.ladder b v)))) :
    (E).E (added C.scheme hC (.ladder b v)) d =
      ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v d.1 := by
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added]

@[simp] theorem row_upper (b : Bool) (a : Controller L) (node : Bool)
    (d : (D).below ((D).cell (added C.scheme hC (.upper b a node)))) :
    (E).E (added C.scheme hC (.upper b a node)) d =
      upperRow L hC request a node d.1 := by
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added, upperRow]

@[simp] theorem row_apex (d : (D).below ((D).cell (added C.scheme hC .apex))) :
    (E).E (added C.scheme hC .apex) d = ⊥ := by
  simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
    view_added]

/-- The fresh singleton has exactly one actual occurrence in its lower domain. -/
theorem below_request (d : (D).below ((D).cell (added C.scheme hC .request))) :
    d.1 = added C.scheme hC .request := by
  rcases ReceivingLadderCarrier.cell_cases C.scheme hC d.1 with ⟨a, ha⟩ | ⟨z, hz⟩
  · have hs := d.2.1
    rw [ha, old_index, added_index] at hs
    have hempty : C.scheme.scope a = ∅ := by
      apply Finset.eq_empty_of_forall_notMem
      intro i hi
      have hi' := hs (Finset.mem_image.mpr ⟨i, hi, rfl⟩)
      have he : (Fin.castSuccEmb i : Fin 3) = 2 := Finset.mem_singleton.mp hi'
      have hv := congrArg Fin.val he
      have hil := i.isLt
      change i.val = 2 at hv
      omega
    have hpos := C.scheme.grade_pos a
    have hcard := C.scheme.grade_le_card_scope a
    rw [hempty, Finset.card_empty] at hcard
    omega
  · cases z with
    | request => exact hz
    | ladder b v =>
        have hs := d.2.1
        rw [hz, added_index, added_index] at hs
        have hh := hs (show (0 : Fin 3) ∈ scope b by cases b <;> decide)
        simp [ReceivingLadderCarrier.newIndex] at hh
    | upper b a node =>
        have hs := d.2.1
        rw [hz, added_index, added_index] at hs
        have hh := hs (show (0 : Fin 3) ∈ scope b by cases b <;> decide)
        simp [ReceivingLadderCarrier.newIndex] at hh
    | apex =>
        have hh := d.2.2
        rw [hz, added_index, added_index] at hh
        change 3 ≤ 1 at hh
        omega

/-- Every orderly reading at the singleton admits its faithful local witness. -/
theorem request_incidence (x : ExtOrd) (hx : SelfVis 1 x) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC .request)) => (D).grade d.1)
      ((E).E (added C.scheme hC .request)) (fun _ => x) := by
  rw [show (E).E (added C.scheme hC .request) =
    (fun _ => SupportLadderRows.source 1 1) from funext (row_request L hC request)]
  apply transformsTo_const_const
  · intro d
    simpa only [CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using d.2.2
  · intro h
    have hh := (SupportLadderRows.source_bot_iff 1 1).mp h
    omega
  · exact hx

theorem request_consistent : RespectsSemanticsBelow E
    ((D).cell (added C.scheme hC .request)) ((E).E (added C.scheme hC .request)) := by
  refine ⟨(E).orderly _, ?_, ?_⟩
  · intro s
    have hs := below_request L hC s
    rcases s with ⟨s, hs'⟩
    dsimp only at hs
    subst s
    simpa only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
      view_added, min_self] using request_incidence L hC request
      (SupportLadderRows.source 1 1) (SupportLadderRows.source_visible 1 1)
  · intro s t _ _
    exact ⟨t, rfl, by simp only [row_request, le_refl]⟩

theorem apex_consistent : RespectsSemanticsBelow E
    ((D).cell (added C.scheme hC .apex)) ((E).E (added C.scheme hC .apex)) := by
  refine ⟨(E).orderly _, ?_, ?_⟩
  · intro s
    simpa only [row_apex, min_self] using TransformsTo.to_bot ((E).E s.1)
  · intro s t _ _
    exact ⟨t, rfl, by simp only [row_apex, le_refl]⟩

/-- Inherited consistency uses the actual lower-domain bijection, including
all original occurrences at repeated indices and long inherited rows. -/
theorem old_consistent (c : Cell C.scheme) : RespectsSemanticsBelow E
    ((D).cell (old C.scheme hC c)) ((E).E (old C.scheme hC c)) := by
  let e : (D).below ((D).cell (old C.scheme hC c)) ≃ C.scheme.below (C.scheme.cell c) :=
    ⟨oldArg C.scheme hC c, ReceivingLadderCarrier.oldBelow C.scheme hC c,
      oldArg_spec C.scheme hC c, ReceivingLadderCarrier.oldArg_oldBelow C.scheme hC c⟩
  have hg : ∀ a, (D).grade a.1 = C.scheme.grade (e a).1 :=
    fun a => (oldArg_grade C.scheme hC c a).symm
  have hs : ∀ a b, (D).scope a.1 ⊆ (D).scope b.1 ↔
      C.scheme.scope (e a).1 ⊆ C.scheme.scope (e b).1 := by
    intro a b
    obtain ⟨a, rfl⟩ := below_old C.scheme hC c a
    obtain ⟨b, rfl⟩ := below_old C.scheme hC c b
    change (D).scope (old C.scheme hC a.1) ⊆ (D).scope (old C.scheme hC b.1) ↔
      C.scheme.scope (oldArg C.scheme hC c (ReceivingLadderCarrier.oldBelow C.scheme hC c a)).1 ⊆
      C.scheme.scope (oldArg C.scheme hC c (ReceivingLadderCarrier.oldBelow C.scheme hC c b)).1
    rw [ReceivingLadderCarrier.oldArg_oldBelow, ReceivingLadderCarrier.oldArg_oldBelow]
    simpa only [CellScheme.scope, old_index] using
      (Finset.image_subset_image_iff Fin.castSuccEmb.injective
        (s := C.scheme.scope a.1) (t := C.scheme.scope b.1))
  have hr : ∀ (s : (D).below ((D).cell (old C.scheme hC c)))
      (d : (D).below ((D).cell s.1))
      (hd : GradedLe (C.scheme.cell (e ⟨d.1, d.2.trans s.2⟩).1)
        (C.scheme.cell (e s).1)),
      (E).E s.1 d = C.rows.E (e s).1 ⟨(e ⟨d.1, d.2.trans s.2⟩).1, hd⟩ := by
    intro s d hd
    obtain ⟨s, rfl⟩ := below_old C.scheme hC c s
    obtain ⟨d, rfl⟩ := below_old C.scheme hC s.1 d
    have hes : e (ReceivingLadderCarrier.oldBelow C.scheme hC c s) = s := e.apply_symm_apply s
    have hed : (e ⟨old C.scheme hC d.1, d.2.trans s.2 |> fun h =>
        by rw [old_index, old_index]; exact ⟨Finset.image_subset_image h.1, h.2⟩⟩).1 = d.1 := by
      exact congrArg Subtype.val (e.apply_symm_apply ⟨d.1, d.2.trans s.2⟩)
    change (E).E (old C.scheme hC s.1) (ReceivingLadderCarrier.oldBelow C.scheme hC s.1 d) = _
    rw [row_old, ReceivingLadderCarrier.oldArg_oldBelow]
    revert hd
    rw [hes]
    intro hd
    apply congrArg (C.rows.E s.1)
    exact Subtype.ext hed.symm
  have hh := RespectsSemanticsBelow.of_equiv e hg hs hr (C.consistent c)
  simpa only [e, Equiv.coe_fn_mk, ← row_old L hC request c] using hh

/-- Exhaustive availability reduction below a grade-at-most-two owner. The
request is a singleton, original targets use original availability, and each
mixed target uses its own actual-index witness. -/
theorem availability_cases (c : Cell D) (hc : (D).grade c ≤ 2) (r : Cell D → ExtOrd)
    (hold : ∀ (d e : Cell C.scheme), C.scheme.scope d ⊆ C.scheme.scope e →
      C.scheme.grade d = C.scheme.grade e →
      GradedLe ((D).cell (old C.scheme hC e)) ((D).cell c) →
      ∃ w : (D).below ((D).cell c), (D).cell w.1 = (D).cell (old C.scheme hC e) ∧
        r (old C.scheme hC d) ≤ r w.1)
    (hone : ∀ b, GradedLe (scope b, 1) ((D).cell c) →
      ∀ d : (D).below ((D).cell c), ∃ w : (D).below ((D).cell c),
        (D).cell w.1 = (scope b, 1) ∧ r d.1 ≤ r w.1)
    (htwo : ∀ b, GradedLe (scope b, 2) ((D).cell c) →
      ∀ d : (D).below ((D).cell c), ∃ w : (D).below ((D).cell c),
        (D).cell w.1 = (scope b, 2) ∧ r d.1 ≤ r w.1)
    (s t : (D).below ((D).cell c))
    (hs : (D).scope s.1 ⊆ (D).scope t.1) (hg : (D).grade s.1 = (D).grade t.1) :
    ∃ w : (D).below ((D).cell c), (D).cell w.1 = (D).cell t.1 ∧ r s.1 ≤ r w.1 := by
  rcases ReceivingLadderCarrier.cell_cases C.scheme hC t.1 with ⟨e, he⟩ | ⟨z, hz⟩
  · have hst : GradedLe ((D).cell s.1) ((D).cell (old C.scheme hC e)) :=
      he ▸ ⟨hs, hg.le⟩
    obtain ⟨d, hd⟩ := below_old C.scheme hC e ⟨s.1, hst⟩
    have hsd : s.1 = old C.scheme hC d.1 := (congrArg Subtype.val hd).symm
    have hge : C.scheme.grade d.1 = C.scheme.grade e := by
      simpa only [hsd, he, CellScheme.grade, old_index] using hg
    obtain ⟨w, hw, hle⟩ := hold d.1 e d.2.1 hge (he ▸ t.2)
    exact ⟨w, he ▸ hw, hsd ▸ hle⟩
  · cases z with
    | request =>
        have hst : GradedLe ((D).cell s.1) ((D).cell (added C.scheme hC .request)) :=
          hz ▸ ⟨hs, hg.le⟩
        have hsr := below_request L hC ⟨s.1, hst⟩
        exact ⟨t, rfl, le_of_eq (congrArg r (hsr.trans hz.symm))⟩
    | ladder b v =>
        have ht : GradedLe (scope b, 1) ((D).cell c) := by
          simpa only [hz, added_index, ReceivingLadderCarrier.newIndex] using t.2
        obtain ⟨w, hw, hle⟩ := hone b ht s
        exact ⟨w, by simpa only [hz, added_index, ReceivingLadderCarrier.newIndex] using hw, hle⟩
    | upper b a node =>
        have ht : GradedLe (scope b, 2) ((D).cell c) := by
          simpa only [hz, added_index, ReceivingLadderCarrier.newIndex] using t.2
        obtain ⟨w, hw, hle⟩ := htwo b ht s
        exact ⟨w, by simpa only [hz, added_index, ReceivingLadderCarrier.newIndex] using hw, hle⟩
    | apex =>
        have ht : 3 ≤ (D).grade c := by
          simpa only [hz, added_index, ReceivingLadderCarrier.newIndex, CellScheme.grade]
            using t.2.2
        omega

/-- Locality at the request inside any orderly row on an enclosing lower domain. -/
theorem request_locality (c : Cell D)
    (r : (D).below ((D).cell c) → ExtOrd) (hr : IsOrderly (fun d => (D).grade d.1) r)
    (hs : GradedLe ((D).cell (added C.scheme hC .request)) ((D).cell c)) :
    TransformsTo
      (fun d : (D).below ((D).cell (added C.scheme hC .request)) => (D).grade d.1)
      ((E).E (added C.scheme hC .request))
      (fun d => min (r ⟨d.1, d.2.trans hs⟩) (r ⟨added C.scheme hC .request, hs⟩)) := by
  have hv : SelfVis 1 (r ⟨added C.scheme hC .request, hs⟩) := by
    simpa only [CellScheme.grade, added_index, ReceivingLadderCarrier.newIndex] using
      (hr ⟨added C.scheme hC .request, hs⟩).symm
  have he : (fun d : (D).below ((D).cell (added C.scheme hC .request)) =>
      min (r ⟨d.1, d.2.trans hs⟩) (r ⟨added C.scheme hC .request, hs⟩)) =
      fun _ => r ⟨added C.scheme hC .request, hs⟩ := by
    funext d
    have hd := below_request L hC d
    have he : (⟨d.1, d.2.trans hs⟩ : (D).below ((D).cell c)) =
        ⟨added C.scheme hC .request, hs⟩ := Subtype.ext hd
    rw [he, min_self]
  rw [he]
  exact request_incidence L hC request _ hv

theorem ladder_consistent (full : Bool) (v : T) : RespectsSemanticsBelow E
    ((D).cell (added C.scheme hC (.ladder full v)))
    ((E).E (added C.scheme hC (.ladder full v))) := by
  refine ⟨(E).orderly _, ?_, ?_⟩
  · rintro ⟨s, hs⟩
    rcases ReceivingLadderCarrier.cell_cases C.scheme hC s with ⟨c, rfl⟩ | ⟨z, rfl⟩
    · have hg : C.scheme.grade c = 1 := by
        simpa only [CellScheme.grade, old_index] using
          below_ladder_grade C.scheme hC full v ⟨old C.scheme hC c, hs⟩
      simpa only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
        view_added, CellScheme.below.incl] using
        ladder_private_incidence L hC request v c hg
    · cases z with
      | request => exact request_locality L hC request _ _ ((E).orderly _) hs
      | ladder b w =>
          simpa only [semantics, ReceivingLadderSemantics.semantics,
            ReceivingLadderSemantics.row, view_added, CellScheme.below.incl] using
            ladder_ladder_incidence L hC request v w b
      | upper b a node =>
          have hh := hs.2
          rw [added_index, added_index] at hh
          change 2 ≤ 1 at hh
          omega
      | apex =>
          have hh := hs.2
          rw [added_index, added_index] at hh
          change 3 ≤ 1 at hh
          omega
  · intro s t hs hg
    simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
      view_added]
    apply availability_cases L hC _ (by rw [ladder_grade]; omega)
      (ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v)
      (ladder_available_old L hC request v full) ?_ ?_ s t hs hg
    · intro b hb d
      exact ladder_available L hC request v full b
        (by simpa only [added_index, ReceivingLadderCarrier.newIndex] using hb.1) d
    · intro b hb
      have hh := hb.2
      rw [added_index] at hh
      change 2 ≤ 1 at hh
      omega

theorem upper_consistent (full : Bool) (a : Controller L) (node : Bool) : RespectsSemanticsBelow E
    ((D).cell (added C.scheme hC (.upper full a node)))
    ((E).E (added C.scheme hC (.upper full a node))) := by
  refine ⟨(E).orderly _, ?_, ?_⟩
  · rintro ⟨s, hs⟩
    rcases ReceivingLadderCarrier.cell_cases C.scheme hC s with ⟨c, rfl⟩ | ⟨z, rfl⟩
    · simpa only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
        view_added, CellScheme.below.incl] using private_incidence L hC request a node c
    · cases z with
      | request => exact request_locality L hC request _ _ ((E).orderly _) hs
      | ladder b v =>
          simpa only [semantics, ReceivingLadderSemantics.semantics,
            ReceivingLadderSemantics.row, view_added, CellScheme.below.incl] using
            upper_ladder_incidence L hC request a node b v
      | upper b c other =>
          simpa only [semantics, ReceivingLadderSemantics.semantics,
            ReceivingLadderSemantics.row, view_added, CellScheme.below.incl] using
            upper_upper_incidence L hC request a c node b other
      | apex =>
          have hh := hs.2
          rw [added_index, added_index] at hh
          change 3 ≤ 2 at hh
          omega
  · intro s t hs hg
    simp only [semantics, ReceivingLadderSemantics.semantics, ReceivingLadderSemantics.row,
      view_added]
    apply availability_cases L hC _ (by rw [upper_grade]) (upperRow L hC request a node)
      (upper_available_old L hC request a node full) ?_ ?_ s t hs hg
    · intro b hb d
      exact upper_available_one L hC request a node full b
        (by simpa only [added_index, ReceivingLadderCarrier.newIndex] using hb.1) d
    · intro b hb d
      exact upper_available_two L hC request a node full b
        (by simpa only [added_index, ReceivingLadderCarrier.newIndex] using hb.1) d

/-- Exhaustive fixed-carrier consistency, with catalogue admission supplying
the original-private incidences and availability. No lifting is assumed. -/
theorem consistent : (E).IsConsistent := by
  intro c
  rcases ReceivingLadderCarrier.cell_cases C.scheme hC c with ⟨a, rfl⟩ | ⟨z, rfl⟩
  · exact old_consistent L hC request a
  · cases z with
    | request => exact request_consistent L hC request
    | ladder b v => exact ladder_consistent L hC request b v
    | upper b a node => exact upper_consistent L hC request b a node
    | apex => exact apex_consistent L hC request

/-- The checked endpoint deliberately stops short of a legal `SemScheme`:
bountifulness is not a consequence of these three fields. -/
theorem coded_complete_consistent :
    (E).IsCoded ∧ (D).IsComplete ∧ (E).IsConsistent :=
  ⟨coded L hC request, complete L hC, consistent L hC request⟩

end
end VaughtConjecture.Knight.ReceivingCatalogueConsistency

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.ReceivingCatalogueRanks
section _Consolidated_021

/-! # Rank preservation for downward catalogue normalization

The finite rank table depends on order, equality and bottom, not the numerical
choice of codes. A monotone encoder with a monotone left inverse on the tracked
field values preserves every field rank. Paired-slot normalization has such a
decoder for proper profiles, including profiles invisible at the lower grade.

Consequently each existing grade-two controller has an actual grade-one
catalogue image with identical ranks and identical lower ladder readings.
There is no converse: a newly repaired grade-one source is not thereby an
installed grade-two controller. No carrier or row is changed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueRanks
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
open LadderScalarRendering
noncomputable section

/-- A tracked monotone encoding with a monotone inverse preserves finite ranks. -/
theorem fieldRank_of_leftInverse {X : Type*} [Fintype X] (p : X → ExtOrd)
    {f g : ExtOrd → ExtOrd} (hf : Monotone f) (hg : Monotone g)
    (hfbot : f ⊥ = ⊥) (hgbot : g ⊥ = ⊥)
    (hinv : ∀ d, g (f (p d)) = p d) (d : X) :
    fieldRank (fun e => f (p e)) d = fieldRank p d := by
  classical
  have hpos (e : X) : f (p e) ≠ ⊥ ↔ p e ≠ ⊥ := by
    constructor
    · intro h he
      exact h (he ▸ hfbot)
    · intro h he
      exact h ((hinv e).symm.trans ((congrArg g he).trans hgbot))
  have he : (values (fun e => f (p e))).filter (· ≤ f (p d)) =
      ((values p).filter (· ≤ p d)).image f := by
    ext y
    constructor
    · intro hy
      obtain ⟨hyval, hyle⟩ := Finset.mem_filter.mp hy
      obtain ⟨hypos, e, rfl⟩ := mem_values.mp hyval
      refine Finset.mem_image.mpr ⟨p e,
        Finset.mem_filter.mpr ⟨mem_values.mpr ⟨(hpos e).mp hypos, e, rfl⟩, ?_⟩, rfl⟩
      simpa only [hinv] using hg hyle
    · intro hy
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
      obtain ⟨hxval, hxle⟩ := Finset.mem_filter.mp hx
      obtain ⟨hxpos, e, rfl⟩ := mem_values.mp hxval
      exact Finset.mem_filter.mpr ⟨mem_values.mpr ⟨(hpos e).mpr hxpos, e, rfl⟩, hf hxle⟩
  change ((values (fun e => f (p e))).filter (· ≤ f (p d))).card =
    ((values p).filter (· ≤ p d)).card
  rw [he]
  apply Finset.card_image_of_injOn
  intro x hx y hy hxy
  obtain ⟨_, e, rfl⟩ := mem_values.mp (Finset.mem_filter.mp hx).1
  obtain ⟨_, e', rfl⟩ := mem_values.mp (Finset.mem_filter.mp hy).1
  simpa only [hinv] using congrArg g hxy

/-- Paired-slot normalization preserves all ranks, not just the bottom pattern. -/
theorem fieldRank_normalize {X : Type*} [Fintype X] (j : ℕ) (p : X → ExtOrd)
    (hp : ∀ d, p d ≠ ⊤) (d : X) :
    fieldRank (PairedSlotEncoding.normalize j p) d = fieldRank p d := by
  let f := PairedSlotIncoming.encoder j (PairedSlotEncoding.values p)
  let g := PairedSlotDecoder.decode j (PairedSlotEncoding.values p) ∅ ⊥
  have hf := PairedSlotIncoming.encoder_bounded j (PairedSlotEncoding.values p)
  have hg : Witness (gTop j) g :=
    PairedSlotDecoder.decode_witness (by simp) (selfVis_bot j)
  have hinv (e : X) : g (f (p e)) = p e := by
    dsimp only [f, g]
    rw [PairedSlotIncoming.encoder_profile]
    exact PairedSlotDecoder.decode_normalize (by simp) (selfVis_bot j) hp e
  have h := fieldRank_of_leftInverse p hf.mono hg.mono hf.bot hg.bot hinv d
  simpa only [f, PairedSlotIncoming.encoder_profile] using h

variable {I : Type*} [Fintype I] {nP N J K : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  (L : R.LowRef K)

/-- Every field, including future fields, gate and cutoff, keeps its rank. -/
theorem controller_predecessor_rank (a : ReceivingCatalogueSources.Controller L)
    (f : TField P C) :
    fieldRank (PairedSlotEncoding.normalize 1 a.val) f =
      ReceivingCatalogueSources.ranks L a f :=
  fieldRank_normalize 1 a.val a.property.1.2 f

/-- A constructed lower catalogue member with exactly the existing controller's
rank profile. This is a map out of the installed catalogue, not onto it. -/
theorem controller_predecessor (a : ReceivingCatalogueSources.Controller L) :
    ∃ b ∈ ReceivingSupportedRepair.Catalogue (j := 1) L,
      fieldRank b = ReceivingCatalogueSources.ranks L a :=
  ⟨PairedSlotEncoding.normalize 1 a.val,
    ReceivingCatalogueAdmission.controller_predecessor L a,
    funext (controller_predecessor_rank L a)⟩

/-- Re-expressing the fixed anchor family by its lower normalized images changes
no rung or shadow reading. This is not a reindexing by all grade-one profiles. -/
theorem lower_rows_eq (H : ℕ)
    (c v : SupportLadderRows.Point H (TField P C) (ReceivingCatalogueSources.Controller L)) :
    SupportLadderRows.row
      (fun a : ReceivingCatalogueSources.Controller L =>
        fieldRank (PairedSlotEncoding.normalize 1 a.val)) c v =
      SupportLadderRows.row (ReceivingCatalogueSources.ranks L) c v := by
  have he : (fun a : ReceivingCatalogueSources.Controller L =>
      fieldRank (PairedSlotEncoding.normalize 1 a.val)) = ReceivingCatalogueSources.ranks L :=
    funext (fun a => funext (controller_predecessor_rank L a))
  rw [he]

end
end VaughtConjecture.Knight.ReceivingCatalogueRanks

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.ReceivingGradeOnePhysicalChart
section _Consolidated_022

/-! # Constructed grade-one charts and low cuts on the receiving catalogue

All source, row and rank hypotheses of the long-ladder cut theorem are
discharged here on the unchanged catalogue-derived carrier. Arbitrary lawful
lower ambients are allowed. Replacement-anchor construction, and consequently
the grade-one scope-raising lift, are not conclusions of this module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingGradeOnePhysicalChart
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources SharpWitnessComposition
noncomputable section

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

local notation "D" => carrier L hC
local notation "E" => semantics L hC request
local notation "ℓ" => rungs (P := P) (C := C)

def privateAt (d : C.scheme.below (effC 2 1)) : (D).below (Finset.univ, 1) :=
  ⟨old C.scheme hC d.1, by
    rw [old_index]
    exact ⟨Finset.subset_univ _, d.2.2⟩⟩

def lowerSource (a : Controller L) (d : Cell D) : ExtOrd :=
  SupportLadderRows.source ℓ
    (lowerIndex C.scheme hC privateField (.field (.req request)) (ranks L) a d)

theorem lowerSource_private (a : Controller L) (d : C.scheme.below (effC 2 1)) :
    lowerSource L hC request a (privateAt L hC d).1 =
      SupportLadderRows.source ℓ (ranks L a (privateField d.1)) := by
  simp only [lowerSource, privateAt, lowerIndex, view_old]

/-- These are actual lawful leaf rows, not supplied whole completions. -/
theorem source_lawful (a : Controller L) :
    RespectsSemanticsBelow E (Finset.univ, 1) (fun d => lowerSource L hC request a d.1) := by
  have hpos : 0 < ℓ := Nat.succ_pos _
  let v := SupportLadderRows.leaf (X := TField P C) hpos a
  have hc := ReceivingCatalogueConsistency.consistent L hC request
    (added C.scheme hC (.ladder true v))
  have hi : (D).cell (added C.scheme hC (.ladder true v)) = (Finset.univ, 1) :=
    added_index C.scheme hC _
  have hh := hc.mono (show GradedLe (Finset.univ, 1)
      ((D).cell (added C.scheme hC (.ladder true v))) from hi ▸ GradedLe.refl _)
  convert hh using 1
  funext d
  rw [ReceivingCatalogueConsistency.row_ladder]
  change lowerSource L hC request a d.1 =
    ladderRow C.scheme hC privateField (.field (.req request)) (ranks L) v d.1
  simp only [lowerSource, ladderRow, v, SupportLadderRows.ceiling_leaf]
  rfl

/-- From an actual active private occurrence, construct a faithful exact
lower chart and its first reaching rank. Every physical source reading below
that cut is short; every ambient reading below the cap lies below the cut.
The cut is strictly before the spare long tip, even for literal-top ambients. -/
theorem exists_active_private_cut
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    (c : C.scheme.below (effC 2 1)) {γ : ExtOrd}
    (hpos : ⊥ < γ) (hactive : γ ≤ q (privateAt L hC c)) :
    ∃ a : Controller L, ∃ σ k, Witness (gTop 1) σ ∧
      (∀ d, σ (lowerSource L hC request a d.1) = q d) ∧
      0 < k ∧ k ≤ ranks L a (privateField c.1) ∧ k < ℓ ∧
      γ ≤ σ (SupportLadderRows.source ℓ k) ∧
      (∀ i, i < k → σ (SupportLadderRows.source ℓ i) < γ) ∧
      (∀ d : Cell D, lowerSource L hC request a d < SupportLadderRows.source ℓ k →
        Short 1 (lowerSource L hC request a d)) ∧
      ∀ d, q d < γ → lowerSource L hC request a d.1 < SupportLadderRows.source ℓ k := by
  obtain ⟨a, σ, hσ, _, hread⟩ := ReceivingLadderBaseCut.exists_chart
    C.scheme hC privateField (.field (.req request)) (ranks L) (Nat.succ_pos _)
    (fun a f => (rank_bound L a f).le) true E
    (ReceivingLadderSemantics.hasLadderRows _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _) hq
  have hact : γ ≤ σ (SupportLadderRows.source ℓ (ranks L a (privateField c.1))) := by
    have he : σ (lowerSource L hC request a (privateAt L hC c).1) = q (privateAt L hC c) :=
      hread (privateAt L hC c)
    rw [lowerSource_private] at he
    exact hactive.trans_eq he.symm
  obtain ⟨k, hkpos, hkc, hk, hminimal, hshort, hlow⟩ :=
    ReceivingLadderBaseCut.exists_first_cut hσ hpos (rank_bound L a (privateField c.1)) hact
  refine ⟨a, σ, k, hσ, hread, hkpos, hkc,
    hkc.trans_lt (rank_bound L a (privateField c.1)), hk, hminimal, ?_, ?_⟩
  · intro d hd
    exact hshort _ hd
  · intro d hd
    apply hlow
    exact (hread d).trans_lt hd

/-- The inactive grade-one branch requires no predecessor theorem or new
source: capping the actual ambient restores the entire private prescription.
This includes bottom cap with a bottom prescription. -/
theorem exists_inactive_lift
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ d, min (q (privateAt L hC d)) γ = min (p d) γ)
    (hbound : ∀ d, p d ≤ γ) :
    ∃ w : (D).below (Finset.univ, 1) → ExtOrd,
      RespectsSemanticsBelow E (Finset.univ, 1) w ∧
      (∀ d, w (privateAt L hC d) = p d) ∧
      ∀ d, min (w d) γ = min (q d) γ := by
  refine ⟨fun d => min (q d) γ, hq.cap hγ, ?_, ?_⟩
  · intro d
    exact (hag d).trans (min_eq_left (hbound d))
  · intro d
    exact min_assoc _ _ _ |>.trans (congrArg (min (q d)) (min_self γ))

/-- Top-cap agreement is literal and is discharged on the same carrier.
No properness restriction is imposed on any prescribed lower value. -/
theorem exists_top_cap_lift
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    (hag : ∀ d, min (q (privateAt L hC d)) ⊤ = min (p d) ⊤) :
    ∃ w : (D).below (Finset.univ, 1) → ExtOrd,
      RespectsSemanticsBelow E (Finset.univ, 1) w ∧
      (∀ d, w (privateAt L hC d) = p d) ∧
      ∀ d, min (w d) ⊤ = min (q d) ⊤ :=
  exists_inactive_lift L hC request hq (by simp only [SelfVis, extVisibilityReplace_top])
    hag (fun _ => le_top)

end
end VaughtConjecture.Knight.ReceivingGradeOnePhysicalChart

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.ReceivingLowerCatalogueInsertion
section _Consolidated_023

/-! # Lower private prescriptions inserted into the installed catalogue

At a grade-two-visible source-grid cut, a lawful private grade-one prescription
has a constructed grade-two old extension. The grade-two fibre and supported
insertion then produce an actual installed controller, exact lower field
readback, and the entire physical rank prefix. This is not upward admission of
an arbitrary grade-one state: every other field may be repaired above the cut.

The source-grid cap concerns the underlying grade-two field profile, not the
physical rank-coded row or its external agreement cap. Deriving this input from
an arbitrary active physical lifting query remains a separate obligation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingLowerCatalogueInsertion
open Transform Value ExtOrd CappedDonor CappedDonor.Ref ReceivingLadderCarrier
open ReceivingCatalogueSources CanonicalPairedInverse ReceivingSupportedRepair
noncomputable section

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)

/-- The same literal private occurrence at the two effective cutoffs. -/
def privateUp (d : C.scheme.below (effC 2 1)) : C.scheme.below (effC 2 2) :=
  ⟨d.1, d.2.1, d.2.2.trans (by decide : min 1 2 ≤ min 2 2)⟩

/-- Construct the higher old section before calling the higher fibre. No
whole completion, higher admission, or new-carrier lifting is an input. -/
theorem exists_repair (a : Controller L) (B : ℕ)
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC 2 1) p)
    (hag : ∀ d, min (p d) (CanonicalPairedInverse.grid 2 B) =
      min (fields L a (privateField d.1)) (CanonicalPairedInverse.grid 2 B)) :
    ∃ T : R.TState 2, L.TAdmissible T ∧ Synchronized T.st ∧
      (∀ d, T.st.v (privateUp d) = p d) ∧
      (∀ f, min (T.profile f) (CanonicalPairedInverse.grid 2 B) =
        min (fields L a f) (CanonicalPairedInverse.grid 2 B)) ∧
      Nonempty (Repair L (fields L a) T B) := by
  let h : GradedLe (effC 2 1) (effC 2 2) := ⟨Finset.Subset.refl _, by decide⟩
  have hread (d : C.scheme.below (effC 2 1)) :
      (state L a).st.v (CellScheme.below.mono h d) = fields L a (privateField d.1) := by
    rw [← state_profile]
    exact (PrivateCatalogueRepair.profile_private (state L a) (privateUp d)).symm
  obtain ⟨v, hv, hv_cap, hv_low⟩ := bountiful_same_scope C.rows h p (state L a).st.v
    (CanonicalPairedInverse.grid 2 B) hp (state_admitted L a).adm.v_respects
    (CanonicalPairedInverse.grid_visible 2 B) (fun d =>
      (congrArg (fun x => min x (CanonicalPairedInverse.grid 2 B)) (hread d)).trans (hag d).symm)
  obtain ⟨T, hT, hsT, hTv, hcap, hr⟩ := ReceivingCatalogueFibres.exists_private_repair
    (L := L) (by decide : 1 ≤ 2) (state_admitted L a) (state_synchronized L a)
    (by rw [state_profile]; exact a.property.1) hv hv_cap
  refine ⟨T, hT, hsT, ?_, ?_, ?_⟩
  · intro d
    rw [hTv]
    exact hv_low d
  · intro f
    exact (hcap f).trans (congrArg (fun x => min x (CanonicalPairedInverse.grid 2 B))
      (congrFun (state_profile L a) f))
  · simpa only [state_profile] using hr

variable (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)
local notation "D" => carrier L hC
local notation "ℓ" => rungs (P := P) (C := C)

/-- An actual leaf index and its outgoing field decoder are constructed in
the frozen grade-two catalogue. All unused rungs and both scope copies retain
their rank-coded source prefix. Field readback is not identified with decoding
the rank-coded row by the same map. -/
theorem exists_anchor (a : Controller L) (B : ℕ)
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC 2 1) p)
    (hag : ∀ d, min (p d) (CanonicalPairedInverse.grid 2 B) =
      min (fields L a (privateField d.1)) (CanonicalPairedInverse.grid 2 B)) :
    ∃ b : Controller L, ∃ κ k, Witness (gTop 2) κ ∧
      (∀ d, κ (fields L b (privateField d.1)) = p d) ∧
      (∀ f, min (fields L b f) (CanonicalPairedInverse.grid 2 B) =
        min (fields L a f) (CanonicalPairedInverse.grid 2 B)) ∧
      (∀ f, min (κ (fields L b f)) (CanonicalPairedInverse.grid 2 B) =
        min (fields L a f) (CanonicalPairedInverse.grid 2 B)) ∧
      0 < k ∧ k ≤ ℓ ∧ FiniteProfileControllers.Agree (ranks L a) (ranks L b) k ∧
      ∀ d : Cell D,
        min (ReceivingGradeOnePhysicalChart.lowerSource L hC request b d)
            (SupportLadderRows.source ℓ k) =
          min (ReceivingGradeOnePhysicalChart.lowerSource L hC request a d)
            (SupportLadderRows.source ℓ k) := by
  obtain ⟨T, _, _, hlow, hcap, ⟨r⟩⟩ := exists_repair L a B hp hag
  let b : Controller L := ⟨r.encoded.profile, r.catalogue⟩
  let k := LadderScalarRendering.next (LadderScalarRendering.values (fields L a))
    (CanonicalPairedInverse.grid 2 B)
  have hkpos : 0 < k := Nat.succ_pos _
  have hkbound : k ≤ ℓ := (LadderScalarRendering.next_le _ _).trans
    (Nat.add_le_add_right (LadderScalarRendering.values_card_le _) 1)
  have hfields (f) : min (fields L a f) (CanonicalPairedInverse.grid 2 B) =
      min (fields L b f) (CanonicalPairedInverse.grid 2 B) := (r.prefix_eq f).symm
  have hδ : ⊥ < CanonicalPairedInverse.grid 2 B :=
    bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
  have hranks : FiniteProfileControllers.Agree (ranks L a) (ranks L b) k :=
    LadderScalarRendering.fieldRank_agreement hδ hfields
  have hcut := FiniteProfileControllers.le_cut hkbound hranks
  refine ⟨b, r.decoder, k, r.witness, ?_, fun f => (hfields f).symm,
    ?_, hkpos, hkbound, hranks, ?_⟩
  · intro d
    exact (r.readback (privateField d.1)).trans
      ((PrivateCatalogueRepair.profile_private T (privateUp d)).trans (hlow d))
  · intro f
    exact (congrArg (fun x => min x (CanonicalPairedInverse.grid 2 B))
      (r.readback f)).trans (hcap f)
  · intro d
    have he := congrArg (fun n => min n k)
      (lowerIndex_agreement C.scheme hC privateField (.field (.req request)) (ranks L) a b d)
    simp only [min_assoc, min_eq_right hcut] at he
    change min (SupportLadderRows.source ℓ _) (SupportLadderRows.source ℓ k) =
      min (SupportLadderRows.source ℓ _) (SupportLadderRows.source ℓ k)
    rw [← (SupportLadderRows.source_mono ℓ).map_min,
      ← (SupportLadderRows.source_mono ℓ).map_min, he]

end
end VaughtConjecture.Knight.ReceivingLowerCatalogueInsertion

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.ReceivingGradeOneSourceCut
section _Consolidated_024

/-! # Visible cuts before invisible canonical fields

An invisible grade-two field starts an orbit slot. The preceding odd slot is
unused, and its endpoint separates exactly the same represented fields. Thus
the source cut need not be obtained by rounding the invisible field upward.
No claim of minimality at unused ordinal points is needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingGradeOneSourceCut
open Transform Value ExtOrd PairedSlotEncoding
noncomputable section

/-- The unused point slot before an invisible orbit gives a visible separator.
The positivity hypothesis excludes an offset-zero field earlier in that orbit. -/
theorem encode_separator {S : Finset Ordinal.{0}} {x : Ordinal.{0}}
    (hx : x ∈ S) (hvis : ∀ y ∈ S, 1 ≤ finitePart y) :
    ∃ B : ℕ, CanonicalPairedInverse.grid 2 B ≤ encode 2 S x ∧
      ∀ y ∈ S, encode 2 S y < CanonicalPairedInverse.grid 2 B ↔
        encode 2 S y < encode 2 S x := by
  by_cases hoff : offset 2 S x = 2
  · refine ⟨block 2 S x, ?_, ?_⟩
    · simp only [encode, hoff, CanonicalPairedInverse.grid, le_refl]
    · intro y _
      simp only [encode, hoff, CanonicalPairedInverse.grid]
  have ho : Orbit 2 S x := by
    by_contra hn
    exact hoff (by simp only [offset, ite_eq_right hn])
  have hfx : finitePart x = 1 := by
    have h1 := hvis x hx
    have h2 := ho.1
    have hn : finitePart x ≠ 2 := by
      simpa only [offset, ite_eq_left ho] using hoff
    omega
  let B := 2 * rank 2 S x + 1
  have hcut : CanonicalPairedInverse.grid 2 B ≤ encode 2 S x := by
    apply le_of_lt
    apply ofOrd_lt_ofOrd.mpr
    exact (code_add_lt_mul (Nat.cast_lt.mpr
      (show B < block 2 S x by simp only [B, block, ite_eq_left ho]; omega)) 2).trans_le
      le_self_add
  refine ⟨B, hcut, fun y hy => ⟨fun h => h.trans_le hcut, ?_⟩⟩
  intro hlt
  have hyx : y < x := by
    by_contra hn
    exact hlt.not_ge ((encode_strictMonoOn 2 S).monotoneOn hx hy (not_lt.mp hn))
  have hk : key 2 S y < key 2 S x := by
    apply lt_of_le_of_ne (key_mono 2 S hyx.le)
    intro he
    have hoy := (orbit_iff_of_key_eq hy hx he).mpr ho
    have hl : limitPart y = limitPart x := by
      simpa only [key, ite_eq_left hoy, ite_eq_left ho] using he
    have hf := hvis y hy
    exact hyx.not_ge (le_of_finitePart_le hl.symm (by omega))
  have hr := rank_lt_of_key_lt hy hk
  have hb : block 2 S y < B := by
    unfold block
    split_ifs <;> dsimp only [B] <;> omega
  exact ofOrd_lt_ofOrd.mpr
    ((code_add_lt_mul (Nat.cast_lt.mpr hb) _).trans_le le_self_add)

/-- Every positive canonical field admits a grade-two grid separator with
exactly the same strict lower field set, including when that field is invisible. -/
theorem canonical_separator {X : Type*} [Fintype X] {a : X → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory X 2)
    (hvis : ∀ f, SelfVis 1 (a f)) (c : X) (hc : a c ≠ ⊥) :
    ∃ B : ℕ, CanonicalPairedInverse.grid 2 B ≤ a c ∧
      ∀ f, a f < CanonicalPairedInverse.grid 2 B ↔ a f < a c := by
  rcases ExtOrd.cases (a c) with hb | ht | ⟨x, hx⟩
  · exact (hc hb).elim
  · exact (ha.2 c ht).elim
  have hmem : x ∈ values a := mem_values.mpr ⟨c, hx⟩
  have hv : ∀ y ∈ values a, 1 ≤ finitePart y := by
    intro y hy
    obtain ⟨d, hd⟩ := mem_values.mp hy
    exact selfVis_ofOrd_iff.mp (hd ▸ hvis d)
  have he (d : X) : normalize 2 a d = a d := congrFun ha.1 d
  have hec : encode 2 (values a) x = a c := (normalize_ofOrd hx).symm.trans (he c)
  obtain ⟨B, hB, hsep⟩ := encode_separator hmem hv
  refine ⟨B, hB.trans_eq hec, ?_⟩
  intro d
  rcases ExtOrd.cases (a d) with hb | ht | ⟨y, hy⟩
  · rw [hb]
    exact iff_of_true (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)) (bot_lt_iff_ne_bot.mpr hc)
  · exact (ha.2 d ht).elim
  · have hed : encode 2 (values a) y = a d := (normalize_ofOrd hy).symm.trans (he d)
    simpa only [hed, hec] using hsep y (mem_values.mpr ⟨d, hy⟩)

open CappedDonor CappedDonor.Ref ReceivingLadderCarrier ReceivingCatalogueSources

variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)
  (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)

local notation "D" => carrier L hC
local notation "E" => semantics L hC request
local notation "ℓ" => rungs (P := P) (C := C)

local instance : Fintype (C.scheme.below (effC 2 1)) := Fintype.ofFinite _

/-- The actual ambient constructs a visible source cut. The cut's low field
set is exactly the low physical-reading set; no alignment is an input. -/
theorem exists_source_cut
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    (c : C.scheme.below (effC 2 1)) {γ : ExtOrd}
    (hpos : ⊥ < γ) (hactive : γ ≤ q (ReceivingGradeOnePhysicalChart.privateAt L hC c)) :
    ∃ a : Controller L, ∃ σ B, Witness (gTop 1) σ ∧
      (∀ d, σ (ReceivingGradeOnePhysicalChart.lowerSource L hC request a d.1) = q d) ∧
      ∀ f, fields L a f < CanonicalPairedInverse.grid 2 B ↔
        σ (SupportLadderRows.source ℓ (ranks L a f)) < γ := by
  classical
  obtain ⟨a, σ, k, hσ, hread, _, hkc, _, hreach, _, _, _⟩ :=
    ReceivingGradeOnePhysicalChart.exists_active_private_cut L hC request hq c hpos hactive
  let v : TField P C → ExtOrd := fun f => σ (SupportLadderRows.source ℓ (ranks L a f))
  let S : Finset (TField P C) := Finset.univ.filter (fun f => γ ≤ v f)
  have hmem : privateField c.1 ∈ S := by
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      hreach.trans (hσ.mono (SupportLadderRows.source_mono ℓ hkc))⟩
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image S (fields L a) ⟨_, hmem⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hfb : fields L a f ≠ ⊥ := by
    intro hz
    have hr : ranks L a f = 0 := by
      change LadderScalarRendering.rank (LadderScalarRendering.values (fields L a)) _ = 0
      rw [hz]
      exact LadderScalarRendering.rank_bot (Finset.notMem_erase _ _)
    have hzv : v f = ⊥ := by simp only [v, hr, SupportLadderRows.source_zero, hσ.bot]
    exact hpos.not_ge (hfg.trans_eq hzv)
  obtain ⟨B, _, hsep⟩ := canonical_separator a.property.1 (fields_visible L a) f hfb
  refine ⟨a, σ, B, hσ, hread, fun d => (hsep d).trans ?_⟩
  constructor
  · intro hd
    by_contra hn
    exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
  · intro hd
    by_contra hn
    have hr : ranks L a f ≤ ranks L a d := by
      exact LadderScalarRendering.rank_mono
        (LadderScalarRendering.values (fields L a)) (not_lt.mp hn)
    exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono ℓ hr)))

/-- Encode an arbitrary lawful physical private prescription into a lawful
lower source prescription compatible with an actual installed profile at a
constructed grade-two grid cut. Literal-top prescriptions are permitted. -/
theorem exists_encoded_prescription
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC 2 1) p)
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (ReceivingGradeOnePhysicalChart.privateAt L hC d)) γ = min (p d) γ)
    (c : C.scheme.below (effC 2 1)) (hactive : γ < p c) :
    ∃ a : Controller L, ∃ σ, ∃ B b : ℕ, Witness (gTop 1) σ ∧
      (∀ d, σ (ReceivingGradeOnePhysicalChart.lowerSource L hC request a d.1) = q d) ∧
      (∀ f, fields L a f < CanonicalPairedInverse.grid 2 B ↔
        σ (SupportLadderRows.source ℓ (ranks L a f)) < γ) ∧
      CanonicalPairedInverse.grid 2 B < ofOrd (Ordinal.omega0 * b) ∧
      RespectsSemanticsBelow C.rows (effC 2 1)
        (AlignedCutEncoding.encode (fun d => fields L a (privateField d.1)) p 1 b
          (CanonicalPairedInverse.grid 2 B) γ) ∧
      ∀ d, min (AlignedCutEncoding.encode (fun d => fields L a (privateField d.1))
          p 1 b (CanonicalPairedInverse.grid 2 B) γ d) (CanonicalPairedInverse.grid 2 B) =
        min (fields L a (privateField d.1)) (CanonicalPairedInverse.grid 2 B) := by
  have hact : γ ≤ q (ReceivingGradeOnePhysicalChart.privateAt L hC c) := by
    apply min_eq_right_iff.mp
    exact (hag c).trans (min_eq_right hactive.le)
  obtain ⟨a, σ, B, hσ, hread, hsep⟩ := exists_source_cut L hC request hq c hpos hact
  have halign (d) (hd : γ < p d) :
      CanonicalPairedInverse.grid 2 B ≤ fields L a (privateField d.1) := by
    apply not_lt.mp
    intro hl
    have hlow := (hsep (privateField d.1)).mp hl
    have he := hread (ReceivingGradeOnePhysicalChart.privateAt L hC d)
    rw [ReceivingGradeOnePhysicalChart.lowerSource_private] at he
    rw [he] at hlow
    have hh := hag d
    rw [min_eq_left hlow.le, min_eq_right hd.le] at hh
    exact hlow.ne hh
  have hroom : CanonicalPairedInverse.grid 2 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 2)
  have hs : RespectsSemanticsBelow C.rows (effC 2 1)
      (fun d => fields L a (privateField d.1)) := (private_lawful L a).toBelow _
  refine ⟨a, σ, B, B + 1, hσ, hread, hsep, hroom, ?_, ?_⟩
  · exact AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2)
      (selfVis_mono (CanonicalPairedInverse.grid_visible 2 B) (by decide))
      (ofOrd_ne_bot _) hγ hroom halign
  · exact AlignedCutEncoding.encode_cap _ _ hroom halign

end
end VaughtConjecture.Knight.ReceivingGradeOneSourceCut

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.ReceivingCutDecoder
section _Consolidated_025

/-! # Outgoing decoding at the constructed lower source cut

Interpolate only the tracked fields and the cut. This produces a bounded
replacement-commuting map, not an unjustified globally faithful composition.
The tail decoder then restores the entire private prescription literally.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCutDecoder
open Transform Value ExtOrd SharpWitnessComposition FullRowLifting
noncomputable section

/-- A finite visible ordered table plus its actual separating cut constructs
the clipped chart. No prescribed values are required at unused source points. -/
theorem exists_chart {X : Type*} [Finite X] {s v : X → ExtOrd} {δ γ : ExtOrd}
    (hs : ∀ f, SelfVis 1 (s f)) (hv : ∀ f, SelfVis 1 (v f))
    (hδ : SelfVis 1 δ) (hδb : δ ≠ ⊥) (hγ : SelfVis 1 γ)
    (hord : ∀ f g, s f ≤ s g → v f ≤ v g)
    (hbot : ∀ f, s f = ⊥ → v f = ⊥)
    (hcut : ∀ f, s f < δ ↔ v f < γ) :
    ∃ τ, BoundedMap 1 τ ∧ τ δ = γ ∧ ∀ f, τ (s f) = min (v f) γ := by
  let : Fintype X := Fintype.ofFinite X
  let E : Option X → ExtOrd := fun d => d.elim δ s
  let t : Option X → ExtOrd := fun d => d.elim γ (fun f => min (v f) γ)
  have hE : ∀ d, SelfVis 1 (E d) := by
    intro d
    cases d with
    | none => exact hδ
    | some f => exact hs f
  have ht : ∀ d, SelfVis 1 (t d) := by
    intro d
    cases d with
    | none => exact hγ
    | some f => exact selfVis_min (hv f) hγ
  have horder : ∀ d e, E d ≤ E e → t d ≤ t e := by
    intro d e h
    cases d with
    | none =>
      cases e with
      | none => exact le_rfl
      | some f =>
        have hhi : γ ≤ v f := not_lt.mp (fun hf => ((hcut f).mpr hf).not_ge h)
        exact le_min hhi le_rfl
    | some f =>
      cases e with
      | none => exact min_le_right _ _
      | some g => exact min_le_min_right _ (hord f g h)
  have hzero : ∀ d, E d = ⊥ → t d = ⊥ := by
    intro d hd
    cases d with
    | none => exact (hδb hd).elim
    | some f => exact (congrArg (fun x => min x γ) (hbot f hd)).trans (min_bot_left _)
  refine ⟨orderInterpolate E t, orderInterpolate_bounded hE ht,
    orderInterpolate_read horder hzero none, fun f => orderInterpolate_read horder hzero (some f)⟩

/-- Extending the clipped chart only needs bounded commutation. This does
not claim the literal function composite is a faithful witness. -/
theorem extend_bounded (S : Finset Ordinal.{0}) {b : ℕ} {τ : ExtOrd → ExtOrd}
    {γ : ExtOrd} (hτ : BoundedMap 1 τ) (hγ : SelfVis 1 γ) :
    BoundedMap 1 (PaddedSourceDecoder.extend S 1 b τ γ) := by
  apply PairedSlotIncoming.bounded_max
  · refine ⟨by rw [hτ.bot, min_bot_left], fun _ _ h => min_le_min_right _ (hτ.mono h), ?_⟩
    intro x k i hk hi
    rw [hτ.comm x k i hk hi, evr_min_of_selfVis hγ hk hi]
  · exact boundedMap_of_witness (PaddedSourceDecoder.witness_release
      (isStepShifter_canonicalDecoder (S := S) (K := 1)).normalizedWitness b)

open CappedDonor CappedDonor.Ref ReceivingLadderCarrier ReceivingCatalogueSources
variable {I : Type*} [Fintype I] {nP K : ℕ} {P : SemScheme (nP + 1)}
  {C : SemScheme 2} {R : Ref I nP 2 2 P C} (L : R.LowRef K)

local instance : Fintype (C.scheme.below (effC 2 1)) := Fintype.ofFinite _
local notation "ℓ" => rungs (P := P) (C := C)

/-- Construct outgoing readback from the derived source-cut classification.
This helper exposes that classification; the physical producer supplies it. -/
theorem exists_decoder (a : Controller L) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ) {B b : ℕ} {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hcut : ∀ f, fields L a f < CanonicalPairedInverse.grid 2 B ↔
      σ (SupportLadderRows.source ℓ (ranks L a f)) < γ)
    (hroom : CanonicalPairedInverse.grid 2 B < ofOrd (Ordinal.omega0 * b))
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    (hread : ∀ d, min (σ (SupportLadderRows.source ℓ (ranks L a (privateField d.1)))) γ =
      min (p d) γ) :
    ∃ μ, BoundedMap 1 μ ∧ μ (CanonicalPairedInverse.grid 2 B) = γ ∧
      (∀ f, min (μ (fields L a f)) γ =
        min (σ (SupportLadderRows.source ℓ (ranks L a f))) γ) ∧
      ∀ d, μ (AlignedCutEncoding.encode (fun d => fields L a (privateField d.1)) p 1 b
        (CanonicalPairedInverse.grid 2 B) γ d) = p d := by
  let v := fun f => σ (SupportLadderRows.source ℓ (ranks L a f))
  have hv : ∀ f, SelfVis 1 (v f) := by
    intro f
    exact CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _)
  have ho : ∀ f g, fields L a f ≤ fields L a g → v f ≤ v g := by
    intro f g h
    exact hσ.mono (SupportLadderRows.source_mono ℓ
      (LadderScalarRendering.rank_mono (LadderScalarRendering.values (fields L a)) h))
  have hz : ∀ f, fields L a f = ⊥ → v f = ⊥ := by
    intro f hf
    have hr : ranks L a f = 0 := by
      change LadderScalarRendering.rank (LadderScalarRendering.values (fields L a)) _ = 0
      rw [hf]
      exact LadderScalarRendering.rank_bot (Finset.notMem_erase _ _)
    simp only [v, hr, SupportLadderRows.source_zero, hσ.bot]
  obtain ⟨τ, hτ, hτcut, hτread⟩ := exists_chart (fields_visible L a) hv
    (selfVis_mono (CanonicalPairedInverse.grid_visible 2 B) (by decide))
    (ofOrd_ne_bot _) hγ ho hz hcut
  let S := RelativePrefixEncoding.inventory p γ
  let μ := PaddedSourceDecoder.extend S 1 b τ γ
  have hμ := extend_bounded (b := b) S hτ hγ
  have hμcut : μ (CanonicalPairedInverse.grid 2 B) = γ := by
    dsimp only [μ]
    rw [PaddedSourceDecoder.extend_before S hroom, hτcut, min_self]
  refine ⟨μ, hμ, hμcut, ?_, ?_⟩
  · intro f
    by_cases hf : fields L a f < CanonicalPairedInverse.grid 2 B
    · dsimp only [μ]
      rw [PaddedSourceDecoder.extend_before S (hf.trans hroom), hτread, min_assoc, min_self]
      exact min_assoc _ _ _ |>.trans (congrArg (min (v f)) (min_self γ))
    · have hg : γ ≤ v f := not_lt.mp (fun h => hf ((hcut f).mpr h))
      rw [min_eq_right (hμcut.ge.trans (hμ.mono (not_lt.mp hf))), min_eq_right hg]
  · intro d
    apply AlignedCutEncoding.decode_encode _ _ hτ.mono hroom hτcut.ge _ d
    intro e
    rw [hτread, min_assoc, min_self]
    exact hread e

variable (hC : C.scheme.plan = privatePlan) (request : Cell P.scheme)
local notation "D" => carrier L hC
local notation "E" => semantics L hC request

/-- Physical inputs produce an installed replacement and ordered literal
private readback. Admission, source-cut compatibility and decoding are outputs.
The final rank-table rendering remains distinct from this raw-field decoder. -/
theorem exists_installed_repair
    {p : C.scheme.below (effC 2 1) → ExtOrd}
    {q : (D).below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (effC 2 1) p)
    (hq : RespectsSemanticsBelow E (Finset.univ, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (q (ReceivingGradeOnePhysicalChart.privateAt L hC d)) γ = min (p d) γ)
    (c : C.scheme.below (effC 2 1)) (hactive : γ < p c) :
    ∃ a b : Controller L, ∃ σ ν B k, Witness (gTop 1) σ ∧ BoundedMap 1 ν ∧
      (∀ d, σ (ReceivingGradeOnePhysicalChart.lowerSource L hC request a d.1) = q d) ∧
      (∀ f, fields L a f < CanonicalPairedInverse.grid 2 B ↔
        σ (SupportLadderRows.source ℓ (ranks L a f)) < γ) ∧
      (∀ d, ν (fields L b (privateField d.1)) = p d) ∧
      (∀ f, min (ν (fields L b f)) γ =
        min (σ (SupportLadderRows.source ℓ (ranks L a f))) γ) ∧
      k = LadderScalarRendering.next (LadderScalarRendering.values (fields L a))
        (CanonicalPairedInverse.grid 2 B) ∧
      0 < k ∧ k ≤ ℓ ∧ FiniteProfileControllers.Agree (ranks L a) (ranks L b) k := by
  obtain ⟨a, σ, B, t, hσ, hread, hcut, hroom, hv, hv_cap⟩ :=
    ReceivingGradeOneSourceCut.exists_encoded_prescription L hC request hp hq hγ hpos hag c hactive
  obtain ⟨μ, hμ, hμcut, hμcap, hμread⟩ := exists_decoder L a (p := p) hσ hγ hcut hroom (by
    intro d
    have hh := hread (ReceivingGradeOnePhysicalChart.privateAt L hC d)
    rw [ReceivingGradeOnePhysicalChart.lowerSource_private] at hh
    exact (congrArg (fun x => min x γ) hh).trans (hag d))
  obtain ⟨T, _, _, hlow, _, ⟨r⟩⟩ :=
    ReceivingLowerCatalogueInsertion.exists_repair L a B hv hv_cap
  let b : Controller L := ⟨r.encoded.profile, r.catalogue⟩
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x j i hj hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x j (by rw [gTop_of_le (hj.trans (by decide : 1 ≤ 2))]; exact le_top)
      i hi, hμ.comm _ j i hj hi]
  let δ := CanonicalPairedInverse.grid 2 B
  let k := LadderScalarRendering.next (LadderScalarRendering.values (fields L a)) δ
  have hδ : ⊥ < δ := bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
  have hpref (f) : min (fields L a f) δ = min (fields L b f) δ := (r.prefix_eq f).symm
  refine ⟨a, b, σ, ν, B, k, hσ, hν, hread, hcut, ?_, ?_, rfl, Nat.succ_pos _,
    (LadderScalarRendering.next_le _ _).trans
      (Nat.add_le_add_right (LadderScalarRendering.values_card_le _) 1),
    LadderScalarRendering.fieldRank_agreement hδ hpref⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (privateField d.1))) = p d
    exact (congrArg μ ((r.readback (privateField d.1)).trans
      ((PrivateCatalogueRepair.profile_private T
        (ReceivingLowerCatalogueInsertion.privateUp d)).trans (hlow d)))).trans (hμread d)
  · intro f
    by_cases hf : fields L a f < δ
    · have he : fields L b f = fields L a f :=
        (PairedSlotEncoding.eq_of_cap_eq_lt (hpref f) hf).symm
      change min (μ (r.decoder (fields L b f))) γ = _
      rw [he, r.boundary_fixed f hf]
      exact hμcap f
    · have hb : δ ≤ fields L b f := by
        apply min_eq_right_iff.mp
        exact (hpref f).symm.trans (min_eq_right (not_lt.mp hf))
      have hreach : γ ≤ μ (r.decoder (fields L b f)) :=
        hμcut.ge.trans (hμ.mono (r.reaches.trans (r.witness.mono hb)))
      have hhigh : γ ≤ σ (SupportLadderRows.source ℓ (ranks L a f)) :=
        not_lt.mp (fun h => hf ((hcut f).mpr h))
      exact (min_eq_right hreach).trans (min_eq_right hhigh).symm

end
end VaughtConjecture.Knight.ReceivingCutDecoder

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.ReceivingRankLift
section _Consolidated_026

/-! # Literal lower readback by a cap-preserving rank table

The low rank segment retains the actual ambient chart. The high segment is
the finite maximum of the prescribed values already encountered. Distinct
prescriptions and literal top are retained without synchronizing physical
sections with raw receiving fields.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingRankLift
open Transform Value ExtOrd SharpWitnessComposition FullRowLifting
open LadderScalarRendering
noncomputable section

/-- Every occupied rank has an actual field representative. -/
theorem exists_field_rank {X : Type*} [Fintype X] (a : X → ExtOrd) {i : ℕ}
    (hi : 0 < i) (hic : i ≤ (values a).card) : ∃ f, fieldRank a f = i := by
  classical
  let S := values a
  have he : S.image (rank S) = Finset.Icc 1 S.card := by
    apply Finset.eq_of_subset_of_card_le
    · intro n hn
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hn
      exact Finset.mem_Icc.mpr ⟨rank_pos hx, rank_le_card _ _⟩
    · have hinj : Set.InjOn (rank S) S := by
        intro x hx y hy hxy
        rcases lt_trichotomy x y with h | h | h
        · exact ((rank_strict hy h).ne hxy).elim
        · exact h
        · exact ((rank_strict hx h).ne hxy.symm).elim
      rw [Finset.card_image_of_injOn hinj, Nat.card_Icc]
      omega
  have hm : i ∈ S.image (rank S) := by rw [he]; exact Finset.mem_Icc.mpr ⟨hi, hic⟩
  obtain ⟨x, hx, hxi⟩ := Finset.mem_image.mp hm
  obtain ⟨_, f, hf⟩ := mem_values.mp hx
  exact ⟨f, by change rank S (a f) = i; rw [hf]; exact hxi⟩

open Classical in
def table {X : Type*} [Fintype X] (r : X → ℕ) (p : X → ExtOrd)
    (f : ℕ → ExtOrd) (k : ℕ) (γ : ExtOrd) (i : ℕ) : ExtOrd :=
  if i < k then f i else max γ ((Finset.univ.filter (fun d => r d ≤ i)).sup p)

/-- Ordered private requirements have a literal extension of the frozen rank
prefix. Every high rank stays above the original cap. -/
theorem exists_table {X : Type*} [Finite X] (a b : X → ℕ) (p : X → ExtOrd)
    (f : ℕ → ExtOrd) {k : ℕ} {γ : ExtOrd}
    (hk : 0 < k) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hfv : ∀ i, SelfVis 1 (f i)) (hpv : ∀ d, SelfVis 1 (p d)) (hγ : SelfVis 1 γ)
    (hlow : ∀ i, i < k → f i < γ) (hreach : γ ≤ f k)
    (hprefix : ∀ d, min (a d) k = min (b d) k)
    (hag : ∀ d, min (f (a d)) γ = min (p d) γ)
    (horder : ∀ d e, b d ≤ b e → p d ≤ p e) :
    ∃ g, Monotone g ∧ g 0 = ⊥ ∧ (∀ i, SelfVis 1 (g i)) ∧
      (∀ i, i < k → g i = f i) ∧ γ ≤ g k ∧ ∀ d, g (b d) = p d := by
  classical
  let : Fintype X := Fintype.ofFinite X
  let g := table b p f k γ
  have glow (i) (hi : i < k) : g i = f i := ite_eq_left hi
  have ghigh (i) (hi : k ≤ i) :
      g i = max γ ((Finset.univ.filter (fun d => b d ≤ i)).sup p) := ite_eq_right (not_lt.mpr hi)
  have gh (i) (hi : k ≤ i) : γ ≤ g i := by rw [ghigh i hi]; exact le_max_left _ _
  refine ⟨g, ?_, (glow 0 hk).trans h0, ?_, glow, gh k le_rfl, ?_⟩
  · intro i j hij
    by_cases hj : j < k
    · rw [glow i (hij.trans_lt hj), glow j hj]; exact hf hij
    · by_cases hi : i < k
      · rw [glow i hi]; exact (hlow i hi).le.trans (gh j (not_lt.mp hj))
      · rw [ghigh i (not_lt.mp hi), ghigh j (not_lt.mp hj)]
        apply max_le_max_left
        apply Finset.sup_le
        intro d hd
        exact Finset.le_sup (f := p) (Finset.mem_filter.mpr
          ⟨Finset.mem_univ _, (Finset.mem_filter.mp hd).2.trans hij⟩)
  · intro i
    by_cases hi : i < k
    · rw [glow i hi]; exact hfv i
    · rw [ghigh i (not_lt.mp hi)]
      apply selfVis_max hγ
      exact Finset.sup_induction (selfVis_bot 1) (fun _ ha _ hb => selfVis_max ha hb)
        (fun d _ => hpv d)
  · intro d
    by_cases hd : b d < k
    · have he : a d = b d := by have := hprefix d; omega
      rw [glow _ hd]
      exact PairedSlotEncoding.eq_of_cap_eq_lt (he ▸ hag d) (hlow _ hd)
    · have ha : k ≤ a d := by have := hprefix d; omega
      have hpd : γ ≤ p d := by
        apply min_eq_right_iff.mp
        exact (hag d).symm.trans (min_eq_right (hreach.trans (hf ha)))
      rw [ghigh _ (not_lt.mp hd)]
      apply le_antisymm
      · exact max_le hpd (Finset.sup_le (fun e he => horder e d (Finset.mem_filter.mp he).2))
      · exact (Finset.le_sup (s := Finset.univ.filter (fun e => b e ≤ b d)) (f := p)
          (Finset.mem_filter.mpr ⟨Finset.mem_univ d, le_rfl⟩)).trans
          (le_max_right _ _)

/-- A bounded grade-one map reads every actual rung, including the long tip.
Lawfulness of its physical image is subsequently obtained by positive-cap
transport, not by claiming arbitrary faithful composition. -/
theorem exists_rank_decoder (H : ℕ) (g : ℕ → ExtOrd) (hg : Monotone g)
    (h0 : g 0 = ⊥) (hv : ∀ i, SelfVis 1 (g i)) :
    ∃ τ, BoundedMap 1 τ ∧ ∀ i, i ≤ H → τ (SupportLadderRows.source H i) = g i := by
  let s : Fin (H + 1) → ExtOrd := fun i => SupportLadderRows.source H i
  let v : Fin (H + 1) → ExtOrd := fun i => g i
  have ho : ∀ i j, s i ≤ s j → v i ≤ v j := by
    intro i j h
    have hh := (SupportLadderRows.source_le_iff H i j).mp h
    rw [min_eq_left (by omega : i.val ≤ H), min_eq_left (by omega : j.val ≤ H)] at hh
    exact hg hh
  have hz : ∀ i, s i = ⊥ → v i = ⊥ := by
    intro i h
    have hh := (SupportLadderRows.source_bot_iff H i).mp h
    rw [min_eq_left (by omega : i.val ≤ H)] at hh
    exact (congrArg g hh).trans h0
  refine ⟨orderInterpolate s v,
    orderInterpolate_bounded (fun i => SupportLadderRows.source_visible _ _) (fun i => hv i), ?_⟩
  intro i hi
  exact orderInterpolate_read ho hz ⟨i, by omega⟩

end
end VaughtConjecture.Knight.ReceivingRankLift

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.RelativeLadderLayer
section _Consolidated_027

/-! # The first relative mixed layer

Append actual grade-one rungs and shadows to a proper inherited boundary.
The inputs are scalar sections lawful on that boundary, not lawful physical
predecessor vectors. Rank postprocessing constructs their incidences with all
inherited grade-one owners, including long rows. Every shadow, including a
zero-rank shadow, has a separately installed same-source ceiling leaf.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd LadderScalarRendering
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
variable (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
variable (field : Cell D → X) (fields : Q → X → ExtOrd)

def ranks (a : Q) (x : X) : ℕ := fieldRank (fields a) x
def rungs : ℕ := Fintype.card X + 1
abbrev Point := SupportLadderRows.Point (rungs (X := X)) X Q
abbrev carrier := SourceLayerCarrier.scheme D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA
abbrev old (d : Cell D) : Cell (carrier D hA (X := X) (Q := Q)) :=
  SourceLayerCarrier.toCell D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA (.inl d)
abbrev added (v : Point (X := X) (Q := Q)) : Cell (carrier D hA (X := X) (Q := Q)) :=
  SourceLayerCarrier.toCell D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA (.inr v)
abbrev view := SourceLayerCarrier.toOcc D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA

theorem old_index (d : Cell D) : (carrier D hA (X := X) (Q := Q)).cell (old D hA d) = D.cell d :=
  SourceLayerCarrier.cell_toCell D _ 1 Nat.one_pos hA (.inl d)
theorem added_index (v : Point (X := X) (Q := Q)) :
    (carrier D hA (X := X) (Q := Q)).cell (added D hA v) = (A, 1) :=
  SourceLayerCarrier.cell_toCell D _ 1 Nat.one_pos hA (.inr v)

theorem cell_cases (d : Cell (carrier D hA (X := X) (Q := Q))) :
    (∃ c, d = old D hA c) ∨ ∃ v, d = added D hA v := by
  cases he : view D hA d with
  | inl c =>
      refine Or.inl ⟨c, ?_⟩
      rw [← SourceLayerCarrier.toCell_toOcc D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA d]
      exact congrArg (SourceLayerCarrier.toCell D _ 1 Nat.one_pos hA) he
  | inr v =>
      refine Or.inr ⟨v, ?_⟩
      rw [← SourceLayerCarrier.toCell_toOcc D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA d]
      exact congrArg (SourceLayerCarrier.toCell D _ 1 Nat.one_pos hA) he

def rankIndex (a : Q) (d : Cell (carrier D hA (X := X) (Q := Q))) : ℕ :=
  match view D hA d with
  | .inl c => ranks fields a (field c)
  | .inr v => SupportLadderRows.index (ranks fields) a v

@[simp] theorem rankIndex_old (a : Q) (d : Cell D) :
    rankIndex D hA field fields a (old D hA d) = ranks fields a (field d) := by
  simp only [rankIndex, old, view, SourceLayerCarrier.toOcc_toCell]
@[simp] theorem rankIndex_added (a : Q) (v : Point (X := X) (Q := Q)) :
    rankIndex D hA field fields a (added D hA v) = SupportLadderRows.index (ranks fields) a v := by
  simp only [rankIndex, added, view, SourceLayerCarrier.toOcc_toCell]

omit [Fintype Q] in
theorem rank_bound (a : Q) (x : X) : ranks fields a x < rungs (X := X) :=
  Nat.lt_succ_of_le (fieldRank_le _ _)

omit [Fintype Q] in
theorem rank_zero (a : Q) (x : X) : ranks fields a x = 0 ↔ fields a x = ⊥ := by
  constructor
  · intro hz
    by_contra hn
    have hh := rank_pos (mem_values.mpr ⟨hn, x, rfl⟩)
    change 0 < ranks fields a x at hh
    omega
  · intro hz
    change rank (values (fields a)) (fields a x) = 0
    rw [hz]
    exact rank_bot (bot_not_values _)

theorem rankIndex_bound (a : Q) (d : Cell (carrier D hA (X := X) (Q := Q))) :
    rankIndex D hA field fields a d ≤ rungs (X := X) := by
  unfold rankIndex
  split
  · exact (rank_bound fields _ _).le
  · exact SupportLadderRows.index_le _ _

theorem rankIndex_agreement (a b : Q) (d : Cell (carrier D hA (X := X) (Q := Q))) :
    min (rankIndex D hA field fields a d)
        (FiniteProfileControllers.cut (rungs (X := X)) (ranks fields a) (ranks fields b)) =
      min (rankIndex D hA field fields b d)
        (FiniteProfileControllers.cut (rungs (X := X)) (ranks fields a) (ranks fields b)) := by
  unfold rankIndex
  split
  · exact FiniteProfileControllers.agree_cut _ _ _ _
  · exact SupportLadderRows.index_agreement _ _ _

def image (a : Q) (f : ℕ → ExtOrd) (d : Cell (carrier D hA (X := X) (Q := Q))) : ExtOrd :=
  f (rankIndex D hA field fields a d)

def ladderRow (v : Point (X := X) (Q := Q)) : Cell (carrier D hA (X := X) (Q := Q)) → ExtOrd :=
  image D hA field fields (SupportLadderRows.parent v)
    (SupportLadderRows.source (SupportLadderRows.ceiling (ranks fields) v))

variable (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev separated := SeparatedSourceLayerCarrier.separated_of_proper D 1 hp
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv D
  (Point (X := X) (Q := Q)) 1 Nat.one_pos hA (separated D hp)
abbrev base := SeparatedSourceLayerCarrier.base D
  (Point (X := X) (Q := Q)) 1 Nat.one_pos hA (separated D hp) sem

theorem below_grade_one (v : Point (X := X) (Q := Q))
    (d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (added D hA v))) :
    (carrier D hA (X := X) (Q := Q)).grade d.1 = 1 :=
  le_antisymm (by simpa only [CellScheme.grade, added_index] using d.2.2)
    ((carrier D hA (X := X) (Q := Q)).grade_pos d.1)

def rows : Semantics (carrier D hA (X := X) (Q := Q)) where
  E c d := match view D hA c with
    | .inl _ => (base D sem hA hp).E c d
    | .inr v => ladderRow D hA field fields v d.1
  orderly c d := by
    dsimp only
    split
    · exact (base D sem hA hp).orderly c d
    · rename_i v h
      have hc : c = added D hA v := by
        rw [← SourceLayerCarrier.toCell_toOcc D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA c]
        exact congrArg (SourceLayerCarrier.toCell D _ 1 Nat.one_pos hA) h
      have hg : (carrier D hA (X := X) (Q := Q)).grade d.1 = 1 :=
        below_grade_one D hA v ⟨d.1, hc ▸ d.2⟩
      change _ = extVisibilityReplace _
        ((carrier D hA (X := X) (Q := Q)).grade d.1) _
      rw [hg]
      exact (SupportLadderRows.source_visible _ _).symm

theorem row_added (v : Point (X := X) (Q := Q))
    (d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (added D hA v))) :
    (rows D sem hA field fields hp).E (added D hA v) d = ladderRow D hA field fields v d.1 := by
  simp only [rows, view, added, SourceLayerCarrier.toOcc_toCell]

theorem row_old (c : Cell D)
    (d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (old D hA c))) :
    (rows D sem hA field fields hp).E (old D hA c) d = (base D sem hA hp).E (old D hA c) d := by
  simp only [rows, view, old, SourceLayerCarrier.toOcc_toCell]

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D sem hA field fields hp).E (old D hA c) (ownerEquiv D hA hp c d) = sem.E c d := by
  rw [row_old]
  exact SeparatedSourceLayerCarrier.base_old D _ 1 Nat.one_pos hA (separated D hp) sem c d

theorem old_respects_iff (c : Cell D)
    (p : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (old D hA c)) → ExtOrd) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv D hA hp c) := by
  have he (d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (old D hA c))) :
      (rows D sem hA field fields hp).E d.1 = (base D sem hA hp).E d.1 := by
    obtain ⟨d, rfl⟩ := (ownerEquiv D hA hp c).surjective d
    exact funext (row_old D sem hA field fields hp d.1)
  rw [← SeparatedSourceLayerCarrier.base_respects_iff D _ 1 Nat.one_pos hA
    (separated D hp) sem c p]
  constructor <;> intro h <;> refine ⟨h.orderly, ?_, h.availability⟩
  · intro d
    simpa only [he d] using h.locality d
  · intro d
    rw [he d]
    exact h.locality d

omit [Fintype Q] in
/-- The original-lawful input, not a completed physical source, supplies all
rank-coded old incidences. Long rows are handled by finite bottom reflection. -/
theorem rank_respects (a : Q)
    (ha : RespectsSemanticsBelow sem (A, 1) (fun d => fields a (field d.1))) (t : ℕ) :
    RespectsSemanticsBelow sem (A, 1)
      (fun d => SupportLadderRows.source t (ranks fields a (field d.1))) := by
  have hg (d : D.below (A, 1)) : D.grade d.1 = 1 := le_antisymm d.2.2 (D.grade_pos d.1)
  refine ⟨fun d => by
    change _ = extVisibilityReplace _ (D.grade d.1) (D.grade d.1)
    rw [hg]; exact (SupportLadderRows.source_visible _ _).symm, ?_, ?_⟩
  · intro c
    have hgc (d : D.below (D.cell c.1)) : D.grade d.1 = 1 :=
      le_antisymm (d.2.2.trans c.2.2) (D.grade_pos d.1)
    have hgrade : (fun d : D.below (D.cell c.1) => D.grade d.1) = (fun _ => 1) := funext hgc
    rw [hgrade]
    by_cases ht : t = 0
    · subst t
      have hz (i : ℕ) : SupportLadderRows.source 0 i = ⊥ :=
        (SupportLadderRows.source_bot_iff _ _).mpr (Nat.min_zero i)
      simp only [hz, min_self]
      exact TransformsTo.to_bot _
    let f : ExtOrd → ExtOrd := fun x => SupportLadderRows.source t (rank (values (fields a)) x)
    have hm : Monotone f := (SupportLadderRows.source_mono t).comp (rank_mono _)
    have h0 : f ⊥ = ⊥ := by
      simp only [f, rank_bot (bot_not_values _), SupportLadderRows.source_zero]
    have hz (x : X) : f (fields a x) = ⊥ ↔ fields a x = ⊥ := by
      change SupportLadderRows.source t (ranks fields a x) = ⊥ ↔ _
      rw [SupportLadderRows.source_bot_iff, Nat.min_eq_zero_iff, or_iff_left ht]
      exact rank_zero fields a x
    have hl := ha.locality c
    rw [hgrade] at hl
    have hout := ReceivingCatalogueIncidences.postprocess hl
      (fun d => by simpa only [hgc d] using (sem.orderly c.1 d).symm) hm h0
      (fun _ => SupportLadderRows.source_visible _ _)
      (fun d => by rw [hm.map_min, min_eq_bot, hz, hz, min_eq_bot])
    simpa only [hm.map_min, f, ranks, fieldRank] using hout
  · intro c v hs hgr
    obtain ⟨w, hw, hcw⟩ := ha.availability c v hs hgr
    exact ⟨w, hw, SupportLadderRows.source_mono t (rank_mono _ hcw)⟩

/-- Locality at every installed rung, on its complete actual domain. -/
theorem image_locality (a : Q) (f : ℕ → ExtOrd) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ i, SelfVis 1 (f i)) (hpos : ∀ i, 0 < i → i ≤ rungs (X := X) → f i ≠ ⊥)
    (v : Point (X := X) (Q := Q)) :
    TransformsTo (fun d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (added D hA v)) =>
      (carrier D hA (X := X) (Q := Q)).grade d.1)
      ((rows D sem hA field fields hp).E (added D hA v))
      (fun d => min (image D hA field fields a f d.1)
        (image D hA field fields a f (added D hA v))) := by
  let e := SupportLadderRows.index (ranks fields) a v
  have hec : e ≤ SupportLadderRows.ceiling (ranks fields) v := min_le_right _ _
  have hel : e ≤ rungs (X := X) := SupportLadderRows.index_le a v
  have he (d : Cell (carrier D hA (X := X) (Q := Q))) :
      min (image D hA field fields a f d) (image D hA field fields a f (added D hA v)) =
        f (min (rankIndex D hA field fields (SupportLadderRows.parent v) d) e) := by
    simp only [image, rankIndex_added, ← hf.map_min]
    apply congrArg f
    have hag := rankIndex_agreement D hA field fields a (SupportLadderRows.parent v) d
    dsimp only [e, SupportLadderRows.index]
    grind
  rw [show (fun d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (added D hA v)) =>
    (carrier D hA (X := X) (Q := Q)).grade d.1) = (fun _ => 1) from funext (below_grade_one D hA v)]
  rw [funext (row_added D sem hA field fields hp v),
    show (fun d : (carrier D hA (X := X) (Q := Q)).below
        ((carrier D hA (X := X) (Q := Q)).cell (added D hA v)) =>
      min (image D hA field fields a f d.1)
        (image D hA field fields a f (added D hA v))) =
      (fun d => f (min (rankIndex D hA field fields (SupportLadderRows.parent v) d.1) e))
      from funext (fun d => he d.1)]
  simp only [ladderRow, image]
  by_cases hz : e = 0
  · simp only [hz, Nat.min_zero, h0]
    exact TransformsTo.to_bot _
  · have ht := SupportLadderRows.transforms_positive
      (fun d : (carrier D hA (X := X) (Q := Q)).below
        ((carrier D hA (X := X) (Q := Q)).cell (added D hA v)) =>
        rankIndex D hA field fields (SupportLadderRows.parent v) d.1)
      (SupportLadderRows.ceiling (ranks fields) v) (fun i => f (min i e))
      (fun _ _ h => hf (min_le_min_right _ h)) (by simpa using h0) (fun _ => hv _)
      (fun i hi _ => hpos _ (by omega) ((min_le_right _ _).trans hel))
    simpa only [min_assoc, min_eq_right hec] using ht

theorem image_respects {j : ℕ} (a : Q) (f : ℕ → ExtOrd) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ i, SelfVis 1 (f i)) (hpos : ∀ i, 0 < i → i ≤ rungs (X := X) → f i ≠ ⊥)
    (hold : RespectsSemanticsBelow sem (A, j) (fun d => f (ranks fields a (field d.1)))) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, j)
      (fun d => image D hA field fields a f d.1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    rcases cell_cases D hA d.1 with ⟨x, hx⟩ | ⟨v, hv'⟩
    · have hxd : GradedLe (D.cell x) (A, j) := by
        simpa only [hx, old_index] using d.2
      simpa only [hx, CellScheme.grade, old_index, image, rankIndex_old] using
        hold.orderly ⟨x, hxd⟩
    · change _ = extVisibilityReplace _ ((carrier D hA).grade d.1) _
      simp only [hv', CellScheme.grade, added_index]
      exact (hv _).symm
  · intro c
    rcases cell_cases D hA c.1 with ⟨x, hx⟩ | ⟨v, hv'⟩
    · have hxc : GradedLe (D.cell x) (A, j) := by
        simpa only [hx, old_index] using c.2
      have hl := RespectsSemanticsBelow.mono hxc hold
      have hphysical : RespectsSemanticsBelow (rows D sem hA field fields hp)
          ((carrier D hA (X := X) (Q := Q)).cell (old D hA x))
          (fun d => image D hA field fields a f d.1) := by
        apply (old_respects_iff D sem hA field fields hp x _).mpr
        simpa only [Function.comp_def, ownerEquiv,
          SeparatedSourceLayerCarrier.ownerEquiv_val, image, rankIndex_old,
          CellScheme.below.mono] using hl
      have hh := hphysical.locality ⟨old D hA x, GradedLe.refl _⟩
      rcases c with ⟨c, hc⟩
      dsimp only at hx
      subst c
      exact hh
    · rcases c with ⟨c, hc⟩
      dsimp only at hv'
      subst c
      exact image_locality D sem hA field fields hp a f hf h0 hv hpos v
  · intro c t hs hgr
    rcases cell_cases D hA t.1 with ⟨x, hx⟩ | ⟨v, hv'⟩
    · have hct : GradedLe ((carrier D hA (X := X) (Q := Q)).cell c.1)
          ((carrier D hA (X := X) (Q := Q)).cell (old D hA x)) := hx ▸ ⟨hs, hgr.le⟩
      obtain ⟨y, hy⟩ := (ownerEquiv D hA hp x).surjective ⟨c.1, hct⟩
      have hy' : c.1 = old D hA y.1 := (congrArg Subtype.val hy).symm
      have hx' : GradedLe (D.cell x) (A, j) := by simpa only [hx, old_index] using t.2
      have hscope : D.scope y.1 ⊆ D.scope x := by
        simpa only [hy', hx, CellScheme.scope, old_index] using hs
      have hgrade : D.grade y.1 = D.grade x := by
        simpa only [hy', hx, CellScheme.grade, old_index] using hgr
      obtain ⟨w, hw, hle⟩ := hold.availability ⟨y.1, y.2.trans hx'⟩ ⟨x, hx'⟩ hscope hgrade
      refine ⟨⟨old D hA w.1, by rw [old_index]; exact w.2⟩, ?_, ?_⟩
      · rw [old_index, hx, old_index]; exact hw
      · simpa only [hy', image, rankIndex_old] using hle
    · let leaf : Point (X := X) (Q := Q) := SupportLadderRows.leaf (Nat.succ_pos _) a
      refine ⟨⟨added D hA leaf, by simpa only [hv', added_index] using t.2⟩, ?_, ?_⟩
      · rw [added_index, hv', added_index]
      · change f _ ≤ f _
        apply hf
        have hl : rankIndex D hA field fields a (added D hA leaf) = rungs (X := X) := by
          exact (rankIndex_added D hA field fields a leaf).trans
            ((SupportLadderRows.index_leaf (profile := ranks fields) (Nat.succ_pos _) a a).trans
              (FiniteProfileControllers.cut_refl _ _))
        exact (rankIndex_bound D hA field fields a c.1).trans_eq hl.symm

/-- All new long rows are lawful on the installed lower domain, rather than
only on the abstract ladder table. -/
theorem ladder_respects
    (hinput : ∀ a, RespectsSemanticsBelow sem (A, 1) (fun d => fields a (field d.1)))
    (v : Point (X := X) (Q := Q)) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, 1)
      (fun d => ladderRow D hA field fields v d.1) := by
  by_cases ht : SupportLadderRows.ceiling (ranks fields) v = 0
  · have hz (d : Cell (carrier D hA (X := X) (Q := Q))) :
        ladderRow D hA field fields v d = ⊥ := by
      exact (SupportLadderRows.source_bot_iff _ _).mpr (by simp [ht])
    simp only [hz]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((rows D sem hA field fields hp).E c.1),
      fun _ t _ _ => ⟨t, rfl, le_rfl⟩⟩
  · exact image_respects D sem hA field fields hp (SupportLadderRows.parent v) _
      (SupportLadderRows.source_mono _) (SupportLadderRows.source_zero _)
      (SupportLadderRows.source_visible _) (fun i hi _ hz => by
        have hh := (SupportLadderRows.source_bot_iff _ _).mp hz
        omega)
      (rank_respects D sem field fields _ (hinput _) _)

theorem consistent (hs : sem.IsConsistent)
    (hinput : ∀ a, RespectsSemanticsBelow sem (A, 1) (fun d => fields a (field d.1))) :
    (rows D sem hA field fields hp).IsConsistent := by
  intro c
  rcases cell_cases D hA c with ⟨c, rfl⟩ | ⟨v, rfl⟩
  · apply (old_respects_iff D sem hA field fields hp c _).mpr
    simpa only [Function.comp_def, inherited_row] using hs c
  · have hr := GradeCutLayerRows.cast_respects (carrier D hA (X := X) (Q := Q))
      (rows D sem hA field fields hp) (added_index D hA v).symm
      (ladder_respects D sem hA field fields hp hinput v)
    convert hr using 1
    exact funext (row_added D sem hA field fields hp v)

def selected (a : Q) (C : ExtOrd) : Cell (carrier D hA (X := X) (Q := Q)) → ExtOrd :=
  image D hA field fields a (LadderScalarRendering.level (values (fields a)) C)

theorem selected_old (a : Q) (C : ExtOrd) (d : Cell D) :
    selected D hA field fields a C (old D hA d) = fields a (field d) := by
  simp only [selected, image, rankIndex_old, ranks, field_readback]

theorem selected_bound (a : Q) {C : ExtOrd} (hC : ∀ x, fields a x ≤ C)
    (d : Cell (carrier D hA (X := X) (Q := Q))) : selected D hA field fields a C d ≤ C :=
  level_le (values_bound hC) _

/-- A scalar lawful source now produces an actual lawful predecessor vector,
including every rung and shadow; no physical lawfulness is an input. -/
theorem selected_respects {j : ℕ} (a : Q) {C : ExtOrd} (hC : ∀ x, fields a x ≤ C)
    (hv : ∀ x, SelfVis 1 (fields a x)) (hvis : SelfVis 1 C)
    (ha : RespectsSemanticsBelow sem (A, j) (fun d => fields a (field d.1))) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, j)
      (fun d => selected D hA field fields a C d.1) := by
  by_cases hz : C = ⊥
  · have he (d : Cell (carrier D hA (X := X) (Q := Q))) :
        selected D hA field fields a C d = ⊥ :=
      le_bot_iff.mp ((selected_bound D hA field fields a hC d).trans_eq hz)
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((rows D sem hA field fields hp).E c.1),
      fun _ t _ _ => ⟨t, rfl, le_rfl⟩⟩
  · apply image_respects D sem hA field fields hp a _ (level_mono (values_bound hC))
      (level_zero _ _) (level_visible hv hvis)
      (fun _ hi _ => level_pos (bot_not_values _) (values_bound hC) hz hi)
    simpa only [ranks, field_readback] using ha

/-- Complete physical prefix agreement, including unused rungs. The ceiling
is fixed while comparing selected sections. -/
theorem selected_agreement {a b : Q} {C h : ExtOrd}
    (ha : ∀ x, fields a x ≤ C) (hb : ∀ x, fields b x ≤ C) (hC : h ≤ C)
    (hag : ∀ x, min (fields a x) h = min (fields b x) h)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    min (selected D hA field fields a C d) h = min (selected D hA field fields b C d) h := by
  rcases cell_cases D hA d with ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [selected_old, selected_old]; exact hag _
  · have hh := render_cap_agreement (L := rungs (X := X)) (ranks fields)
      (a := a) (b := b) (p := fields a) (q := fields b) le_rfl
      (fun _ => rfl) (fun _ => rfl) ha hb hC hag v
    change min (LadderScalarRendering.level (values (fields a)) C
      (rankIndex D hA field fields a (added D hA v))) h = _
    rw [rankIndex_added]
    change min (LadderScalarRendering.level (values (fields a)) C
      (SupportLadderRows.index (ranks fields) a v)) h =
      min (LadderScalarRendering.level (values (fields b)) C
        (rankIndex D hA field fields b (added D hA v))) h
    rw [rankIndex_added]
    exact hh

/-- The parent is physically present even for a zero-rank shadow. -/
theorem parent_present (v : Point (X := X) (Q := Q)) :
    ∃ c : Cell (carrier D hA (X := X) (Q := Q)),
      (carrier D hA (X := X) (Q := Q)).cell c = (A, 1) ∧
      ladderRow D hA field fields v c = ladderRow D hA field fields v (added D hA v) := by
  refine ⟨added D hA (SupportLadderRows.leaf (Nat.succ_pos _) (SupportLadderRows.parent v)),
    added_index D hA _, ?_⟩
  simp only [ladderRow, image, rankIndex_added]
  exact SupportLadderRows.row_parent (fun a x => (rank_bound fields a x).le)
    (Nat.succ_pos _) v

theorem coded (hs : sem.IsCoded) : (rows D sem hA field fields hp).IsCoded := by
  intro c d
  rcases cell_cases D hA c with ⟨c, rfl⟩ | ⟨v, rfl⟩
  · obtain ⟨d, rfl⟩ := (ownerEquiv D hA hp c).surjective d
    rw [inherited_row]
    simpa only [CellScheme.grade, old_index] using hs c d
  · rw [row_added]
    simpa only [CellScheme.grade, added_index, ladderRow, image] using
      SupportLadderRows.source_coded (SupportLadderRows.ceiling (ranks fields) v)
        (rankIndex D hA field fields (SupportLadderRows.parent v) d.1)

/-- The selected physical vector introduces no unhosted values, including
on spare rungs: only a field value, bottom, or the fixed ceiling can occur. -/
theorem selected_supported (a : Q) (C : ExtOrd)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    selected D hA field fields a C d = ⊥ ∨
      (∃ x, selected D hA field fields a C d = fields a x) ∨
      selected D hA field fields a C d = C := by
  rcases level_supported (values (fields a)) C (rankIndex D hA field fields a d)
      with hz | hm | hc
  · exact Or.inl hz
  · obtain ⟨_, x, hx⟩ := mem_values.mp hm
    exact Or.inr (Or.inl ⟨x, hx.symm⟩)
  · exact Or.inr (Or.inr hc)

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_027

-- Source: VaughtConjecture.Knight.GrowthGradeOneSource
section _Consolidated_028

/-! # Actual chart to admitted growth source

The first-reaching separator and lawful source prescription are constructed.
The proof adapts the rank encoding of `LowOnlyGradeOneSource`, but consumes
the growth private fibre and the distinct pre-activation donor fibre.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd CappedDonor CanonicalPairedInverse
open LadderScalarRendering SharpWitnessComposition
noncomputable section
variable {n J r : ℕ} {P : SemScheme (n + 1)} {C : SemScheme J}
  {F : SemScheme r} {fP : Fin r ↪ Fin (n + 1)}
  {hvP : Finset.univ.image fP ∈ P.scheme.plan} {hP : P.restrictFace fP hvP = F}
  {fC : Fin r ↪ Fin J} {hvC : Finset.univ.image fC ∈ C.scheme.plan}
  {hC : C.restrictFace fC hvC = F}
  (X : RelativeData C.scheme C.rows P.scheme P.rows)
  (R : RootAttachment F fP hvP hP fC hvC hC X)

theorem anchor_visible_one (a : Catalogue X 1) (d : Field C.scheme P.scheme) :
    SelfVis 1 (a.val d) := by
  obtain ⟨S, hS, he⟩ := a.property.2
  rw [← he]
  exact hS.visible d

/-- A positive visible canonical grade-one field is an actual grid endpoint. -/
theorem anchor_grid_one (a : Catalogue X 1) (d : Field C.scheme P.scheme)
    (hd : a.val d ≠ ⊥) : ∃ B, grid 1 B = a.val d := by
  rcases (ExtOrd.mem_codedAlphabet_iff.mp
    (CanonicalPairedProfiles.inventory_coded _ _ a.property.1 d)) with hz | ⟨b, i, _, _, he⟩
  · exact (hd hz).elim
  have hvis := anchor_visible_one X a d
  have hs := CanonicalPairedProfiles.inventory_short _ _ a.property.1 d
  change SelfVis 1 (a.val d) at hvis
  rw [he, selfVis_ofOrd_iff] at hvis
  rw [he] at hs
  simp only [Short, ofOrd_ne_bot, ofOrd_ne_top, false_or, ofOrd_inj] at hs
  obtain ⟨_, rfl, hs⟩ := hs
  have hf : finitePart (Ordinal.omega0 * b + i) = i := by
    simpa only [limitPart_omega0_mul] using
      finitePart_limitPart_add_nat (Ordinal.omega0 * b) i
  rw [hf] at hvis hs
  have hi : i = 1 := le_antisymm hs hvis
  subst i
  exact ⟨b, he.symm⟩

local instance : Fintype (C.scheme.below (Finset.univ, 1)) := Fintype.ofFinite _

include R in
/-- The chart, prescription and original cap determine a lawful encoded private
source and an actual member of the unchanged birth-grade catalogue. -/
theorem exists_private_rank_repair (a : Catalogue X 1) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ)
    {p : C.scheme.below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow C.rows (Finset.univ, 1) p)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (σ (SupportLadderRows.source (RelativeLadderLayer.rungs
        (X := Field C.scheme P.scheme)) (fieldRank a.val (.inl d.1)))) γ = min (p d) γ)
    (c : C.scheme.below (Finset.univ, 1)) (hactive : γ < p c) :
    ∃ b : Catalogue X 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
      BoundedMap 1 ν ∧
      (∀ f, a.val f < grid 1 B ↔
        σ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field C.scheme P.scheme))
          (fieldRank a.val f)) < γ) ∧
      (∀ d, ν (b.val (.inl d.1)) = p d) ∧
      ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B) := by
  classical
  let H := RelativeLadderLayer.rungs (X := Field C.scheme P.scheme)
  let v : Field C.scheme P.scheme → ExtOrd :=
    fun f => σ (SupportLadderRows.source H (fieldRank a.val f))
  let high := Finset.univ.filter (fun f => γ ≤ v f)
  have hact : γ ≤ v (.inl c.1) :=
    min_eq_right_iff.mp ((hag c).trans (min_eq_right hactive.le))
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image high a.val
    ⟨.inl c.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hact⟩⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hbot (x) (hx : a.val x = ⊥) : v x = ⊥ := by
    simp only [v, fieldRank, hx, rank_bot (bot_not_values _), SupportLadderRows.source_zero,
      hσ.bot]
  have hfb : a.val f ≠ ⊥ := fun hz => hpos.not_ge (hfg.trans_eq (hbot f hz))
  obtain ⟨B, hB⟩ := anchor_grid_one X a f hfb
  have hcut (d) : a.val d < grid 1 B ↔ v d < γ := by
    rw [hB]
    constructor
    · intro hd
      by_contra hn
      exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
    · intro hd
      by_contra hn
      exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono H
        (rank_mono (values a.val) (not_lt.mp hn)))))
  let s : C.scheme.below (Finset.univ, 1) → ExtOrd := fun d => a.val (.inl d.1)
  have halign (d) (hd : γ < p d) : grid 1 B ≤ s d := by
    apply not_lt.mp
    intro hl
    have hh := (hcut (.inl d.1)).mp hl
    have he := hag d
    rw [min_eq_left hh.le, min_eq_right hd.le] at he
    exact hh.ne he
  have hroom : grid 1 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 1)
  obtain ⟨S, hS, heS⟩ := a.property.2
  have hs : RespectsSemanticsBelow C.rows (Finset.univ, 1) s := by
    have he : s = (fun d : C.scheme.below (Finset.univ, 1) => S.privateValues d.1) :=
      funext (fun d => (congrFun heS (.inl d.1)).symm)
    exact he ▸ hS.private_lawful
  let p' := AlignedCutEncoding.encode s p 1 (B + 1) (grid 1 B) γ
  have hp' : RespectsSemanticsBelow C.rows (Finset.univ, 1) p' :=
    AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2)
      (grid_visible 1 B) (ofOrd_ne_bot _) hγ hroom halign
  have hp'cap (d) : min (p' d) (grid 1 B) = min (S.privateValues d.1) (grid 1 B) := by
    rw [show S.privateValues d.1 = s d from congrFun heS (.inl d.1)]
    exact AlignedCutEncoding.encode_cap s p hroom halign d
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field C.scheme P.scheme) 1 :=
    heS.symm ▸ a.property.1
  obtain ⟨U, _, hU, _, _, _, ⟨r⟩⟩ := R.private_protected_all (by decide) hS hcanon hp' hp'cap
  obtain ⟨τ, hτ, hτcut, hτread⟩ := ReceivingCutDecoder.exists_chart
    (anchor_visible_one X a)
    (fun f => CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _))
    (grid_visible 1 B) (ofOrd_ne_bot _) hγ
    (fun f g h => hσ.mono (SupportLadderRows.source_mono H (rank_mono (values a.val) h)))
    hbot hcut
  let μ := PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) 1 (B + 1) τ γ
  have hμ : BoundedMap 1 μ := ReceivingCutDecoder.extend_bounded _ hτ hγ
  have hμread (d) : μ (p' d) = p d := by
    apply AlignedCutEncoding.decode_encode s p hτ.mono hroom hτcut.ge
    intro e
    have hh := hτread (.inl e.1)
    change τ (s e) = min (v (.inl e.1)) γ at hh
    rw [hh, min_assoc, min_self]
    exact hag e
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x k i hk hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hμ.comm _ k i hk hi]
  refine ⟨⟨r.encoded.profile, r.canonical, r.encoded, r.admitted, rfl⟩, ν, B, hν, hcut, ?_, ?_⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (.inl d.1))) = p d
    rw [r.readback]
    exact (congrArg μ (hU d)).trans (hμread d)
  · intro f
    exact (congrArg (fun z => min (z f) (grid 1 B)) heS).symm.trans (r.prefix_eq f).symm

local instance : Fintype (P.scheme.below (Finset.univ, 1)) := Fintype.ofFinite _

include R in
/-- The chart, prescription and original cap determine a lawful encoded donor
source and an actual member of the unchanged birth-grade catalogue. -/
theorem exists_donor_rank_repair (hN : 1 < X.req.N) (a : Catalogue X 1) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop 1) σ)
    {p : P.scheme.below (Finset.univ, 1) → ExtOrd}
    (hp : RespectsSemanticsBelow P.rows (Finset.univ, 1) p)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hpos : ⊥ < γ)
    (hag : ∀ d, min (σ (SupportLadderRows.source (RelativeLadderLayer.rungs
        (X := Field C.scheme P.scheme)) (fieldRank a.val (.inr d.1)))) γ = min (p d) γ)
    (c : P.scheme.below (Finset.univ, 1)) (hactive : γ < p c) :
    ∃ b : Catalogue X 1, ∃ ν : ExtOrd → ExtOrd, ∃ B : ℕ,
      BoundedMap 1 ν ∧
      (∀ f, a.val f < grid 1 B ↔
        σ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field C.scheme P.scheme))
          (fieldRank a.val f)) < γ) ∧
      (∀ d, ν (b.val (.inr d.1)) = p d) ∧
      ∀ f, min (a.val f) (grid 1 B) = min (b.val f) (grid 1 B) := by
  classical
  let H := RelativeLadderLayer.rungs (X := Field C.scheme P.scheme)
  let v : Field C.scheme P.scheme → ExtOrd :=
    fun f => σ (SupportLadderRows.source H (fieldRank a.val f))
  let high := Finset.univ.filter (fun f => γ ≤ v f)
  have hact : γ ≤ v (.inr c.1) :=
    min_eq_right_iff.mp ((hag c).trans (min_eq_right hactive.le))
  obtain ⟨f, hf, hmin⟩ := Finset.exists_min_image high a.val
    ⟨.inr c.1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hact⟩⟩
  have hfg : γ ≤ v f := (Finset.mem_filter.mp hf).2
  have hbot (x) (hx : a.val x = ⊥) : v x = ⊥ := by
    simp only [v, fieldRank, hx, rank_bot (bot_not_values _), SupportLadderRows.source_zero,
      hσ.bot]
  have hfb : a.val f ≠ ⊥ := fun hz => hpos.not_ge (hfg.trans_eq (hbot f hz))
  obtain ⟨B, hB⟩ := anchor_grid_one X a f hfb
  have hcut (d) : a.val d < grid 1 B ↔ v d < γ := by
    rw [hB]
    constructor
    · intro hd
      by_contra hn
      exact hd.not_ge (hmin d (Finset.mem_filter.mpr ⟨Finset.mem_univ _, not_lt.mp hn⟩))
    · intro hd
      by_contra hn
      exact hd.not_ge (hfg.trans (hσ.mono (SupportLadderRows.source_mono H
        (rank_mono (values a.val) (not_lt.mp hn)))))
  let s : P.scheme.below (Finset.univ, 1) → ExtOrd := fun d => a.val (.inr d.1)
  have halign (d) (hd : γ < p d) : grid 1 B ≤ s d := by
    apply not_lt.mp
    intro hl
    have hh := (hcut (.inr d.1)).mp hl
    have he := hag d
    rw [min_eq_left hh.le, min_eq_right hd.le] at he
    exact hh.ne he
  have hroom : grid 1 B < ofOrd (Ordinal.omega0 * (↑(B + 1) : Ordinal)) :=
    ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self B)) 1)
  obtain ⟨S, hS, heS⟩ := a.property.2
  have hs : RespectsSemanticsBelow P.rows (Finset.univ, 1) s := by
    have he : s = (fun d : P.scheme.below (Finset.univ, 1) => S.donorValues d.1) :=
      funext (fun d => (congrFun heS (.inr d.1)).symm)
    exact he ▸ hS.donor_lawful
  let p' := AlignedCutEncoding.encode s p 1 (B + 1) (grid 1 B) γ
  have hp' : RespectsSemanticsBelow P.rows (Finset.univ, 1) p' :=
    AlignedCutEncoding.encode_respects hs hp (fun d => d.2.2)
      (grid_visible 1 B) (ofOrd_ne_bot _) hγ hroom halign
  have hp'cap (d) : min (p' d) (grid 1 B) = min (S.donorValues d.1) (grid 1 B) := by
    rw [show S.donorValues d.1 = s d from congrFun heS (.inr d.1)]
    exact AlignedCutEncoding.encode_cap s p hroom halign d
  have hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field C.scheme P.scheme) 1 :=
    heS.symm ▸ a.property.1
  obtain ⟨U, _, hU, _, _, _, ⟨r⟩⟩ := R.donor_protected_before (by decide) hN hS hcanon hp' hp'cap
  obtain ⟨τ, hτ, hτcut, hτread⟩ := ReceivingCutDecoder.exists_chart
    (anchor_visible_one X a)
    (fun f => CappedDonor.Ref.selfVis_map hσ le_rfl (SupportLadderRows.source_visible _ _))
    (grid_visible 1 B) (ofOrd_ne_bot _) hγ
    (fun f g h => hσ.mono (SupportLadderRows.source_mono H (rank_mono (values a.val) h)))
    hbot hcut
  let μ := PaddedSourceDecoder.extend (RelativePrefixEncoding.inventory p γ) 1 (B + 1) τ γ
  have hμ : BoundedMap 1 μ := ReceivingCutDecoder.extend_bounded _ hτ hγ
  have hμread (d) : μ (p' d) = p d := by
    apply AlignedCutEncoding.decode_encode s p hτ.mono hroom hτcut.ge
    intro e
    have hh := hτread (.inr e.1)
    change τ (s e) = min (v (.inr e.1)) γ at hh
    rw [hh, min_assoc, min_self]
    exact hag e
  let ν := μ ∘ r.decoder
  have hν : BoundedMap 1 ν := by
    refine ⟨by dsimp only [ν, Function.comp_apply]; rw [r.witness.bot, hμ.bot],
      hμ.mono.comp r.witness.mono, ?_⟩
    intro x k i hk hi
    dsimp only [ν, Function.comp_apply]
    rw [r.witness.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
      hμ.comm _ k i hk hi]
  refine ⟨⟨r.encoded.profile, r.canonical, r.encoded, r.admitted, rfl⟩, ν, B, hν, hcut, ?_, ?_⟩
  · intro d
    change μ (r.decoder (r.encoded.profile (.inr d.1))) = p d
    rw [r.readback]
    exact (congrArg μ (hU d)).trans (hμread d)
  · intro f
    exact (congrArg (fun z => min (z f) (grid 1 B)) heS).symm.trans (r.prefix_eq f).symm

end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_028

-- Source: VaughtConjecture.Knight.RelativeLadderAmbient
section _Consolidated_029

/-! # Actual serving leaves for arbitrary padded-ladder ambients

Availability first supplies a maximal owner. Its actual row identifies its
diagonal with the same-source ceiling leaf, so locality promotes that leaf to
the maximum. Its bounded witness reads every actual grade-one coordinate. This
does not assume synchronization, a selected ambient, or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd
noncomputable section
variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
variable (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → X) (fields : Q → X → ExtOrd) (hp : ∀ d, D.scope d ≠ A)

def leafOccurrence (a : Q) : (carrier D hA (X := X) (Q := Q)).below (A, 1) :=
  ⟨added D hA (SupportLadderRows.leaf (Nat.succ_pos _) a), by
    rw [added_index]; exact GradedLe.refl _⟩

/-- The maximizer can be chosen to be an actual ceiling leaf, including when
the original maximizing owner was a zero-rank shadow. -/
theorem exists_maximal_leaf (seed : Q)
    {q : (carrier D hA (X := X) (Q := Q)).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D sem hA field fields hp) (A, 1) q) :
    ∃ a : Q, ∀ d, q d ≤ q (leafOccurrence D hA a) := by
  obtain ⟨chart⟩ := AmbientGradeCharts.exists_chart hq
    ⟨leafOccurrence D hA seed, added_index D hA _⟩
  have hg (d : (carrier D hA (X := X) (Q := Q)).below (A, 1)) :
      (carrier D hA (X := X) (Q := Q)).grade d.1 = 1 :=
    le_antisymm d.2.2 ((carrier D hA).grade_pos d.1)
  obtain ⟨v, hv⟩ : ∃ v, chart.owner.1 = added D hA v := by
    rcases cell_cases D hA chart.owner.1 with ⟨c, hc⟩ | hv
    · have he := chart.index
      rw [hc, old_index] at he
      exact (hp c (congrArg Prod.fst he)).elim
    · exact hv
  have hr (d : (carrier D hA (X := X) (Q := Q)).below (A, 1)) :
      chart.shift (ladderRow D hA field fields v d.1) = q d := by
    have hh := chart.read_grade d (hg d)
    have he : (rows D sem hA field fields hp).E chart.owner.1
        (chart.occurrence d (hg d).le) = ladderRow D hA field fields v d.1 := by
      simp only [rows, hv, view, added, SourceLayerCarrier.toOcc_toCell,
        AmbientGradeCharts.Chart.occurrence]
    rwa [he] at hh
  let a := SupportLadderRows.parent v
  have he : ladderRow D hA field fields v (leafOccurrence D hA a).1 =
      ladderRow D hA field fields v chart.owner.1 := by
    rw [hv]
    change ladderRow D hA field fields v
      (added D hA (SupportLadderRows.leaf (Nat.succ_pos _) a)) = _
    simp only [ladderRow, image, rankIndex_added]
    exact SupportLadderRows.row_parent (fun a x => (rank_bound fields a x).le)
      (Nat.succ_pos _) v
  have hqeq : q (leafOccurrence D hA a) = q chart.owner := by
    rw [← hr, ← hr, he]
  exact ⟨a, fun d => (chart.dominates d (hg d)).trans_eq hqeq.symm⟩

/-- The actual leaf's witness reads the entire ambient exactly, not only its
original fields. Higher inherited cells are outside this grade-one domain. -/
theorem exists_leaf_chart (seed : Q)
    {q : (carrier D hA (X := X) (Q := Q)).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D sem hA field fields hp) (A, 1) q) :
    ∃ a : Q, ∃ τ : ExtOrd → ExtOrd, Witness (gTop 1) τ ∧
      (∀ x, τ x ≤ q (leafOccurrence D hA a)) ∧
      ∀ d, τ (ladderRow D hA field fields
        (SupportLadderRows.leaf (Nat.succ_pos _) a) d.1) = q d := by
  obtain ⟨a, hmax⟩ := exists_maximal_leaf D sem hA field fields hp seed hq
  let c := leafOccurrence (X := X) D hA a
  let self : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA).cell c.1) := ⟨c.1, GradedLe.refl _⟩
  have hg : (carrier D hA (X := X) (Q := Q)).grade c.1 = 1 :=
    congrArg Prod.snd (added_index D hA _)
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) (hq.orderly c).symm (hq.locality c)
  refine ⟨a, τ, hg ▸ hτ, hb, ?_⟩
  intro d
  let e : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA).cell c.1) := ⟨d.1, by
        simpa only [c, leafOccurrence, added_index] using d.2⟩
  have hh := hr e
  have he := row_added D sem hA field fields hp
    (SupportLadderRows.leaf (Nat.succ_pos _) a) e
  change (rows D sem hA field fields hp).E c.1 e =
    ladderRow D hA field fields (SupportLadderRows.leaf (Nat.succ_pos _) a) d.1 at he
  rw [he] at hh
  exact hh.trans (min_eq_left (hmax d))

/-- Cap first, then extract the serving leaf. The witness is globally bounded by
the original cap, and reads every capped physical coordinate. -/
theorem exists_capped_leaf_chart (seed : Q)
    {q : (carrier D hA (X := X) (Q := Q)).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D sem hA field fields hp) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) :
    ∃ a : Q, ∃ τ : ExtOrd → ExtOrd, Witness (gTop 1) τ ∧
      (∀ x, τ x ≤ γ) ∧ ∀ d,
        τ (ladderRow D hA field fields (SupportLadderRows.leaf (Nat.succ_pos _) a) d.1) =
          min (q d) γ := by
  obtain ⟨a, τ, hw, hb, hr⟩ := exists_leaf_chart D sem hA field fields hp seed (hq.cap hγ)
  exact ⟨a, τ, hw, fun x => (hb x).trans (min_le_right _ _), hr⟩

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_029
