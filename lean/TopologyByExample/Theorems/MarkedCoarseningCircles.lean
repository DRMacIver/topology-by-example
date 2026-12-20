/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCoarseningMaps
public import TopologyByExample.Theorems.MarkedCoarseningPolygons
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Fixed points on finitely many marked circles

When each circle has a finite subgroup of marks or no marks, a unique singly
marked circle forces all homeomorphisms to fix its mark. For all continuous
maps the corresponding criterion is a unique mark in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.MarkedCoarsening

variable {ι : Type*} [TopologicalSpace ι] [DiscreteTopology ι]
  [Finite ι] [Nonempty ι] {A : ι → Set Circle}

/-- A single mark on exactly one summand is fixed under every homeomorphism,
even if other summands carry multiple marks. -/
theorem fixed_by_homeomorph (ha : ∀ i, IsPolygon (A i)) {i : ι} (hi : A i = {1})
    (hu : ∀ j, A j = {1} → j = i)
    (e : MarkedCoarsening (marks A) ≃ₜ MarkedCoarsening (marks A)) :
    e (mk (i, 1)) = mk (i, 1) := by
  have := not_countable_univ_iff.mp
    (large_circles (ι := ι) univ isOpen_univ univ_nonempty)
  have hg : ∀ p : ι × Circle, IsGδ ({p} : Set (ι × Circle)) := fun _ ↦ isClosed_singleton.isGδ
  have := kcSpace_of_t2Space (X := ι × Circle)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := ι × Circle)
  let f := restore e
  have hf (p) : f p ∈ marks A ↔ p ∈ marks A := by
    rw [← (finite_marks ha).isClosed.closure_eq]
    exact restore_closure hg hg e p
  let p := f (i, 1)
  have hp : p.2 ∈ A p.1 := (hf (i, 1)).mpr (show (1 : Circle) ∈ A i by rw [hi]; exact rfl)
  have hsingle : A p.1 = {1} := by
    have he (z : Circle) (hz : z ∈ A p.1) : (p.1, z) = p := by
      let q := f.symm (p.1, z)
      have hq : q.1 = i := by
        calc
          q.1 = (f.symm p).1 := component f.symm.continuous p.1 z p.2
          _ = i := congrArg Prod.fst (f.symm_apply_apply (i, 1))
      have hq' : q.2 ∈ A q.1 := (hf q).mp (by
        rw [show f q = (p.1, z) from f.apply_symm_apply _]
        exact hz)
      rw [hq, hi] at hq'
      have hqeq : q = (i, 1) := Prod.ext hq hq'
      exact (f.apply_symm_apply (p.1, z)).symm.trans (congrArg f hqeq)
    have h1 := (ha p.1).one_mem ⟨_, hp⟩
    exact subset_antisymm (fun z hz ↦ congrArg Prod.snd ((he z hz).trans (he 1 h1).symm))
      (singleton_subset_iff.mpr h1)
  rw [hsingle] at hp
  exact congrArg mk (show p = (i, 1) from Prod.ext (hu p.1 hsingle) hp)

/-- Every homeomorphism has a fixed point exactly when one circle, and only
one circle, is singly marked. In that case there is even a common fixed point. -/
theorem homeomorphismFixedPointProperty_iff (ha : ∀ i, IsPolygon (A i)) :
    HomeomorphismFixedPointProperty (MarkedCoarsening (marks A)) ↔ ∃! i, A i = {1} := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨f, hm, hne⟩ := exists_derangement ha hn
    have he (x : ι × Circle) : f x ∈ closure (marks A) ↔ x ∈ closure (marks A) := by
      rw [(finite_marks ha).isClosed.closure_eq]
      exact hm x
    obtain ⟨x, hx⟩ := h.out (coarsen f he)
    exact hne x.val (congrArg val hx)
  · rintro ⟨i, hi, hu⟩
    exact ⟨fun e ↦ ⟨_, fixed_by_homeomorph ha hi hu e⟩⟩

/-- All continuous self-maps have a fixed point exactly when there is a
unique mark in the entire family. -/
theorem fixedPointProperty_iff (ha : ∀ i, IsPolygon (A i)) :
    FixedPointProperty (MarkedCoarsening (marks A)) ↔
      ∃ i, A i = {1} ∧ ∀ j ≠ i, A j = ∅ := by
  constructor
  · intro h
    have hh : HomeomorphismFixedPointProperty (MarkedCoarsening (marks A)) :=
      ⟨fun e ↦ h.out e e.continuous⟩
    obtain ⟨i, hi, _⟩ := (homeomorphismFixedPointProperty_iff ha).mp hh
    refine ⟨i, hi, fun j hne ↦ ?_⟩
    by_contra hn
    have hn' : (A i).Nonempty := hi.symm ▸ singleton_nonempty _
    obtain ⟨f, hf, hm, hc, hmove⟩ := exists_moving_map ha (ne_empty_iff_nonempty.mp hn) hn' hne
    obtain ⟨x, hx⟩ := h.out _ (continuous_of_mapsTo hf hm (fun y ↦ (hc y).countable))
    exact hmove x.val (congrArg val hx)
  · rintro ⟨i, hi, hu⟩
    have he : marks A = {(i, 1)} := by
      ext p
      change p.2 ∈ A p.1 ↔ p = (i, 1)
      by_cases h : p.1 = i
      · rw [h, hi]
        exact ⟨fun hp ↦ Prod.ext h hp, fun hp ↦ congrArg Prod.snd hp⟩
      rw [hu _ h]
      exact iff_of_false (notMem_empty _) (fun hp ↦ h (congrArg Prod.fst hp))
    rw [he]
    have := kcSpace_of_t2Space (X := ι × Circle)
    have := uniqueSequentialLimitsSpace_of_kcSpace (X := ι × Circle)
    exact fixed_singleton (fun _ ↦ isClosed_singleton.isGδ) large_circles _

end TopologyByExample.MarkedCoarsening
