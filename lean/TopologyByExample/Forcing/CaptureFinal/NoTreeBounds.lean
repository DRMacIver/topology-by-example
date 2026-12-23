/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeEnd
import TopologyByExample.Forcing.CaptureFinal.NoTreeElim

/-!
# Uniform ground cardinality bounds for horizontal and vertical posets

Uses `exists_ground_ord_sup_of_formula` with a minimal `ZFFormula` characterizing
`cardIn V (tc P.P)` (as the least ordinal into which some transitive superset of `P.P` injects)
to produce a single ordinal `γ ∈ M` bounding `tc (L.hor hκδ).P` and `tc (L.order hH).P`
uniformly across every `G` generic for `symPrep` and every `H` generic for `L.hor hκδ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- A `ZFFormula` expressing `IsInjection (ρ a) (ρ b) (ρ f)`. -/
private theorem pfInj (a b f : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f) := by
  have hfunc := PureDelta0.isFunc a b f
  have hinj : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ x₁ ∈ ρ a, ∀ x₂ ∈ ρ a, ∀ y ∈ ρ b,
        ZFSet.pair x₁ y ∈ ρ f → ZFSet.pair x₂ y ∈ ρ f → x₁ = x₂ :=
    PureDelta0.ball a (PureDelta0.ball (a + 1) (PureDelta0.ball (b + 2)
      ((PureDelta0.pair_mem 2 0 (f + 3)).imp
        ((PureDelta0.pair_mem 1 0 (f + 3)).imp (PureDelta0.eq 2 1)))))
  exact (hfunc.and hinj).of_iff fun ρ ↦ Iff.rfl

/-- A `ZFFormula` expressing `ρ 0` is an ordinal. -/
private theorem pfOrd (a : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ (ρ a).IsOrdinal := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ x ∈ ρ a, ∀ y ∈ x, y ∈ ρ a) ∧ ∀ x ∈ ρ a, ∀ y ∈ x, ∀ z ∈ y, z ∈ x :=
    (PureDelta0.ball a (PureDelta0.ball 0 (PureDelta0.mem 0 (a + 2)))).and
      (PureDelta0.ball a (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
  exact h.of_iff fun ρ ↦ ZFSet.isOrdinal_iff_forall_mem_isTransitive.symm

/-- A `ZFFormula` expressing `∃ t, X ⊆ t ∧ t.IsTransitive ∧ HasInjectionIn V t α`. -/
private theorem exists_phiHasTcInj :
    ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ V) →
      (Realize V φ ρ ↔ ∃ t ∈ V, ρ 0 ⊆ t ∧ (∀ x ∈ t, ∀ y ∈ x, y ∈ t) ∧
        HasInjectionIn V t (ρ 1)) := by
  obtain ⟨φInj, -, hInj⟩ := pfInj 1 3 0
  let φ : ZFFormula :=
    .ex (.and (.not (.ex (.and (.mem 0 2) (.not (.mem 0 1)))))
      (.and (.not (.ex (.and (.mem 0 1) (.ex (.and (.mem 0 1) (.not (.mem 0 2)))))))
        (.ex φInj)))
  refine ⟨φ, fun {V} _ ρ hρ ↦ ?_⟩
  constructor
  · rintro ⟨t, htV, hsub, htr, f, hfV, hf⟩
    have hf' := (hInj V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb)
      (envCons f (envCons t ρ)) (fun i ↦ by
        rcases i with _ | _ | k <;> simp [envCons, hfV, htV, hρ])).mp hf
    refine ⟨t, htV, fun x hx ↦ ?_, fun x hx y hy ↦ ?_, f, hfV, hf'⟩
    · by_contra hno
      exact hsub ⟨x, TransitiveModel.trans (hρ 0) hx, hx, hno⟩
    · by_contra hno
      exact htr ⟨x, TransitiveModel.trans htV hx, hx, y, TransitiveModel.trans
        (TransitiveModel.trans htV hx) hy, hy, hno⟩
  · rintro ⟨t, htV, hsub, htr, f, hfV, hf⟩
    refine ⟨t, htV, fun ⟨x, _, hx, hno⟩ ↦ hno (hsub hx),
      fun ⟨x, _, hx, y, _, hy, hno⟩ ↦ hno (htr x hx y hy), f, hfV, ?_⟩
    exact (hInj V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb)
      (envCons f (envCons t ρ)) (fun i ↦ by
        rcases i with _ | _ | k <;> simp [envCons, hfV, htV, hρ])).mpr hf

/-- A `ZFFormula` characterizing `ρ 0 = cardIn V (tc (ρ 1))` inside any transitive model `V`. -/
theorem exists_phiCardInTc :
    ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ V) →
      (Realize V φ ρ ↔ (ρ 0).IsOrdinal ∧ ρ 0 = cardIn V (tc (ρ 1))) := by
  obtain ⟨φO, -, hO⟩ := pfOrd 0
  obtain ⟨φH, hH⟩ := exists_phiHasTcInj.{u}
  let φ : ZFFormula :=
    .and φO (.and (φH.reindex (fun | 0 => 1 | _ => 0))
      (.not (.ex (.and (.mem 0 1) (φH.reindex (fun | 0 => 2 | _ => 0))))))
  refine ⟨φ, fun {V} _ ρ hρ ↦ ?_⟩
  have hρ1 : ρ 1 ∈ V := hρ 1
  have hρ0 : ρ 0 ∈ V := hρ 0
  have htcV : tc (ρ 1) ∈ V := tc_mem hρ1
  have hH_iff {X α : ZFSet.{u}} (hXV : X ∈ V) (hαV : α ∈ V) :
      (∃ t ∈ V, X ⊆ t ∧ (∀ x ∈ t, ∀ y ∈ x, y ∈ t) ∧ HasInjectionIn V t α) ↔
        HasInjectionIn V (tc X) α := by
    constructor
    · rintro ⟨t, htV, hXt, htr, hinj⟩
      have hsub : tc X ⊆ t := tc_subset_of_isTransitive hXt htr
      exact hasInjectionIn_trans (tc_mem hXV) htV hαV (hasInjectionIn_of_subset (tc_mem hXV) hsub)
        hinj
    · intro hinj
      exact ⟨tc X, tc_mem hXV, subset_tc X, fun _ hx _ hy ↦ tc_mem_trans hx (subset_tc _ hy), hinj⟩
  have hcomp1 : ρ ∘ (fun | 0 => 1 | _ => 0) = envCons (ρ 1) (fun _ ↦ ρ 0) := by
    funext i; cases i <;> rfl
  have hmain : Realize V φ ρ ↔ (ρ 0).IsOrdinal ∧ HasInjectionIn V (tc (ρ 1)) (ρ 0) ∧
      ∀ β ∈ ρ 0, ¬ HasInjectionIn V (tc (ρ 1)) β := by
    constructor
    · rintro ⟨ho, hh, hmin⟩
      have ho' := (hO V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ).mp ho
      rw [realize_reindex, hcomp1] at hh
      have hh' := (hH_iff hρ1 hρ0).mp ((hH _ (fun i ↦ by cases i <;> simp [hρ1, hρ0])).mp hh)
      refine ⟨ho', hh', fun β hβ hinj ↦ hmin ⟨β, TransitiveModel.trans hρ0 hβ, hβ, ?_⟩⟩
      rw [realize_reindex]
      have hc : envCons β ρ ∘ (fun | 0 => 2 | _ => 0) = envCons (ρ 1) (fun _ ↦ β) := by
        funext i; cases i <;> rfl
      rw [hc]
      exact (hH _ (fun i ↦ by cases i <;> simp [hρ1, TransitiveModel.trans hρ0 hβ])).mpr
        ((hH_iff hρ1 (TransitiveModel.trans hρ0 hβ)).mpr hinj)
    · rintro ⟨ho, hh, hmin⟩
      refine ⟨(hO V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ).mpr ho, ?_, ?_⟩
      · rw [realize_reindex, hcomp1]
        exact (hH _ (fun i ↦ by cases i <;> simp [hρ1, hρ0])).mpr ((hH_iff hρ1 hρ0).mpr hh)
      · rintro ⟨β, hβV, hβ, hb⟩
        rw [realize_reindex] at hb
        have hc : envCons β ρ ∘ (fun | 0 => 2 | _ => 0) = envCons (ρ 1) (fun _ ↦ β) := by
          funext i; cases i <;> rfl
        rw [hc] at hb
        exact hmin β hβ
          ((hH_iff hρ1 hβV).mp ((hH _ (fun i ↦ by cases i <;> simp [hρ1, hβV])).mp hb))
  rw [hmain]
  constructor
  · rintro ⟨ho, hh, hmin⟩
    refine ⟨ho, ?_⟩
    have hle := cardIn_le_of_hasInjectionIn htcV hρ0 ho hh
    rcases (isOrdinal_cardIn htcV).subset_iff_eq_or_mem ho |>.mp hle with heq | hlt
    · exact heq.symm
    · exact (hmin _ hlt (hasInjectionIn_cardIn htcV)).elim
  · rintro ⟨ho, heq⟩
    rw [heq]
    refine ⟨isOrdinal_cardIn htcV, hasInjectionIn_cardIn htcV, fun β hβ hinj ↦ ?_⟩
    exact ZFSet.mem_irrefl β (cardIn_le_of_hasInjectionIn htcV
      (TransitiveModel.trans (cardIn_mem htcV) hβ) ((isOrdinal_cardIn htcV).mem hβ) hinj hβ)

end TopologyByExample.Forcing.CaptureFinal
