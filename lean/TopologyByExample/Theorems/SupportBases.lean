/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Bases and refinements in finite support extensions

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.FiniteSupportExtension

variable {X : Type*}

/-- Adjoining the vertices preserves the continuum bound, including for finite bases. -/
theorem continuum_bound (h : #X ≤ 𝔠) : #(FiniteSupportExtension X) ≤ 𝔠 := by
  classical
  have hf : #(Finset X) ≤ 𝔠 :=
    (mk_le_of_surjective List.toFinset_surjective).trans
      ((mk_list_le_max X).trans (max_le aleph0_le_continuum h))
  rw [mk_congr (equivSum (Y := X)), mk_sum, lift_id, lift_id]
  exact (add_le_add h hf).trans_eq continuum_add_self

variable [TopologicalSpace X]

/-- For a discrete base each point has a smallest neighbourhood. -/
theorem weight_bound [DiscreteTopology X] (h : #X ≤ 𝔠) :
    WeightAtMostContinuum (FiniteSupportExtension X) := by
  let N : FiniteSupportExtension X → Set (FiniteSupportExtension X)
    | base x => {base x}
    | vertex F => {y | support y ⊆ F}
  refine ⟨range N, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    mk_range_le.trans (continuum_bound h)⟩
  · rintro _ ⟨x, rfl⟩
    cases x with
    | base x =>
      simpa only [image_singleton] using
        isOpenEmbedding_base.isOpenMap _ (isOpen_discrete ({x} : Set X))
    | vertex F =>
      exact isOpen_iff.mpr ⟨isOpen_discrete _, fun _ hG _ hy ↦ Finset.Subset.trans hy hG⟩
  · rintro (x | F) U hx hu
    · exact ⟨_, mem_range_self (base x), rfl, singleton_subset_iff.mpr hx⟩
    · exact ⟨_, mem_range_self (vertex F), Finset.Subset.refl F, fun y hy ↦
        (isOpen_iff.mp hu).2 F hx y hy⟩

/-- Every refinement member meeting a vertex contains the empty vertex. A
point-countable refinement of the chart cover therefore bounds all singleton supports. -/
theorem countable_of_metaLindelof (h : MetaLindelofSpace (FiniteSupportExtension X)) :
    Countable X := by
  have hc : ⋃₀ range (chart (Y := X)) = Set.univ := by
    refine eq_univ_of_forall ?_
    rintro (x | F)
    · exact mem_sUnion.mpr ⟨_, mem_range_self ∅, trivial⟩
    · exact mem_sUnion.mpr ⟨_, mem_range_self F, Finset.Subset.refl F⟩
  obtain ⟨V, hr, hp⟩ :=
    h.refineCover (range (chart (Y := X))) (by rintro _ ⟨F, rfl⟩; exact isOpen_chart F) hc
  let A (U : Set (FiniteSupportExtension X)) := {x : X | vertex {x} ∈ U}
  apply countable_univ_iff.mp
  refine ((hp (vertex ∅)).biUnion (t := fun u _ ↦ A u) ?_).mono ?_
  · intro u hu
    obtain ⟨_, ⟨F, rfl⟩, hs⟩ := (hr 0).refines _ hu.1
    exact F.finite_toSet.countable.mono fun x hx ↦
      (vertex_mem_chart.mp (hs hx)) (Finset.mem_singleton_self x)
  · intro x _
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp ((hr 0).cover.symm ▸ mem_univ (vertex {x}))
    have he : vertex ∅ ∈ u :=
      (isOpen_iff.mp ((hr 0).isOpen u hu)).2 _ hx _ (Finset.empty_subset _)
    exact mem_iUnion₂.mpr ⟨u, ⟨hu, he⟩, hx⟩

end TopologyByExample.FiniteSupportExtension
