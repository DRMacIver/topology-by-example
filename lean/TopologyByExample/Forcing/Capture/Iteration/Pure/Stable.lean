/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Decision
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Agreement
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.CoherentTree.ProductChain

/-!
# Distributivity at a cut

With countably many indices, the full pattern order is ccc. With
uncountably many indices we use just the preservation of the earlier
chain condition and the absence of new countable subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f p q r w z y a b t s E A X Y : ZFSet.{u}}

open CaptureEvents CapturePatterns CaptureStart

/-- The suffix adds no countable subsets of ground-model sets
and preserves the chain condition of the prefix. -/
def Iter.Stable (I : C.Iter f i) : Prop :=
  ∀ H, IsGeneric (C.sys.tail I.mem) H →
    FixedCounts V (genericExtension V (C.tails i) H) ∧
    ThinIn (genericExtension V (C.tails i) H) I.poset

/-- The preservation hypothesis used by pure decisions. -/
abbrev Sound (C : Plan V wide) (f i : ZFSet.{u}) : Prop :=
  if wide then ∀ j, ∀ J : C.Iter f j, j ⊆ i → J.Stable
  else HasCCC V (C.sys.poset C.sys.coords)

/-- The preservation hypothesis passes to shorter segments. -/
theorem Sound.cut (h : C.Sound f i) (hj : j ⊆ i) : C.Sound f j := by
  unfold Sound at h ⊢
  split at h
  · rename_i hw
    rw [ite_eq_left hw]
    exact fun _ J hj' ↦ h _ J (fun _ hx ↦ hj (hj' hx))
  rename_i hw
  rw [ite_eq_right hw]
  exact h

/-- The wider preservation hypothesis at the current cut. -/
theorem Sound.stable (h : C.Sound f i) (hw : wide = true) (I : C.Iter f i) : I.Stable := by
  unfold Sound at h
  rw [ite_eq_left hw] at h
  exact h _ I fun _ hx ↦ hx

end Plan

end TopologyByExample.Forcing.CaptureIteration
