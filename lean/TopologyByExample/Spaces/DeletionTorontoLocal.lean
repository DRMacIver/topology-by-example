/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DeletionToronto
public import TopologyByExample.Theorems.FunctionallyCountableRetractions
public import TopologyByExample.Theorems.FunctionallyCountablePSpace
public import TopologyByExample.Theorems.LindelofRemainders
import Mathlib.Tactic.TypeStar

/-!
# Local and functional properties of Toronto spaces with deletions

The pivot has no ccc neighbourhood. The deletion bound is countable
precisely when the space is locally Lindelöf, and precisely when its
continuous real images are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Ordinal
open Cardinal hiding univ

namespace TopologyByExample.DeletionToronto

noncomputable section

variable {μ : Cardinal.{0}}

theorem not_locally_ccc (μ : Cardinal.{0}) : ¬ LocallyCCCSpace (Space μ) := by
  intro h
  obtain ⟨S, hs, hc⟩ := h.out (pivot μ)
  obtain ⟨U, hu, ho, hp⟩ := mem_nhds_iff.mp hs
  let A := Iio (pivot μ) ∩ U
  have hm : ℵ₀ < #A := (aleph0_le_bound μ).trans_lt (large ho hp le_rfl)
  let f : A → S := fun i ↦ ⟨i.val, hu i.property.2⟩
  have hi : Function.Injective f :=
    fun _ _ he ↦ Subtype.ext (congrArg (Subtype.val : S → Space μ) he)
  let W : A → Set S := fun i ↦ {f i}
  have hw : Function.Injective W := fun _ _ he ↦ hi (singleton_injective he)
  have hw' (i : A) : IsOpen (W i) := by
    have he : W i = Subtype.val ⁻¹' ({i.val} : Set (Space μ)) := by
      ext x
      exact Subtype.ext_iff
    rw [he]
    exact (isolated i.property.1).preimage continuous_subtypeVal
  have hk := hc (range W) (forall_mem_range.mpr fun i ↦ ⟨hw' i, singleton_nonempty _⟩) (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
    exact disjoint_left.mpr fun x h₁ h₂ ↦ hn
      (congrArg (fun y : S ↦ ({y} : Set S)) ((show x = f i from h₁).symm.trans h₂)))
  exact hm.not_ge ((mk_congr (Equiv.ofInjective W hw)).le.trans
    (le_aleph0_iff_set_countable.mpr hk))

theorem initial_lindelof (h : bound μ ≤ ℵ₀) (x : Space μ) : IsLindelof (Iic x) := by
  refine isLindelof_iff_countable_subcover.mpr ?_
  intro ι U ho hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu self_mem_Iic)
  have hr : (Iic x \ U i).Countable := le_aleph0_iff_set_countable.mp ((ho i x hi).trans h)
  obtain ⟨F, hf, hs⟩ := hr.isLindelof.elim_countable_subcover U ho (sdiff_subset.trans hu)
  refine ⟨insert i F, hf.insert _, fun y hy ↦ ?_⟩
  by_cases hm : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hm⟩
  obtain ⟨j, hj, hmem⟩ := mem_iUnion₂.mp (hs ⟨hy, hm⟩)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hmem⟩

theorem local_iff (μ : Cardinal.{0}) : LocallyLindelofSpace (Space μ) ↔ bound μ ≤ ℵ₀ := by
  constructor
  · intro h
    obtain ⟨S, hs, hl⟩ := h.out (pivot μ)
    obtain ⟨U, hu, ho, hp⟩ := mem_nhds_iff.mp hs
    obtain ⟨B, hb, he⟩ := smaller_subset (large ho hp le_rfl).le
    have hc := hl.of_isClosed_subset (closed_small he.le) (hb.trans (inter_subset_right.trans hu))
    exact he.ge.trans (le_aleph0_iff_set_countable.mpr (countable_of_discrete_lindelof hc
      (discrete_small he.le)))
  intro h
  exact ⟨fun x ↦ ⟨_, (initial_open x).mem_nhds self_mem_Iic, initial_lindelof h x⟩⟩


/-- Every real function is constant outside a set of at most the deletion bound
when it is continuous. -/
theorem exceptions {f : Space μ → ℝ} (hf : Continuous f) :
    #({x | f x ≠ f (pivot μ)} : Set (Space μ)) ≤ bound μ := by
  have := pspace μ
  have ho (y : ℝ) : IsOpen (f ⁻¹' {y}) :=
    TopologyByExample.isOpen_of_isGδ ((IsGδ.singleton y).preimage hf)
  refine (mk_le_mk_of_subset ?_).trans (ho (f (pivot μ)) (pivot μ) rfl)
  intro x hx
  refine ⟨?_, hx⟩
  refine mem_Iic.mpr (le_of_not_ge ?_)
  intro h
  obtain ⟨z, hz, hz'⟩ := common h le_rfl (ho (f x)) (ho (f (pivot μ))) rfl rfl
  exact hx ((show f z = f x from hz).symm.trans hz')

theorem functionally_countable_iff (μ : Cardinal.{0}) :
    FunctionallyCountable (Space μ) ↔ bound μ ≤ ℵ₀ := by
  constructor
  · intro h
    obtain ⟨D, hd, he⟩ := smaller_subset ((bound_lt μ).le.trans (pivot_size μ).ge)
    have hc := h.countable_isolated (closed_small he.le) fun _ hx ↦ isolated (hd hx)
    exact he.ge.trans (le_aleph0_iff_set_countable.mpr hc)
  intro h f hf
  have hc := le_aleph0_iff_set_countable.mp ((exceptions hf).trans h)
  apply ((hc.image f).insert (f (pivot μ))).mono
  rintro _ ⟨x, rfl⟩
  by_cases hx : f x = f (pivot μ)
  · exact Or.inl hx
  exact Or.inr ⟨x, hx, rfl⟩

instance : Uncountable (Space μ) := aleph0_lt_mk_iff.mp
  (((aleph0_le_width μ).trans_lt (Order.lt_succ _)).trans_eq (size μ).symm)

theorem not_lindelof (μ : Cardinal.{0}) : ¬ LindelofSpace (Space μ) := by
  rw [← Cardinals.lindelofDegree_eq_aleph0_iff, lindelof_eq]
  exact ((aleph0_le_width μ).trans_lt (Order.lt_succ _)).ne'

theorem not_size_aleph_one (μ : Cardinal.{0}) : #(Space μ) ≠ ℵ₁ := by
  rw [size]
  have h : ℵ₁ ≤ width μ :=
    aleph_one_le_iff.mpr ((aleph0_le_bound μ).trans_lt (bound_lt μ))
  exact (h.trans_lt (Order.lt_succ _)).ne'

end

end TopologyByExample.DeletionToronto
