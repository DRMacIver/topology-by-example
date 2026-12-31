/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsClosedHalf
public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Theorems.QuotientCoverProperties
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.PairAlphaCopies
public import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Theorems.AlphaProductsHalf
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Indiscrete copies and α₁.₅

Adding arbitrarily many copies over finitely many base points preserves
α₁.₅. In contrast, making infinitely many copies of every point forces
the original space to have α₁ if the new space has α₁.₅.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

universe u

variable {X Y I : Type u} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

/-- Over finitely many base points arbitrary indiscrete fibres preserve α₁.₅. -/
theorem half_finite_copies {f : X → Y} {g : Y → X} (hf : IsInducing f)
    (hl : LeftInverse f g) (hD : (f '' (range g)ᶜ).Finite) (h : Space .half Y) :
    Space .half X := by
  constructor
  intro x s hs hd
  have htrace (n) : (g ⁻¹' s n).Countable ∧ Converges (f x) (g ⁻¹' s n) := by
    refine ⟨(hs n).1.preimage hl.injective, fun U hu ↦ ?_⟩
    refine (((hs n).2.2 _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).preimage
      hl.injective.injOn).subset fun y hy ↦ ?_
    exact ⟨hy.1, fun h' ↦ hy.2 (hl y ▸ (show f (g y) ∈ U from h'))⟩
  obtain ⟨J, -, hj, A, ha, hit⟩ := half_rows h (f x) (fun n ↦ g ⁻¹' s n) htrace
    (fun _ _ h ↦ (hd rfl h).preimage g) infinite_univ
  let K := {y | ∀ U ∈ 𝓝 (f x), y ∈ U}
  let B := (⋃ n, s n) ∩ (g '' A ∪ f ⁻¹' K)
  have cap (n : ℕ) (hn : n ∈ J) : (s n \ B).Finite := by
    have he (y : Y) (hy : y ∈ (f '' (range g)ᶜ) \ K) : {z ∈ s n | f z = y}.Finite := by
      have h' : ¬∀ U ∈ 𝓝 (f x), y ∈ U := hy.2
      push Not at h'
      obtain ⟨U, hu, hn⟩ := h'
      exact ((hs n).2.2 _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).subset
        fun z hz ↦ ⟨hz.1, fun hh ↦ hn (hz.2 ▸ (show f z ∈ U from hh))⟩
    refine (((hit n hn).image g).union (hD.sdiff.biUnion he)).subset fun z hz ↦ ?_
    have hm := subset_iUnion s n hz.1
    by_cases hg : z ∈ range g
    · obtain ⟨y, rfl⟩ := hg
      exact .inl ⟨y, ⟨hz.1, fun hy ↦ hz.2 ⟨hm, .inl (mem_image_of_mem _ hy)⟩⟩, rfl⟩
    exact .inr (mem_iUnion₂.mpr ⟨f z, ⟨mem_image_of_mem _ hg, fun hy ↦ hz.2 ⟨hm, .inr hy⟩⟩,
      hz.1, rfl⟩)
  obtain ⟨n, hn⟩ := hj.nonempty
  refine ⟨B, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    fun h ↦ (hs n).2.1 (.of_sdiff (cap n hn) h), ?_, hj.mono cap⟩
  intro V hv
  rw [hf.nhds_eq_comap] at hv
  obtain ⟨U, hu, hv⟩ := mem_comap.mp hv
  refine ((ha U hu).image g).subset fun z hz ↦ ?_
  rcases hz.1.2 with ⟨y, hy, rfl⟩ | h
  · exact ⟨y, ⟨hy, fun hy' ↦ hz.2 (hv (show f (g y) ∈ U by rwa [hl]))⟩, rfl⟩
  exact (hz.2 (hv (h U hu))).elim

/-- Duplicating the selected point preserves and reflects the intermediate property. -/
theorem half_singlePoint_iff : Space .half (SinglePointBlowUp X) ↔ Space .half X := by
  refine ⟨fun _ ↦ of_embedding SinglePointBlowUp.isEmbedding_of, ?_⟩
  apply half_finite_copies SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_of
  apply Set.Subsingleton.finite
  rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩
  cases z with
  | of x => exact (hz (mem_range_self x)).elim
  | dup h =>
    cases w with
    | of x => exact (hw (mem_range_self x)).elim
    | dup h' => rfl

/-- The same holds for an arbitrary set of copies of the selected point. -/
theorem half_singlePointBy_iff : Space .half (SinglePointBlowUpBy X I) ↔ Space .half X := by
  refine ⟨fun _ ↦ of_embedding (SinglePointBlowUpBy.isEmbedding_of (I := I)), ?_⟩
  apply half_finite_copies SinglePointBlowUpBy.isInducing_retract SinglePointBlowUpBy.retract_of
  apply Set.Subsingleton.finite
  rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩
  cases z with
  | of x => exact (hz (mem_range_self x)).elim
  | dup h i =>
    cases w with
    | of x => exact (hw (mem_range_self x)).elim
    | dup h' j => rfl

/-- A finite indiscrete factor preserves the intermediate property. -/
theorem half_double (h : Space .half X) : Space .half (IndiscreteDouble X) :=
  half_prod_of_no_sequence h CompactHausdorff.finite_not_hasNontrivialConvergentSequence

/-- Duplicating one specified point preserves and reflects all α-properties. -/
theorem pointBlowUp_iff (p : X) : Space k (PointBlowUp X p) ↔ Space k X := by
  have hs : SameOpens (PointBlowUp.retract (p := p)) PointBlowUp.of :=
    ⟨PointBlowUp.continuous_retract, PointBlowUp.continuous_of,
      fun _ _ ↦ rfl, fun _ ↦ PointBlowUp.preimage_retract_of_isOpen⟩
  have he := space_iff (k := k) hs.quotientHomeomorph
  open KolmogorovQuotient in
    cases k with
    | one => exact alphaOne_iff.symm.trans (he.trans alphaOne_iff)
    | two => exact alphaTwo_iff.symm.trans (he.trans alphaTwo_iff)
    | three => exact alphaThree_iff.symm.trans (he.trans alphaThree_iff)
    | four => exact alphaFour_iff.symm.trans (he.trans alphaFour_iff)
    | half =>
      refine ⟨fun _ ↦ of_embedding (PointBlowUp.isEmbedding_of (p := p)), ?_⟩
      apply half_finite_copies PointBlowUp.isInducing_retract PointBlowUp.retract_of
      refine (finite_singleton p).subset ?_
      rintro _ ⟨z, hz, rfl⟩
      cases z with
      | of x => exact (hz (mem_range_self x)).elim
      | dup => rfl

/-- Each α-property follows from the first. -/
theorem of_one (h : Space .one X) : Space k X := by
  cases k with
  | one => exact h
  | half => exact one_half h
  | two => exact one_two h
  | three => exact two_three (one_two h)
  | four => exact three_four (two_three (one_two h))

open ClosedPointWedge

/-- Attaching the tail and doubling its free endpoint leaves the α-properties unchanged. -/
theorem tail_iff [hx : HasClosedPoint X] :
    Space k (IndiscreteTailBlowUp X) ↔ Space k X :=
  (space_iff IndiscreteTailBlowUp.equivBlowUp).trans ((pointBlowUp_iff _).trans
    ((wedgeAt_all (isClosed_canonicalBasepoint hx) isClosed_singleton).trans
      (and_iff_left (of_one firstCountable))))

/-- Attaching the loop and doubling its antipode leaves the α-properties unchanged. -/
theorem loop_iff [hx : HasClosedPoint X] :
    Space k (IndiscreteLoopBlowUp X) ↔ Space k X :=
  (space_iff IndiscreteLoopBlowUp.equivBlowUp).trans ((pointBlowUp_iff _).trans
    ((wedgeAt_all (isClosed_canonicalBasepoint hx) isClosed_singleton).trans
      (and_iff_left (of_one firstCountable))))

end TopologyByExample.Alpha
