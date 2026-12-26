/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Discrete
public import TopologyByExample.Forcing.Capture.Iteration.Basic.RowTransfer

/-!
# Ground rows under a change of model

Lifting a dense family of ground conditions does not change its
comparison row, provided the condition pool and both alphabets stay
fixed. The represented choices are discrete in the larger order
whenever they were discrete in the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Seed

open TransitiveModel CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {wide : Bool}
  {P : ForcingPoset V} {S : Seed P wide} {e : V ⊆ W}
  {C : Plan V wide} {B : Plan W wide} {D i : ZFSet.{u}}

/-- The same family in a larger model with the same first uncountable ordinal. -/
def lift (S : Seed P wide) (e : V ⊆ W) (h : aleph1In W = aleph1In V) :
    Seed (P.lift e) wide where
  index := S.index
  mem := e S.mem
  fn := by rw [letters_eq h]; exact S.fn
  dense := by rw [letters_eq h]; exact S.dense

/-- Every prescribed choice that was covered is still covered. -/
theorem Covers.lift (hc : S.Covers D) (e : V ⊆ W) (h : aleph1In W = aleph1In V) :
    (S.lift e h).Covers D := by
  unfold Covers
  rw [letters_eq h]
  exact hc

/-- Minimality of the represented conditions persists. -/
theorem Discrete.lift (hd : S.Discrete) (e : V ⊆ W) (h : aleph1In W = aleph1In V) :
    (S.lift e h).Discrete := by
  unfold Discrete
  rw [letters_eq h]
  exact hd

/-- A seed row only depends on the condition pool and the given alphabet. -/
theorem row_lift (S : Seed P wide) (e : V ⊆ W) (h : aleph1In W = aleph1In V)
    (he : B.pool i = C.pool i) : (S.lift e h).row B i = S.row C i := by
  have hi : B.indices = C.indices := letters_eq h wide
  unfold row
  rw [he, hi, entries_eq h, h]
  rfl

end TopologyByExample.Forcing.CaptureIteration.Plan.Seed
