/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Closed points in separable countable dense homogeneous spaces

For the T₁ theorem see M. Hevessy, Countable dense homogeneous spaces
(Charles University, 2024), Theorem 2.1, crediting B. Fitzpatrick Jr.,
J. M. S. White and H. X. Zhou. Here we give a different proof.

In a countable dense set, retain the first point of each nonempty open set.
Every singleton closure in the resulting dense subspace is finite. Countable
dense homogeneity makes this true in the ambient space. We can therefore
enlarge a countable dense set by closing all its singletons. Homogeneity
transfers this closure property to every countable dense set.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CdhSeparation

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]
  [CountableDenseHomogeneousSpace X]

private theorem finite_singleton_closure (x : X) : (closure {x}).Finite := by
  classical
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  obtain ⟨r, hr⟩ := Set.countable_iff_exists_injOn.mp hc
  let E := {y ∈ D | ∀ z ∈ D, z ⤳ y → r y ≤ r z}
  have hED : E ⊆ D := fun _ hy ↦ hy.1
  have he : Dense E := by
    rw [dense_iff_inter_open]
    intro U hU hn
    obtain ⟨a, ha, haD⟩ := dense_iff_inter_open.mp hd U hU hn
    have h : ∃ n, ∃ y ∈ U ∩ D, r y = n := ⟨r a, a, ⟨ha, haD⟩, rfl⟩
    obtain ⟨y, hy, hy'⟩ := Nat.find_spec h
    refine ⟨y, hy.1, hy.2, fun z hz hzy ↦ ?_⟩
    rw [hy']
    exact Nat.find_min' h ⟨z, ⟨hzy.mem_open hU hy.1, hz⟩, rfl⟩
  by_contra hi
  obtain ⟨S, hS, hSc, hSi⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out (insert x (S ∪ D)) E
    ((hSc.union hc).insert x)
    (hd.mono fun _ hz ↦ mem_insert_of_mem _ (Or.inr hz)) (hc.mono hED) he
  have hfx : f x ∈ E := hf ▸ mem_image_of_mem f (mem_insert x (S ∪ D))
  have hfs : MapsTo f S E := by
    intro y hy
    rw [← hf]
    exact mem_image_of_mem f (mem_insert_of_mem _ (Or.inl hy))
  have hinj : InjOn (r ∘ f) S :=
    hr.comp f.injective.injOn (fun _ hy ↦ hED (hfs hy))
  refine infinite_of_injOn_mapsTo hinj (t := Iic (r (f x))) ?_ hSi (finite_Iic _)
  intro y hy
  exact (hfs hy).2 _ hfx.1 ((specializes_iff_mem_closure.mpr (hS hy)).map f.continuous)

/-- Separable countable dense homogeneous spaces have closed singletons. -/
theorem t1_of_separable_cdh : T1Space X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let E := ⋃ z ∈ D, closure ({z} : Set X)
  have he : E.Countable := hc.biUnion fun z _ ↦ (finite_singleton_closure z).countable
  have hed : Dense E :=
    hd.mono fun z hz ↦ mem_biUnion hz (subset_closure (mem_singleton z))
  refine t1Space_iff_specializes_imp_eq.mpr ?_
  intro x y hxy
  let S := insert x (D \ {y})
  have hs : Dense S := by
    rw [dense_iff_inter_open]
    intro U hU hn
    obtain ⟨a, ha, haD⟩ := dense_iff_inter_open.mp hd U hU hn
    by_cases h : a = y
    · subst a
      exact ⟨x, hxy.mem_open hU ha, mem_insert _ _⟩
    exact ⟨a, ha, mem_insert_of_mem _ ⟨haD, h⟩⟩
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out S E
    ((hc.mono (show D \ {y} ⊆ D from fun _ h ↦ h.1)).insert x) hs he hed
  have hfx : f x ∈ E := hf ▸ mem_image_of_mem f (mem_insert x (D \ {y}))
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hfx
  have hfy : f y ∈ E :=
    mem_biUnion hz (specializes_iff_closure_subset.mp
      (specializes_iff_mem_closure.mpr hxz) (specializes_iff_mem_closure.mp
        (hxy.map f.continuous)))
  rw [← hf] at hfy
  have hy : y ∈ S := (f.injective.mem_set_image.mp hfy)
  rcases hy with hy | hy
  · exact hy.symm
  · exact (hy.2 rfl).elim

end TopologyByExample.OpenProblems.Solutions.CdhSeparation
