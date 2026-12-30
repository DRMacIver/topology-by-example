/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.TaggedCompression
public import TopologyByExample.Theorems.Independence.InversionTest

/-!
# Discontinuous inversion on a punctured space of tagged supports

A finite list of coordinates tests a neighbourhood at a vertex.
Another finite list meets every support in a prescribed compact set.
Outside the vertex coordinate leave all these tests fixed, and act
only where all the remaining tests are negative.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} [DecidableEq E] {C : Set (Finset E)}

theorem not_compactOpenHomeoGroup (h : IsCccComplex C) (i : E) :
    ¬ CompactOpenHomeoGroup (Space (copies C)) := by
  let v := vertex (copies_complex h) (i, 0)
  have hv : v ∈ hit (i, 0) := (bits_vertex _ _ _).mpr rfl
  refine inversion_test v (clopen_hit (i, 0)).isOpen hv ?_
  intro K hk U hu hvu
  obtain ⟨I, hI⟩ := cylinder hu hvu
  obtain ⟨J, hJ⟩ := hk.elim_finite_subcover hit (fun p ↦ (clopen_hit p).isOpen)
    (fun x _ ↦ mem_iUnion.mpr x.property)
  let F := (I ∪ J).erase (i, 0)
  let W := ⋂ p ∈ F, (hit (C := copies C) p)ᶜ
  have hw : IsClopen W := isClopen_biInter_finset fun p _ ↦ (clopen_hit p).compl
  have hvw : v ∈ W := mem_iInter₂.mpr fun p hp hf ↦
    (Finset.mem_erase.mp hp).1 ((bits_vertex _ _ _).mp hf)
  have hu' (y : Space (copies C)) (hyw : y ∈ W) (hy : y ∈ hit (i, 0)) : y ∈ U := by
    refine hI y fun p hp ↦ Bool.eq_iff_iff.mpr ?_
    rw [bits_vertex]
    constructor
    · intro hb
      by_contra he
      exact mem_iInter₂.mp hyw p (Finset.mem_erase.mpr
        ⟨he, Finset.mem_union_left _ hp⟩) hb
    rintro rfl
    exact hy
  have hk' (y : Space (copies C)) (hyw : y ∈ W) (hy : y ∈ K) : y ∈ hit (i, 0) := by
    obtain ⟨p, hp, hb⟩ := mem_iUnion₂.mp (hJ hy)
    by_cases he : p = (i, 0)
    · exact he ▸ hb
    exact (mem_iInter₂.mp hyw p (Finset.mem_erase.mpr
      ⟨he, Finset.mem_union_right _ hp⟩) hb).elim
  let n := F.sup Prod.snd
  let e := squeeze (C := C) i n
  have he (x : Space (copies C)) : e x ∈ W ↔ x ∈ W := by
    simp only [W, mem_iInter]
    refine forall_congr' fun p ↦ forall_congr' fun hp ↦ ?_
    change bits (e x) p ≠ true ↔ bits x p ≠ true
    rw [show bits (e x) p = bits x p from squeeze_preserves _ _ _ _
      (Finset.mem_erase.mp hp).1 (Finset.le_sup hp)]
  obtain ⟨u, hu₁, hu₂⟩ := localize_homeomorphism e hw he
  refine ⟨u, ?_, ?_⟩
  · have hpre : u.symm v = e.symm v := by
      rw [Homeomorph.symm_apply_eq, hu₁ _ ((he _).mp (by rwa [e.apply_symm_apply])),
        e.apply_symm_apply]
    rw [hpre]
    exact squeeze_preimage h i n
  intro y hy
  by_cases hyw : y ∈ W
  · have hiy := hk' y hyw hy
    refine Or.inr ⟨hu' y hyw hiy, ?_⟩
    rw [hu₁ _ hyw]
    exact hu' _ ((he _).mpr hyw) (squeeze_hit i n y hiy)
  exact Or.inl (hu₂ y hyw)

end Punctured

end TopologyByExample.Independence
