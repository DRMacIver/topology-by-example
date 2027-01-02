/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Realize
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# A common witness for infinitely many hits and the extra selection

Starting with just an ideal and a feasible extra condition, include the
hit requirement itself in the extra condition. It is then retained even
when recovering the chosen subset of a protected amalgamation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha.Timing

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics

/-- The matrix lemma with the hypotheses stated directly on the ideal.
One converging set achieves both conclusions on each input array. -/
theorem realize_joint (h : pseudoIntersectionNumber = 𝔠)
    (I : Set D → Prop) (hm : ∀ {S T}, S ⊆ T → I T → I S)
    (hu : ∀ {S T}, I S → I T → I (S ∪ T)) (hr : ∀ i, I (row i))
    (hb : ∀ A, I A → ¬Captures row A .one)
    (extra : (ℕ → Set D) → Set D → Prop)
    (he : ∀ s : ℕ → Set D, (∀ n, (s n).Infinite) → ∀ U ⊆ ⋃ n, s n,
      (∀ n, (s n \ U).Finite) →
      ∃ A ⊆ U, A.Infinite ∧ I A ∧ Captures s A .four ∧ extra s A) :
    ∃ m : Data, m.plan.small = I ∧ Model (corner m) ∧ Amalgamates m ∧
      ∀ s, Rows (corner m) s →
        ∃ A, Converges (corner m) A ∧ Captures s A .four ∧ extra s A := by
  let p : Plan := {
    yes := .four
    no := .one
    small := I
    mono := hm
    union := hu
    rows := hr
    thin := by
      intro s hs
      obtain ⟨A, hA, hi, ha, hc, -⟩ := he s hs.1 _ Subset.rfl fun n ↦
        (sdiff_eq_empty.mpr (subset_iUnion s n)) ▸ finite_empty
      exact ⟨A, hA, hi, ha, hc⟩
    block := hb }
  have hf : Feasible p (fun s A ↦ Captures s A .four ∧ extra s A) := by
    intro s hs U hU ht
    obtain ⟨A, hA, hi, ha, hc, hx⟩ := he s hs U hU ht
    exact ⟨A, hA, hi, ha, hc, hc, hx⟩
  obtain ⟨m, hmp, ha, hs⟩ := realize h p rfl _ hf
  exact ⟨m, congrArg Plan.small hmp, model m, ha, hs⟩

end TopologyByExample.Alpha.Timing
