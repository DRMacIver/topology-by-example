/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.Submetrizable

/-!
# Countably paracompact submetrizable spaces are regular

Let `X` be countably paracompact and submetrizable, `F` closed and `x ∉ F`. A continuous function
`f` vanishing exactly at `x` (the distance to `x` for a coarser metric) gives the countable open
cover of `X` by `Fᶜ` and the sets `{f > 1 / (n + 1)}`. The members of a locally finite open
refinement that meet `F` lie in sets `{f > 1 / (n + 1)}`, so their closures miss `x`; by local
finiteness the closure of their union is the union of their closures, so their union is an open
set containing `F` whose closure misses `x`. Hence `X` is regular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a submetrizable space every point is the zero set of a continuous real function. -/
theorem SubmetrizableSpace.exists_continuous_eq_zero_iff [h : SubmetrizableSpace X] (x : X) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ y, f y = 0 ↔ y = x := by
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  let m : MetricSpace X := @TopologicalSpace.metrizableSpaceMetric X t hm
  refine ⟨fun y => @dist X m.toDist y x, continuous_le_dom hle ?_, fun y => @dist_eq_zero X m _ _⟩
  let _ := m
  exact continuous_id.dist continuous_const

/-- Countably paracompact submetrizable spaces are regular. -/
theorem regularSpace_of_countablyParacompactSpace_of_submetrizableSpace
    [CountablyParacompactSpace X] [SubmetrizableSpace X] : RegularSpace X := by
  classical
  refine ⟨fun {F x} hF hx => ?_⟩
  obtain ⟨f, hf, hf0⟩ := SubmetrizableSpace.exists_continuous_eq_zero_iff x
  let U : Set (Set X) := insert Fᶜ (range fun n : ℕ => {y | 1 / ((n : ℝ) + 1) < |f y|})
  have hUc : U.Countable := (countable_range _).insert _
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hF.isOpen_compl
    · exact isOpen_lt continuous_const hf.abs
  have hUcov : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun y => ?_
    by_cases hy : y ∈ F
    · have hne : f y ≠ 0 := fun h0 => hx (((hf0 y).1 h0) ▸ hy)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hne)
      exact ⟨_, mem_insert_of_mem _ ⟨n, rfl⟩, hn⟩
    · exact ⟨Fᶜ, mem_insert _ _, hy⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement U hUc hUo hUcov
  let g : V → Set X := fun v => if (v.val ∩ F).Nonempty then v.val else ∅
  have hglf : LocallyFinite g := hVlf.subset fun v => by
    simp only [g]; split_ifs <;> simp
  have hgo : IsOpen (⋃ v, g v) := isOpen_iUnion fun v => by
    simp only [g]; split_ifs
    · exact hVo v v.property
    · exact isOpen_empty
  have hFsub : F ⊆ ⋃ v, g v := by
    intro y hy
    obtain ⟨v, hv, hyv⟩ := (hVcov ▸ mem_univ y : y ∈ ⋃₀ V)
    refine mem_iUnion.2 ⟨⟨v, hv⟩, ?_⟩
    have hne : (v ∩ F).Nonempty := ⟨y, hyv, hy⟩
    simp only [g, hne, ite_true]
    exact hyv
  have hxcl : x ∉ closure (⋃ v, g v) := by
    rw [hglf.closure_iUnion]
    simp only [mem_iUnion, not_exists]
    intro v hxv
    simp only [g] at hxv
    split_ifs at hxv with hvF
    · obtain ⟨u, hu, hvu⟩ := hVref v v.property
      rcases hu with rfl | ⟨n, rfl⟩
      · obtain ⟨y, hyv, hyF⟩ := hvF
        exact hvu hyv hyF
      · have hcl : closure (v : Set X) ⊆ {y | 1 / ((n : ℝ) + 1) ≤ |f y|} :=
          closure_minimal (fun y hy => show 1 / ((n : ℝ) + 1) ≤ |f y| from le_of_lt (hvu hy))
            (isClosed_le continuous_const hf.abs)
        have := hcl hxv
        simp only [mem_ofPred_eq, (hf0 x).2 rfl, abs_zero] at this
        exact absurd this (not_le.2 Nat.one_div_pos_of_nat)
    · simp at hxv
  exact Filter.disjoint_iff.2 ⟨_, hgo.mem_nhdsSet.2 hFsub, _,
    isClosed_closure.isOpen_compl.mem_nhds hxcl,
    disjoint_compl_right.mono_right (compl_subset_compl.2 subset_closure)⟩

end TopologyByExample
