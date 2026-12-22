/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCubeSequences
public import TopologyByExample.Theorems.DyadicCardinalCriteria

/-!
# Two opposite compactness laws at the splitting number

A base smaller than the splitting number lets us thin a sequence so that every basic open
set eventually contains the subsequence or eventually misses it. Countable compactness then
supplies a limit. At weight ℵ₁ the Cantor cube witnesses the exact alternative between
sequential compactness for small bases and metrizability for sequentially compact dyadic spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

open CardinalCharacteristics

/-- Countable compactness suffices for sequential compactness below the splitting number.
There is no separation assumption. -/
theorem seqCompactSpace_of_basis_lt_splittingNumber {X : Type} [TopologicalSpace X]
    [CountablyCompactSpace X] {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (hcard : #B < splittingNumber) : SeqCompactSpace X := by
  classical
  refine ⟨fun u _ ↦ ?_⟩
  let trace (U : B) : Set ℕ := u ⁻¹' (U : Set X)
  obtain ⟨φ, hφ, hs⟩ := exists_subsequence_of_lt_splittingNumber trace hcard
  obtain ⟨x, hx, hc⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt
    (u ∘ φ) (Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨x, hx, φ, hφ, tendsto_def.mpr fun V hv ↦ ?_⟩
  obtain ⟨U, hu, hxu, huv⟩ := hb.mem_nhds_iff.mp hv
  rcases hs ⟨U, hu⟩ with h | h
  · exact h.mono fun _ hn ↦ huv hn
  · exact (hc.frequently ((hb.isOpen hu).mem_nhds hxu) h).elim

/-- Every countably compact space of weight at most ℵ₁ is sequentially compact if and only
if some sequentially compact dyadic compactum is nonmetrizable. -/
theorem smallWeight_seqCompact_iff_not_dyadic_metrizable :
    (∀ (X : Type) [TopologicalSpace X] [CountablyCompactSpace X],
      (∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ aleph 1) → SeqCompactSpace X) ↔
    ¬ (∀ (X : Type) [TopologicalSpace X] [DyadicSpace X],
      SeqCompactSpace X → MetrizableSpace X) := by
  constructor
  · intro h hall
    have : DyadicSpace CantorCubeOmegaOne.Space := CantorCubeOmegaOne.dyadicSpace
    have : CountablyCompactSpace CantorCubeOmegaOne.Space :=
      ⟨CantorCubeOmegaOne.compactSpace.isCompact_univ.isCountablyCompact⟩
    exact CantorCubeOmegaOne.not_metrizableSpace
      (hall _ (h _ CantorCubeOmegaOne.exists_basis_card_le_aleph_one))
  · rintro h X _ _ ⟨B, hb, hB⟩
    have hs : aleph 1 < splittingNumber := by
      by_contra! hle
      apply h
      intro Y _ _ hseq
      by_contra hn
      exact CompactHausdorff.not_seqCompactSpace_of_dyadic_of_splittingNumber_eq
        (hle.antisymm aleph_one_le_splittingNumber) hn hseq
    exact seqCompactSpace_of_basis_lt_splittingNumber hb (hB.trans_lt hs)

end TopologyByExample
