/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Node
public import TopologyByExample.Forcing.Capture.Frame.Formula.Stage

/-!
# A uniform formula for sign coding

The same four parameters work in each intermediate model. They identify the
letters, the column family, the first uncountable ordinal and the finite
subsets of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}


open TreePoset CreatureQSet
open CaptureFormula (With4 with4_iff Auxiliary)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L x Y Z U : ZFSet.{u}} {D : Params M}

/-- The fixed ground parameters in one token. -/
def token (M : Set ZFSet.{u}) [TransitiveModel M] (L x : ZFSet.{u}) :=
  CaptureFormula.pack L x (aleph1In M) (pool ZFSet.omega)

theorem token_mem (hL : Letters M L) (hx : x ∈ M) : token M L x ∈ M :=
  CaptureFormula.pack_mem hL.mem hx aleph1In_mem (pool_mem omega_mem)

/-- The additional requests on the slots used for coding. -/
def Extra (V : Set ZFSet.{u}) (U Z Y : ZFSet.{u}) : Prop :=
  With4 V Z fun L x w T ↦
    (∀ n ∈ ZFSet.omega, Large U fun l ↦
      ∃ j ∈ ZFSet.omega, ∃ A ∈ T, ZFSet.pair (ZFSet.pair j A) l ∈ L ∧
        (n ∈ ZFSet.omega → n ∈ j ∧ n ∈ l)) ∧
    ∀ α ∈ w, Large U fun l ↦
      ∃ i ∈ ZFSet.omega, ∃ A ∈ T, ZFSet.pair (ZFSet.pair i A) l ∈ L ∧
        ∃ p ∈ ZFSet.omega, ZFSet.pair α (ZFSet.pair i p) ∈ x ∧ (p ∈ A ↔ α ∈ Y)

/-- Formula independent of the model. -/
theorem extra : Uniform.{u} fun V _ ρ ↦ Extra V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Extra With4 CaptureFormula.pack Large
  uform

/-- The auxiliary task for coding a subset of the column family. -/
def auxiliary : Auxiliary.{u} where
  test V _ := Extra V
  uniform := extra

theorem extra_iff (hmv : M ⊆ V) (h1 : aleph1In V = aleph1In M) (hL : Letters M L)
    (hx : x ∈ M) : Extra V U (token M L x) Y ↔ Codes V L x Y U := by
  unfold Extra token
  rw [with4_iff (hmv hL.mem) (hmv hx) (hmv aleph1In_mem) (pool_mem omega_mem)]
  rw [← h1]
  exact ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.high, h.right⟩⟩

theorem data (hmv : M ⊆ V) (hL : Letters M L) (hv : D.Valid V) (hy : Y ∈ V) :
    Data V L D.x Y := by
  refine ⟨hL.lift hmv, ⟨hmv D.family.mem, ?_, ?_, ?_⟩, hv.avoiding, hy⟩ <;> rw [hv.aleph1]
  exacts [D.family.sub, D.family.val, D.family.diff]

/-- Solve a coding slot assuming the localization and trace hypotheses. -/
theorem node_extra (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hL : Letters M L) (hv : D.Valid V) (hy : Y ∈ V) :
    ∃ U, NodeFilter M V S B U ∧ Extra V U (token M L D.x) Y := by
  obtain ⟨U, hu, hc⟩ := (data hmv hL hv hy).node hmv F hs hl
  exact ⟨U, hu, (extra_iff hmv hv.aleph1 hL D.family.mem).mpr hc⟩

end TopologyByExample.Forcing.CaptureSmall
