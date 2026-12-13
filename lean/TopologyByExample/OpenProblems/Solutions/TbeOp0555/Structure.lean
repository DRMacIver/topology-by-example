/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Bridge.Universe

/-!
# Coding an extremally disconnected topological group

Two ternary relations encode multiplication and an indexed neighborhood basis.
The indices need not be points, and each index specifies one neighborhood
of every point. The closure test ranges over the subsets in the given model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing


/-- A coded ternary relation. -/
def Trip (R a x y : ZFSet.{0}) : Prop :=
  ZFSet.pair a (ZFSet.pair x y) ∈ R

/-- The product graph is single-valued and total on the group. -/
def GroupData (X e P : ZFSet.{0}) : Prop :=
  e ∈ X ∧
  (∀ x ∈ X, ∀ y ∈ X, ∃ z ∈ X, Trip P x y z ∧
    ∀ t ∈ X, Trip P x y t → t = z) ∧
  (∀ x ∈ X, Trip P e x x ∧ Trip P x e x) ∧
  (∀ x ∈ X, ∃ y ∈ X, Trip P y x e) ∧
  ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, ∀ a ∈ X, ∀ b ∈ X, ∀ c ∈ X,
    Trip P x y a → Trip P y z b → Trip P a z c → Trip P x b c

/-- Each point has an open neighborhood basis indexed by U. -/
def BasisData (X U R : ZFSet.{0}) : Prop :=
  (∃ a ∈ U, a = a) ∧
  (∀ a ∈ U, ∀ x ∈ X, Trip R a x x) ∧
  (∀ a ∈ U, ∀ b ∈ U, ∀ x ∈ X, ∃ c ∈ U, ∀ y ∈ X,
    Trip R c x y → Trip R a x y ∧ Trip R b x y) ∧
  ∀ a ∈ U, ∀ x ∈ X, ∀ y ∈ X, Trip R a x y →
    ∃ b ∈ U, ∀ z ∈ X, Trip R b y z → Trip R a x z

/-- Pointwise continuity of multiplication and inversion. -/
def ContinuousData (X e P U R : ZFSet.{0}) : Prop :=
  (∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, Trip P x y z → ∀ a ∈ U, ∃ b ∈ U, ∃ c ∈ U,
    ∀ s ∈ X, ∀ t ∈ X, ∀ w ∈ X, Trip R b x s → Trip R c y t → Trip P s t w →
      Trip R a z w) ∧
  ∀ x ∈ X, ∀ y ∈ X, Trip P y x e → ∀ a ∈ U, ∃ b ∈ U,
    ∀ s ∈ X, ∀ t ∈ X, Trip R b x s → Trip P t s e → Trip R a y t

/-- Openness relative to the pointwise bases. -/
def OpenData (X U R O : ZFSet.{0}) : Prop :=
  ∀ x ∈ X, x ∈ O → ∃ a ∈ U, ∀ y ∈ X, Trip R a x y → y ∈ O

/-- Membership in the closure. -/
def CloseData (X U R O x : ZFSet.{0}) : Prop :=
  ∀ a ∈ U, ∃ y ∈ X, Trip R a x y ∧ y ∈ O

/-- Hausdorffness, nondiscreteness at the identity, and extremal disconnection. -/
def SpaceData (M : Set ZFSet.{0}) (X e U R : ZFSet.{0}) : Prop :=
  (∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ a ∈ U, ∃ b ∈ U,
    ∀ z ∈ X, Trip R a x z → ¬ Trip R b y z) ∧
  (∀ a ∈ U, ∃ x ∈ X, Trip R a e x ∧ x ≠ e) ∧
  ∀ O ∈ M, OpenData X U R O → ∀ x ∈ X, CloseData X U R O x →
    ∃ a ∈ U, ∀ y ∈ X, Trip R a x y → CloseData X U R O y

/-- Internal version of Simon's question. -/
def ExistsGroup (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  ∃ X ∈ M, ∃ e ∈ M, ∃ P ∈ M, ∃ U ∈ M, ∃ R ∈ M,
    HasInjectionIn M X (aleph1In M) ∧ HasInjectionIn M (aleph1In M) X ∧
    GroupData X e P ∧ BasisData X U R ∧ ContinuousData X e P U R ∧ SpaceData M X e U R

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
