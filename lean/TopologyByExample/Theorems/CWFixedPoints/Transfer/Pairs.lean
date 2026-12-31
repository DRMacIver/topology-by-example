/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.Sum
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Opposite signs with a shared interval of access

A finite list of pairs records the correction that can be made on the
initial graph. Each pair assigns a positive and a negative model to
recipients with a common accessible interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex

variable {ι : Type}

/-- Pairs of recipients for a common interval. -/
structure Pairs (B : ι → ι → Prop) where
  /-- Labels distinguish repeated pairs. -/
  Key : Type
  /-- Finitely many pairs. -/
  [finite : Fintype Key]
  /-- Positive recipient. -/
  gain : Key → ι
  /-- Negative recipient. -/
  loss : Key → ι
  /-- The two recipients must be related. -/
  allowed : ∀ a, B (gain a) (loss a)

attribute [instance] Pairs.finite

/-- A single unit at one recipient. -/
def unitCharge [DecidableEq ι] (i l : ι) : ℤ := if i = l then 1 else 0

namespace Pairs

variable {B : ι → ι → Prop} (P Q : Pairs B)

/-- No paired assignments. -/
def empty (B : ι → ι → Prop) : Pairs B :=
  ⟨Empty, Empty.elim, Empty.elim, fun a ↦ a.elim⟩

/-- A single paired assignment. -/
def single {i j : ι} (h : B i j) : Pairs B := ⟨Unit, fun _ ↦ i, fun _ ↦ j, fun _ ↦ h⟩

/-- Concatenation of assignments. -/
def combine : Pairs B where
  Key := P.Key ⊕ Q.Key
  gain := Sum.elim P.gain Q.gain
  loss := Sum.elim P.loss Q.loss
  allowed := by
    rintro (a | a)
    · exact P.allowed a
    exact Q.allowed a

/-- Reverse the signs of every pair. -/
def reverse (h : ∀ i j, B i j → B j i) : Pairs B :=
  ⟨P.Key, P.loss, P.gain, fun a ↦ h _ _ (P.allowed a)⟩

variable [DecidableEq ι]

/-- Total effect on the individual recipients. -/
def charge (i : ι) : ℤ := ∑ a, (unitCharge (P.gain a) i - unitCharge (P.loss a) i)

theorem empty_charge (i : ι) : (empty B).charge i = 0 := by
  change (∑ a : Empty, _) = (0 : ℤ)
  simp

theorem single_charge {i j : ι} (h : B i j) (l : ι) :
    (single h).charge l = unitCharge i l - unitCharge j l := by
  change (∑ _ : Unit, (unitCharge i l - unitCharge j l)) = _
  simp

theorem combine_charge (i : ι) :
    (P.combine Q).charge i = P.charge i + Q.charge i := by
  change (∑ a : P.Key ⊕ Q.Key, (unitCharge (Sum.elim P.gain Q.gain a) i -
    unitCharge (Sum.elim P.loss Q.loss a) i)) = _
  rw [Fintype.sum_sum_type]
  rfl

theorem reverse_charge (h : ∀ i j, B i j → B j i) (i : ι) :
    (P.reverse h).charge i = -P.charge i := by
  change (∑ a, (unitCharge (P.loss a) i - unitCharge (P.gain a) i)) = _
  rw [charge, ← Finset.sum_neg_distrib]
  simp

end Pairs

end TopologyByExample.FixedPointIndex
