/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Increasing sequences of length `ω₁` with a closing condition

Let `κ > ω₁` be regular, and let `R` be a definable relation such that every ordinal below `κ` is
related to a larger one. Then there is a strictly increasing sequence of length `ω₁` below `κ` such
that `R` holds between each term and the next one.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Let `κ ∈ M` be a regular cardinal with `ω₁^M ∈ κ` and `StepCond` a definable relation in `M`
such that every `α ∈ κ` has some `β ∈ κ` with `α ∈ β` and `StepCond α β`. Then there is a strictly
increasing `γ : ω₁^M → κ` in `M` with `StepCond (apply γ δ) (apply γ (insert δ δ))` for every
`δ ∈ ω₁^M`. -/
theorem exists_closing_omega1_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (h1κ : aleph1In M ∈ κ) {StepCond : ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef2 : Definable2 M StepCond)
    (hStepEx : ∀ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ StepCond α β) :
    ∃ γ ∈ M, ZFSet.IsFunc (aleph1In M) κ γ ∧
      (∀ δ₁ ∈ aleph1In M, ∀ δ₂ ∈ aleph1In M, δ₁ ∈ δ₂ → apply γ δ₁ ∈ apply γ δ₂) ∧
      (∀ δ ∈ aleph1In M, StepCond (apply γ δ) (apply γ (insert δ δ))) := by
  have hO := aleph1In_mem (M := M)
  obtain ⟨γ, hγ, hs⟩ := exists_ord_seq_of_step hO isOrdinal_aleph1In hκM h1κ
    (Step := fun δ r y ↦ ∀ η ∈ δ, apply r η ∈ y ∧ (δ = insert η η → StepCond (apply r η) y))
    (by zfdef [hStepDef2]) fun δ hδ r hr hrf hprev ↦ by
      by_cases h : ∃ η ∈ δ, δ = insert η η
      · obtain ⟨η, hη, rfl⟩ := h
        obtain ⟨y, hy, hηy, hSy⟩ := hStepEx _ (apply_mem_codomain hrf hη)
        refine ⟨y, hy, fun ζ hζ ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hζ with rfl | hζη
        · exact ⟨hηy, fun _ ↦ hSy⟩
        · have h := (hprev η hη ζ hζη).1
          rw [apply_restrict (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hζ) hζη] at h
          exact ⟨(hκReg.1.1.mem hy).mem_trans h hηy, fun he ↦
            insert_self_inj he ▸ hSy⟩
      · obtain ⟨y, hy, hb⟩ := hκReg.2.2 δ (hκReg.1.1.mem_trans hδ h1κ) r hr hrf
        exact ⟨y, hy, fun η hη ↦ ⟨hb η hη, fun he ↦ (h ⟨η, hη, he⟩).elim⟩⟩
  obtain ⟨hγM, hγf⟩ := (mem_funsIn hO hκM).mp hγ
  have hr {δ η : ZFSet.{u}} (hδ : δ ∈ aleph1In M) (hη : η ∈ δ) :
      apply (restrict γ δ) η = apply γ η :=
    apply_restrict (isFunction_of_isFunc hγf) ((dom_eq_of_isFunc hγf).symm ▸
      mem_aleph1_trans hη hδ) hη
  refine ⟨γ, hγM, hγf, fun δ₁ _ δ₂ h₂ h ↦ hr h₂ h ▸ (hs δ₂ h₂ δ₁ h).1, fun δ hδ ↦ ?_⟩
  have h := (hs _ (succ_mem_aleph1 hδ) δ (ZFSet.mem_insert _ _)).2 rfl
  rwa [hr (succ_mem_aleph1 hδ) (ZFSet.mem_insert _ _)] at h

end TopologyByExample.Forcing
