/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Formula.Prepared
public import TopologyByExample.Forcing.Tracked.Space

/-!
# A simultaneous closure condition for the two spaces

A relation meeting the paired levels has a closure containing a whole paired level.
The second coordinate uses the neighbourhoods of the ultrafilters, as described by
the separation relation. We express this condition uniformly for bookkeeping.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel TreePoset FarRelationRows CompactPoints

variable (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})

/-- The product neighbourhoods of `(x, ξ)` all meet `E`. -/
def JointAdh (R k E x ξ : ZFSet.{u}) : Prop :=
  ∀ U ∈ T.B, x ∈ U → ∀ W ∈ realsIn V, Inside V R k ξ W →
    ∃ y ∈ T.X, ∃ η ∈ aleph1In V, y ∈ U ∧ In k η W ∧ ZFSet.pair y η ∈ E

/-- Every relation reaching arbitrarily high simultaneous levels captures a level
in its closure. -/
def Joint (R k I : ZFSet.{u}) : Prop :=
  ∀ p ∈ T.R, ∀ E ∈ V, E ⊆ ZFSet.prod T.X (aleph1In V) →
    (∀ a ∈ aleph1In V, ∃ x ∈ T.X, ∃ ξ ∈ aleph1In V,
      T.At p a x ∧ At I ξ a ∧ ZFSet.pair x ξ ∈ E) →
    ∃ b ∈ aleph1In V, ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, T.At p b x → At I ξ b →
      JointAdh V T R k E x ξ

theorem uniform_joint : Uniform.{u} fun V _ ρ ↦
    Joint V ⟨ρ 3, ρ 4, ρ 5, ρ 6, ρ 7⟩ (ρ 0) (ρ 1) (ρ 2) := by
  unfold Joint JointAdh Space.At At Inside Far In co realsIn
  dsimp only
  uform_auto

end TopologyByExample.Forcing.Tracked
