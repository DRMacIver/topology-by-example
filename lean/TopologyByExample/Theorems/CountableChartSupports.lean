/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofChartLimit
public import TopologyByExample.Theorems.EscapeCover
public import TopologyByExample.Theorems.CompactPointClosures
import all TopologyByExample.Theorems.EscapeCover

/-!
# Covers tested on a countable family of compact parameter spaces

A point-countable refinement gives countably many neighbourhoods covering
the closure of the images. Compact point closures allow fresh charts on
the part missed by each finite stage. We only need openness on each
parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X]
  {A M : Type*} [TopologicalSpace A] [DiscreteTopology A] [Countable A] [Nonempty A]
  [TopologicalSpace M] [CompactSpace M] [SecondCountableTopology M] [Nonempty M]

private theorem lindelof_image [MetaLindelofSpace X]
    {N : Type*} [TopologicalSpace N] [SecondCountableTopology N] {f : N → X}
    (hf : Continuous f) : IsLindelof (closure (range f)) := by
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U ho hcov
  rcases (closure (range f)).eq_empty_or_nonempty with h | ⟨z, hz⟩
  · exact ⟨∅, countable_empty, h ▸ empty_subset _⟩
  obtain ⟨a, -⟩ := mem_iUnion.mp (hcov hz)
  have pick (x : X) : ∃ i, x ∈ closure (range f) → x ∈ U i := by
    by_cases hx : x ∈ closure (range f)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
      exact ⟨i, fun _ ↦ hi⟩
    exact ⟨a, fun h ↦ (hx h).elim⟩
  choose r hr using pick
  let W (x : X) := U (r x) ∪ (closure (range f))ᶜ
  have hw (x) : x ∈ W x := or_iff_not_imp_right.mpr fun h ↦ hr x (notMem_compl_iff.mp h)
  obtain ⟨S, hS, hs⟩ := Escape.cover_indices hf W
    (fun _ ↦ (ho _).union isClosed_closure.isOpen_compl) hw
  refine ⟨r '' S, hS.image r, ?_⟩
  intro x hx
  obtain ⟨y, hy, hxy⟩ := hs x hx
  exact mem_iUnion₂.mpr ⟨r y, mem_image_of_mem r hy, hxy.resolve_right fun h ↦ h hx⟩

/-- Refine a neighbourhood assignment with multiplicity at most two on
a countable family of compact second countable images, using sets whose
inverse images on every member are open. -/
theorem family_cover [MetaLindelofSpace X] [DimAtMostOneSpace X] (hp : CompactPointClosures X)
    {f : A × M → X} (hf : Continuous f)
    (W : X → Set X) (ho : ∀ x, IsOpen (W x)) (hw : ∀ x, x ∈ W x) :
    ∃ (U : ℕ → Set X) (r : ℕ → X), (∀ i a, IsOpen ((fun t ↦ f (a, t)) ⁻¹' U i)) ∧
      (∀ i, U i ⊆ W (r i)) ∧ (∀ z, ∃ i, f z ∈ U i) ∧
      ∀ x i j l, x ∈ U i → x ∈ U j → x ∈ U l → i = j ∨ i = l ∨ j = l := by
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
    fun _ hd hc he ↦ bounded_core_of_sequential_image hp hd hc he (hg n)
  have hsub (n) : K n ⊆ closure (range f) :=
    range_subset_iff.mpr fun z ↦ subset_closure (mem_range_self (e z.1.val, z.2))
  have hL := lindelof_image hf
  obtain ⟨S, hs, hc⟩ := hL.elim_countable_subcover W ho fun x _ ↦ mem_iUnion.mpr ⟨x, hw x⟩
  obtain ⟨z⟩ := (inferInstance : Nonempty (A × M))
  obtain ⟨a, ha, -⟩ := mem_iUnion₂.mp (hc (subset_closure (mem_range_self z)))
  obtain ⟨r, rfl⟩ := hs.exists_eq_range ⟨a, ha⟩
  have hw' (x) (hx : x ∈ closure (range f)) : ∃ i, x ∈ W (r i) := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp (hc hx)
    exact ⟨i, hi⟩
  obtain ⟨V, u, hv, hcov, hord, hr⟩ :=
    lindelof_refinement hp isClosed_closure hL (fun i ↦ ho (r i)) hw' h0 hm hsub
      (fun n ↦ isCompact_range (hg n)) hb
  refine ⟨V, r ∘ u, ?_, hv, ?_, hord⟩
  · intro i a
    obtain ⟨m, rfl⟩ := he a
    obtain ⟨O, hO, h⟩ := hr (m + 1) i
    have heq : (fun t ↦ f (e m, t)) ⁻¹' V i = (fun t ↦ f (e m, t)) ⁻¹' O :=
      Set.ext fun t ↦ h _ ⟨(⟨m, Nat.lt_succ_self _⟩, t), rfl⟩
    rw [heq]
    exact hO.preimage (hf.comp (continuous_const.prodMk continuous_id))
  rintro ⟨a, t⟩
  obtain ⟨m, rfl⟩ := he a
  exact hcov (m + 1) _ ⟨(⟨m, Nat.lt_succ_self _⟩, t), rfl⟩

end TopologyByExample.TailDimension
