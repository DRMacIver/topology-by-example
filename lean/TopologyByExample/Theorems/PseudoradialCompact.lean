/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Theorems.RadialMore

/-!
# Compact coherence of σ-compact pseudoradial spaces

A transfinite sequence in a compactly closed set that converges outside it
eventually avoids each compact set. A countable compact cover then gives a
cofinal ordinary sequence, contradicting compactness of a convergent sequence
with its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.RadialMore.Pseudo

/-- In a σ-compact pseudoradial space the compact subspace tests detect closed sets. -/
theorem coherent_of_sigmaCompact {X : Type*} [TopologicalSpace X] [Pseudo X]
    [SigmaCompactSpace X] : CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A ha ↦ Pseudo.out A ?_
  intro S _ _ _ hs x ht
  by_contra hx
  have escape (K : Set X) (hK : IsCompact K) : ∃ i : S, ∀ j ≥ i, j.val ∉ K := by
    obtain ⟨C, hc, he⟩ := isClosed_induced_iff.mp (ha _ (hK.insert x))
    have agree (z : X) (hz : z ∈ insert x K) : z ∈ C ↔ z ∈ A :=
      Set.ext_iff.mp he ⟨z, hz⟩
    have hn : x ∉ C := fun h ↦ hx ((agree x (mem_insert x K)).mp h)
    obtain ⟨i, hi⟩ := eventually_atTop.mp (ht (hc.isOpen_compl.mem_nhds hn))
    exact ⟨i, fun j hj hjK ↦ hi j hj
      ((agree j.val (mem_insert_of_mem x hjK)).mpr (hs j.property))⟩
  choose k hk using fun n ↦ escape _ (isCompact_compactCovering X n)
  have hcof : Tendsto k atTop atTop := by
    refine tendsto_atTop.mpr fun i ↦ ?_
    obtain ⟨n, hn⟩ := exists_mem_compactCovering i.val
    exact (eventually_ge_atTop n).mono fun m hm ↦
      le_of_not_gt fun h ↦ hk m i h.le (compactCovering_subset X hm hn)
  obtain ⟨i, hi⟩ := escape _ (ht.comp hcof).isCompact_insert_range
  obtain ⟨n, hn⟩ := (hcof.eventually (eventually_ge_atTop i)).exists
  exact hi (k n) hn (mem_insert_of_mem x (mem_range_self n))

end TopologyByExample.RadialMore.Pseudo
