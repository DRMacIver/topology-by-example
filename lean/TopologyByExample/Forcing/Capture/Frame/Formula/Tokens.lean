/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Node
public import TopologyByExample.Forcing.Capture.Frame.Formula.Requests

/-!
# Ground parameters of a stage

Encode each of the three kinds of requirements by a single set parameter,
so the same formula may be used for all stages and all generic prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel TreePoset

open PartitionForcing CreatureQSet Capture.Trace
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S B U A C K H E Y e f α β γ X : ZFSet.{u}} {b c : ℕ → ℕ}

open Capture CaptureTraces

variable {J W Z a d : ZFSet.{u}}

/-- A token carrying four parameter values. -/
def pack (a b c d : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair a b) (ZFSet.pair c d)

/-- A token made of ground parameters belongs to the ground model. -/
theorem pack_mem (ha : S ∈ V) (hb : A ∈ V) (hc : C ∈ V) (hd : K ∈ V) :
    pack S A C K ∈ V :=
  pair_mem (pair_mem ha hb) (pair_mem hc hd)

/-- Read the parameter values out of a token. -/
def With4 (V : Set ZFSet.{u}) (Z : ZFSet.{u})
    (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ a ∈ V, ∃ b ∈ V, ∃ c ∈ V, ∃ d ∈ V, Z = pack a b c d ∧ P a b c d

omit [TransitiveModel V] in
/-- The defining property of a token. -/
theorem with4_iff {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (ha : S ∈ V) (hb : A ∈ V) (hc : C ∈ V) (hd : K ∈ V) :
    With4 V (pack S A C K) P ↔ P S A C K := by
  constructor
  · rintro ⟨a, -, b, -, c, -, d, -, he, hp⟩
    simp only [pack, ZFSet.pair_inj] at he
    obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := he
    exact hp
  · exact fun hp ↦ ⟨_, ha, _, hb, _, hc, _, hd, rfl, hp⟩

/-- The common requirements. -/
def Common (V : Set ZFSet.{u}) [TransitiveModel V] (U Z : ZFSet.{u}) : Prop :=
  With4 V Z (Node V U)

/-- One formula for the common requirements. -/
theorem common : Uniform.{u} fun V _ ρ ↦ Common V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ Node V (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
    (node.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)).of_iff
      fun _ _ _ _ ↦ Iff.rfl
  unfold Common With4 pack
  uform [h]

/-- Decode a common requirement. -/
theorem common_iff (hmv : M ⊆ V) (hs : S ∈ M) (ha : A ∈ M) (hc : Scales M C K)
    (he : B = generated V S A) (hb : Algebra S B) (hu : U ∈ V) :
    Common V U (pack S A C K) ↔ NodeFilter M V S B U :=
  (with4_iff (hmv hs) (hmv ha) (hmv hc.widths.mem) (hmv hc.sizes.mem)).trans
    (node_iff hmv (hmv hs) (hmv ha) hc he hb hu)

/-- The prediction request. -/
def Speed (V : Set ZFSet.{u}) (U Z W : ZFSet.{u}) : Prop :=
  With4 V Z fun J F e X ↦ Prediction J F e X U W

/-- One formula for the prediction request. -/
theorem speed : Uniform.{u} fun V _ ρ ↦ Speed V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Speed With4 pack Prediction Hit
  uform [Term.domain]

/-- Decode a prediction requirement. -/
theorem speed_iff (hj : J ∈ V) (hp : Pairing J) (he : e ∈ V) (hx : X ∈ V) :
    Speed V U (pack J (finSeqs ZFSet.omega) e X) W ↔ Predicting U e W X :=
  (with4_iff hj (finSeqs_mem_of_mem omega_mem) he hx).trans (prediction_iff hp)

/-- The coding request. -/
def Encode (V : Set ZFSet.{u}) (U Z W : ZFSet.{u}) : Prop :=
  With4 V Z fun J w E _ ↦ CodingRequest J w E U W

/-- One formula for the coding request. -/
theorem encode : Uniform.{u} fun V _ ρ ↦ Encode V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Encode With4 pack CodingRequest Large
  uform

/-- Decode a coding requirement. -/
theorem encode_iff (hmv : M ⊆ V) (hj : J ∈ V) (hp : Pairing J) (D : Params M) :
    Encode V U (pack J (aleph1In M) D.E ∅) W ↔ Coding.Codes D W U :=
  (with4_iff hj (hmv aleph1In_mem) (hmv D.E_mem) (empty_mem V)).trans (coding_iff hp D)

end TopologyByExample.Forcing.CaptureFormula
