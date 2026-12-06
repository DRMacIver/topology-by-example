/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.eventually_constant_c0: the eventually constant functions form an F_σ set that is neither closed nor open

The item concerns the set `C₀` of functions `ℕ → ℕ` that are constant on a tail `{i | n ≤ i}` for some `n`.
It records three facts about `C₀` in the Baire space: that it is an `F_σ` set, that it is not closed, and
that it is not open. The set is a named object of this item, so it is given a local definition; the notions
of `F_σ`, closed and open are the Baire-space notions of the chapter glossary, which agree with Mathlib's
topology on `ℕ → ℕ`. No glossary notion used here drops a condition the item relies on. Each claim is a
separate theorem.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen 22.S.eventually_constant_c0 (the set `C₀`). The functions `f : ℕ → ℕ` that are constant on
some tail `{i | n ≤ i}` of `ℕ`. The tail is the book's `ω \ n`. new. -/
def eventuallyConstantFunctions : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is an `F_σ` set
of the Baire space. -/
theorem eventuallyConstantFunctions_isFSigma : IsFSigma eventuallyConstantFunctions := by
  refine ⟨Set.range (fun p : ℕ × ℕ => {f : ℕ → ℕ | ∀ i, p.1 ≤ i → f i = p.2}), ?_, Set.countable_range _, ?_⟩
  · intro t ht
    obtain ⟨p, rfl⟩ := ht
    rw [isBaireClosed_iff_isClosed]
    dsimp only
    have hset : {f : ℕ → ℕ | ∀ i, p.1 ≤ i → f i = p.2} = ⋂ i, {f : ℕ → ℕ | p.1 ≤ i → f i = p.2} := by
      ext f
      simp
    rw [hset]
    refine isClosed_iInter fun i => ?_
    by_cases h : p.1 ≤ i
    · simp only [h, true_implies]
      exact isClosed_eq (continuous_apply i) continuous_const
    · have hu : {f : ℕ → ℕ | p.1 ≤ i → f i = p.2} = Set.univ := by
        ext f
        simp [h]
      rw [hu]
      exact isClosed_univ
  · ext f
    simp only [eventuallyConstantFunctions, Set.mem_ofPred_eq, Set.mem_sUnion, Set.mem_range]
    constructor
    · rintro ⟨n, hn⟩
      exact ⟨_, ⟨(n, f n), rfl⟩, (show ∀ i, n ≤ i → f i = f n from fun i hi => hn i n hi le_rfl)⟩
    · rintro ⟨t, ⟨⟨n, c⟩, rfl⟩, hf⟩
      have hf' : ∀ i, n ≤ i → f i = c := hf
      exact ⟨n, fun i j hi hj => by rw [hf' i hi, hf' j hj]⟩

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is not a closed
subset of the Baire space. -/
theorem eventuallyConstantFunctions_not_isBaireClosed :
    ¬ IsBaireClosed eventuallyConstantFunctions := by
  intro hC
  rw [isBaireClosed_iff_isClosed] at hC
  have hmem : (fun i : ℕ => i) ∈ eventuallyConstantFunctions := by
    refine hC.mem_of_tendsto (f := fun k : ℕ => fun i : ℕ => if i < k then i else k) (b := Filter.atTop) ?_ ?_
    · refine tendsto_pi_nhds.2 fun i => ?_
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [Filter.eventually_gt_atTop i] with k hk
      simp [hk]
    · refine Filter.Eventually.of_forall fun k => ?_
      simp only [eventuallyConstantFunctions, Set.mem_ofPred_eq]
      refine ⟨k, fun i j hi hj => ?_⟩
      have h1 : ¬ (i < k) := by omega
      have h2 : ¬ (j < k) := by omega
      simp [h1, h2]
  simp only [eventuallyConstantFunctions, Set.mem_ofPred_eq] at hmem
  obtain ⟨n, hn⟩ := hmem
  have := hn (n + 1) n (by omega) le_rfl
  simp at this

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is not an open
subset of the Baire space. -/
theorem eventuallyConstantFunctions_not_isBaireOpen :
    ¬ IsBaireOpen eventuallyConstantFunctions := by
  intro hO
  rw [isBaireOpen_iff_isOpen] at hO
  have hmem : (fun _ : ℕ => (0 : ℕ)) ∈ eventuallyConstantFunctions := ⟨0, fun i j _ _ => rfl⟩
  have hlim : Filter.Tendsto (fun k : ℕ => fun i : ℕ => if i < k then (0 : ℕ) else i) Filter.atTop
      (nhds (fun _ : ℕ => (0 : ℕ))) := by
    refine tendsto_pi_nhds.2 fun i => ?_
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop i] with k hk
    simp [hk]
  have hev := hlim.eventually_mem (hO.mem_nhds hmem)
  obtain ⟨k, hk⟩ := Filter.Eventually.exists (f := Filter.atTop) hev
  simp only [eventuallyConstantFunctions, Set.mem_ofPred_eq] at hk
  obtain ⟨n, hn⟩ := hk
  have := hn (n + k) (n + k + 1) (by omega) (by omega)
  have h1 : ¬ (n + k < k) := by omega
  have h2 : ¬ (n + k + 1 < k) := by omega
  simp [h1, h2] at this

end Halbeisen
