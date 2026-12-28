/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.BasisMultiplicity

/-!
# Feeble compactness and σ-disjoint open refinements

A nonempty open set can be shrunk to meet only finitely many members
in any prescribed finite number of layers. Avoiding the closures of
the corresponding cover members in subsequent steps gives a sequence
of open sets with no cluster point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FeeblyCompactSpace

variable {X : Type*} [TopologicalSpace X]

private theorem shrink (B : ℕ → Set (Set X)) (ho : ∀ n, ∀ U ∈ B n, IsOpen U)
    (hd : ∀ n, (B n).PairwiseDisjoint id) (n : ℕ) {W : Set X}
    (hw : IsOpen W) (hn : W.Nonempty) :
    ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧
      ∀ k < n, {U ∈ B k | (U ∩ V).Nonempty}.Finite := by
  induction n with
  | zero => exact ⟨W, subset_rfl, hw, hn, by simp⟩
  | succ n ih =>
    obtain ⟨V, hs, hv, hne, hf⟩ := ih
    by_cases h : ∃ U ∈ B n, (U ∩ V).Nonempty
    · obtain ⟨U, hu, huV⟩ := h
      refine ⟨U ∩ V, inter_subset_right.trans hs, (ho _ _ hu).inter hv, huV, ?_⟩
      intro k hk
      rcases (Nat.le_of_lt_succ hk).eq_or_lt with rfl | hlt
      · refine (finite_singleton U).subset ?_
        rintro A ⟨ha, x, hxa, hxu, -⟩
        exact by_contra fun hne ↦ disjoint_left.mp (hd _ ha hu hne) hxa hxu
      apply (hf k hlt).subset
      rintro A ⟨ha, x, hx, -, hxv⟩
      exact ⟨ha, x, hx, hxv⟩
    refine ⟨V, hs, hv, hne, fun k hk ↦ ?_⟩
    rcases (Nat.le_of_lt_succ hk).eq_or_lt with rfl | hlt
    · exact finite_empty.subset fun U hu ↦ (h ⟨U, hu⟩).elim
    exact hf _ hlt

/-- In a feebly compact space, an open cover in countably many disjoint
families has finitely many members whose closures cover. -/
theorem finite_disjoint_layers (h : FeeblyCompactSpace X) (B : ℕ → Set (Set X))
    (ho : ∀ n, ∀ U ∈ B n, IsOpen U) (hd : ∀ n, (B n).PairwiseDisjoint id)
    (hc : ∀ x : X, ∃ n, ∃ U ∈ B n, x ∈ U) :
    ∃ A ⊆ ⋃ n, B n, A.Finite ∧ ∀ x, ∃ U ∈ A, x ∈ closure U := by
  classical
  by_contra hn
  let S := {A : Set (Set X) // A ⊆ ⋃ n, B n ∧ A.Finite}
  have step (n : ℕ) (A : S) : ∃ V : Set X, ∃ C : S,
      IsOpen V ∧ V.Nonempty ∧ V ⊆ (⋃₀ A.val)ᶜ ∧ A.val ⊆ C.val ∧
      ∀ k ≤ n, ∀ U ∈ B k, (U ∩ V).Nonempty → U ∈ C.val := by
    let W := (⋃ U ∈ A.val, closure U)ᶜ
    have hw : IsOpen W :=
      (A.property.2.isClosed_biUnion (fun _ _ ↦ isClosed_closure)).isOpen_compl
    have hne : W.Nonempty := by
      by_contra! he
      refine hn ⟨_, A.property.1, A.property.2, fun x ↦ ?_⟩
      have hm : x ∈ ⋃ U ∈ A.val, closure U :=
        by_contra fun hh ↦ notMem_empty x (he ▸ (show x ∈ W from hh))
      obtain ⟨U, hu, hx⟩ := mem_iUnion₂.mp hm
      exact ⟨U, hu, hx⟩
    obtain ⟨V, hs, hv, hnV, hf⟩ := shrink B ho hd (n + 1) hw hne
    let D := ⋃ k ≤ n, {U ∈ B k | (U ∩ V).Nonempty}
    have hdf : D.Finite := (finite_le_nat n).biUnion fun k hk ↦ hf k (Nat.lt_succ_of_le hk)
    have hsub : D ⊆ ⋃ n, B n := by
      intro U hu
      obtain ⟨k, _, hk, -⟩ := mem_iUnion₂.mp hu
      exact mem_iUnion.mpr ⟨_, hk⟩
    refine ⟨V, ⟨A.val ∪ D, union_subset A.property.1 hsub, A.property.2.union hdf⟩,
      hv, hnV, ?_, subset_union_left, fun k hk U hu hm ↦
        .inr (mem_iUnion₂.mpr ⟨k, hk, hu, hm⟩)⟩
    intro x hx hh
    obtain ⟨U, hu, hxU⟩ := mem_sUnion.mp hh
    exact hs hx (mem_iUnion₂.mpr ⟨U, hu, subset_closure hxU⟩)
  choose V C hstep using step
  let A : ℕ → S := Nat.rec ⟨∅, empty_subset _, finite_empty⟩ C
  have hm : Monotone fun n ↦ (A n).val :=
    monotone_nat_of_le_succ fun n ↦ (hstep n (A n)).2.2.2.1
  obtain ⟨x, hx⟩ := h (fun n ↦ V n (A n)) (fun n ↦ (hstep n (A n)).1)
    (fun n ↦ (hstep n (A n)).2.1)
  obtain ⟨k, U, hu, hxU⟩ := hc x
  have hit := frequently_atTop.mp (hx U ((ho k U hu).mem_nhds hxU))
  obtain ⟨i, hi, hmeet⟩ := hit k
  have hsel : U ∈ (A (i + 1)).val := (hstep i (A i)).2.2.2.2 k hi U hu hmeet
  obtain ⟨j, hj, y, hy, hyv⟩ := hit (i + 1)
  exact (hstep j (A j)).2.2.1 hyv (mem_sUnion.mpr ⟨_, hm hj hsel, hy⟩)

/-- Feeble compactness suffices for quasi-H-closedness in a space with
a σ-disjoint base. -/
theorem quasiHClosed_of_sigmaDisjointBase (h : FeeblyCompactSpace X)
    (hb : HasSigmaDisjointBase X) : QuasiHClosedSpace X := by
  obtain ⟨B, hd, ht⟩ := hb
  intro 𝒰 ho hc
  let D (n : ℕ) := {V ∈ B n | ∃ U ∈ 𝒰, V ⊆ U}
  have cover (x : X) : ∃ n, ∃ V ∈ D n, x ∈ V := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
    obtain ⟨V, hv, hxv, hsub⟩ := ht.mem_nhds_iff.mp ((ho U hu).mem_nhds hx)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨n, V, ⟨hn, U, hu, hsub⟩, hxv⟩
  obtain ⟨A, hs, hf, he⟩ := h.finite_disjoint_layers D
    (fun n _ hv ↦ ht.isOpen (mem_iUnion.mpr ⟨n, hv.1⟩))
    (fun n _ h₁ _ h₂ hne ↦ hd n h₁.1 h₂.1 hne) cover
  have lift (V : A) : ∃ U ∈ 𝒰, V.val ⊆ U := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hs V.property)
    exact hn.2
  choose f hu hv using lift
  have : Finite A := hf
  refine ⟨range f, range_subset_iff.mpr hu, finite_range f, fun x ↦ ?_⟩
  obtain ⟨V, hV, hx⟩ := he x
  exact ⟨_, mem_range_self _, closure_mono (hv ⟨V, hV⟩) hx⟩

end TopologyByExample.FeeblyCompactSpace
