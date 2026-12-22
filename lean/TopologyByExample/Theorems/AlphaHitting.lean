/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.HittingPrinciples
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

variable {X : Type} [TopologicalSpace X]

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

private theorem one_of_small (u : TopologicalSpace ℕ) (hp : SmallHitting)
    (hb : aleph 1 < boundingNumber) (h : @Space .two ℕ u) : @Space .one ℕ u := by
  let : TopologicalSpace ℕ := u
  classical
  constructor
  intro x s hs _
  obtain ⟨G, hg, hc, ht⟩ := hp (admissible x s)
    (fun _ hB ↦ hB.1) (hitting_of_two h x s hs)
  choose V hv hfin using fun B : G ↦ (hg B.property).2
  choose b hbnd using fun (B : G) (n : ℕ) ↦ (hfin B n).bddAbove
  obtain ⟨g, hg'⟩ := isEventuallyBounded_of_cardinal_lt (F := range b)
    (mk_range_le.trans_lt (hc.trans_lt hb))
  let W := ⋃ n, s n \ Iic (g n)
  have hall (n : ℕ) : (s n \ W).Finite := by
    refine (finite_Iic (g n)).subset fun y hy ↦ ?_
    exact by_contra fun he ↦ hy.2 (mem_iUnion.mpr ⟨n, hy.1, he⟩)
  refine ⟨W, iUnion_mono fun _ ↦ sdiff_subset, to_countable _, ?_, ?_, hall⟩
  · intro hf
    apply (hs 0).2.1
    refine ((hall 0).union hf).subset fun y hy ↦ ?_
    by_cases hw : y ∈ W
    · exact Or.inr hw
    exact Or.inl ⟨hy, hw⟩
  intro U hu
  by_contra hinf
  obtain ⟨B, hB, hit⟩ := ht (fun _ ↦ W \ U) (fun _ ↦ hinf)
  let a : G := ⟨B, hB⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hg' (b a) (mem_range_self a))
  have hf := (finite_Iio N).biUnion (t := fun n ↦ s n \ U) fun n _ ↦ (hs n).2.2 _ hu
  refine (hit 0) (((hv a U hu).union hf).subset ?_)
  rintro y ⟨⟨hy, hyU⟩, hyB⟩
  obtain ⟨n, hys, hy'⟩ := mem_iUnion.mp hy
  by_cases hn : n < N
  · exact Or.inr (mem_iUnion₂.mpr ⟨n, hn, hys, hyU⟩)
  refine Or.inl ⟨?_, hyU⟩
  by_contra he
  exact hy' (show y ≤ g n from le_trans
    (hbnd a n ⟨⟨hys, hyB⟩, he⟩) (hN n (le_of_not_gt hn)))

/-- Under the small ω-hitting family principle and a large bounding number,
every α₂ space is α₁. Only the union of the given sets and the limit point
need to be enumerated. -/
theorem one_of_two_of_smallHitting {Y : Type*} [t : TopologicalSpace Y]
    (hp : SmallHitting) (hb : ¬ boundingNumber = aleph 1) (h : Space .two Y) :
    Space .one Y := by
  constructor
  intro x s hs _
  let D := insert x (⋃ n, s n)
  have : Countable D := ((countable_iUnion fun n ↦ (hs n).1).insert x).to_subtype
  have : Infinite D := ((hs 0).2.1.mono
    ((subset_iUnion s 0).trans (subset_insert x _))).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let f : ℕ → Y := fun i ↦ (e i).val
  let u : TopologicalSpace ℕ := TopologicalSpace.induced f t
  have hf : IsEmbedding f := ⟨⟨rfl⟩, Subtype.val_injective.comp e.injective⟩
  let y := e.symm ⟨x, mem_insert _ _⟩
  have hy : f y = x := congrArg Subtype.val (e.apply_symm_apply _)
  let v (n) := f ⁻¹' s n
  have he (n) : f '' v n = s n := by
    apply image_preimage_eq_of_subset
    intro z hz
    let w : D := ⟨z, Or.inr (mem_iUnion.mpr ⟨n, hz⟩)⟩
    exact ⟨e.symm w, congrArg Subtype.val (e.apply_symm_apply _)⟩
  have hv (n) : (v n).Countable ∧ (v n).Infinite ∧ Converges y (v n) := by
    refine ⟨to_countable _, .of_image f (by rw [he]; exact (hs n).2.1), ?_⟩
    intro U hu
    rw [hf.isInducing.nhds_eq_comap, hy] at hu
    obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
    exact (((hs n).2.2 V hv).preimage hf.injective.injOn).subset fun z hz ↦
      ⟨hz.1, fun h ↦ hz.2 (hvu h)⟩
  have h1 := one_of_small u hp (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb))
    (of_embedding (h := h) hf)
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h1.out y v hv (by intro e; contradiction)
  refine ⟨f '' A, ?_, hc.image f, hi.image hf.injective.injOn, ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha hz)
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro U hu
    rw [← hy] at hu
    refine ((ht _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hz'⟩
    exact ⟨z, ⟨hz, hz'⟩, rfl⟩
  intro n
  rw [← he n, ← image_sdiff hf.injective]
  exact (hk n).image f

/-- Dow's implication under the two Laver principles. -/
theorem one_of_two_of_laver {Y : Type*} [TopologicalSpace Y] (hp : LaverPrinciples)
    (h : Space .two Y) : Space .one Y :=
  one_of_two_of_smallHitting hp.1 hp.2 h

end TopologyByExample.Alpha
