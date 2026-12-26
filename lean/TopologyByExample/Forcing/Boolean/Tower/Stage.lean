/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Tower.Columns
public import TopologyByExample.Forcing.Boolean.Label.Coded
public import TopologyByExample.Forcing.Boolean.Label.Evaluation

/-!
# A total ground iterand from three names

No hypotheses about other generics are needed to construct the
internal table. The order is given by one bounded test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace OrderNames

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (A : OrderNames P)
  {G : Set ZFSet.{u}} (hg : IsGeneric P G)

theorem definable_test : Definable3 M.carrier fun p x y =>
    Forces P test.{u} p (A.env x y) := by
  have h := (definable_forces P test.{u}).reindex
    (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | _ => 2)
  refine (((h.spec A.X_mem).spec A.R_mem).spec A.o_mem).of_iff fun ρ _ => ?_
  apply iff_of_eq
  apply congrArg (Forces P test.{u} (ρ 0))
  funext i
  match i with
  | 0 | 1 | 2 | 3 | _ + 4 => rfl

/-- The total second stage given by the three names. -/
def stage : BooleanStage P A.labels :=
  BooleanStage.ofDefinable P A.labels _ A.step A.definable_test
    fun _ _ x y => (A.mem_value x y).symm

theorem eval_iff {a b : ZFSet.{u}} (ha : a ∈ A.labels.X) (hb : b ∈ A.labels.X) :
    (A.stage.eval hg).Le a b ↔ ∀ q ∈ val G A.X, A.read G a q → A.read G b q :=
  (A.stage.eval_le hg ⟨a, ha⟩ ⟨b, hb⟩).trans (A.point_value hg _ _)

end OrderNames

end TopologyByExample.Forcing
