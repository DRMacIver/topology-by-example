/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.SignedStages
public import TopologyByExample.Forcing.Capture.Frame.Start.Borel

/-!
# Uniform auxiliary conditions on the guides

Only fixed ground data are needed in the two uniform formulas. On a
fan the filter must also realize the speed or column requirements.
On a tree the ordinal identifying the guide determines its tag.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

variable {N : Device.{u}} {U b T R : ZFSet.{u}}

open CaptureTraces

variable {H j C F W t η a : ZFSet.{u}}

/-- The parameter supplies the common data, the fan data and the two level domains. -/
def parameters (S A w q H π C T U Ω : ZFSet.{u}) :=
  CaptureFormula.pack (CaptureFormula.pack S A w q) (CaptureFormula.pack H π C T) U Ω

/-- Auxiliary requirement at a fan stem. -/
def fanAux (N : Device.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (R Z j W t : ZFSet.{u}) : Prop :=
  With4 V Z fun a b U Ω ↦ With4 V a fun S A w q ↦ With4 V b fun H π C T ↦
    ∃ B ∈ V, B = generated V S A ∧ ∃ J ∈ V, J = apply H (ZFSet.pair j t) ∧
      Signed N S B U Ω π w q J R ∧
      (ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Speed V (apply R ∅) C W) ∧
      (¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Extra V (apply R ∅) T W)

/-- Auxiliary requirement for a tree guide. -/
def treeAux (N : Device.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (R Z j π η : ZFSet.{u}) : Prop :=
  With4 V Z fun a b U _ ↦ With4 V a fun S A w q ↦ With4 V b fun H _ _ _ ↦
    ∃ B ∈ V, B = generated V S A ∧ ∃ J ∈ V, J = apply H (ZFSet.pair j (apply w η)) ∧
      Signed N S B U U π w q J R

theorem fan_uniform (N : Device.{u}) :
    Uniform.{u} fun V _ ρ ↦ fanAux N V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold fanAux With4 CaptureFormula.pack
  uform [CaptureFormula.Term.generated, CaptureFormula.Term.value, signed N, speed, extra]

theorem tree_uniform (N : Device.{u}) :
    Uniform.{u} fun V _ ρ ↦ treeAux N V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold treeAux With4 CaptureFormula.pack
  uform [CaptureFormula.Term.generated, CaptureFormula.Term.value, signed N]

variable (hS : S ∈ V) (ha : A ∈ V) (hw : w ∈ V) (hq : q ∈ V)
  (hH : H ∈ V) (hf : F ∈ V) (hc : C ∈ V) (ht : T ∈ V) (hu : U ∈ V) (ho : Ω ∈ V)

include hS ha hw hq hH hf hc ht hu ho

theorem parameters_mem : parameters S A w q H F C T U Ω ∈ V :=
  CaptureFormula.pack_mem (CaptureFormula.pack_mem hS ha hw hq)
    (CaptureFormula.pack_mem hH hf hc ht) hu ho

theorem fan_unpack (hj : j ∈ V) (ht' : t ∈ V) :
    fanAux N V R (parameters S A w q H F C T U Ω) j W t ↔
      Signed N S (generated V S A) U Ω F w q (apply H (ZFSet.pair j t)) R ∧
        (ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Speed V (apply R ∅) C W) ∧
        (¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Extra V (apply R ∅) T W) := by
  rw [fanAux, parameters, with4_iff (CaptureFormula.pack_mem hS ha hw hq)
    (CaptureFormula.pack_mem hH hf hc ht) hu ho, with4_iff hS ha hw hq, with4_iff hH hf hc ht]
  exact ⟨fun ⟨_, _, hb, _, _, hJ, hh⟩ ↦ hb ▸ hJ ▸ hh,
    fun hh ↦ ⟨_, generated_mem _ hS _ ha, rfl, _, apply_mem hH (pair_mem hj ht'), rfl, hh⟩⟩

theorem tree_unpack (hj : j ∈ V) (hη : η ∈ V) :
    treeAux N V R (parameters S A w q H F C T U Ω) j π η ↔
      Signed N S (generated V S A) U U π w q (apply H (ZFSet.pair j (apply w η))) R := by
  rw [treeAux, parameters, with4_iff (CaptureFormula.pack_mem hS ha hw hq)
    (CaptureFormula.pack_mem hH hf hc ht) hu ho, with4_iff hS ha hw hq, with4_iff hH hf hc ht]
  exact ⟨fun ⟨_, _, hb, _, _, hJ, hh⟩ ↦ hb ▸ hJ ▸ hh, fun hh ↦
    ⟨_, generated_mem _ hS _ ha, rfl, _, apply_mem hH (pair_mem hj (apply_mem hw hη)), rfl, hh⟩⟩

end Rule

end TopologyByExample.Forcing.CaptureSmall
