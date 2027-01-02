/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.PPoints
public import TopologyByExample.Spaces.SparseTwin003
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Two selections in a P-point ultrafilter

Use one free ultrafilter to distinguish the cofinite and infinite
requirements in each fibre. For cofinite capture we need a small set
containing almost all of each of countably many small sets. For infinite
intersection we may first thin each input to a small infinite subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.Alpha.Triple

open SetTheory CardinalCharacteristics TreePiWeights

variable {p : Ultrafilter ℕ}

/-- A P-point is available under the hypothesis used for the matrix
construction. -/
theorem exists_filter (h : pseudoIntersectionNumber = 𝔠) :
    ∃ p : Ultrafilter ℕ, IsPPointUltrafilter p :=
  existsPPointUltrafilter_of_dominatingNumber_eq_continuum
    (dominatingNumber_eq_continuum_of_p_eq_c h)

/-- A finite set never belongs to our ultrafilter. -/
theorem small_finite (hp : IsPPointUltrafilter p) {A : Set ℕ} (ha : A.Finite) :
    A ∉ p :=
  Ultrafilter.compl_mem_iff_notMem.mp (hp.1 ha.compl_mem_cofinite)

/-- Almost contain every small set in a sequence, and contain
the first few in full, without leaving the dual ideal. -/
theorem envelope (hp : IsPPointUltrafilter p) (t : ℕ → Set ℕ)
    (ht : ∀ n, t n ∉ p) (i : ℕ) :
    ∃ C ∉ p, (∀ n, (t n \ C).Finite) ∧ ∀ n ≤ i, t n ⊆ C := by
  obtain ⟨D, hd, he⟩ := (pPoint_iff hp.1).mp hp (fun n ↦ (t n)ᶜ)
    (fun n ↦ Ultrafilter.compl_mem_iff_notMem.mpr (ht n))
  refine ⟨Dᶜ ∪ ⋃ n ∈ Iic i, t n, ?_, fun n ↦ ?_, fun n hn ↦ ?_⟩
  · intro hm
    rcases Ultrafilter.union_mem_iff.mp hm with h | h
    · exact Ultrafilter.compl_mem_iff_notMem.mp h hd
    obtain ⟨n, -, hn⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iic i)).mp h
    exact ht n hn
  · apply (he n).subset
    exact fun _ h ↦ ⟨by_contra fun e ↦ h.2 (.inl e), fun e ↦ e h.1⟩
  exact fun _ h ↦ .inr (mem_iUnion₂.mpr ⟨n, hn, h⟩)

/-- Meet every infinite set in a countable list infinitely often
while remaining outside the ultrafilter. -/
theorem thin_sections (hp : IsPPointUltrafilter p) (s : ℕ → Set ℕ) :
    ∃ C ∉ p, ∀ n, (s n).Infinite → (s n ∩ C).Infinite := by
  have choices (n) : ∃ T ⊆ s n, T ∉ p ∧ ((s n).Infinite → T.Infinite) := by
    by_cases h : (s n).Infinite
    · obtain ⟨T, ht, hi, he⟩ := exists_infinite_subset_notMem h p
      exact ⟨T, ht, he, fun _ ↦ hi⟩
    exact ⟨∅, empty_subset _, small_finite hp finite_empty, fun he ↦ (h he).elim⟩
  choose t ht hm hi using choices
  obtain ⟨C, hc, he, -⟩ := envelope hp t hm 0
  refine ⟨C, hc, fun n h ↦ ?_⟩
  apply ((hi n h).sdiff (he n)).mono
  exact fun _ hz ↦ ⟨ht n hz.1, by_contra fun h ↦ hz.2 ⟨hz.1, h⟩⟩

end TopologyByExample.Alpha.Triple
