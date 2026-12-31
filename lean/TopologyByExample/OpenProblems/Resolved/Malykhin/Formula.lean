/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Match
public import TopologyByExample.Forcing.Principles.Sentences

/-!
# A first-order rule for the filter-Laver stages

The stems are a fixed parameter in the tuple of the rule. Describe
the assignments by their sections and use the formula for a copy of
an avoiding order on the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

open TreePoset ZFFormula

private theorem copy_formula : Uniform.{u} fun _ _ ρ ↦
    CopyRaw (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) :=
  Uniform.bounded (delta0_copyRaw 0 1 2 3 4 5)

private def Request (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ I ∈ V, Represents V (ρ 2) (ρ 1) I ∧ ∃ F ∈ V,
    (∀ φ ∈ V, φ ∈ F ↔ φ ⊆ ZFSet.prod (ρ 3) ZFSet.omega ∧
      ∀ t ∈ ρ 3, ¬ Positive I fun k ↦ ZFSet.pair t k ∈ φ) ∧
    ∃ e ∈ V, CopyRaw F (ρ 0) (ρ 2) e (ρ 3) ZFSet.omega

private theorem request_formula : Uniform Request.{u} := by
  unfold Request Represents IdealIn TestedIn Tests Positive Often
  uform_auto [copy_formula]

private theorem represented_formula : Uniform.{u} fun V _ ρ ↦
    ∃ I ∈ V, Represents V (ρ 2) (ρ 1) I := by
  unfold Represents IdealIn TestedIn Tests Positive Often
  uform_auto

private theorem request_iff {V : Set ZFSet.{u}} [TransitiveModel V] (R S O : ZFSet.{u}) :
    Request V (env4 R S O natSeqs) ↔
      ∃ I ∈ V, Represents V O S I ∧ ∃ e ∈ V, Avoid.IsCopy (assignments V I) R O e := by
  constructor
  · rintro ⟨I, hi, hr, F, hf, he, e, h, hc⟩
    have heq : F = assignments V I := by
      ext φ
      exact ⟨fun h ↦ mem_assignments.mpr ⟨trans hf h, (he φ (trans hf h)).mp h⟩,
        fun h ↦ (he φ (mem_assignments.mp h).1).mpr (mem_assignments.mp h).2⟩
    subst F
    exact ⟨I, hi, hr, e, h, copyRaw_iff.mp hc⟩
  rintro ⟨I, hi, hr, e, h, hc⟩
  exact ⟨I, hi, hr, _, assignments_mem hi, fun _ hφ ↦ mem_assignments.trans
    (and_iff_right hφ), e, h, copyRaw_iff.mpr hc⟩

/-- The choice is expressed by one formula in all transitive models. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (R S O : ZFSet.{u}), R ∈ V → S ∈ V → O ∈ V →
      (Φ V (env4 R S O natSeqs) ↔ Fits V R S O) := by
  obtain ⟨φ, hφ⟩ := request_formula.{u}
  obtain ⟨ψ, hψ⟩ := represented_formula.{u}
  have hf : PureFormula.{u} (fun T ↦ Realize T φ) := ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  have hg : PureFormula.{u} (fun T ↦ Realize T ψ) := ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Φ, hΦ, h⟩ := Hechler.exists_property.{u}
  refine ⟨_, hf.or (hg.not.and (hΦ.reindex (fun | 0 => 0 | 1 => 2 | _ => 3))),
    fun V _ R S O hR hS hO ↦ ?_⟩
  have hρ (i : ℕ) : env4 R S O natSeqs i ∈ V := by
    match i with
    | 0 => exact hR
    | 1 => exact hS
    | 2 => exact hO
    | _ + 3 => exact natSeqs_mem
  have he : env4 R S O natSeqs ∘ (fun | 0 => 0 | 1 => 2 | _ => 3 : ℕ → ℕ) =
      FSBook.env R O natSeqs := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | _ + 2 => rfl
  exact or_congr ((hφ V _ hρ).trans (request_iff R S O))
    (and_congr (not_congr (hψ V _ hρ)) (he ▸ h V R O))

end TopologyByExample.Forcing.Malykhin
