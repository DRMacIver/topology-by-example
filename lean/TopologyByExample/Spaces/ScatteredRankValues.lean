/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterQuotients
public import TopologyByExample.Spaces.ScatterRealcompact
public import TopologyByExample.Theorems.GridProperties

/-!
# Cardinality and isolated points of the scattered rank spaces

The points of least rank are isolated, and there are continuum many of them. The real label is
continuous and unbounded. These facts pass to the quotients in which one or two fibres of the label
are collapsed.

## Main results

* `TopologyByExample.Scatter.not_ccc`, `TopologyByExample.Scatter.not_pseudocompactSpace`
* `TopologyByExample.Scatter.Single.mk_eq`, `TopologyByExample.Scatter.Single.not_ccc`,
  `TopologyByExample.Scatter.Single.not_pseudocompactSpace`
* `TopologyByExample.Scatter.Double.mk_eq`, `TopologyByExample.Scatter.Double.not_ccc`,
  `TopologyByExample.Scatter.Double.not_pseudocompactSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.Scatter

open Conj3ScatteredNormalZD

/-- A point of least rank is isolated. -/
theorem isOpen_singleton_of_least {a : Space} (ha : ∀ x : Space, ¬ r x < r a) :
    IsOpen ({a} : Set Space) := by
  classical
  obtain ⟨ξ, -⟩ := finalOpen_univ
  let i : Tag := ⟨ξ, univ, some a⟩
  have hi : Valid i := .base ξ univ isOpen_univ
  have h : ({a} : Set Space) = (fun x : Space ↦ test i x) ⁻¹' Ioi 0 := by
    ext x
    have hx : test i x = if x = a then 1 else 0 := by
      simp only [test, i]
      refine ite_congr (propext ⟨fun h ↦ h.2.resolve_right fun h ↦ ha x h.1, fun h ↦
        ⟨mem_univ x, .inl h⟩⟩) (fun _ ↦ rfl) fun _ ↦ rfl
    rw [mem_singleton_iff, mem_preimage, hx]
    split_ifs with h <;> simp [h]
  rw [h]
  exact isOpen_Ioi.preimage (continuous_test i hi)

/-- A point of least rank with label `exp t + 1`. -/
private noncomputable def low (t : ℝ) : Space :=
  ((WellFounded.min wellFounded_lt (univ : Set Rank) univ_nonempty, Real.exp t + 1, 0) : X)

private theorem h_low (t : ℝ) : h (low t) = Real.exp t + 1 := rfl

private theorem low_injective : Function.Injective low := fun s t hst ↦ by
  have h' : h (low s) = h (low t) := congrArg h hst
  rw [h_low, h_low] at h'
  exact Real.exp_injective (add_right_cancel h')

private theorem isOpen_low (t : ℝ) : IsOpen ({low t} : Set Space) :=
  isOpen_singleton_of_least fun x hx ↦
    WellFounded.not_lt_min wellFounded_lt (univ : Set Rank) (mem_univ (r x)) hx

private theorem low_notMem_zero (t : ℝ) : low t ∉ fibre 0 := fun ht ↦ by
  have h1 : Real.exp t + 1 = 0 := ht
  linarith [Real.exp_pos t]

private theorem low_notMem_one (t : ℝ) : low t ∉ fibre 1 := fun ht ↦ by
  have h1 : Real.exp t + 1 = 1 := ht
  linarith [Real.exp_pos t]

private theorem not_ccc_of_points {Y : Type*} [TopologicalSpace Y] {p : ℝ → Y}
    (hp : Function.Injective p) (ho : ∀ t, IsOpen ({p t} : Set Y)) :
    ¬ ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro hc
  have h := hc (range fun t ↦ ({p t} : Set Y)) ?_ ?_
  · exact not_countable_univ ((h.preimage (singleton_injective.comp hp)).mono
      fun t _ ↦ (mem_range_self t : ({p t} : Set Y) ∈ range fun t ↦ ({p t} : Set Y)))
  · rintro _ ⟨t, rfl⟩
    exact ⟨ho t, singleton_nonempty _⟩
  · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    exact disjoint_singleton.mpr fun he ↦ hst (congrArg _ he)

private theorem not_pseudocompact_of_label {Y : Type*} [TopologicalSpace Y] {q : Space → Y}
    {f : Y → ℝ} (hf : Continuous f) (hfq : ∀ x, f (q x) = h x) : ¬ PseudocompactSpace Y := by
  intro hp
  obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  have h1 := hM (mem_range_self (q (low M)))
  change f (q (low M)) ≤ M at h1
  rw [hfq, h_low] at h1
  linarith [Real.add_one_le_exp M]

/-- The points of least rank violate the countable chain condition. -/
theorem not_ccc : ¬ ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_points low_injective isOpen_low

/-- The label is an unbounded continuous function. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Space :=
  not_pseudocompact_of_label (q := id) continuous_h fun _ ↦ rfl

namespace Single

private theorem map_low (t : ℝ) :
    collapseOneMap (fibre 0) (low t) = .of ⟨low t, low_notMem_zero t⟩ :=
  collapseOneMap_eq_of_iff.mpr rfl

private theorem map_low_injective : Function.Injective fun t ↦ collapseOneMap (fibre 0) (low t) :=
  fun s t hst ↦ low_injective (by
    beta_reduce at hst
    rw [map_low t] at hst
    exact collapseOneMap_eq_of_iff.mp hst)

private theorem surjective_map : Function.Surjective (collapseOneMap (fibre 0)) := by
  rintro (_ | x)
  · obtain ⟨x, hx⟩ := nonempty_fibre 0
    exact ⟨x, collapseOneMap_eq_pt_iff.mpr hx⟩
  · exact ⟨x.val, collapseOneMap_eq_of_iff.mpr rfl⟩

/-- The quotient by one fibre has continuum many points. -/
theorem mk_eq : #Single = 𝔠 := by
  refine le_antisymm ((mk_le_of_surjective surjective_map).trans cardinality.le) ?_
  rw [← mk_real]
  exact mk_le_of_injective map_low_injective

/-- The quotient by one fibre fails the countable chain condition. -/
theorem not_ccc : ¬ ∀ S : Set (Set Single), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  refine not_ccc_of_points map_low_injective fun t ↦ isOpen_collapseOne_iff.mpr ?_
  convert isOpen_low t using 1
  ext x
  rw [mem_preimage, mem_singleton_iff, map_low, collapseOneMap_eq_of_iff, mem_singleton_iff]

/-- The label descends to an unbounded continuous function on the quotient by one fibre. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Single := by
  let f : Single → ℝ
    | .pt => 0
    | .of x => h x.val
  have hf : ∀ x, f (collapseOneMap (fibre 0) x) = h x := by
    intro x
    by_cases hx : x ∈ fibre 0
    · rw [collapseOneMap_eq_pt_iff.mpr hx]
      exact (show h x = 0 from hx).symm
    · rw [(collapseOneMap_eq_of_iff (y := ⟨x, hx⟩)).mpr rfl]
  refine not_pseudocompact_of_label (f := f) (continuous_def.mpr fun U hU ↦ ?_) hf
  rw [isOpen_collapseOne_iff, ← preimage_comp, show f ∘ collapseOneMap (fibre 0) = h from funext hf]
  exact hU.preimage continuous_h

end Single

namespace Double

private theorem map_low (t : ℝ) : collapseTwoMap (fibre 0) (fibre 1) (low t) =
    .of ⟨low t, low_notMem_zero t, low_notMem_one t⟩ :=
  collapseTwoMap_eq_of_iff.mpr rfl

private theorem map_low_injective :
    Function.Injective fun t ↦ collapseTwoMap (fibre 0) (fibre 1) (low t) :=
  fun s t hst ↦ low_injective (by
    beta_reduce at hst
    rw [map_low t] at hst
    exact collapseTwoMap_eq_of_iff.mp hst)

private theorem surjective_map : Function.Surjective (collapseTwoMap (fibre 0) (fibre 1)) := by
  rintro (_ | _ | x)
  · obtain ⟨x, hx⟩ := nonempty_fibre 0
    exact ⟨x, collapseTwoMap_eq_ptA_iff.mpr hx⟩
  · obtain ⟨x, hx⟩ := nonempty_fibre 1
    exact ⟨x, (collapseTwoMap_eq_ptB_iff disjoint_fibres).mpr hx⟩
  · exact ⟨x.val, collapseTwoMap_eq_of_iff.mpr rfl⟩

/-- The quotient by two fibres has continuum many points. -/
theorem mk_eq : #Double = 𝔠 := by
  refine le_antisymm ((mk_le_of_surjective surjective_map).trans cardinality.le) ?_
  rw [← mk_real]
  exact mk_le_of_injective map_low_injective

/-- The quotient by two fibres fails the countable chain condition. -/
theorem not_ccc : ¬ ∀ S : Set (Set Double), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  refine not_ccc_of_points map_low_injective fun t ↦ isOpen_collapseTwo_iff.mpr ?_
  convert isOpen_low t using 1
  ext x
  rw [mem_preimage, mem_singleton_iff, map_low, collapseTwoMap_eq_of_iff, mem_singleton_iff]

/-- The label descends to an unbounded continuous function on the quotient by two fibres. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Double := by
  let f : Double → ℝ
    | .ptA => 0
    | .ptB => 1
    | .of x => h x.val
  have hf : ∀ x, f (collapseTwoMap (fibre 0) (fibre 1) x) = h x := by
    intro x
    by_cases hx : x ∈ fibre 0
    · rw [collapseTwoMap_eq_ptA_iff.mpr hx]
      exact (show h x = 0 from hx).symm
    by_cases hx1 : x ∈ fibre 1
    · rw [(collapseTwoMap_eq_ptB_iff disjoint_fibres).mpr hx1]
      exact (show h x = 1 from hx1).symm
    · rw [(collapseTwoMap_eq_of_iff (y := ⟨x, hx, hx1⟩)).mpr rfl]
  refine not_pseudocompact_of_label (f := f) (continuous_def.mpr fun U hU ↦ ?_) hf
  rw [isOpen_collapseTwo_iff, ← preimage_comp,
    show f ∘ collapseTwoMap (fibre 0) (fibre 1) = h from funext hf]
  exact hU.preimage continuous_h

end Double

end TopologyByExample.Scatter
