/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.TinyBundle047

/-!
# Selective ultrafilters and the bounding number

For each function in an unbounded family of increasing functions, choose a set in the
ultrafilter with successive points spaced according to the function. An infinite
pseudointersection would yield a common eventual bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample

open CardinalCharacteristics

/-- A free selective ultrafilter contains a family of at most `𝔟` sets without an infinite
pseudointersection. -/
theorem UltrafilterProperties.IsSelective.exists_no_pseudointersection {U : Ultrafilter ℕ}
    (h : UltrafilterProperties.IsSelective U) (hU : (U : Filter ℕ) ≤ cofinite) :
    ∃ F : Set (Set ℕ), #F ≤ boundingNumber ∧ (∀ A ∈ F, A ∈ U) ∧ ¬ HasPseudoIntersection F := by
  obtain ⟨f, hf, -, hu⟩ := exists_bounding_scale
  choose A hA hs using fun i ↦ h.spaced hU (f i)
  refine ⟨range A, mk_range_le.trans_eq cardinal_boundingIndex, forall_mem_range.mpr hA, ?_⟩
  rintro ⟨P, hp, hP⟩
  choose g hg hgt using fun n ↦ hp.exists_gt n
  refine hu ⟨fun n ↦ g (g n), ?_⟩
  rintro _ ⟨i, rfl⟩
  obtain ⟨k, hk⟩ := (almostSubset_iff.mp (hP _ (mem_range_self i))).bddAbove
  have hmem (n) (hn : k ≤ n) : g n ∈ A i := by
    by_contra hn'
    exact (hn.trans_lt (hgt n)).not_ge (hk ⟨hg n, hn'⟩)
  filter_upwards [eventually_ge_atTop k] with n hn
  exact ((hf i (hgt n)).trans
    (hs i _ (hmem n hn) _ (hmem _ (hn.trans (hgt n).le)) (hgt _))).le

end TopologyByExample
