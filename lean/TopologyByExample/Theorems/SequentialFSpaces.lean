/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.CompactHausdorffClasses
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Tactic.TypeStar

/-!
# Sequential pseudocompactness in F-spaces

An infinite metrizable image supplies disjoint open sets. The even and odd terms
of a subsequence give disjoint cozero sets whose closures meet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.FSpace

variable {X : Type*} [TopologicalSpace X] [FSpace X]

/-- Every metrizable continuous image of a sequentially pseudocompact F-space is finite. -/
theorem finite_range {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    (h : SequentiallyPseudocompactSpace X) {f : X → Y} (hf : Continuous f) : (range f).Finite := by
  by_contra hi
  have := infinite_coe_iff.mpr (show (range f).Infinite from hi)
  let g := rangeFactorization f
  have hg : Continuous g := hf.subtype_mk _
  obtain ⟨y, V, ho, hy, hd⟩ := CompactHausdorff.exists_discrete_seq_of_infinite_t2
    (X := range f)
  have hn (n : ℕ) : (g ⁻¹' V n).Nonempty := by
    obtain ⟨x, hx⟩ := (show Surjective g from rangeFactorization_surjective) (y n)
    exact ⟨x, show g x ∈ V n by rw [hx]; exact hy n⟩
  obtain ⟨x, φ, hφ, hx⟩ := h _ (fun n ↦ (ho n).preimage hg) hn
  let W (k : ℕ) := ⋃ n, V (φ (2 * n + k))
  have hc (k : ℕ) : IsCozero (g ⁻¹' W k) := by
    have hw : IsOpen (W k) := isOpen_iUnion fun _ ↦ ho _
    exact (show IsCozero (W k) from
      isZeroSet_of_closed_perfectlyNormal hw.isClosed_compl).preimage hg
  have hm (k : ℕ) : x ∈ closure (g ⁻¹' W k) := by
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hx U hu)
    obtain ⟨z, hz, hz'⟩ := hn (2 * n + k) (by omega)
    exact ⟨z, hz, mem_iUnion.mpr ⟨n, hz'⟩⟩
  have hd' : Disjoint (W 0) (W 1) := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨m, hm⟩ := mem_iUnion.mp hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz'
    exact disjoint_left.mp (hd (hφ.injective.ne (show 2 * m + 0 ≠ 2 * n + 1 by omega))) hm hn
  obtain ⟨a, ha⟩ := cozero_repr (hc 0)
  obtain ⟨b, hb⟩ := cozero_repr (hc 1)
  have he := FSpace.out a b
  rw [ha, hb] at he
  exact disjoint_left.mp (he (hd'.preimage g)) (hm 0) (hm 1)

/-- Countably many continuous coordinates separate any countably infinite set. -/
theorem finite_of_sequential [FunctionallyHausdorffSpace X]
    (h : SequentiallyPseudocompactSpace X) : Finite X := by
  by_contra! hi
  let e := Infinite.natEmbedding X
  have sep (i j : ℕ) : ∃ f : C(X, unitInterval), i ≠ j → f (e i) ≠ f (e j) := by
    by_cases hij : i = j
    · exact ⟨0, fun hn ↦ (hn hij).elim⟩
    obtain ⟨f, ha, hb⟩ := FunctionallyHausdorffSpace.exists_continuousMap _ _
      (e.injective.ne hij)
    exact ⟨f, fun _ ↦ by rw [ha, hb]; exact zero_ne_one⟩
  choose f hf using sep
  let g (x : X) (i : ℕ × ℕ) := f i.1 i.2 x
  have hg : Continuous g := continuous_pi fun _ ↦ ContinuousMap.continuous _
  have he : Injective (g ∘ e) := by
    intro i j hij
    exact by_contra fun hne ↦ hf i j hne (congrFun hij (i, j))
  exact (infinite_range_of_injective he) ((finite_range h hg).subset (range_comp_subset_range _ _))

end TopologyByExample.FSpace
