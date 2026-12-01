/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraLimitTopology
public import TopologyByExample.Spaces.MisraCardinality

/-!
# Cardinality of the all-pairs Misra limit

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Every finite all-pairs stage has cardinality aleph one. -/
theorem cardinality_stage (n : ℕ) : #(Stage n) = aleph 1 := by
  induction n with
  | zero => exact MisraE0.cardinality
  | succ n ih =>
    apply le_antisymm
    · have hq := mk_le_of_surjective (Quot.exists_rep (r := MisraAttachment.Rel
        (allPairs (X := Stage n))))
      calc
        #(Stage (n + 1)) ≤ #(Stage n ⊕ (Σ _ : Stage n × Stage n, MisraE0)) := hq
        _ = aleph 1 := by
          rw [mk_sum, lift_id, lift_id,
            mk_congr (Equiv.sigmaEquivProd (Stage n × Stage n) MisraE0)]
          simp only [mk_prod, lift_id, ih, MisraE0.cardinality]
          rw [mul_eq_self (aleph0_le_aleph _), mul_eq_self (aleph0_le_aleph _),
            add_eq_self (aleph0_le_aleph _)]
    · rw [← ih]
      exact mk_le_of_injective (isClosedEmbedding_step n).injective

/-- The all-pairs direct limit has cardinality aleph one. -/
theorem cardinality_limit : #Limit = aleph 1 := by
  apply le_antisymm
  · calc
      #Limit ≤ #(Σ n, Stage n) := mk_le_of_surjective (Quot.exists_rep (r := Rel))
      _ = aleph 1 := by
        rw [mk_sigma]
        simp only [cardinality_stage]
        rw [sum_const, mk_nat, mul_comm]
        simp only [lift_id]
        exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero
  · rw [← MisraE0.cardinality]
    exact mk_le_of_injective toLimit_zero_injective

end TopologyByExample.MisraAllPairs
