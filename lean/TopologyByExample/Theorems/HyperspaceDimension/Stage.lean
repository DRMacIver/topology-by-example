/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Prefix
public import TopologyByExample.Spaces.UniversalHI.Sheets
public import TopologyByExample.Spaces.UniversalHI.Tests
public import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# A compact space defined by successive three-sheet conditions

Each new height is constrained by a test of previously recorded
coordinates. Every real test of every finite prefix is scheduled.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open UniversalHI

namespace Fold

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] [SecondCountableTopology X]

/-- The test constraining the height of index `n`. -/
def score (n : ℕ) : C(Box X, ℝ) :=
  (test (Box X) (Nat.unpair n).2).comp (truncate (Nat.unpair n).1)

theorem score_eq {z w : Box X} {n : ℕ} (he : truncate n z = truncate n w) :
    score n z = score n w :=
  congrArg (test (Box X) _) (prefix_mono (Nat.unpair_left_le _) he)

theorem score_pair (k j : ℕ) (z : Box X) :
    score (Nat.pair k j) z = test (Box X) j (truncate k z) := by
  simp only [score, Nat.unpair_pair, ContinuousMap.comp_apply]

/-- Sequences obeying the first `m` constraints. -/
def stage (m : ℕ) : Set (Box X) := {z | ∀ n < m, Allowed (score n z) (z.2 n)}

theorem closed_stage (m : ℕ) : IsClosed (stage (X := X) m) := by
  unfold stage
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_allowed (score n).continuous ((continuous_apply n).comp continuous_snd)

theorem stage_antitone : Antitone (stage (X := X)) :=
  fun _ _ h _ hz n hn ↦ hz n (hn.trans_le h)

/-- The simultaneous solution set of all the constraints. -/
def carrier (X : Type*) [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [SecondCountableTopology X] : Set (Box X) := ⋂ m, stage m

theorem closed_carrier : IsClosed (carrier X) := isClosed_iInter closed_stage

/-- The full three-sheet construction over `X`. -/
abbrev Space (X : Type*) [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [SecondCountableTopology X] := ↥(carrier X)

instance : CompactSpace (Space X) := isCompact_iff_compactSpace.mp closed_carrier.isCompact

theorem allowed (z : Space X) (n : ℕ) : Allowed (score n z.val) (z.val.2 n) :=
  (mem_iInter.mp z.property (n + 1)) n (Nat.lt_succ_self n)

theorem scheduled (k j : ℕ) (z : Space X) :
    Allowed (test (Box X) j (truncate k z.val)) (z.val.2 (Nat.pair k j)) := by
  rw [← score_pair]
  exact allowed z _

end Fold

end TopologyByExample.HyperspaceDimension
