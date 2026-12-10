/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Data.Set.Card

/-!
# TBE-OP-4104: the square of the double arrow is an `LΣ(4)`-space

We prove `proved : LSigmaDoubleArrowSquare`: the square of the double arrow is `LΣ(≤ 4)` but
not `LΣ(≤ 3)`.

The projection of the double arrow square onto the ordinary square is irreducible.
The Baire category theorem forces a value of any second-countably parametrized upper
semicontinuous compact cover to contain a whole fibre over an interior point.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Topology TopologicalSpace Function
open TopologyByExample.DoubleArrow
open TopologyByExample.OpenProblems.GeneralAndOrdered

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4104

private abbrev A := DoubleArrow × DoubleArrow
private abbrev Q := unitInterval × unitInterval
private def π : A → Q := Prod.map proj proj

private theorem hπ : Continuous π := continuous_proj.prodMap continuous_proj

private theorem surjπ : Surjective π := surjective_proj.prodMap surjective_proj

private theorem fibers (p : Q) :
    π ⁻¹' {p} = (proj ⁻¹' {p.1}) ×ˢ (proj ⁻¹' {p.2}) := by
  ext z
  simp [π, Prod.ext_iff]

private theorem fiber_card {x : unitInterval} (hx : x ∈ Ioo 0 1) :
    (proj ⁻¹' {x}).ncard = 2 := by
  rw [proj_preimage_singleton hx.1 hx.2, ncard_pair lower_ne_upper]

private theorem fiber_le_two (x : unitInterval) : (proj ⁻¹' {x}).ncard ≤ 2 := by
  rcases (unitInterval.nonneg' (t := x)).eq_or_lt with rfl | hx
  · simp [proj_preimage_zero]
  rcases (unitInterval.le_one' (t := x)).eq_or_lt with rfl | hx'
  · simp [proj_preimage_one]
  exact (fiber_card ⟨hx, hx'⟩).le

private theorem upper_bound : IsLSigmaLeFin A 4 := by
  refine ⟨Q, inferInstance, inferInstance, fun p => π ⁻¹' {p}, ?_, ?_, ?_⟩
  · exact eq_univ_of_forall fun z => mem_iUnion.2 ⟨π z, rfl⟩
  · intro p
    dsimp only
    rw [fibers]
    have hf := (finite_proj_preimage_singleton p.1).prod (finite_proj_preimage_singleton p.2)
    refine ⟨hf.isCompact, hf, ?_⟩
    rw [ncard_prod]
    exact Nat.mul_le_mul (fiber_le_two _) (fiber_le_two _)
  · intro U hU
    have h : {p | π ⁻¹' {p} ⊆ U} = (π '' Uᶜ)ᶜ := by
      ext p
      constructor
      · rintro hs ⟨z, hz, he⟩
        exact hz (hs he)
      · intro hn z hz
        by_contra hc
        exact hn ⟨z, hc, hz⟩
    rw [h]
    exact (hπ.isClosedMap _ hU.isClosed_compl).isOpen_compl

private theorem fiber_in_open {U : Set DoubleArrow} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ t : unitInterval, proj ⁻¹' {t} ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  induction x using DoubleArrow.induction with
  | lower t ht =>
    obtain ⟨a, ha, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hx)
      ⟨upper 0 zero_lt_one, by simpa using ht⟩
    have hat : proj a < t := by induction a using DoubleArrow.induction <;> simpa using ha
    obtain ⟨s, has, hst⟩ := exists_between hat
    refine ⟨s, fun z (hz : proj z = s) => hsub ⟨lt_of_proj_lt (hz ▸ has), ?_⟩⟩
    exact (lt_of_proj_lt (by simpa [hz] using hst)).le
  | upper t ht =>
    obtain ⟨a, ha, hsub⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hx)
      ⟨lower 1 zero_lt_one, by simpa using ht⟩
    have hta : t < proj a := by induction a using DoubleArrow.induction <;> simpa using ha
    obtain ⟨s, hts, hsa⟩ := exists_between hta
    refine ⟨s, fun z (hz : proj z = s) => hsub ⟨?_, lt_of_proj_lt (hz ▸ hsa)⟩⟩
    exact (lt_of_proj_lt (by simpa [hz] using hts)).le

private theorem fiber_in_open_square {U : Set A} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ p : Q, π ⁻¹' {p} ⊆ U := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hne
  obtain ⟨V, W, hV, hW, hx, hy, hsub⟩ := isOpen_prod_iff.1 hU x y hxy
  obtain ⟨r, hr⟩ := fiber_in_open hV ⟨x, hx⟩
  obtain ⟨s, hs⟩ := fiber_in_open hW ⟨y, hy⟩
  exact ⟨(r, s), (fibers _).symm ▸ (prod_mono hr hs).trans hsub⟩

private theorem fiber_over_interior {F : Set A} (hF : IsClosed F) {p : Q}
    (hp : p ∈ interior (π '' F)) : π ⁻¹' {p} ⊆ F := by
  intro z (hz : π z = p)
  by_contra hn
  obtain ⟨r, hr⟩ := fiber_in_open_square
    (hF.isOpen_compl.inter (isOpen_interior.preimage hπ)) ⟨z, hn, hz ▸ hp⟩
  obtain ⟨w, hw⟩ := surjπ r
  obtain ⟨v, hv, hv'⟩ := interior_subset (hr hw).2
  exact (hr (hv'.trans hw)).1 hv

private theorem lower_bound : ¬ IsLSigmaLeFin A 3 := by
  classical
  rintro ⟨M, tM, hsc, Φ, hcov, hcard, husc⟩
  let B := countableBasis M
  let F (b : B) : Set A := closure (⋃ m ∈ b.val, Φ m)
  let : Countable B := (countable_countableBasis M).to_subtype
  have hF (b : B) : IsClosed (π '' F b) := hπ.isClosedMap _ isClosed_closure
  have hd : Dense (⋂ b : B, (frontier (π '' F b))ᶜ) := dense_iInter_of_isOpen
    (fun _ => isClosed_frontier.isOpen_compl)
    (fun b => interior_eq_empty_iff_dense_compl.1 (interior_frontier (hF b)))
  let V : Set unitInterval := Ioo 0 1
  have hV : V.Nonempty := nonempty_Ioo.2 zero_lt_one
  obtain ⟨p, hp, hpV⟩ := hd.exists_mem_open (isOpen_Ioo.prod isOpen_Ioo) (hV.prod hV)
  obtain ⟨z, hz⟩ := surjπ p
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov ▸ mem_univ z : z ∈ ⋃ m, Φ m)
  have hwhole : π ⁻¹' {p} ⊆ Φ m := by
    intro w hw
    by_contra hn
    have hs : Φ m ⊆ ({w} : Set A)ᶜ := by simpa using hn
    obtain ⟨U, hU, hsub, hclose⟩ := normal_exists_closure_subset
      (hcard m).1.isClosed isClosed_singleton.isOpen_compl hs
    obtain ⟨b, hb, hmb, hbU⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open hsub
      (husc U hU)
    let i : B := ⟨b, hb⟩
    have hzF : z ∈ F i := subset_closure (mem_iUnion₂.2 ⟨m, hmb, hm⟩)
    have hpF : p ∈ π '' F i := ⟨z, hzF, hz⟩
    have hpi : p ∈ interior (π '' F i) := by
      by_contra h
      exact (mem_iInter.1 hp i) ⟨subset_closure hpF, h⟩
    have hwF := fiber_over_interior (F := F i) isClosed_closure hpi hw
    have hi : (⋃ j ∈ b, Φ j) ⊆ U := iUnion₂_subset fun j hj => hbU hj
    exact hclose ((closure_mono hi) hwF) rfl
  have hfour : (π ⁻¹' {p}).ncard = 4 := by
    rw [fibers, ncard_prod, fiber_card hpV.1, fiber_card hpV.2]
  have hle := ncard_le_ncard hwhole (hcard m).2.1
  have hthree := (hcard m).2.2
  omega

/-- The square of Alexandroff's double arrow has finite-valued Lindelöf Σ degree four. -/
theorem proved : LSigmaDoubleArrowSquare := ⟨upper_bound, lower_bound⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4104
