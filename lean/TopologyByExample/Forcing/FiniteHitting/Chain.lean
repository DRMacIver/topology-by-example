/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Bounds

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

/-- A chain of subsets of `ω`, each with its own test, has a common test. -/
theorem tests_chain (hR : R ∈ V) (hF : F ∈ V) (hJ : J ∈ V)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0)))
    (hw : ∀ δ ∈ J, W δ ⊆ ZFSet.omega)
    (hc : ∀ δ ∈ J, ∀ ξ ∈ J, W δ ⊆ W ξ ∨ W ξ ⊆ W δ)
    (ht : ∀ δ ∈ J, ∃ η ∈ aleph1In V, Tests R F η (W δ)) :
    ∃ η ∈ aleph1In V, ∀ δ ∈ J, Tests R F η (W δ) := by
  by_cases hm : ∃ δ ∈ J, ∀ ξ ∈ J, W δ ⊆ W ξ
  · obtain ⟨δ, hδ, hs⟩ := hm
    obtain ⟨η, hη, h⟩ := ht δ hδ
    exact ⟨η, hη, fun ξ hξ ↦ h.of_subset (hs ξ hξ)⟩
  let P (i θ : ZFSet.{u}) := (∃ δ ∈ J, i ∉ W δ) →
    ∃ δ ∈ J, i ∉ W δ ∧ Tests R F θ (W δ)
  have hd : Definable2 V P := by
    unfold P Tests Passes IsInfiniteSubOmega
    zfdef [hW, hW.shift]
  have he : ∀ i ∈ ZFSet.omega, ∃ θ ∈ aleph1In V, P i θ := by
    intro i _
    by_cases hi : ∃ δ ∈ J, i ∉ W δ
    · obtain ⟨δ, hδ, hi⟩ := hi
      obtain ⟨θ, hθ, h⟩ := ht δ hδ
      exact ⟨θ, hθ, fun _ ↦ ⟨δ, hδ, hi, h⟩⟩
    · exact ⟨_, omega_mem_aleph1In, fun h ↦ (hi h).elim⟩
  obtain ⟨η, hη, hb⟩ := MillerReflect.regular_bound aleph1In_mem
    isRegularCardinalIn_aleph1In omega_mem_aleph1In omega_mem (hasInjectionIn_refl omega_mem) hd he
  refine ⟨η, hη, fun δ hδ ↦ ?_⟩
  by_contra hn
  refine hm ⟨δ, hδ, fun ξ hξ i hi ↦ ?_⟩
  by_contra hi'
  obtain ⟨θ, hθ, hp⟩ := hb i (hw δ hδ hi)
  obtain ⟨ζ, hζ, hiζ, hz⟩ := hp ⟨ξ, hξ, hi'⟩
  have hs := (hc ζ hζ δ hδ).resolve_right fun h ↦ hiζ (h hi)
  exact hn ((hz.of_subset hs).mono ((isOrdinal_aleph1In.mem hη).isTransitive _ hθ))

end TopologyByExample.FiniteHitting
