/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.HittingPrinciples
import Mathlib.Tactic.TypeStar
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Dow's reduction from small ω-hitting families to α₁

A family of convergent sets at a point determines a family of subsets whose
intersection with each row is almost covered by one convergent set. Given α₂
this family is ω-hitting. A small subfamily lets one bound all the exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

private def admissible (x : X) (s : ℕ → Set X) : Set (Set X) :=
  {B | B.Infinite ∧ ∃ V, Converges x V ∧ ∀ n, ((s n ∩ B) \ V).Finite}

private theorem hitting_of_two (h : Space .two X) (x : X) (s : ℕ → Set X)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)) :
    OmegaHitting (admissible x s) := by
  classical
  intro A ha
  let P (i : ℕ) := ∃ n, (A i ∩ s n).Infinite
  let t (i : ℕ) := if hi : P i then A i ∩ s hi.choose else s 0
  have ht (i) : (t i).Countable ∧ (t i).Infinite ∧ Converges x (t i) := by
    unfold t
    split
    · next hi =>
        exact ⟨(hs _).1.mono inter_subset_right, hi.choose_spec, fun U hu ↦
          ((hs _).2.2 U hu).subset (sdiff_subset_sdiff inter_subset_right Subset.rfl)⟩
    · exact hs 0
  obtain ⟨V, -, -, hv, hconv, hit⟩ := h.out x t ht (by intro he; cases he)
  let D (i : ℕ) := {y ∈ A i | ¬P i ∧ ∀ n ≤ i, y ∉ s n}
  have hfin (n i : ℕ) : (s n ∩ D i).Finite := by
    by_cases hi : P i
    · exact finite_empty.subset fun _ hy ↦ (hy.2.2.1 hi).elim
    · have hf : (A i ∩ s n).Finite := not_infinite.mp fun bad ↦ hi ⟨n, bad⟩
      exact hf.subset fun _ hy ↦ ⟨hy.2.1, hy.1⟩
  refine ⟨V ∪ ⋃ i, D i, ⟨hv.mono subset_union_left, V, hconv, fun n ↦ ?_⟩, fun i ↦ ?_⟩
  · refine ((finite_Iio n).biUnion (t := fun i ↦ s n ∩ D i) fun i _ ↦ hfin n i).subset ?_
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hy.1.2.resolve_left hy.2)
    exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun hni ↦ hi.2.2 n hni hy.1.1, hy.1.1, hi⟩
  · by_cases hi : P i
    · have hsub : t i ⊆ A i := by
        unfold t
        rw [dite_eq_left hi]
        exact inter_subset_left
      exact (hit i).mono (inter_subset_inter hsub subset_union_left)
    · have hf (n) : (A i ∩ s n).Finite := not_infinite.mp fun bad ↦ hi ⟨n, bad⟩
      refine ((ha i).sdiff ((finite_Iic i).biUnion (t := fun n ↦ A i ∩ s n)
        fun n _ ↦ hf n)).mono fun y hy ↦ ?_
      exact ⟨hy.1, Or.inr (mem_iUnion.mpr ⟨i, hy.1, hi, fun n hn hny ↦
        hy.2 (mem_iUnion₂.mpr ⟨n, hn, hy.1, hny⟩)⟩)⟩

/-- Dow’s implication from hitting subfamilies of size below the bounding number. -/
theorem one_of_two_of_hittingBelowBounding {Y : Type*} [TopologicalSpace Y]
    (hp : HittingBelowBounding) (h : Space .two Y) :
    Space .one Y := by
  constructor
  intro x s hs _
  let D := ⋃ n, s n
  have hc : D.Countable := countable_iUnion fun n ↦ (hs n).1
  have : Countable D := hc.to_subtype
  have : Infinite D := ((hs 0).2.1.mono (subset_iUnion s 0)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let f : ℕ → Y := fun i ↦ (e i).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hd : D ⊆ range f := fun y hy ↦
    ⟨e.symm ⟨y, hy⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩
  let H : admissible x s → Set ℕ := fun B ↦ f ⁻¹' B.val
  have hh : OmegaHitting (range H) := by
    intro A hA
    obtain ⟨B, hB, ha⟩ := hitting_of_two h x s hs (fun i ↦ f '' A i)
      (fun i ↦ (hA i).image hf.injOn)
    refine ⟨_, ⟨⟨B, hB⟩, rfl⟩, fun i ↦ Infinite.of_image f ?_⟩
    simpa only [H, image_inter_preimage] using ha i
  obtain ⟨I, hI, F, hF⟩ :=
    selectHitting (p := fun c ↦ c < boundingNumber) hp hh
  choose V hV hfin using fun i ↦ (F i).property.2
  choose b hbound using fun i n ↦ ((hfin i n).preimage hf.injOn).bddAbove
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := range b)
    (mk_range_le.trans_lt hI)
  let W := ⋃ n, s n \ f '' Iic (g n)
  have hw : W ⊆ D := iUnion_mono fun _ ↦ sdiff_subset
  have hall (n : ℕ) : (s n \ W).Finite :=
    ((finite_Iic (g n)).image f).subset fun y hy ↦ by_contra fun h' ↦
      hy.2 (mem_iUnion.mpr ⟨n, hy.1, h'⟩)
  refine ⟨W, hw, hc.mono hw, ?_, ?_, hall⟩
  · refine ((hs 0).2.1.sdiff (hall 0)).mono ?_
    exact fun _ hy ↦ by_contra fun h' ↦ hy.2 ⟨hy.1, h'⟩
  intro U hU
  by_contra hbad
  obtain ⟨i, hi⟩ := hF _ (Infinite.preimage hbad (sdiff_subset.trans (hw.trans hd)))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg _ (mem_range_self i))
  have he := (finite_Iio N).biUnion (t := fun n ↦ s n \ U) fun n _ ↦ (hs n).2.2 U hU
  refine hi ((((hV i U hU).union he).preimage hf.injOn).subset ?_)
  intro y hy
  obtain ⟨n, hys, hyn⟩ := mem_iUnion.mp hy.1.1
  by_cases hn : n < N
  · exact Or.inr (mem_iUnion₂.mpr ⟨n, hn, hys, hy.1.2⟩)
  refine Or.inl ⟨by_contra fun h' ↦ hyn ⟨y, ?_, rfl⟩, hy.1.2⟩
  exact le_trans (hbound i n ⟨⟨hys, hy.2⟩, h'⟩) (hN n (not_lt.mp hn))

/-- Small hitting subfamilies and `ℵ₁ < 𝔟` suffice for Dow's implication. -/
theorem one_of_two_of_smallHittingSubfamilies {Y : Type*} [TopologicalSpace Y]
    (hp : SmallHittingSubfamilies) (hb : ℵ₁ < boundingNumber) (h : Space .two Y) :
    Space .one Y :=
  one_of_two_of_hittingBelowBounding (hp.hittingBelowBounding hb) h

/-- The stronger small `ω`-hitting principle also suffices. -/
theorem one_of_two_of_smallHitting {Y : Type*} [TopologicalSpace Y]
    (hp : SmallHitting) (hb : ¬ boundingNumber = aleph 1) (h : Space .two Y) :
    Space .one Y :=
  one_of_two_of_smallHittingSubfamilies hp.smallHittingSubfamilies
    (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb)) h

/-- Dow's implication under the two Laver principles. -/
theorem one_of_two_of_laver {Y : Type*} [TopologicalSpace Y] (hp : LaverPrinciples)
    (h : Space .two Y) : Space .one Y :=
  one_of_two_of_smallHitting hp.1 hp.2 h

end TopologyByExample.Alpha
