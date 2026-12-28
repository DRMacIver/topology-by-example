/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Bounds
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# A uniform test for a chain

Let `W` be a definable chain of tested subsets of `ω`. For each integer
omitted somewhere, choose a test for a set omitting it, and bound the
chosen tests. If the chain has no least element, every member contains
one of these chosen sets. No cofinality requirement on the chain is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R F J η A A' : ZFSet.{u}}

theorem Tests.of_subset (h : Tests R F η A) (hs : A ⊆ A') : Tests R F η A' := by
  intro B hB hP
  obtain ⟨i, hi, hiB⟩ := h B hB hP
  exact ⟨i, hs hi, hiB⟩

/-- A definable chain of subsets of `ω` has a countable coinitial subfamily. -/
theorem countable_coinitial (hJ : J ∈ V)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0)))
    (hw : ∀ δ ∈ J, W δ ⊆ ZFSet.omega)
    (hc : ∀ δ ∈ J, ∀ ξ ∈ J, W δ ⊆ W ξ ∨ W ξ ⊆ W δ) :
    ∃ I ∈ V, IsCountableIn V I ∧ I ⊆ J ∧ ∀ δ ∈ J, ∃ ξ ∈ I, W ξ ⊆ W δ := by
  by_cases hm : ∃ δ ∈ J, ∀ ξ ∈ J, W δ ⊆ W ξ
  · obtain ⟨δ, hδ, hs⟩ := hm
    have h := trans hJ hδ
    exact ⟨{δ}, singleton_mem h, isCountableIn_singleton h,
      fun _ hi ↦ ZFSet.mem_singleton.mp hi ▸ hδ, fun ξ hξ ↦
        ⟨δ, ZFSet.mem_singleton.mpr rfl, hs ξ hξ⟩⟩
  let K := ZFSet.sep (fun i ↦ ∃ δ ∈ J, i ∉ W δ) ZFSet.omega
  have hK : K ∈ V := sep_mem_of_definable (by zfdef [hW]) omega_mem
  have hk : IsCountableIn V K := hasInjectionIn_of_subset hK ZFSet.sep_subset
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun i δ ↦ i ∉ W δ)
    hK hJ (by zfdef [hW.shift]) fun i hi ↦ (ZFSet.mem_sep.mp hi).2
  refine ⟨_, ran_mem hf, isCountableIn_ran hK hk hf hff, fun ξ hξ ↦ ?_, fun δ hδ ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp hξ
    exact (ZFSet.pair_mem_prod.mp (hff.1 hi)).2
  by_contra hn
  refine hm ⟨δ, hδ, fun ξ hξ i hi ↦ ?_⟩
  by_contra hi'
  have hiK : i ∈ K := ZFSet.mem_sep.mpr ⟨hw δ hδ hi, ξ, hξ, hi'⟩
  obtain ⟨a, ha, -⟩ := hff.2 i hiK
  rw [← apply_eq_of_mem (isFunction_of_isFunc hff) ha] at ha
  exact hn ⟨_, mem_ran.mpr ⟨_, ha⟩,
    (hc _ (apply_mem_codomain hff hiK) δ hδ).resolve_right fun hs ↦ hfs i hiK (hs hi)⟩

/-- A chain of subsets of `ω`, each with its own test, has a common test. -/
theorem tests_chain (hR : R ∈ V) (hF : F ∈ V) (hJ : J ∈ V)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0)))
    (hw : ∀ δ ∈ J, W δ ⊆ ZFSet.omega)
    (hc : ∀ δ ∈ J, ∀ ξ ∈ J, W δ ⊆ W ξ ∨ W ξ ⊆ W δ)
    (ht : ∀ δ ∈ J, ∃ η ∈ aleph1In V, Tests R F η (W δ)) :
    ∃ η ∈ aleph1In V, ∀ δ ∈ J, Tests R F η (W δ) := by
  obtain ⟨I, hI, hi, hs, hmin⟩ := countable_coinitial hJ hW hw hc
  have hd : Definable2 V fun i θ ↦ Tests R F θ (W i) := by
    unfold Tests Passes IsInfiniteSubOmega
    zfdef [hW, hW.shift]
  obtain ⟨η, hη, hb⟩ := MillerReflect.regular_bound aleph1In_mem
    isRegularCardinalIn_aleph1In omega_mem_aleph1In hI hi hd fun i h ↦ ht i (hs h)
  refine ⟨η, hη, fun δ hδ ↦ ?_⟩
  obtain ⟨ξ, hξ, hw⟩ := hmin δ hδ
  obtain ⟨θ, hθ, hp⟩ := hb ξ hξ
  exact (hp.of_subset hw).mono ((isOrdinal_aleph1In.mem hη).isTransitive _ hθ)

end TopologyByExample.FiniteHitting
