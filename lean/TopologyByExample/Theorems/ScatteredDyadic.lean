/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Sapirovskii.Dyadic
public import TopologyByExample.Theorems.ScatteredImages

/-!
# A nonscattered compactum maps onto the Hilbert cube

Split finitely many open sets meeting a fixed dense-in-itself set by
one pair of disjoint closed neighbourhoods at each step. The resulting
dyadic system does not require compactness until we pass to a surjection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace Sapirovskii

/-- Simultaneously split finitely many infinite sets by disjoint closed neighbourhoods. -/
theorem exists_closed_split [T4Space X] (U : Set (Set X)) (hU : U.Finite)
    (h : ∀ u ∈ U, u.Infinite) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      ∀ u ∈ U, (u ∩ interior A).Nonempty ∧ (u ∩ interior B).Nonempty := by
  classical
  have : Finite U := hU.to_subtype
  choose f hf using fun u : U ↦ (h u.val u.property).nonempty
  choose g hg hg' using fun u : U ↦
    (h u.val u.property).exists_notMem_finite (finite_range f)
  have hdis : range f ⊆ (range g)ᶜ := by
    rintro _ h ⟨i, rfl⟩
    exact hg' i h
  obtain ⟨V, hv, hfV, hv'⟩ := normal_exists_closure_subset (finite_range f).isClosed
    (finite_range g).isClosed.isOpen_compl hdis
  obtain ⟨W, hw, hgW, hw'⟩ := normal_exists_closure_subset (finite_range g).isClosed
    isClosed_closure.isOpen_compl (subset_compl_comm.mp hv')
  refine ⟨closure V, closure W, isClosed_closure, isClosed_closure,
    disjoint_left.mpr (fun x hx hy ↦ hw' hy hx), fun u hu ↦ ?_⟩
  exact ⟨⟨_, hf ⟨u, hu⟩, interior_maximal subset_closure hv (hfV (mem_range_self _))⟩,
    ⟨_, hg ⟨u, hu⟩, interior_maximal subset_closure hw (hgW (mem_range_self _))⟩⟩

private abbrev Families (X : Type*) [TopologicalSpace X] :=
  {U : Set (Set X) // U.Finite ∧ ∀ u ∈ U, Preperfect u ∧ u.Nonempty}

private theorem split [T4Space X] (U : Families X) :
    ∃ (V : Families X) (A B : Set X), IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      ∀ u ∈ U.val, u ∩ interior A ∈ V.val ∧ u ∩ interior B ∈ V.val := by
  have hi (u : Set X) (hu : u ∈ U.val) : u.Infinite := by
    obtain ⟨hp, x, hx⟩ := U.property.2 u hu
    intro hf
    obtain ⟨y, ⟨hy, hy'⟩, hne⟩ := preperfect_iff_nhds.mp hp x hx _
      ((hf.sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds (by simp))
    exact hy ⟨hy', hne⟩
  obtain ⟨A, B, ha, hb, hd, hs⟩ := exists_closed_split _ U.property.1 hi
  let cut (D u : Set X) := u ∩ interior D
  have hc (D u : Set X) (hu : u ∈ U.val) : Preperfect (cut D u) := by
    unfold cut
    rw [inter_comm]
    exact (U.property.2 u hu).1.open_inter isOpen_interior
  refine ⟨⟨cut A '' U.val ∪ cut B '' U.val,
    (U.property.1.image _).union (U.property.1.image _), ?_⟩, A, B, ha, hb, hd,
    fun u hu ↦ ⟨Or.inl (mem_image_of_mem _ hu), Or.inr (mem_image_of_mem _ hu)⟩⟩
  rintro _ (⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩)
  · exact ⟨hc _ u hu, (hs u hu).1⟩
  · exact ⟨hc _ u hu, (hs u hu).2⟩

/-- Every nonscattered normal T₁ space carries a countable dyadic system. -/
theorem exists_isDyadicSystem_nat_of_not_scattered [T4Space X] (h : ¬ScatteredSpace X) :
    ∃ A B : ℕ → Set X, IsDyadicSystem A B := by
  classical
  rw [scatteredSpace_iff] at h
  push Not at h
  obtain ⟨s, hs, hn⟩ := h
  let start : Families X := ⟨{s}, finite_singleton _, by
    rintro _ rfl
    exact ⟨hs, hn⟩⟩
  choose nextU a b ha hb hd hc using fun U : Families X ↦ split U
  let U (n : ℕ) := nextU^[n] start
  refine ⟨a ∘ U, b ∘ U, fun i ↦ ha _, fun i ↦ hb _, fun i ↦ hd _, fun F G hfg ↦ ?_⟩
  have step (n : ℕ) : ∃ u ∈ (U n).val, ∀ i < n,
      (i ∈ F → u ⊆ a (U i)) ∧ (i ∈ G → u ⊆ b (U i)) := by
    induction n with
    | zero => exact ⟨s, mem_singleton _, by simp⟩
    | succ n ih =>
      obtain ⟨u, hu, h⟩ := ih
      have aux : ∃ v ∈ (U (n + 1)).val, v ⊆ u ∧
          (n ∈ F → v ⊆ a (U n)) ∧ (n ∈ G → v ⊆ b (U n)) := by
        rw [show U (n + 1) = nextU (U n) from iterate_succ_apply' _ _ _]
        by_cases hn : n ∈ F
        · exact ⟨_, (hc _ _ hu).1, inter_subset_left, fun _ ↦ inter_subset_right.trans
            interior_subset, fun hg ↦ (Finset.disjoint_left.mp hfg hn hg).elim⟩
        · exact ⟨_, (hc _ _ hu).2, inter_subset_left, fun hf ↦ (hn hf).elim,
            fun _ ↦ inter_subset_right.trans interior_subset⟩
      obtain ⟨v, hv, hvu, hv'⟩ := aux
      refine ⟨v, hv, fun i hi ↦ ?_⟩
      rcases (Nat.lt_succ_iff.mp hi).eq_or_lt with rfl | hl
      · exact hv'
      exact ⟨fun hf ↦ hvu.trans ((h i hl).1 hf), fun hg ↦ hvu.trans ((h i hl).2 hg)⟩
  obtain ⟨n, hn⟩ := Finset.exists_nat_subset_range (F ∪ G)
  obtain ⟨u, hu, h⟩ := step n
  obtain ⟨x, hx⟩ := ((U n).property.2 _ hu).2
  exact ⟨x, mem_iInter₂.mpr fun i hi ↦
    (h i (Finset.mem_range.mp (hn (Finset.mem_union_left _ hi)))).1 hi hx,
    mem_iInter₂.mpr fun i hi ↦
    (h i (Finset.mem_range.mp (hn (Finset.mem_union_right _ hi)))).2 hi hx⟩

end Sapirovskii

variable [CompactSpace X] [T2Space X]

/-- A nonscattered compact Hausdorff space maps continuously onto the Hilbert cube. -/
theorem exists_surjective_hilbertCube_of_not_scattered (h : ¬ScatteredSpace X) :
    ∃ f : X → ℕ → unitInterval, Continuous f ∧ Surjective f := by
  obtain ⟨_, _, hd⟩ := Sapirovskii.exists_isDyadicSystem_nat_of_not_scattered h
  exact hd.exists_continuous_surjective_cube

/-- A nonscattered compact Hausdorff space maps continuously onto the interval. -/
theorem exists_surjective_unitInterval_of_not_scattered (h : ¬ScatteredSpace X) :
    ∃ f : X → unitInterval, Continuous f ∧ Surjective f := by
  obtain ⟨f, hf, hs⟩ := exists_surjective_hilbertCube_of_not_scattered h
  refine ⟨fun x ↦ f x 0, (continuous_apply _).comp hf, fun y ↦ ?_⟩
  obtain ⟨x, hx⟩ := hs (fun _ ↦ y)
  exact ⟨x, congrFun hx 0⟩

end TopologyByExample
