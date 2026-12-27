/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerStabilityReach

/-!
# Small families of moves missing a compact image

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MengerStability

open Cardinals

variable {X Z A : Type} [TopologicalSpace X] [TopologicalSpace Z]
  [LindelofSpace X] [T2Space Z] {κ : Cardinal.{0}} {f : X → Z}

/-- Thin an open cover of the complement of a compact set. It is
enough to cover points whose images miss the compact image. -/
theorem misses (hk : ℵ₀ ≤ κ) (hz : networkWeight Z ≤ κ) (hf : Continuous f)
    {K : Set X} (hc : IsCompact K) (U : A → Set X)
    (ho : ∀ a, IsOpen (U a)) (hu : Kᶜ ⊆ ⋃ a, U a) :
    ∃ S : Set A, #S ≤ κ ∧ ∀ x, f x ∉ f '' K → ∃ a ∈ S, x ∈ U a := by
  obtain ⟨N, hn, hs⟩ := (networkWeight_le_iff hk).mp hz
  let T := {B ∈ N | Disjoint (f '' K) (closure B)}
  have hsub (B : T) : f ⁻¹' closure B.val ⊆ ⋃ a, U a :=
    fun x hx ↦ hu (show x ∉ K from fun h ↦
      disjoint_left.mp B.property.2 (mem_image_of_mem f h) hx)
  choose S hS hcov using fun B : T ↦
    (isClosed_closure.preimage hf).isLindelof.elim_countable_subcover U ho (hsub B)
  refine ⟨⋃ B, S B, ?_, fun x hx ↦ ?_⟩
  · have ht : #T ≤ κ := (mk_le_mk_of_subset (sep_subset _ _)).trans hs
    exact (mk_iUnion_le S).trans ((mul_le_mul' ht
      (ciSup_le' fun i ↦ (hS i).le_aleph0.trans hk)).trans_eq (mul_eq_self hk))
  obtain ⟨W, V, hw, hv, hW, hV, hd⟩ := (hc.image hf).separation_of_notMem hx
  obtain ⟨B, hb, hxB, hB⟩ := hn _ _ hv hV
  have hd' : Disjoint (f '' K) (closure B) := by
    rw [disjoint_left]
    intro y hy ht
    exact (closure_minimal (show B ⊆ Wᶜ from fun _ h ↦ disjoint_left.mp hd.symm (hB h))
      hw.isClosed_compl ht) (hW hy)
  let b : T := ⟨B, hb, hd'⟩
  obtain ⟨a, ha, hy⟩ := mem_iUnion₂.mp (hcov b (show x ∈ f ⁻¹' closure b.val from
    subset_closure hxB))
  exact ⟨a, mem_iUnion.mpr ⟨b, ha⟩, hy⟩

end TopologyByExample.MengerStability
