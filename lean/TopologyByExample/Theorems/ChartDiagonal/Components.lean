/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import all TopologyByExample.Theorems.CompactHausdorffClassicalTheorems

/-!
# Bounding the size of connected components

Given first countability, Hausdorffness and small neighbourhoods,
close up a point under both sequential limits and one chosen
neighbourhood of each point. This requires only the countable
ordinals, and the result is a small clopen neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open Cardinal TopologicalSpace CompactHausdorff

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] [FirstCountableTopology X]

omit [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] in
private theorem small_union {ι : Type} (f : ι → Set X)
    (hi : Cardinal.lift.{u, 0} #ι ≤ 𝔠) (hf : ∀ i, #(f i) ≤ 𝔠) : #(⋃ i, f i) ≤ 𝔠 :=
  (mk_iUnion_le_lift_mul_zero f hf).trans
    ((mul_le_mul' hi le_rfl).trans_eq continuum_mul_self)

/-- Local cardinality at most the continuum gives clopen neighbourhoods
of cardinality at most the continuum in a first-countable Hausdorff space. -/
theorem small_clopen (h : ∀ x : X, ∃ U ∈ 𝓝 x, #U ≤ 𝔠) (x : X) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ #U ≤ 𝔠 := by
  choose V hv hc using h
  let F : OmegaOne → Set X := WellFounded.fix wellFounded_lt fun i H ↦
    ⋃ y : closure ({x} ∪ ⋃ j : Iio i, H j j.property), V y
  let A (i : OmegaOne) := {x} ∪ ⋃ j : Iio i, F j
  have eq (i : OmegaOne) : F i = ⋃ y : closure (A i), V y := by
    unfold F
    rw [WellFounded.fix_eq]
  have hc' (i : OmegaOne) : #(F i) ≤ 𝔠 := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hi : Cardinal.lift.{u, 0} #(Iio i) ≤ 𝔠 :=
        (Cardinal.lift_le.{u, 0}.mpr (mk_set_le _)).trans lift_mk_omegaOne_le_continuum
      have ha : #(A i) ≤ 𝔠 :=
        (mk_union_le _ _).trans ((add_le_add
          (show #({x} : Set X) ≤ 𝔠 from by
            rw [mk_singleton]
            exact one_le_aleph0.trans aleph0_lt_continuum.le)
          (small_union _ hi fun j ↦ ih j j.property)).trans_eq continuum_add_self)
      rw [eq]
      exact (mk_iUnion_le_mul (fun y : closure (A i) ↦ V y) (fun y ↦ hc y)).trans
        ((mul_le_mul' (mk_closure_le_continuum ha) le_rfl).trans_eq continuum_mul_self)
  let U := ⋃ i, F i
  have hm {i : OmegaOne} {y : X} (hy : y ∈ closure (A i)) : V y ⊆ U := by
    refine Subset.trans ?_ (subset_iUnion F i)
    rw [eq]
    exact subset_iUnion (fun z : closure (A i) ↦ V z) ⟨y, hy⟩
  have ho : IsOpen U := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact mem_of_superset (hv y) (hm (i := Order.succ i) (subset_closure
      (Or.inr (mem_iUnion.mpr ⟨⟨i, Order.lt_succ i⟩, hi⟩))))
  have hd : IsClosed U := by
    refine closure_subset_iff_isClosed.mp fun y hy ↦ ?_
    obtain ⟨a, ha, ht⟩ := mem_closure_iff_seq_limit.mp hy
    choose i hi using fun n ↦ mem_iUnion.mp (ha n)
    obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
    have hl (n : ℕ) : i n < Order.succ j := (hj ⟨n, rfl⟩).trans_lt (Order.lt_succ j)
    exact hm (i := Order.succ j) (mem_closure_iff_seq_limit.mpr
      ⟨a, fun n ↦ Or.inr (mem_iUnion.mpr ⟨⟨i n, hl n⟩, hi n⟩), ht⟩)
      (mem_of_mem_nhds (hv y))
  exact ⟨U, ⟨hd, ho⟩, hm (i := ⊥) (subset_closure (Or.inl rfl)) (mem_of_mem_nhds (hv x)),
    small_union F lift_mk_omegaOne_le_continuum hc'⟩

/-- In particular every connected component is small. -/
theorem component_card (h : ∀ x : X, ∃ U ∈ 𝓝 x, #U ≤ 𝔠) (x : X) :
    #(connectedComponent x) ≤ 𝔠 := by
  obtain ⟨U, hu, hx, hc⟩ := small_clopen h x
  exact (mk_le_mk_of_subset (hu.connectedComponent_subset hx)).trans hc

/-- Compact neighbourhoods suffice by Arhangel'skiĭ's theorem. -/
theorem compact_component_card [WeaklyLocallyCompactSpace X] (x : X) :
    #(connectedComponent x) ≤ 𝔠 := by
  apply component_card _ x
  intro y
  obtain ⟨K, hk, hy⟩ := exists_compact_mem_nhds y
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact ⟨K, hy, arhangelskii_firstCountable_compact_t2⟩

/-- First-countable, weakly locally compact connected Hausdorff spaces have
cardinality at most the continuum. -/
theorem connected_card [WeaklyLocallyCompactSpace X] [PreconnectedSpace X] : #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with he | hn
  · simp
  obtain ⟨x⟩ := hn
  simpa using compact_component_card x

end TopologyByExample.ChartDiagonal
