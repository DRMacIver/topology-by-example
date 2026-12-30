/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.MengerCuts
public import TopologyByExample.Theorems.Independence.Images
public import TopologyByExample.Theorems.Independence.Neighbours
import TopologyByExample.Theorems.GridProperties

/-!
# Strong zero-dimensionality and absence of isolated points

The punctured space is strongly zero-dimensional even though the tagged
construction has infinite covering dimension. Each point of the latter can
be varied at a fresh tag of a vertex already in the support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc CoverGames

namespace Punctured

variable {E : Type} {C : Set (Finset E)} (h : IsCccComplex C)

include h in
/-- All but countably many fibres of a real function are σ-compact. A cut at
one such level supplies the required clopen separator. -/
theorem strong : StronglyZeroDimensionalSpace (Space C) := by
  refine strong_of_intermediate_menger fun k hk ↦ ?_
  obtain ⟨r, hr, he⟩ := ((exceptional_fibres h hk).dense_compl ℝ).inter_open_nonempty _
    isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  have : SigmaCompactSpace (k ⁻¹' {r}) :=
    isSigmaCompact_iff_sigmaCompactSpace.mp (not_not.mp he)
  have : SigmaRelative (k ⁻¹' {r}) := sigmaRelative_of_sigmaCompact
  exact ⟨r, hr, markov_of_sigmaRelative.strategic.selection⟩

variable [DecidableEq E]

include h in
/-- Repeating a vertex already present in a face creates no isolated points. -/
theorem crowded : ¬ HasIsolatedPoint (Space (copies C)) := by
  rintro ⟨x, hx⟩
  obtain ⟨I, hi⟩ := cylinder hx (mem_singleton x)
  obtain ⟨⟨a, m⟩, ham⟩ := x.property
  let T := (insert (a, m) I).filter fun i ↦ bits x i = true
  have hT : (a, m) ∈ T := Finset.mem_filter.mpr ⟨Finset.mem_insert_self _ _, ham⟩
  have hf : T.image Prod.fst ∈ C := x.val.property T
    fun i hi ↦ (Finset.mem_filter.mp hi).2
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (T.image Prod.snd ∪ I.image Prod.snd)
  have hsub : Prod.fst '' (T : Set (E × ℕ)) ⊆ T.image Prod.fst := by
    rintro _ ⟨i, hit, rfl⟩
    exact Finset.mem_image_of_mem _ hit
  have hsub' : Prod.fst '' insert (a, n) (T : Set (E × ℕ)) ⊆ T.image Prod.fst := by
    rintro _ ⟨i, hi, rfl⟩
    rcases hi with rfl | hit
    · exact Finset.mem_image.mpr ⟨(a, m), hT, rfl⟩
    · exact hsub (mem_image_of_mem _ hit)
  obtain ⟨y, hy⟩ := realize_finite h (show (T : Set (E × ℕ)).Nonempty from ⟨_, hT⟩) hf hsub
  obtain ⟨z, hz⟩ := realize_finite h (insert_nonempty (a, n) _) hf hsub'
  have hye (i) (him : i ∈ I) : bits y i = bits x i := by
    apply Bool.eq_iff_iff.mpr
    rw [hy]
    exact ⟨fun h ↦ (Finset.mem_filter.mp h).2,
      fun h ↦ Finset.mem_filter.mpr ⟨Finset.mem_insert_of_mem him, h⟩⟩
  have hze (i) (him : i ∈ I) : bits z i = bits x i := by
    rw [← hye i him]
    apply Bool.eq_iff_iff.mpr
    rw [hy, hz, mem_insert_iff]
    exact or_iff_right fun he ↦ hn (Finset.mem_union_right _
      (Finset.mem_image_of_mem Prod.snd (he ▸ him : (a, n) ∈ I)))
  have hey : y = z :=
    (mem_singleton_iff.mp (hi y hye)).trans (mem_singleton_iff.mp (hi z hze)).symm
  have hmem := (hy (a, n)).mp (by rw [hey]; exact (hz _).mpr (mem_insert _ _))
  exact hn (Finset.mem_union_left _ (Finset.mem_image_of_mem Prod.snd hmem))

end Punctured

end TopologyByExample.Independence
