/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalDecisions
public import TopologyByExample.Theorems.CantorCubeSequences

/-!
# The splitting number and sequential compactness

Test every coordinate of a sequence at once below the splitting number.
For the converse, restrict to endpoint values and use the Cantor cube criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Cardinal CardinalCharacteristics

private def endpoint (b : Bool) : Space := center (if b then 1 else 0)

/-- A sequence confined to endpoint values can converge only by stabilising. -/
private theorem stabilises {u : ℕ → Bool} {p : Space}
    (hu : Tendsto (endpoint ∘ u) atTop (𝓝 p)) : ∃ b, ∀ᶠ n in atTop, u n = b := by
  by_cases h : p = endpoint true
  · have he : p ≠ endpoint false := by
      rw [h]
      intro e
      simpa [endpoint, level_center] using congrArg level e
    refine ⟨true, ?_⟩
    filter_upwards [hu.eventually (isOpen_compl_singleton.mem_nhds he)] with n hn
    exact Bool.eq_true_of_not_eq_false fun e ↦ hn (congrArg endpoint e)
  refine ⟨false, ?_⟩
  filter_upwards [hu.eventually (isOpen_compl_singleton.mem_nhds h)] with n hn
  exact Bool.eq_false_iff.mpr fun e ↦ hn (congrArg endpoint e)

/-- A sequentially compact power has fewer than splitting many coordinates. -/
theorem lt_splittingNumber (ι : Type) (h : SeqCompactSpace (ι → Space)) :
    #ι < splittingNumber := by
  apply (seqCompactSpace_cantorCube_iff ι).mp
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨p, _, φ, hφ, hp⟩ := h.isSeqCompact_univ
    (x := fun n i ↦ endpoint (u n i)) fun _ ↦ mem_univ _
  choose b hb using fun i ↦ stabilises (u := fun n ↦ u (φ n) i)
    (tendsto_pi_nhds.mp hp i)
  exact ⟨b, mem_univ _, φ, hφ, tendsto_pi_nhds.mpr fun i ↦
    tendsto_nhds_of_eventually_eq (hb i)⟩

/-- Below the splitting number, a single subsequence settles all the required tests. -/
theorem seqCompact (ι : Type) (h : #ι < splittingNumber) : SeqCompactSpace (ι → Space) := by
  refine ⟨fun u _ ↦ ?_⟩
  let trace : ι × (countableBasis I ⊕ ℕ) → Set ℕ
    | (i, .inl V) => {n | level (u n i) ∈ V.val}
    | (i, .inr k) => {n | u n i = u k i}
  have hc : Countable (countableBasis I) := (countable_countableBasis I).to_subtype
  have hl : #(ι × (countableBasis I ⊕ ℕ)) < splittingNumber := by
    simp only [mk_prod, lift_uzero]
    exact Cardinal.mul_lt_of_lt aleph0_lt_splittingNumber.le h
      (mk_le_aleph0.trans_lt aleph0_lt_splittingNumber)
  obtain ⟨φ, hφ, hs⟩ := exists_subsequence_of_lt_splittingNumber trace hl
  choose p hp using fun i ↦ exists_limit (u := fun n ↦ u (φ n) i)
    (fun V hv ↦ hs (i, .inl ⟨V, hv⟩)) (fun k ↦ hs (i, .inr (φ k)))
  exact ⟨p, mem_univ _, φ, hφ, tendsto_pi_nhds.mpr hp⟩

/-- The sharp threshold for sequential compactness. -/
theorem seqCompact_iff (ι : Type) : SeqCompactSpace (ι → Space) ↔ #ι < splittingNumber :=
  ⟨lt_splittingNumber ι, seqCompact ι⟩

end TopologyByExample.DirectionalInterval
