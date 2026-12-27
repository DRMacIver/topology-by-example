/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin062

/-!
# The decreasing set games of Gruenhage and Szeptycki

SET can use a single assignment witnessing failure of the D-property.
The response to a finite history is the complement of the union of
its assigned neighbourhoods. This gives the strategy in the proof of
Theorem 2 of Gruenhage and Szeptycki, *A game and its relation to
netweight and D-spaces*.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.DecreasingSetGames

variable {X : Type*} [TopologicalSpace X] [T1Space X]

private theorem closed_of_cover {V : X → Set X} (ho : ∀ x, IsOpen (V x)) {p : ℕ → X}
    (h : ∀ n, ∀ i < n, p n ∉ V (p i)) (hc : ∀ x, ∃ n, x ∈ V (p n)) {A : Set X}
    (ha : A ⊆ range p) : IsClosed A := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨n, hn⟩ := hc x
  have hf : (V (p n) ∩ A).Finite := by
    apply ((finite_Iic n).image p).subset
    rintro y ⟨hy, hya⟩
    obtain ⟨m, rfl⟩ := ha hya
    exact ⟨m, le_of_not_gt (fun he ↦ h m n he hy), rfl⟩
  exact ⟨V (p n) \ (V (p n) ∩ A), fun _ hy hya ↦ hy.2 ⟨hy.1, hya⟩,
    (ho _).sdiff hf.isClosed, hn, fun he ↦ hx he.2⟩

/-- In a non-D space there is an open assignment on the whole space
such that the uncovered part is always a legal nonempty offer, and
every play against this rule leaves a point in all the offers uncovered.
Thus SET wins both the point and neighbourhood versions of the game. -/
theorem uncovered (h : ¬ VanDouwenDSpace X) :
    ∃ V : X → Set X, (∀ x, x ∈ V x ∧ IsOpen (V x)) ∧
      (∀ F : Set X, F.Finite → ∃ y, ∀ x ∈ F, y ∉ V x) ∧
      ∀ p : ℕ → X, (∀ n, ∀ i < n, p n ∉ V (p i)) → ∃ y, ∀ i, y ∉ V (p i) := by
  unfold VanDouwenDSpace at h
  obtain ⟨V, h⟩ := not_forall.mp h
  obtain ⟨ho, hk⟩ := not_imp.mp h
  refine ⟨V, ho, ?_, ?_⟩
  · intro F hf
    by_contra! hc
    refine hk ⟨F, hf.isClosed, isDiscrete_iff_forall_mem_exists_isClosed.mpr
      (fun S hs ↦ ⟨S, (hf.subset hs).isClosed, inter_eq_self_of_subset_left hs⟩),
      eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨y, hy, hx⟩ := hc x
    exact mem_biUnion hy hx
  intro p hp
  by_contra! hc
  have hcl := fun (A : Set X) (ha : A ⊆ range p) ↦
    closed_of_cover (fun x ↦ (ho x).2) hp hc ha
  refine hk ⟨range p, hcl _ subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun A ha ↦ ⟨A, hcl _ ha, inter_eq_self_of_subset_left ha⟩),
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc x
  exact mem_biUnion (mem_range_self n) hn

end TopologyByExample.DecreasingSetGames
