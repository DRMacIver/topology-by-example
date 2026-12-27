/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaStabilityNetworks
public import TopologyByExample.Theorems.Networks

/-!
# A cardinal bound for images of Lindelöf Σ-spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SigmaStability

open Cardinals

/-- A presentation by a proper map to a space with a countable network. -/
def Presented (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (F M : Type) (_ : TopologicalSpace F) (_ : TopologicalSpace M) (p : F → M) (g : F → X),
    CountableNetwork M ∧ IsProperMap p ∧ Continuous g ∧ Function.Surjective g

variable {X K M Y Z : Type} [TopologicalSpace X] [TopologicalSpace K] [TopologicalSpace M]
  [TopologicalSpace Y] [TopologicalSpace Z] {κ : Cardinal.{0}}

/-- A compact factor and a closed subspace provide a proper projection. -/
theorem of_closed_product [CompactSpace K] [SecondCountableTopology M]
    {F : Set (K × M)} (hc : IsClosed F) {g : F → X}
    (hg : Continuous g) (hs : Function.Surjective g) : Presented X := by
  have : CountableKNetwork M := CountableKNetwork.of_secondCountable
  exact ⟨F, M, inferInstance, inferInstance, Prod.snd ∘ Subtype.val, g, CountableKNetwork.network,
    isProperMap_snd_of_compactSpace.comp hc.isProperMap_subtypeVal, hg, hs⟩

theorem Presented.lindelof (h : Presented X) : LindelofSpace X := by
  obtain ⟨F, M, _, _, p, g, _, hp, hg, hs⟩ := h
  have : HereditarilyLindelofSpace M := CountableNetwork.hereditarilyLindelof
  have : LindelofSpace F := lindelof_of_proper hp
  exact LindelofSpace.of_continuous_surjective hg hs

/-- A Hausdorff target of small network weight bounds the size of
a network on the original image. -/
theorem Presented.bound [T2Space Z] (h : Presented X) (hk : ℵ₀ ≤ κ)
    {f : X → Y} (hf : Continuous f) {i : Y → Z} (hi : Continuous i)
    (hinj : Function.Injective i) (hz : networkWeight Z ≤ κ) :
    ∃ B : Set (Set Y), NetworkOn f B ∧ #B ≤ κ := by
  obtain ⟨F, M, _, _, p, g, _, hp, hg, hs⟩ := h
  obtain ⟨B, hb, hc⟩ := network_on hp (hf.comp hg) hinj (hi.comp (hf.comp hg))
    hk (CountableNetwork.weight.trans hk) hz
  refine ⟨B, fun x ↦ ?_, hc⟩
  obtain ⟨a, rfl⟩ := hs x
  exact hb a

theorem Presented.stable [T2Space Z] (h : Presented X) (hk : ℵ₀ ≤ κ)
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    {i : Y → Z} (hi : Continuous i) (hinj : Function.Injective i)
    (hz : networkWeight Z ≤ κ) : networkWeight Y ≤ κ := by
  obtain ⟨B, hb, hc⟩ := h.bound hk hf hi hinj hz
  refine (networkWeight_le_iff hk).mpr ⟨B, fun y ↦ ?_, hc⟩
  obtain ⟨x, rfl⟩ := hs y
  exact hb x

end TopologyByExample.SigmaStability
