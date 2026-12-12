/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScatteredHeight.Derivatives
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.ScatteredMetricGDelta

/-!
# Cardinal restrictions on tall scattered spaces

The isolated points form a dense set. In a regular scattered space, the traces of suitably
chosen closed neighbourhoods on this set distinguish all points, by comparing their ranks.
This bounds the height in terms of the number of isolated points alone.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X : Type} [TopologicalSpace X]

/-- The isolated points form a dense set in a scattered space. -/
theorem dense_zero [ScatteredSpace X] : Dense (level X 0) := by
  rw [dense_iff_inter_open]
  intro U hU hn
  obtain ⟨x, hx, V, hV, hVU⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨x, hx, by simp, ?_⟩
  rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, mem_derivedSet]
  intro h
  obtain ⟨y, ⟨hy, _⟩, hne⟩ := accPt_iff_nhds.mp h.1 _ (inter_mem hV (hU.mem_nhds hx))
  exact hne (hVU hy)

/-- Every point of a scattered space belongs to a level. -/
theorem exists_level [ScatteredSpace X] (x : X) : ∃ α, x ∈ level X α := by
  obtain ⟨α, hα⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp := preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp hα).symm
  have he := ScatteredSpace.eq_empty_of_preperfect _ hp
  exact exists_derivative_exit x α (fun h ↦ he.subset h)

/-- A point of rank α has a neighbourhood meeting the α-th derivative in that point alone. -/
theorem level_isolating {x : X} {α : Ordinal.{0}} (hx : x ∈ level X α) :
    ∃ V ∈ 𝓝 x, V ∩ iteratedDerivedSet (univ : Set X) α ⊆ {x} := by
  have ha : ¬ AccPt x (𝓟 (iteratedDerivedSet (univ : Set X) α)) := by
    intro h
    apply hx.2
    rw [iteratedDerivedSet_succ]
    exact ⟨h, hx.1⟩
  rw [accPt_iff_nhds] at ha
  push Not at ha
  obtain ⟨V, hV, hi⟩ := ha
  exact ⟨V, hV, fun y hy ↦ hi y hy⟩

/-- A regular scattered space has at most as many points as there are subsets of its
isolated points. -/
theorem mk_le_power_isolated [RegularSpace X] [ScatteredSpace X] :
    #X ≤ 2 ^ #(level X 0) := by
  choose r hr using exists_level (X := X)
  have h (x : X) : ∃ V ∈ 𝓝 x, IsClosed V ∧
      V ∩ iteratedDerivedSet (univ : Set X) (r x) ⊆ {x} := by
    obtain ⟨U, hU, hi⟩ := level_isolating (hr x)
    obtain ⟨V, hV, hc, hs⟩ := exists_mem_nhds_isClosed_subset hU
    exact ⟨V, hV, hc, (inter_subset_inter_left _ hs).trans hi⟩
  choose V hv hc hi using h
  let f : X → Set (level X 0) := fun x ↦ Subtype.val ⁻¹' V x
  have hxy {x y : X} (he : f x = f y) (hle : r x ≤ r y) : y = x := by
    have hy : y ∈ closure (V x) := by
      rw [mem_closure_iff_nhds]
      intro U hU
      obtain ⟨z, ⟨hz, hvz⟩, hz₀⟩ :=
        mem_closure_iff_nhds.mp (dense_zero y) _ (inter_mem hU (hv y))
      have hz' : (⟨z, hz₀⟩ : level X 0) ∈ f y := hvz
      exact ⟨z, hz, (show (⟨z, hz₀⟩ : level X 0) ∈ f x from he.symm ▸ hz')⟩
    exact hi x ⟨(hc x).closure_eq.subset hy, iteratedDerivedSet_antitone _ hle (hr y).1⟩
  rw [← Cardinal.mk_set]
  apply Cardinal.mk_le_of_injective (f := f)
  intro x y he
  rcases le_total (r x) (r y) with hle | hle
  · exact (hxy he hle).symm
  · exact hxy he.symm hle

/-- If the α-th derivative is nonempty, the space has at least one point for each
ordinal below α. -/
theorem card_le_mk [ScatteredSpace X] {α : Ordinal.{0}}
    (h : (iteratedDerivedSet (univ : Set X) α).Nonempty) : α.card ≤ #X := by
  let r := (Ordinal.ToType.mk (o := α)).symm
  have hex (i : α.ToType) : (level X (r i).val).Nonempty :=
    level_nonempty _ (h.mono (iteratedDerivedSet_antitone _ (r i).property.le))
  choose x hx using hex
  have hn {i j : α.ToType} (hlt : (r i).val < (r j).val) : x i ≠ x j := by
    intro he
    apply (hx i).2
    rw [he]
    exact iteratedDerivedSet_antitone _ (Order.succ_le_of_lt hlt) (hx j).1
  rw [← Cardinal.mk_toType]
  apply Cardinal.mk_le_of_injective (f := x)
  intro i j he
  rcases lt_trichotomy (r i).val (r j).val with hlt | heq | hgt
  · exact (hn hlt he).elim
  · exact r.injective (Subtype.ext heq)
  · exact (hn hgt he.symm).elim

/-- The zeroth level alone controls the cardinality of all ranks attained. -/
theorem card_le_continuum [ScatteredSpace X] [RegularSpace X] {α : Ordinal.{0}}
    (h : (iteratedDerivedSet (univ : Set X) α).Nonempty) (h₀ : #(level X 0) ≤ ℵ₀) :
    α.card ≤ 𝔠 :=
  (card_le_mk h).trans (mk_le_power_isolated.trans
    ((Cardinal.power_le_power_left (by norm_num : (2 : Cardinal.{0}) ≠ 0) h₀).trans_eq
      Cardinal.two_power_aleph0))

/-- If the continuum is below ℵ₃, every compact scattered Hausdorff space of countable
width has empty ω₃-th derivative. -/
theorem weiss_of_continuum_lt (hc : 𝔠 < Cardinal.aleph (3 : Ordinal.{0})) :
    WeissCompactScatteredCountableWidthHeightLtOmegaThree := by
  intro X t hX ht hs hw
  apply not_nonempty_iff_eq_empty.mp
  intro hn
  have ha := card_le_continuum hn (hw 0)
  rw [Ordinal.card_omega] at ha
  exact hc.not_ge ha

/-- A locally compact witness for TBE-OP-0092 forces the continuum to be at least ℵ₃. -/
theorem aleph_three_le_continuum (h : LcsSpaceCountableWidthHeightOmegaThree) :
    Cardinal.aleph (3 : Ordinal.{0}) ≤ 𝔠 :=
  le_of_not_gt fun hc ↦ weiss_iff.mp (weiss_of_continuum_lt hc) h

end TopologyByExample.OpenProblems.Weiss
