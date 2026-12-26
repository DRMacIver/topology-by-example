/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointPull
public import TopologyByExample.Forcing.Capture.Signs.Small.JointNumerical

/-!
# Earlier tests on the joint alphabet

For a club of ranks the earlier tests are closed under all the
operations for recording a finite sign request and for recognizing
when such a request is applicable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open TransitiveModel Capture.Trace CaptureFrame CaptureVertices Program Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B r q : ZFSet.{u}} {N : Device.{u}}

/-- Tests needed to recognize a numerical condition on a field with a threshold. -/
def Indexed (S L : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∀ e ∈ L, ∃ g ∈ L, ∀ t ∈ S, ∀ z ∈ S, ∀ n ∈ ZFSet.omega,
    row g (ZFSet.pair t n) z ↔ Q e t z n

/-- The operations on joint tests needed by a stage of the guide construction. -/
structure JointOps (S B L : ZFSet.{u}) : Prop where
  /-- The basis operations, finite unions and intersections. -/
  basic : Ops S B L
  /-- Read from the first parameter. -/
  left : JointPull S B L fun x ↦ (unpack x).1
  /-- Read from the second parameter. -/
  right : JointPull S B L fun x ↦ (unpack x).2
  /-- Take a natural column of the table. -/
  column : ∀ n ∈ ZFSet.omega, RowPull S L (fun x ↦ ZFSet.pair x n)
  /-- Compare a variable to any constant. -/
  constant : ∀ f ∈ L, f ∈ arraysOn S B S → ∃ g ∈ L, ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S,
    row g (ZFSet.pair x y) z ↔ atLetter f x z = y
  /-- Compare the variables in any two arrays. -/
  compare : ∀ f ∈ L, f ∈ arraysOn S B S → ∀ g ∈ L, g ∈ arraysOn S B S →
    ∃ h ∈ L, ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, row h (ZFSet.pair x y) z ↔
      atLetter f x z = atLetter g y z

/-- The operations for recording fields and recognizing their bounds. -/
structure JointMonitor (S B L : ZFSet.{u}) (N : Device.{u}) (q : ZFSet.{u}) : Prop
    extends JointOps S B L where
  /-- Test a degree and weight bound. -/
  bounds : Indexed S L (N.bounded q)
  /-- Test a coefficient bound. -/
  sizes : Indexed S L (N.faint q)

theorem joint_ops (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r) :
    ∀ᶠ δ in clubs V, JointOps S B (early B r δ) := by
  have hS := hs.domain
  have hC : Definable2 V fun f g ↦ ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S,
      row g (ZFSet.pair x y) z ↔ atLetter f x z = y := by
    unfold row atLetter
    zfdef [def_app, app_mem]
  have hE : Definable3 V fun f g h ↦ ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S,
      row h (ZFSet.pair x y) z ↔ atLetter f x z = atLetter g y z := by
    unfold row atLetter
    zfdef [def_app, app_mem]
  filter_upwards [ops F hs hr, joint_pull F hs hr (.left .var), joint_pull F hs hr (.right .var),
    early_columns F.alg hs hr, hr.choose hr.growth hC, choose_two hr hE] with
    δ h₀ h₁ h₂ h₃ h₄ h₅
  exact ⟨h₀, h₁, h₂, h₃, fun _ hf ha ↦ h₄ _ hf (constant_rows F.alg ha),
    fun _ hf ha _ hg hb ↦ h₅ _ hf _ hg (compare_rows F.alg ha hb)⟩

theorem joint_monitor (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r)
    (hn : N.Correct q) (hq : q ∈ V) :
    ∀ᶠ δ in clubs V, JointMonitor S B (early B r δ) N q := by
  have hS := hs.domain
  have hω := omega_mem (M := V)
  have hb : Definable2 V fun e g ↦ ∀ t ∈ S, ∀ z ∈ S, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) z ↔ N.bounded q e t z n := by
    unfold row Device.bounded input
    zfdef [N.first.defn (V := V), internal_left.mem, internal_left.defn]
  have hh : Definable2 V fun e g ↦ ∀ t ∈ S, ∀ z ∈ S, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) z ↔ N.faint q e t z n := by
    unfold row Device.faint input
    zfdef [N.second.defn (V := V), internal_left.mem, internal_left.defn,
      internal_right.mem, internal_right.defn]
  let _ := Language.numerical F hs
  filter_upwards [joint_ops F hs hr, hr.choose hr.growth hb, hr.choose hr.growth hh]
    with δ ho hb hh
  exact ⟨ho, fun _ he ↦ hb _ he (Device.joint_sizes (m := language F) hn (early_sub he)),
    fun _ he ↦ hh _ he (Device.joint_smalls (m := language F) hn (early_sub he))⟩

end TopologyByExample.Forcing.CaptureSmall.Germ
