/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointModel
public import TopologyByExample.Spaces.IdealPointMaps
public import TopologyByExample.Theorems.FullPermutationActions

/-!
# Free permutations of isolated coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] (I : System D)

/-- An infinite set of isolated coordinates can be permuted freely.
Use an infinite small set if one exists. Otherwise all small sets are finite. -/
theorem free [Infinite D] : ∃ B : Set D, B.Infinite ∧
    ∀ e : Equiv.Perm D, (∀ d ∉ B, e d = d) → Continuous (I.lift I e) := by
  by_cases h : ∃ B, I.Small B ∧ B.Infinite
  · obtain ⟨B, hb, hi⟩ := h
    refine ⟨B, hi, fun e he ↦ (I.continuous_lift I e).mpr fun A ha ↦
      I.mono ?_ (I.union hb ha)⟩
    exact fun d hd ↦ or_iff_not_imp_left.mpr fun hn ↦
      (he d hn) ▸ (show e d ∈ A from hd)
  refine ⟨univ, infinite_univ, fun e _ ↦ (I.continuous_lift I e).mpr fun A ha ↦ ?_⟩
  have hf : A.Finite := by_contra fun hn ↦ h ⟨A, ha, hn⟩
  exact I.small_finite (hf.preimage e.injective.injOn)

/-- An infinite set of isolated points with its full permutation action. -/
theorem movable [Infinite D] :
    ∃ B : Set D, B.Infinite ∧ ∀ σ : Equiv.Perm B,
      ∃ e : I.Domain ≃ₜ I.Domain, ∀ i : B, e (I.point i) = I.point (σ i) := by
  classical
  obtain ⟨B, hb, h⟩ := I.free
  refine ⟨B, hb, fun σ ↦ ?_⟩
  let p := Equiv.Perm.ofSubtype (p := (· ∈ B)) σ
  have hp (d) (hd : d ∉ B) : p d = d := Equiv.Perm.ofSubtype_apply_of_not_mem σ hd
  have hq (d) (hd : d ∉ B) : p.symm d = d := p.symm_apply_eq.mpr (hp _ hd).symm
  let e : I.Domain ≃ₜ I.Domain := {
    toEquiv := Equiv.optionCongr p
    continuous_toFun := h p hp
    continuous_invFun := h p.symm hq }
  refine ⟨e, fun i ↦ congrArg I.point ?_⟩
  exact Equiv.Perm.ofSubtype_apply_of_mem σ i.property

/-- Precompose by the inverse homeomorphism. -/
def reindex (e : I.Domain ≃ₜ I.Domain) : I.Functions Y ≃ₜ I.Functions Y where
  toFun f := ⟨f.val ∘ e.symm, f.property.comp e.symm.continuous⟩
  invFun f := ⟨f.val ∘ e, f.property.comp e.continuous⟩
  left_inv f := Subtype.ext (funext fun d ↦ congrArg f.val (e.symm_apply_apply d))
  right_inv f := Subtype.ext (funext fun d ↦ congrArg f.val (e.apply_symm_apply d))
  continuous_toFun := Continuous.subtype_mk (continuous_pi fun d ↦ I.continuous_eval (e.symm d)) _
  continuous_invFun := Continuous.subtype_mk (continuous_pi fun d ↦ I.continuous_eval (e d)) _

end System

end TopologyByExample.IdealPoint
