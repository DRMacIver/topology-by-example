/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
public import Mathlib.Topology.GDelta.Basic

/-!
# Preserving concentration under countable intersections of neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal CardinalCharacteristics

universe u

/-- Any family of fewer than 𝔟 functions on the naturals is covered by
countably many pointwise bounded families. -/
theorem pointwise {I : Type u} (f : I → ℕ → ℕ)
    (hi : #I < Cardinal.lift.{u} boundingNumber) :
    ∃ g : ℕ → ℕ → ℕ, ∀ i, ∃ k, ∀ n, f i n ≤ g k n := by
  have hs : #(range f) < boundingNumber := by
    rw [← Cardinal.lift_lt.{0, u}]
    exact (mk_range_le_lift (f := f)).trans_lt (by simpa using hi)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hs
  refine ⟨fun k n ↦ max k (g n), fun i ↦ ?_⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hg (f i) (mem_range_self i))
  refine ⟨(Finset.range m).sup (f i), fun n ↦ ?_⟩
  rcases lt_or_ge n m with h | h
  · exact le_max_of_le_left (Finset.le_sup (Finset.mem_range.mpr h))
  exact le_max_of_le_right (hm n h)

variable {X : Type u} [TopologicalSpace X] {Q : Set X} {κ : Cardinal.{u}}

/-- Suppose every open set containing a countable core misses at most κ
points. If κ is infinite and κ⁺ < 𝔟, the same bound holds for any union
of Gδ sets covering the core. -/
theorem concentration (hk : ℵ₀ ≤ κ) (hb : Order.succ κ < Cardinal.lift.{u} boundingNumber)
    (hq : Q.Countable) (h : ∀ U : Set X, IsOpen U → Q ⊆ U → #(Uᶜ : Set X) ≤ κ)
    {G : Set (Set X)} (ho : ∀ U ∈ G, IsGδ U) (hc : Q ⊆ ⋃₀ G) : #((⋃₀ G)ᶜ : Set X) ≤ κ := by
  rcases Q.eq_empty_or_nonempty with rfl | hn
  · exact (mk_le_mk_of_subset (compl_subset_compl.mpr (empty_subset _))).trans
      (h ∅ isOpen_empty Subset.rfl)
  by_contra! hu
  obtain ⟨E, he, he'⟩ := le_mk_iff_exists_subset.mp (Order.succ_le_iff.mpr hu)
  obtain ⟨q, hq'⟩ := hq.exists_eq_range hn
  choose V hv hv' using fun n ↦ mem_sUnion.mp (hc (show q n ∈ Q from hq' ▸ mem_range_self n))
  choose U hU heq using fun n ↦ (ho _ (hv n)).eq_iInter_nat
  have miss (x : E) (n : ℕ) : ∃ j, x.val ∉ U n j := by
    by_contra! hn
    exact he x.property (mem_sUnion.mpr ⟨_, hv n, (heq n).symm ▸ mem_iInter.mpr hn⟩)
  choose f hf using miss
  obtain ⟨g, hg⟩ := pointwise f (he'.trans_lt hb)
  let W (k : ℕ) := ⋃ n, ⋂ j ∈ Finset.range (g k n + 1), U n j
  have hw (k : ℕ) : #((W k)ᶜ : Set X) ≤ κ := by
    refine h _ (isOpen_iUnion fun n ↦ isOpen_biInter_finset fun j _ ↦ hU n j) ?_
    rw [hq']
    rintro _ ⟨n, rfl⟩
    have ha := hv' n
    rw [heq] at ha
    exact mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun j _ ↦ mem_iInter.mp ha j⟩
  have hs : E ⊆ ⋃ k, (W k)ᶜ := by
    intro x hx
    obtain ⟨k, hk⟩ := hg ⟨x, hx⟩
    refine mem_iUnion.mpr ⟨k, fun he ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp he
    exact hf ⟨x, hx⟩ n (mem_iInter₂.mp hn _ (Finset.mem_range.mpr
      (Nat.lt_succ_of_le (hk n))))
  have hle := mk_iUnion_le_lift (fun k ↦ (W k)ᶜ)
  simp only [mk_nat, lift_aleph0, lift_uzero] at hle
  exact (Order.lt_succ κ).not_ge (he'.symm.trans_le ((mk_le_mk_of_subset hs).trans
    (hle.trans ((mul_le_mul' hk (ciSup_le' hw)).trans_eq (Cardinal.mul_eq_self hk)))))

end TopologyByExample.NodecMartin
