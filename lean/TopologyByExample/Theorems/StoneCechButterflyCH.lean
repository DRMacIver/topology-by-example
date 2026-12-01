/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StoneCechButterflyRecursion
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Butterfly wings under the continuum hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.StoneCechRemainder

/-- Under CH all basic neighbourhoods of a free ultrafilter can be enumerated by omega one. -/
theorem exists_neighbourhood_enumeration (hCH : continuum.{0} = aleph 1) (p : Carrier) :
    ∃ N : OmegaOne → Set ℕ, (∀ a, p ∈ basic (N a)) ∧
      ∀ A, p ∈ basic A → ∃ a, N a = A := by
  let H := {A : Set ℕ // p ∈ basic A}
  have hn : Nonempty H := ⟨⟨univ, Filter.univ_mem⟩⟩
  let := hn
  have hc : #H ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    calc
      #H ≤ #(Set ℕ) := mk_subtype_le _
      _ = continuum := by rw [mk_set, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := hc
  let f : OmegaOne → H := Function.invFun e
  have hf : Function.Surjective f := (Function.leftInverse_invFun e.injective).surjective
  refine ⟨fun a ↦ (f a).val, fun a ↦ (f a).property, ?_⟩
  intro A hA
  obtain ⟨a, ha⟩ := hf ⟨A, hA⟩
  exact ⟨a, congrArg Subtype.val ha⟩

/-- Under CH each point of the remainder has two disjoint open wings covering its
complement, with both wings accumulating at that point. -/
theorem exists_butterfly_of_ch (hCH : continuum.{0} = aleph 1) (p : Carrier) :
    ∃ U V : Set Carrier, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      U ∪ V = {p}ᶜ ∧ p ∈ closure U ∧ p ∈ closure V := by
  obtain ⟨N, hN, hc⟩ := exists_neighbourhood_enumeration hCH p
  refine ⟨Butterfly.leftWing p N, Butterfly.rightWing p N, ?_, ?_,
    Butterfly.disjoint_wings p N hN, Butterfly.wings_union p N hN hc,
    Butterfly.point_mem_closure_wings p N hN hc⟩
  · exact isOpen_iUnion fun a ↦ (isClopen_basic (Butterfly.pieces p N a).1).isOpen
  · exact isOpen_iUnion fun a ↦ (isClopen_basic (Butterfly.pieces p N a).2).isOpen

end TopologyByExample.StoneCechRemainder
