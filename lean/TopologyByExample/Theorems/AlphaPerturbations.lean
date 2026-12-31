/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Disjoint families from a convergent parameter

The perturbation argument of Tsaban and Zdomskyy for groups works with a
continuous family of maps having a continuously varying left inverse.
The source and target may differ. This also deals with a product whose
second factor contains an injective convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

-- Encode a copy of each point of the first n + 1 sets at level n.
private theorem copies (x : X) (s : ℕ → Set X)
    (hs : ∀ i, (s i).Countable ∧ (s i).Infinite ∧ Converges x (s i)) :
    ∃ (z : ℕ → X) (R : ℕ → Set ℕ), Pairwise (Disjoint on R) ∧
      (∀ n, InjOn z (R n)) ∧ (∀ n, z '' R n = ⋃ i ≤ n, s i) ∧
      ∀ n, Converges x (z '' R n) := by
  let D := ⋃ i, s i
  have : Countable D := (countable_iUnion fun i ↦ (hs i).1).to_subtype
  have : Infinite D := ((hs 0).2.1.mono (subset_iUnion s 0)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ ℕ × D) := nonempty_equiv_of_countable
  let z (k : ℕ) : X := (e k).2
  let R (n : ℕ) := {k | (e k).1 = n ∧ z k ∈ ⋃ i ≤ n, s i}
  have he (n : ℕ) : z '' R n = ⋃ i ≤ n, s i := by
    refine Subset.antisymm (image_subset_iff.mpr fun k hk ↦ hk.2) ?_
    intro y hy
    have hyD : y ∈ D := by
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hy
      exact mem_iUnion.mpr ⟨i, hi⟩
    refine ⟨e.symm (n, ⟨y, hyD⟩), ?_, ?_⟩
    · simp only [R, mem_ofPred_eq, z, e.apply_symm_apply, true_and, hy]
    · exact congrArg (fun a : ℕ × D ↦ a.2.val) (e.apply_symm_apply _)
  refine ⟨z, R, fun i j hij ↦ disjoint_left.mpr fun _ hi hj ↦
    hij (hi.1.symm.trans hj.1), ?_, he, ?_⟩
  · intro n k hk l hl h
    exact e.injective (Prod.ext (hk.1.trans hl.1.symm) (Subtype.ext h))
  intro n U hu
  rw [he]
  simp only [iUnion_sdiff]
  exact (finite_le_nat n).biUnion fun i _ ↦ (hs i).2.2 U hu

/-- A continuous perturbation with continuous recovery turns disjoint
amalgamation in the target into full amalgamation in the source. -/
theorem one_of_perturbation (h : Space .half Z) (f : X × Y → Z) (r : Z × Y → X)
    (hf : Continuous f) (hr : Continuous r) (he : ∀ a b, r (f (a, b), b) = a)
    {t : ℕ → Y} {y : Y} (ht : Tendsto t atTop (𝓝 y))
    (hi : ∀ a, Injective fun k ↦ f (a, t k)) : Space .one X := by
  constructor
  intro x s hs _
  obtain ⟨z, R, hd, hz, heq, hc⟩ := copies x s hs
  obtain ⟨w, hw, hm⟩ := choose_distinct
    (fun k ↦ (fun j ↦ f (z k, t j)) '' Ici k)
    (fun k ↦ (Ici_infinite k).image (hi _).injOn)
  choose j hj hjw using hm
  have ht' : Tendsto (t ∘ j) cofinite (𝓝 y) := by
    rw [Nat.cofinite_eq_atTop]
    exact ht.comp (tendsto_atTop_mono (fun k ↦ show k ≤ j k from hj k) tendsto_id)
  have conv (n : ℕ) : Converges (f (x, y)) (w '' R n) := by
    intro W hW
    obtain ⟨U, hu, V, hv, hsub⟩ :=
      mem_nhds_prod_iff.mp (hf.continuousAt.preimage_mem_nhds hW)
    have hfin : {k | t (j k) ∉ V}.Finite := mem_cofinite.mp (ht' hv)
    have hbad : (R n \ z ⁻¹' U).Finite :=
      Set.Finite.of_injOn (f := z) (t := z '' R n \ U)
        (fun _ hk ↦ ⟨mem_image_of_mem _ hk.1, hk.2⟩)
        ((hz n).mono sdiff_subset) (hc n U hu)
    refine ((hbad.union hfin).image w).subset ?_
    rintro _ ⟨⟨k, hk, rfl⟩, hn⟩
    refine ⟨k, or_iff_not_imp_right.mpr fun hv' ↦ ⟨hk, fun hu' ↦ hn ?_⟩, rfl⟩
    rw [← hjw]
    exact hsub (show (z k, t (j k)) ∈ U ×ˢ V from ⟨hu', not_not.mp hv'⟩)
  have sub (i n : ℕ) (hin : i ≤ n) : s i ⊆ z '' R n := by
    rw [heq]
    exact fun _ hy ↦ mem_iUnion₂.mpr ⟨i, hin, hy⟩
  have inf (n : ℕ) : (R n).Infinite := .of_image z ((hs n).2.1.mono (sub n n le_rfl))
  obtain ⟨A, -, -, -, hA, hit⟩ := h.out (f (x, y)) (fun n ↦ w '' R n)
    (fun n ↦ ⟨(to_countable _).image _, (inf n).image hw.injOn, conv n⟩)
    (fun _ _ _ hne ↦ disjoint_image_of_injective hw (hd hne))
  let B := (⋃ i, s i) ∩ z '' (w ⁻¹' A)
  have large (i : ℕ) : (s i \ B).Finite := by
    change {n | (w '' R n \ A).Finite}.Infinite at hit
    obtain ⟨n, hn, hin⟩ := hit.exists_notMem_finite (finite_Iio i)
    refine (((show (w '' R n \ A).Finite from hn).preimage hw.injOn).image z).subset ?_
    rintro b ⟨hb, hb'⟩
    obtain ⟨k, hk, rfl⟩ := sub i n (not_lt.mp hin) hb
    exact ⟨k, ⟨mem_image_of_mem _ hk, fun h ↦ hb' ⟨mem_iUnion.mpr ⟨i, hb⟩, k, h, rfl⟩⟩, rfl⟩
  refine ⟨B, inter_subset_left, (countable_iUnion fun i ↦ (hs i).1).mono inter_subset_left,
    ((hs 0).2.1.sdiff (large 0)).mono (fun y (h : y ∈ s 0 \ (s 0 \ B)) ↦
      by_contra fun hn ↦ h.2 ⟨h.1, hn⟩),
    ?_, large⟩
  intro U hu
  have hr' : r ⁻¹' U ∈ 𝓝 (f (x, y), y) :=
    hr.continuousAt.preimage_mem_nhds (by rwa [he])
  obtain ⟨W, hw', V, hv, hsub⟩ := mem_nhds_prod_iff.mp hr'
  have hfin : {k | t (j k) ∉ V}.Finite := mem_cofinite.mp (ht' hv)
  refine ((((hA W hw').preimage hw.injOn).union hfin).image z).subset ?_
  rintro _ ⟨⟨-, k, hk, rfl⟩, hn⟩
  refine ⟨k, or_iff_not_imp_right.mpr fun hv' ↦ ⟨hk, fun hwk ↦ hn ?_⟩, rfl⟩
  have hh : r (w k, t (j k)) ∈ U :=
    hsub (show (w k, t (j k)) ∈ W ×ˢ V from ⟨hwk, not_not.mp hv'⟩)
  rwa [← hjw, he] at hh

/-- In any topological group, α₁.₅ implies α₁. -/
theorem one_of_group [AdmitsTopologicalGroupStructure X] (h : Space .half X) :
    Space .one X := by
  by_cases hs : HasNontrivialConvergentSequence X
  · obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
    obtain ⟨t, y, hi, ht⟩ := hs.out
    exact one_of_perturbation h (fun p : X × X ↦ p.1 * p.2) (fun p ↦ p.1 / p.2)
      (continuous_fst.mul continuous_snd) (continuous_fst.div' continuous_snd)
      mul_div_cancel_right ht (fun _ _ _ h ↦ hi (mul_left_cancel h))
  exact of_no_sequence hs

/-- A convergent sequence of distinct parameters makes α₁.₅ in a product
force α₁ in the opposite factor. -/
theorem one_of_half_prod (h : Space .half (X × Y)) (hs : HasNontrivialConvergentSequence Y) :
    Space .one X := by
  obtain ⟨t, y, hi, ht⟩ := hs.out
  exact one_of_perturbation h id (fun p ↦ p.1.1) continuous_id
    (continuous_fst.comp continuous_fst) (fun _ _ ↦ rfl) ht
    (fun _ _ _ he ↦ hi (congrArg Prod.snd he))

end TopologyByExample.Alpha
