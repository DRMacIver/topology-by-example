/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Recovering a discrete space from a compactification

The dense discrete subspace of a T₁ space is uniquely determined as
the set of isolated points. Consequently any homeomorphism of two
such compactifications induces a bijection between the original
discrete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.BanachCK

variable {I J X Y : Type*} [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace J]
  [DiscreteTopology J] [TopologicalSpace X] [T1Space X] [TopologicalSpace Y] [T1Space Y]
  {u : I → X} {v : J → Y}

/-- A dense discrete subspace of a T₁ space consists precisely of the isolated points. -/
theorem mem_range_discrete_iff_isOpen_singleton (hu : IsEmbedding u) (hd : DenseRange u)
    (x : X) : x ∈ range u ↔ IsOpen ({x} : Set X) := by
  constructor
  · rintro ⟨i, rfl⟩
    obtain ⟨U, ho, he⟩ := hu.isInducing.isOpen_iff.mp (isOpen_discrete ({i} : Set I))
    have hU : U = {u i} := by
      refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr ?_)
      · by_contra hn
        obtain ⟨j, hj, hj'⟩ := hd.exists_mem_open (ho.sdiff isClosed_singleton) ⟨z, hz, hn⟩
        have hm : j ∈ u ⁻¹' U := hj
        rw [he] at hm
        exact hj' (congrArg u (mem_singleton_iff.mp hm))
      change i ∈ u ⁻¹' U
      rw [he]
      exact mem_singleton i
    rwa [← hU]
  intro ho
  obtain ⟨i, hi⟩ := hd.exists_mem_open ho (singleton_nonempty x)
  exact ⟨i, hi⟩

/-- A homeomorphism between spaces containing dense discrete subspaces restricts
to a bijection between those subspaces. -/
theorem exists_equiv_of_homeomorph_dense_discrete (hu : IsEmbedding u) (hd : DenseRange u)
    (hv : IsEmbedding v) (he : DenseRange v) (h : X ≃ₜ Y) :
    ∃ e : I ≃ J, ∀ i, v (e i) = h (u i) := by
  have hm (i : I) : h (u i) ∈ range v := by
    apply (mem_range_discrete_iff_isOpen_singleton hv he _).mpr
    simpa only [image_singleton] using h.isOpenMap _
      ((mem_range_discrete_iff_isOpen_singleton hu hd _).mp (mem_range_self i))
  have hn (j : J) : h.symm (v j) ∈ range u := by
    apply (mem_range_discrete_iff_isOpen_singleton hu hd _).mpr
    simpa only [image_singleton] using h.symm.isOpenMap _
      ((mem_range_discrete_iff_isOpen_singleton hv he _).mp (mem_range_self j))
  choose f hf using hm
  choose g hg using hn
  exact ⟨⟨f, g, fun i ↦ hu.injective (by rw [hg, hf, h.symm_apply_apply]),
    fun j ↦ hv.injective (by rw [hf, hg, h.apply_symm_apply])⟩, hf⟩

/-- A homeomorphism of the Stone–Čech compactifications of discrete spaces
restricts to a bijection. -/
theorem exists_equiv_of_stoneCech_homeomorph (h : StoneCech I ≃ₜ StoneCech J) :
    ∃ e : I ≃ J, ∀ i, stoneCechUnit (e i) = h (stoneCechUnit i) :=
  exists_equiv_of_homeomorph_dense_discrete isEmbedding_stoneCechUnit denseRange_stoneCechUnit
    isEmbedding_stoneCechUnit denseRange_stoneCechUnit h

end TopologyByExample.BanachCK
