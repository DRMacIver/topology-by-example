/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.PracompactnessProducts
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.ClosureCoverImages
import Mathlib.Tactic.TypeStar

/-!
# Products with a weakly compact-bounded factor

A sequence of nonempty open sets in a product has a subsequence
meeting a subproduct with compact second factor. This reduces three
product questions to the compact case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace WeaklyCompactBoundedSpace

/-- Passing to a subproduct with compact second factor preserves nonemptiness
of infinitely many of the open sets. -/
theorem restrict (h : WeaklyCompactBoundedSpace Y) {W : ℕ → Set (X × Y)}
    (ho : ∀ n, IsOpen (W n)) (hn : ∀ n, (W n).Nonempty) :
    ∃ K : Set Y, IsCompact K ∧ ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ n, ((fun z : X × K ↦ (z.1, z.2.val)) ⁻¹' W (φ n)).Nonempty := by
  obtain ⟨K, hk, hm⟩ := h (fun n ↦ Prod.snd '' W n)
    (fun n ↦ isOpenMap_snd _ (ho n)) (fun n ↦ (hn n).image _)
  obtain ⟨φ, hφ, hi⟩ := extraction_of_frequently_atTop hm
  refine ⟨K, hk, φ, hφ, fun n ↦ ?_⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, hy⟩ := hi n
  exact ⟨(z.1, ⟨z.2, hy⟩), hz⟩

/-- A weakly compact-bounded factor preserves feeble compactness in products. -/
theorem prod_feeblyCompact (hx : FeeblyCompactSpace X) (hy : WeaklyCompactBoundedSpace Y) :
    FeeblyCompactSpace (X × Y) := by
  intro W ho hn
  obtain ⟨K, hk, φ, hφ, hm⟩ := hy.restrict ho hn
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let f (z : X × K) := (z.1, z.2.val)
  have hf : Continuous f := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  have h : FeeblyCompactSpace (X × K) := hx.prod_quasiHClosed QuasiHClosedSpace.of_compact
  obtain ⟨x, h⟩ := h _ (fun n ↦ (ho (φ n)).preimage hf) hm
  refine ⟨f x, fun V hv ↦ hφ.tendsto_atTop.frequently ?_⟩
  exact (h _ (hf.continuousAt.preimage_mem_nhds hv)).mono fun n ⟨z, hz, h⟩ ↦ ⟨f z, hz, h⟩

/-- A weakly compact-bounded factor preserves selective pseudocompactness. -/
theorem prod_selectivelyPseudocompact (hx : SelectivelyPseudocompactSpace X)
    (hy : WeaklyCompactBoundedSpace Y) : SelectivelyPseudocompactSpace (X × Y) := by
  intro W ho hn
  obtain ⟨K, hk, φ, hφ, hm⟩ := hy.restrict ho hn
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let f (z : X × K) := (z.1, z.2.val)
  have hf : Continuous f := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  have h : SelectivelyPseudocompactSpace (X × K) :=
    hx.prod_totally (TotallyCountablyCompactSpace.of_omegaBounded fun _ _ ↦
      isClosed_closure.isCompact)
  obtain ⟨v, hv, x, hs⟩ := h _ (fun n ↦ (ho (φ n)).preimage hf) hm
  obtain ⟨u, hu, he⟩ := SelectivelySequentiallyPseudocompactSpace.extend_choice
    (v := f ∘ v) hn hφ hv
  refine ⟨u, hu, f x, .of_comp hφ.tendsto_atTop ?_⟩
  rw [he]
  exact hs.continuousAt_comp hf.continuousAt

/-- A weakly compact-bounded factor preserves pseudocompactness without separation. -/
theorem prod_pseudocompact (hx : PseudocompactSpace X) (hy : WeaklyCompactBoundedSpace Y) :
    PseudocompactSpace (X × Y) := by
  refine ⟨fun f ↦ ?_⟩
  have hb : BddAbove (range fun z ↦ |f z|) := by
    by_contra he
    let W (n : ℕ) := {z | (n : ℝ) < |f z|}
    have ho (n) : IsOpen (W n) := isOpen_lt continuous_const f.continuous.abs
    have hn (n) : (W n).Nonempty := by
      by_contra hem
      apply he
      refine ⟨n, ?_⟩
      rintro _ ⟨z, rfl⟩
      exact le_of_not_gt fun h ↦ hem ⟨z, h⟩
    obtain ⟨K, hk, φ, hφ, hm⟩ := hy.restrict ho hn
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : PseudocompactSpace (X × K) := PseudocompactSpace.prod_of_compactSpace
    let g : C(X × K, ℝ) := ⟨fun z ↦ |f (z.1, z.2.val)|,
      (f.continuous.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).abs⟩
    obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range g
    obtain ⟨n, hn⟩ := exists_nat_gt M
    obtain ⟨z, hz⟩ := hm n
    have hz' : (φ n : ℝ) < g z := hz
    exact (lt_irrefl M) ((hn.trans_le (Nat.cast_le.mpr (hφ.id_le n))).trans
      (hz'.trans_le (hM (mem_range_self z))))
  obtain ⟨M, hM⟩ := hb
  constructor
  · refine ⟨M, ?_⟩
    rintro _ ⟨z, rfl⟩
    exact (le_abs_self _).trans (hM (mem_range_self z))
  · refine ⟨-M, ?_⟩
    rintro _ ⟨z, rfl⟩
    exact (abs_le.mp (hM (mem_range_self z))).1

end WeaklyCompactBoundedSpace

end TopologyByExample
