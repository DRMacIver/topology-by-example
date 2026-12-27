/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaStabilityPresentation
public import TopologyByExample.Theorems.SigmaStabilitySeparation

/-!
# Stability of products with a Lindelöf P-space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SigmaStability

open Cardinals

variable {X H Y Z : Type} [TopologicalSpace X] [TopologicalSpace H]
  [TopologicalSpace Y] [TopologicalSpace Z] [LindelofSpace H]
  {f : X × H → Y} {i : Y → Z} {κ : Cardinal.{0}}

omit [TopologicalSpace X] in
theorem slices_bound (hk : ℵ₀ ≤ κ) (hc : ConstantSlices f)
    (hs : Function.Surjective f) (h : ∀ a : H, ∃ B : Set (Set Y),
      NetworkOn (fun x ↦ f (x, a)) B ∧ #B ≤ κ) :
    networkWeight Y ≤ κ := by
  choose N hn hN using h
  obtain ⟨C, hC, ha⟩ := countable_slices hc
  refine (networkWeight_le_iff hk).mpr ⟨⋃ c : C, N c.val, ?_, ?_⟩
  · intro y U ho hy
    obtain ⟨⟨x, k⟩, rfl⟩ := hs y
    obtain ⟨c, hcc, he⟩ := ha k
    rw [he x] at hy ⊢
    obtain ⟨V, hv, hx, ht⟩ := hn c x U ho hy
    exact ⟨V, mem_iUnion.mpr ⟨⟨c, hcc⟩, hv⟩, hx, ht⟩
  · exact (mk_iUnion_le _).trans ((mul_le_mul' (hC.le_aleph0.trans hk)
      (ciSup_le' fun c ↦ hN _)).trans_eq (mul_eq_self hk))

variable [PSpace H]

/-- Stability at arbitrary infinite network weight for targets
with a Gδ diagonal. -/
theorem Presented.product_bound [T2Space Z] (h : Presented X) (hk : ℵ₀ ≤ κ)
    (hf : Continuous f) (hs : Function.Surjective f) (hi : Continuous i)
    (hinj : Function.Injective i) (hd : IsGδ (diagonal Z)) (hz : networkWeight Z ≤ κ) :
    networkWeight Y ≤ κ := by
  have := h.lindelof
  have hc := of_diagonal hd (hi.comp hf)
  refine slices_bound hk ?_ hs fun a ↦
    h.bound hk (hf.comp (continuous_id.prodMk continuous_const)) hi hinj hz
  intro a
  exact mem_of_superset (hc a) fun _ h' x ↦ hinj (h' x)

/-- Every image of the product admitting a continuous injection into
a second countable Urysohn space has a countable network. -/
theorem Presented.product_countable [T25Space Z] [SecondCountableTopology Z]
    (h : Presented X) (hf : Continuous f) (hs : Function.Surjective f)
    (hi : Continuous i) (hinj : Function.Injective i) : CountableNetwork Y := by
  have : LindelofSpace X := h.lindelof
  have : WeaklyLindelofSpace X := WeaklyLindelofSpace.of_lindelof
  have : CountableKNetwork Z := CountableKNetwork.of_secondCountable
  have : CountableNetwork Z := CountableKNetwork.network
  have hc := of_urysohn (hi.comp hf)
  have hm : networkWeight Y ≤ ℵ₀ := by
    refine slices_bound le_rfl ?_ hs fun a ↦ h.bound le_rfl
      (hf.comp (continuous_id.prodMk continuous_const)) hi hinj CountableNetwork.weight
    intro a
    exact mem_of_superset (hc a) fun _ h' x ↦ hinj (h' x)
  obtain ⟨B, hb, he⟩ := (networkWeight_le_iff le_rfl).mp hm
  exact ⟨B, le_aleph0_iff_set_countable.mp he, hb⟩

end TopologyByExample.SigmaStability
