/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary
public import TopologyByExample.Forcing.Tracked.Persists

/-!
# Passing between the clopen algebra and its completion

Express what is required of the ground space throughout the iteration.
A condition on the old basic sets supplies a completion in each extension.
For steps adding no countable sets only the closure property of this
completion has to be preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

namespace Boundary

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {A : Boundary.{u}}

/-- The completed space gives the clopen algebra condition in any further
extension preserving closure and adding no countable sets of old elements. -/
def Restores (A : Boundary.{u}) (T : Space.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W → aleph1In W = aleph1In V →
    (∀ D ∈ V, ∀ x ∈ W, x ⊆ D → IsCountableIn W x → x ∈ V) → T.Close W → A.Holds W

/-- Static hypotheses on the space used at every stage of the iteration. -/
structure Ready (A : Boundary.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] : Prop where
  mem : A.T.Internal V
  exceptions : A.J ∈ V
  at_mono : ∀ {p a c x}, a ∈ c → A.T.At p c x → A.T.At p a x
  complete : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W → aleph1In W = aleph1In V →
    A.Holds W → A.Cluster W ∧
      ∃ T : Space.{u}, T.Good W ∧ T.Close W ∧ T.Persists W ∧ A.Restores T W

theorem Ready.mono (h : A.Ready V) (hs : V ⊆ W) (ho : aleph1In W = aleph1In V) :
    A.Ready W :=
  ⟨⟨hs h.mem.k_mem, hs h.mem.x_mem, hs h.mem.r_mem, hs h.mem.b_mem, hs h.mem.tails_mem⟩,
    hs h.exceptions, h.at_mono, fun U _ hWU hUW ↦ h.complete U (hs.trans hWU) (hUW.trans ho)⟩

theorem Ready.cluster (h : A.Ready V) (hs : A.Holds V) : A.Cluster V :=
  (h.complete V Set.Subset.rfl rfl hs).1

/-- Realise the completed space in the current model. -/
theorem Ready.exists_space (h : A.Ready V) (hs : A.Holds V) :
    ∃ T : Space.{u}, T.Good V ∧ T.Close V ∧ T.Persists V ∧ A.Restores T V :=
  (h.complete V Set.Subset.rfl rfl hs).2

end Boundary

end TopologyByExample.Forcing.Tracked
