/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatteredRankValues

/-!
# Countable sets in the scattered rank spaces

For each sequence of codes some stage makes every code in it read the zero bit at the centred
tags whose input is the whole space. The corresponding clopen neighbourhood of a point contains no
other point of a given countable set. So every countable set is closed, and this passes to
the quotients in which one or two fibres of the label are collapsed. The label still separates
the collapsed points from the fibre over two, where the filter of predictions refutes
realcompactness of the quotients.

## Main results

* `TopologyByExample.Scatter.countableSetsClosed`
* `TopologyByExample.Scatter.Single.countableSetsClosed`,
  `TopologyByExample.Scatter.Single.not_realcompact`
* `TopologyByExample.Scatter.Double.countableSetsClosed`,
  `TopologyByExample.Scatter.Double.not_realcompact`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Scatter

open Conj3ScatteredNormalZD

/-- Every countable subset of the scattered rank space is closed. -/
theorem countableSetsClosed : CountableSetsClosed Space := by
  classical
  refine ⟨fun A hA ↦ ?_⟩
  rcases A.eq_empty_or_nonempty with rfl | hne
  · exact isClosed_empty
  obtain ⟨y, rfl⟩ := hA.exists_eq_range hne
  obtain ⟨ξ, hξ⟩ := decode_idle fun n ↦ (y n).2.2
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  let i : Tag := ⟨ξ, univ, some x⟩
  have hi : Valid i := .base ξ univ isOpen_univ
  have ht : test i x = 1 := ite_eq_left ⟨mem_univ x, .inl rfl⟩
  have hn : (0 : ℝ) < test i x := ht ▸ one_pos
  filter_upwards [(continuous_test i hi).continuousAt.eventually_const_lt hn]
  rintro _ hz ⟨n, rfl⟩
  refine hz.ne' (ite_eq_right fun h ↦ h.2.elim (fun e ↦ hx ⟨n, e⟩) fun h' ↦ ?_)
  exact Bool.false_ne_true ((hξ x n).symm.trans h'.2)

/-- A quotient of the scattered rank space has closed countable sets if all but finitely many of
its fibres are countable and the remaining ones are closed. -/
private theorem countableSetsClosed_of_fibres {Y : Type*} [TopologicalSpace Y] {q : Space → Y}
    (hq : ∀ F : Set Y, IsClosed (q ⁻¹' F) → IsClosed F) {P : Set Y} (hP : P.Finite)
    (hc : ∀ p ∈ P, IsClosed (q ⁻¹' {p})) (hf : ∀ y ∉ P, (q ⁻¹' {y}).Countable) :
    CountableSetsClosed Y := by
  refine ⟨fun A hA ↦ hq A ?_⟩
  have he : q ⁻¹' A = (⋃ p ∈ A ∩ P, q ⁻¹' {p}) ∪ ⋃ y ∈ A \ P, q ⁻¹' {y} := by
    rw [← biUnion_union, inter_union_sdiff, biUnion_preimage_singleton]
  rw [he]
  exact ((hP.subset inter_subset_right).isClosed_biUnion fun p hp ↦ hc p hp.2).union
    (countableSetsClosed.out _ ((hA.mono sdiff_subset).biUnion fun y hy ↦ hf y hy.2))

/-- The points of bounded rank with label outside a closed set form an open set. -/
private theorem isOpen_low_off (a : Rank) {C : Set ℝ} (hC : IsClosed C) :
    IsOpen {x : Space | r x ≤ a ∧ h x ∉ C} :=
  (isOpen_rank_le a).inter (hC.isOpen_compl.preimage continuous_h)

namespace Single

/-- Every countable subset of the quotient by one fibre is closed. -/
theorem countableSetsClosed : CountableSetsClosed Single := by
  refine countableSetsClosed_of_fibres (q := collapseOneMap (fibre 0))
    (fun _ ↦ isClosed_collapseOne_iff.mpr) (finite_singleton .pt) ?_ ?_
  · rintro _ rfl
    rw [collapseOneMap_preimage_pt]
    exact isClosed_fibre 0
  · rintro (_ | y) hy
    · exact (hy rfl).elim
    · exact (countable_singleton y.val).mono fun _ hx ↦ collapseOneMap_eq_of_iff.mp hx

/-- The label on the quotient by one fibre. -/
private def label : Single → ℝ
  | .pt => 0
  | .of x => h x.val

private theorem label_map (x : Space) : label (collapseOneMap (fibre 0) x) = h x := by
  by_cases hx : x ∈ fibre 0
  · rw [collapseOneMap_eq_pt_iff.mpr hx]
    exact (show h x = 0 from hx).symm
  · rw [(collapseOneMap_eq_of_iff (y := ⟨x, hx⟩)).mpr rfl]
    rfl

private theorem continuous_label : Continuous label := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rw [isOpen_collapseOne_iff, ← preimage_comp,
    show label ∘ collapseOneMap (fibre 0) = h from funext label_map]
  exact hU.preimage continuous_h

/-- The quotient by one fibre is not realcompact. -/
theorem not_realcompact : ¬ RealcompactSpace Single := by
  refine not_realcompact_of_label (continuous_collapseOneMap _) continuous_label label_map 2 ?_
  rintro (_ | y) hy
  · exact (OfNat.zero_ne_ofNat 2 hy).elim
  refine ⟨r y.val, ?_⟩
  have ho := isOpen_image_collapseOneMap_of_disjoint (A := fibre 0)
    (isOpen_low_off (r y.val) (isClosed_singleton (x := (0 : ℝ))))
    (disjoint_left.mpr fun _ hx h0 ↦ hx.2 h0)
  filter_upwards [ho.mem_nhds ⟨y.val, ⟨le_rfl, y.property⟩, collapseOneMap_eq_of_iff.mpr rfl⟩]
  rintro _ ⟨x, hx, rfl⟩ z hz
  rw [(collapseOneMap_eq_of_iff (y := ⟨x, hx.2⟩)).mpr rfl] at hz
  rw [collapseOneMap_eq_of_iff.mp hz]
  exact hx.1

end Single

namespace Double

/-- Every countable subset of the quotient by two fibres is closed. -/
theorem countableSetsClosed : CountableSetsClosed Double := by
  refine countableSetsClosed_of_fibres (q := collapseTwoMap (fibre 0) (fibre 1))
    (fun _ ↦ isClosed_collapseTwo_iff.mpr) (toFinite {.ptA, .ptB}) ?_ ?_
  · rintro _ (rfl | rfl)
    · convert isClosed_fibre 0 using 1
      exact Set.ext fun _ ↦ collapseTwoMap_eq_ptA_iff
    · convert isClosed_fibre 1 using 1
      exact Set.ext fun _ ↦ collapseTwoMap_eq_ptB_iff disjoint_fibres
  · rintro (_ | _ | y) hy
    · exact (hy (.inl rfl)).elim
    · exact (hy (.inr rfl)).elim
    · exact (countable_singleton y.val).mono fun _ hx ↦ collapseTwoMap_eq_of_iff.mp hx

/-- The label on the quotient by two fibres. -/
private def label : Double → ℝ
  | .ptA => 0
  | .ptB => 1
  | .of x => h x.val

private theorem label_map (x : Space) :
    label (collapseTwoMap (fibre 0) (fibre 1) x) = h x := by
  by_cases hx : x ∈ fibre 0
  · rw [collapseTwoMap_eq_ptA_iff.mpr hx]
    exact (show h x = 0 from hx).symm
  by_cases hx1 : x ∈ fibre 1
  · rw [(collapseTwoMap_eq_ptB_iff disjoint_fibres).mpr hx1]
    exact (show h x = 1 from hx1).symm
  · rw [(collapseTwoMap_eq_of_iff (y := ⟨x, hx, hx1⟩)).mpr rfl]
    rfl

private theorem continuous_label : Continuous label := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rw [isOpen_collapseTwo_iff, ← preimage_comp,
    show label ∘ collapseTwoMap (fibre 0) (fibre 1) = h from funext label_map]
  exact hU.preimage continuous_h

/-- The quotient by two fibres is not realcompact. -/
theorem not_realcompact : ¬ RealcompactSpace Double := by
  refine not_realcompact_of_label (continuous_collapseTwoMap _ _) continuous_label label_map 2 ?_
  rintro (_ | _ | y) hy
  · exact (OfNat.zero_ne_ofNat 2 hy).elim
  · exact (OfNat.one_ne_ofNat 2 hy).elim
  refine ⟨r y.val, ?_⟩
  let W : Set Space := {x | r x ≤ r y.val ∧ h x ∉ ({0, 1} : Set ℝ)}
  have hW : ∀ x ∈ W, x ∉ fibre 0 ∧ x ∉ fibre 1 := fun x hx ↦
    ⟨fun h0 ↦ hx.2 (.inl h0), fun h1 ↦ hx.2 (.inr h1)⟩
  have ho : IsOpen (collapseTwoMap (fibre 0) (fibre 1) '' W) := by
    refine isOpen_collapseTwo_iff.mpr ?_
    convert isOpen_low_off (r y.val) (toFinite ({0, 1} : Set ℝ)).isClosed using 1
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro x ⟨z, hz, he⟩
    rw [(collapseTwoMap_eq_of_iff (y := ⟨z, hW z hz⟩)).mpr rfl] at he
    rwa [collapseTwoMap_eq_of_iff.mp he.symm]
  have hy' : y.val ∈ W := ⟨le_rfl, fun h ↦ h.elim y.property.1 y.property.2⟩
  filter_upwards [ho.mem_nhds ⟨y.val, hy', collapseTwoMap_eq_of_iff.mpr rfl⟩]
  rintro _ ⟨x, hx, rfl⟩ z hz
  rw [(collapseTwoMap_eq_of_iff (y := ⟨x, hW x hx⟩)).mpr rfl] at hz
  rw [collapseTwoMap_eq_of_iff.mp hz]
  exact hx.1

end Double

end TopologyByExample.Scatter
