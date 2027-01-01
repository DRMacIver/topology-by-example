/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialOrderTwoCover
public import TopologyByExample.Theorems.EscapeCover
import all TopologyByExample.Theorems.EscapeCover

/-!
# Covers tested on a countable family of compact parameter spaces

A point-countable refinement gives countably many neighbourhoods covering
the closure of the images. Countable metacompactness supplies a point-finite
refinement. After shrinking we only need openness on each parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X] [CountablyMetacompactSpace X]

private theorem point_finite (W : ℕ → Set X) (ho : ∀ i, IsOpen (W i))
    (hc : (⋃ i, W i) = univ) :
    ∃ B : ℕ → Set X, (∀ i, IsOpen (B i)) ∧ (∀ i, B i ⊆ W i) ∧ (∀ x, ∃ i, x ∈ B i) ∧
      ∀ x, ∃ i, x ∉ tail B i := by
  obtain ⟨V, hv, hc', hf, hs⟩ := CountablyMetacompactSpace.pointFinite_refinement (range W)
    (countable_range W) (forall_mem_range.mpr ho) (by rw [sUnion_range, hc])
  have sub (v : V) : ∃ i, v.val ⊆ W i := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hs v v.property
    exact ⟨i, h⟩
  choose r hr using sub
  let B (i : ℕ) := ⋃ v : V, ⋃ _ : r v = i, v.val
  refine ⟨B, fun _ ↦ isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ hv v v.property,
    fun _ ↦ iUnion₂_subset fun v he ↦ he ▸ hr v, ?_, ?_⟩
  · intro x
    obtain ⟨v, h, hx⟩ := mem_sUnion.mp (hc'.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    exact ⟨r ⟨v, h⟩, mem_iUnion₂.mpr ⟨⟨v, h⟩, rfl, hx⟩⟩
  intro x
  obtain ⟨m, hm⟩ := ((hf x).image r).bddAbove
  refine ⟨m + 1, ?_⟩
  rintro ⟨i, hi, hxi⟩
  obtain ⟨v, rfl, hv'⟩ := mem_iUnion₂.mp hxi
  exact Nat.not_lt_of_ge (hm ⟨v, hv', rfl⟩) hi

variable [MetaLindelofSpace X] [DimAtMostOneSpace X]
  {A M : Type*} [TopologicalSpace A] [Countable A] [Nonempty A]
  [TopologicalSpace M] [CompactSpace M] [SecondCountableTopology M]

private theorem family_shrinking {W : ℕ → Set X} (ho : ∀ i, IsOpen (W i))
    (hc : (⋃ i, W i) = univ) {f : A × M → X} (hf : Continuous f) :
    ∃ V : ℕ → Set X, (∀ i, V i ⊆ W i) ∧ (∀ x, ∃ i, x ∈ V i) ∧
      (∀ x i j l, x ∈ V i → x ∈ V j → x ∈ V l → i = j ∨ i = l ∨ j = l) ∧
      ∀ i a, IsOpen ((fun t ↦ f (a, t)) ⁻¹' V i) := by
  obtain ⟨e, he⟩ := exists_surjective_nat A
  let g (n : ℕ) (z : Fin n × M) := f (e z.1.val, z.2)
  have hg (n : ℕ) : Continuous (g n) :=
    continuous_prod_of_discrete_left.mpr fun i ↦
      hf.comp (show Continuous (fun x : M ↦ (e i.val, x)) from
        continuous_const.prodMk continuous_id)
  let K (n : ℕ) := range (g n)
  have h0 : K 0 = ∅ := eq_empty_of_forall_notMem fun _ ⟨z, _⟩ ↦ Fin.elim0 z.1
  have hm : Monotone K := by
    rintro m n h _ ⟨⟨i, x⟩, rfl⟩
    exact ⟨(i.castLE h, x), rfl⟩
  have hb (n : ℕ) : BoundedCore (K n) :=
    fun _ hd hc he ↦ bounded_core_of_sequential_image
      isCompact_closure_singleton_of_meta_countablyMetacompact hd hc he (hg n)
  obtain ⟨B, hb', hs, hc', hf'⟩ := point_finite W ho hc
  obtain ⟨V, hv, hcov, hord, hr⟩ := sequential_shrinking hb' hc' hf' h0 hm
    (fun n ↦ isCompact_range (hg n)) hb
  refine ⟨V, fun i ↦ (hv i).trans (hs i), hcov, hord, ?_⟩
  intro i a
  obtain ⟨m, rfl⟩ := he a
  obtain ⟨O, hO, h⟩ := hr (m + 1) i
  have heq : (fun t ↦ f (e m, t)) ⁻¹' V i = (fun t ↦ f (e m, t)) ⁻¹' O :=
    Set.ext fun t ↦ h _ ⟨(⟨m, Nat.lt_succ_self _⟩, t), rfl⟩
  rw [heq]
  exact hO.preimage (hf.comp (continuous_const.prodMk continuous_id))

/-- Refine a neighbourhood assignment with multiplicity at most two on
a countable family of compact second countable images, using sets whose
inverse images on every member are open. -/
theorem family_cover [DiscreteTopology A] [Nonempty M] {f : A × M → X} (hf : Continuous f)
    (W : X → Set X) (ho : ∀ x, IsOpen (W x)) (hw : ∀ x, x ∈ W x) :
    ∃ (U : ℕ → Set X) (r : ℕ → X), (∀ i a, IsOpen ((fun t ↦ f (a, t)) ⁻¹' U i)) ∧
      (∀ i, U i ⊆ W (r i)) ∧ (∀ z, ∃ i, f z ∈ U i) ∧
      ∀ x i j l, x ∈ U i → x ∈ U j → x ∈ U l → i = j ∨ i = l ∨ j = l := by
  obtain ⟨S, hs, hc⟩ := Escape.cover_indices hf W ho hw
  obtain ⟨z⟩ := (inferInstance : Nonempty (A × M))
  obtain ⟨a, ha, -⟩ := hc _ (subset_closure (mem_range_self z))
  obtain ⟨r, rfl⟩ := hs.exists_eq_range ⟨a, ha⟩
  let B : ℕ → Set X
    | 0 => (closure (range f))ᶜ
    | n + 1 => W (r n)
  have hbo : ∀ n, IsOpen (B n)
    | 0 => isClosed_closure.isOpen_compl
    | n + 1 => ho (r n)
  have hbc : (⋃ n, B n) = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    by_cases hx : x ∈ closure (range f)
    · obtain ⟨_, ⟨n, rfl⟩, h⟩ := hc x hx
      exact ⟨n + 1, h⟩
    exact ⟨0, hx⟩
  obtain ⟨V, hv, hcov, hord, htest⟩ := family_shrinking hbo hbc hf
  refine ⟨fun i ↦ V (i + 1), r, fun i ↦ htest _, fun _ ↦ hv _, ?_, ?_⟩
  · intro y
    obtain ⟨i, hi⟩ := hcov (f y)
    cases i with
    | zero => exact (hv 0 hi (subset_closure (mem_range_self y))).elim
    | succ i => exact ⟨i, hi⟩
  intro x i j l hi hj hl
  simpa only [Nat.succ.injEq] using hord x (i + 1) (j + 1) (l + 1) hi hj hl

end TopologyByExample.TailDimension
