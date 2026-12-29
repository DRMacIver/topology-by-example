/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Balance
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Iterate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The terminal stage has no fixed point property

If the initial stage supports the changes along shared intervals, and
the graph of all permitted transfers connects the cells, vanishing
Euler characteristic at the last stage suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FixedPointIndex.Tower

variable {X : Type} [TopologicalSpace X] [T2Space X] {n : ℕ} (T : Tower X n)

theorem finish (B : Fin n → Fin n → Prop) (hB : ∀ i j, B i j → B j i)
    (hc : ∀ i j, Relation.EqvGen (fun i j ↦ T.linked i j ∨ B i j) i j)
    (q : Fin n → ℤ) (hq : ∀ P : Pairs B, ∃ Q : Plan (T.stage 0).incl T.accepts,
      Q.Realized ∧ ∀ i, Q.charge i = q i + P.charge i)
    (hχ : EulerCharacteristicZeroSpace (T.stage n).carrier) :
    ¬ FixedPointProperty (T.stage n).carrier := by
  have hs : ∑ i, q i = (T.stage 0).χ := by
    obtain ⟨Q, hr, he⟩ := hq (Pairs.empty B)
    simpa only [he, Pairs.empty_charge, add_zero] using (T.stage 0).sum_charge hr
  have hd : ∑ i, (T.increment i + q i) = 0 := by
    rw [Finset.sum_add_distrib, T.sum_increment, hs, (T.stage n).zero hχ]
    omega
  obtain ⟨P, F, hF, h⟩ := balance T.linked B hB hc _ hd
  obtain ⟨Q, hr, he⟩ := hq P
  apply T.move F hF Q hr
  intro i
  rw [he, ← add_assoc]
  exact h i

assert_standard_axioms finish

end TopologyByExample.FixedPointIndex.Tower
