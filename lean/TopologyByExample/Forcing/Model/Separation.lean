/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Basic

/-!
# Separation and collection for definable predicates

Separation, collection and replacement in a transitive model, stated for predicates which are
definable with parameters instead of for formulas.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Separation in `M` for any `Definable1 M` predicate `P`. -/
theorem sep_mem_of_definable {P : ZFSet.{u} → Prop} (hP : Definable1 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) : ZFSet.sep P a ∈ M := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  let ρ0 : ℕ → ZFSet.{u} := fun _ => ∅
  have hρ0 : ∀ i, ρ0 i ∈ M := fun _ => TransitiveModel.empty_mem M
  let ψ : ZFFormula := φ.reindex consInterleaveMap
  have hmem := TransitiveModel.sep_mem (M := M) (φ := ψ) (ρ := interleave ρ0 σ)
    (interleave_mem hρ0 hσ) ha
  have heq : ZFSet.sep P a = ZFSet.sep (fun x => Realize M ψ (envCons x (interleave ρ0 σ))) a := by
    ext x
    simp only [ZFSet.mem_sep, ψ, realize_reindex, envCons_interleave_comp]
    refine and_congr_right fun hx => ?_
    have hxM : x ∈ M := TransitiveModel.trans ha hx
    exact h (envCons x ρ0) (fun i => by cases i with | zero => exact hxM | succ i => exact hρ0 i)
  exact heq ▸ hmem

/-- Collection in `M` for any `Definable2 M` relation `P`. -/
theorem collection_of_definable {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) (hex : ∀ x ∈ a, ∃ y ∈ M, P x y) :
    ∃ b ∈ M, ∀ x ∈ a, ∃ y ∈ b, P x y := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  let ρ0 : ℕ → ZFSet.{u} := fun _ => ∅
  have hρ0 : ∀ i, ρ0 i ∈ M := fun _ => TransitiveModel.empty_mem M
  -- Pull back `envCons x (envCons y (interleave ρ0 σ))`
  -- to `interleave (envCons x (envCons y ρ0)) σ`.
  let f2 : ℕ → ℕ := fun n =>
    match n with
    | 0 => 0
    | 2 => 1
    | n => if n % 2 = 0 then 2 * (n / 2 - 2) + 2 else 2 * (n / 2) + 3
  have hf2 : ∀ x y, envCons x (envCons y (interleave ρ0 σ)) ∘ f2 =
      interleave (envCons x (envCons y ρ0)) σ := by
    intro x y
    funext n
    rcases n with _ | _ | _ | m
    · simp [f2, interleave]
    · simp [f2, interleave]
    · simp [f2, interleave]
    · simp only [Function.comp_apply, f2, interleave]
      by_cases hpar : (m + 3) % 2 = 0
      · have hk : (m + 3) / 2 = ((m + 3) / 2 - 2) + 2 := by omega
        simp only [hpar, ↓reduceIte]
        change envCons x (envCons y (interleave ρ0 σ)) ((2 * ((m + 3) / 2 - 2) + 1) + 1) = _
        rw [envCons_succ, envCons_succ, interleave_even, hk, envCons_succ, envCons_succ]
      · simp only [hpar, ↓reduceIte]
        change envCons x (envCons y (interleave ρ0 σ)) (((2 * ((m + 3) / 2) + 1) + 1) + 1) = _
        rw [envCons_succ, envCons_succ, interleave_odd]
  let ψ : ZFFormula := φ.reindex f2
  have hiff : ∀ x ∈ M, ∀ y ∈ M,
      P x y ↔ Realize M ψ (envCons x (envCons y (interleave ρ0 σ))) := by
    intro x hx y hy
    simp only [ψ, realize_reindex, hf2]
    exact h (envCons x (envCons y ρ0)) (fun i => by
      rcases i with _ | _ | i
      · exact hx
      · exact hy
      · exact hρ0 i)
  have hex' : ∀ x ∈ a, ∃ y ∈ M, Realize M ψ (envCons x (envCons y (interleave ρ0 σ))) := by
    intro x hx
    obtain ⟨y, hyM, hxy⟩ := hex x hx
    exact ⟨y, hyM, (hiff x (TransitiveModel.trans ha hx) y hyM).mp hxy⟩
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.collection ψ (interleave ρ0 σ)
    (interleave_mem hρ0 hσ) a ha hex'
  refine ⟨b, hbM, fun x hx => ?_⟩
  obtain ⟨y, hyb, hxy⟩ := hb x hx
  exact ⟨y, hyb, (hiff x (TransitiveModel.trans ha hx) y (TransitiveModel.trans hbM hyb)).mpr hxy⟩

/-- Replacement in `M` for any `Definable2 M` functional relation `P`. -/
theorem replacement_of_definable {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) (hfun : ∀ x ∈ a, ∃! y, y ∈ M ∧ P x y) :
    ∃ b ∈ M, ∀ y : ZFSet.{u}, y ∈ b ↔ y ∈ M ∧ ∃ x ∈ a, P x y := by
  have hex : ∀ x ∈ a, ∃ y ∈ M, P x y := fun x hx =>
    let ⟨y, hy, _⟩ := hfun x hx
    ⟨y, hy⟩
  obtain ⟨c, hcM, hc⟩ := collection_of_definable hP ha hex
  have hQ : Definable1 M (fun y => ∃ x ∈ a, P x y) := by
    have hP' : DefinablePred M (fun ρ => P (ρ 0) (ρ 1)) := hP
    exact DefinablePred.bex_const TransitiveModel.trans ha hP'
  refine ⟨ZFSet.sep (fun y => ∃ x ∈ a, P x y) c, sep_mem_of_definable hQ hcM, fun y => ?_⟩
  rw [ZFSet.mem_sep]
  refine ⟨fun ⟨hyc, h⟩ => ⟨TransitiveModel.trans hcM hyc, h⟩,
    fun ⟨hyM, x, hx, hxy⟩ => ⟨?_, x, hx, hxy⟩⟩
  obtain ⟨y', hy'c, hxy'⟩ := hc x hx
  have hy'M : y' ∈ M := TransitiveModel.trans hcM hy'c
  obtain ⟨z, _, hzuniq⟩ := hfun x hx
  have hyz : y = z := hzuniq y ⟨hyM, hxy⟩
  have hy'z : y' = z := hzuniq y' ⟨hy'M, hxy'⟩
  exact hyz.symm ▸ hy'z ▸ hy'c

end TopologyByExample.Forcing.TransitiveModel
