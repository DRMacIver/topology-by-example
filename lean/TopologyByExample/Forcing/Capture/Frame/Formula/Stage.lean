/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Tokens

/-!
# A single formula governing every stage of the iteration

A function on the natural numbers requests a predictor. Other objects
are passed to the auxiliary requirement, which can ask for coding the
named subset of the graph family or impose no further restriction.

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

/-- An auxiliary requirement, to be applied when the slot is not a speed. -/
structure Auxiliary where
  /-- Its arguments are the filter, the fixed parameters and the evaluated slot. -/
  test : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- A single choice of formula works in every model. -/
  uniform : Uniform.{u} fun V _ ρ ↦ test V (ρ 0) (ρ 1) (ρ 2)

/-- No extra requirement. -/
def idle : Auxiliary.{u} where
  test _ _ _ _ _ := True
  uniform := (CaptureFormula.eq (.var 0) (.var 0)).of_iff fun _ _ _ _ ↦ by simp

/-- Request a pseudointersection which splits the graph family. -/
def graph : Auxiliary.{u} where
  test V _ := Encode V
  uniform := encode

variable {J W Z T R j : ZFSet.{u}} {L : Auxiliary.{u}}

/-- One formula for all the stages. -/
def Stage (L : Auxiliary.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (U Z _j W : ZFSet.{u}) : Prop :=
  ∃ a ∈ V, ∃ b ∈ V, ∃ c ∈ V, Z = ZFSet.pair a (ZFSet.pair b c) ∧
    Common V U a ∧ (ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Speed V U b W) ∧
    (¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega W → L.test V U c W)

/-- Uniformity of the whole stage specification. -/
theorem stage (L : Auxiliary.{u}) :
    Uniform.{u} fun V _ ρ ↦ Stage L V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Stage
  uform [common, speed, L.uniform]

/-- Fixed parameters selected in the ground model. -/
structure Data (M : Set ZFSet.{u}) [TransitiveModel M] (S X A : ZFSet.{u}) where
  /-- The class of widths. -/
  C : ZFSet.{u}
  /-- The class of alphabet bounds. -/
  K : ZFSet.{u}
  /-- These are the desired scales. -/
  scales : Scales M C K
  /-- The configuration domain is in the ground model. -/
  domain : S ∈ M
  /-- The generators are in the ground model. -/
  generators : A ∈ M
  /-- The pairing graph. -/
  J : ZFSet.{u}
  /-- The graph is in the ground model. -/
  mem : J ∈ M
  /-- It codes the standard pairing. -/
  pair : Pairing J
  /-- The numbering of sequences. -/
  e : ZFSet.{u}
  /-- The numbering belongs to the ground model. -/
  num : e ∈ M
  /-- Distinct sequences get distinct numbers. -/
  inj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega e
  /-- The recoding of the vertex family. -/
  R : ZFSet.{u}
  /-- Its range serves as the witness to failure of Borel's conjecture. -/
  recode : Recoding M X R

/-- Choose all the auxiliary parameters in the ground model. -/
theorem data (hs : S ∈ M) (ha : A ∈ M) (hr : Recoding M X R) :
    Nonempty (Data M S X A) := by
  obtain ⟨C, K, hc⟩ := scales M
  obtain ⟨J, hj, hp⟩ := pairing M
  obtain ⟨e, he, hi⟩ := isCountableIn_finSeqs_omega (M := M)
  exact ⟨C, K, hc, hs, ha, J, hj, hp, e, he, hi, R, hr⟩

namespace Data

variable (D : Data M S X A)

/-- Supply the fixed parameter of the auxiliary requirement. -/
def token (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (pack S A D.C D.K)
    (ZFSet.pair (pack D.J (finSeqs ZFSet.omega) D.e (ran D.R)) T)

/-- The token may be used as ground parameter. -/
theorem token_mem (ht : T ∈ M) : D.token T ∈ M :=
  pair_mem (pack_mem D.domain D.generators D.scales.widths.mem D.scales.sizes.mem)
    (pair_mem (pack_mem D.mem (finSeqs_mem_of_mem omega_mem) D.num D.recode.candidate.mem) ht)

/-- Read the specification as the mathematical requirements in the intermediate model. -/
theorem stage_iff (hmv : M ⊆ V) (ht : T ∈ M) (he : B = generated V S A)
    (hb : Algebra S B) (hu : U ∈ V) :
    Stage L V U (D.token T) j W ↔ NodeFilter M V S B U ∧
      (ZFSet.IsFunc ZFSet.omega ZFSet.omega W → Predicting U D.e W (ran D.R)) ∧
      (¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega W → L.test V U T W) := by
  have hc := common_iff hmv D.domain D.generators D.scales he hb hu
  have hp := speed_iff (U := U) (W := W) (hmv D.mem) D.pair (hmv D.num)
    (hmv D.recode.candidate.mem)
  constructor
  · rintro ⟨a, -, b, -, c, -, heq, hf, hs, ha⟩
    simp only [token, ZFSet.pair_inj] at heq
    obtain ⟨rfl, rfl, rfl⟩ := heq
    exact ⟨hc.mp hf, fun h ↦ hp.mp (hs h), ha⟩
  · rintro ⟨hf, hs, ha⟩
    exact ⟨_, hmv (pack_mem D.domain D.generators D.scales.widths.mem D.scales.sizes.mem),
      _, hmv (pack_mem D.mem (finSeqs_mem_of_mem omega_mem) D.num D.recode.candidate.mem),
      _, hmv ht, rfl, hc.mpr hf, fun h ↦ hp.mpr (hs h), ha⟩


/-- Once the trace hypotheses hold in a prefix, any slot may be served. -/
theorem serve (hmv : M ⊆ V) (h1 : aleph1In V = aleph1In M)
    (ht : T ∈ M) (he : B = generated V S A) (F : Frame V S X B)
    (hs : Stored V S B) (hl : Localizes M V S B) (hw : W ∈ V)
    (ha : ¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega W →
      ∃ U, NodeFilter M V S B U ∧ L.test V U T W) :
    ∃ U ∈ V, Narrow.IsUltra V U ∧ Stage L V U (D.token T) j W := by
  by_cases h : ZFSet.IsFunc ZFSet.omega ZFSet.omega W
  · obtain ⟨U, hu, hh, hm, hf, hp, -⟩ := prediction_guide hmv F hs hl (D.recode.mono hmv h1)
      (hmv D.num) D.inj (mem_omegaFunsIn.mpr ⟨hw, h⟩) (decision_tasks F hs)
    exact ⟨_, hu, hh, (D.stage_iff hmv ht he F.alg hu).mpr
      ⟨⟨hu, hh, hm, hf⟩, fun _ ↦ hp, fun hn ↦ (hn h).elim⟩⟩
  obtain ⟨U, hu, hu'⟩ := ha h
  exact ⟨_, hu.mem, hu.ultra, (D.stage_iff hmv ht he F.alg hu.mem).mpr
    ⟨hu, fun hh ↦ (h hh).elim, fun _ ↦ hu'⟩⟩

/-- In the absence of a coding requirement a spare prediction step suffices. -/
theorem serve_idle (hmv : M ⊆ V) (h1 : aleph1In V = aleph1In M)
    (he : B = generated V S A) (F : Frame V S X B)
    (hs : Stored V S B) (hl : Localizes M V S B) (hw : W ∈ V) :
    ∃ U ∈ V, Narrow.IsUltra V U ∧ Stage idle V U (D.token ∅) j W := by
  apply D.serve hmv h1 (empty_mem M) he F hs hl hw
  intro _
  have hf : idFunc ZFSet.omega ∈ omegaFunsIn V :=
    mem_omegaFunsIn.mpr ⟨idFunc_mem omega_mem, (isBijection_idFunc _).1.1⟩
  obtain ⟨U, _, hu, -⟩ := node_predicting hmv F hs hl (D.recode.mono hmv h1) hf
  exact ⟨U, hu, trivial⟩

/-- The ground token for coding subsets of the graph family. -/
def graphs (P : Params M) : ZFSet.{u} :=
  pack D.J (aleph1In M) P.E ∅

/-- Membership of the coding parameter. -/
theorem graphs_mem (P : Params M) : D.graphs P ∈ M :=
  pack_mem D.mem aleph1In_mem P.E_mem (empty_mem M)

/-- A graph-coding stage exists as long as the graph parameters remain valid. -/
theorem serve_graph {P : Params M} (hmv : M ⊆ V) (h1 : aleph1In V = aleph1In M)
    (he : B = generated V S A) (F : Frame V S X B)
    (hs : Stored V S B) (hl : Localizes M V S B) (hw : W ∈ V) (hv : P.Valid V) :
    ∃ U ∈ V, Narrow.IsUltra V U ∧ Stage graph V U (D.token (D.graphs P)) j W := by
  apply D.serve hmv h1 (D.graphs_mem P) he F hs hl hw
  intro _
  obtain ⟨U, hu, hc⟩ := Coding.node_coding hmv F hs hl hv hw
  exact ⟨U, hu, (encode_iff hmv (hmv D.mem) D.pair P).mpr hc⟩

end Data

/-- No subset of an ordinal can be mistaken for a requested speed. -/
theorem not_speed {w : ZFSet.{u}} (hw : w.IsOrdinal) (hs : W ⊆ w) :
    ¬ ZFSet.IsFunc ZFSet.omega ZFSet.omega W := by
  intro h
  obtain ⟨y, he, -⟩ := h.2 ∅ (zfNat_mem_omega 0)
  have ht := (hw.mem (hs he)).isTransitive
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.pair ∅ y :=
    ht {∅} (by simp [ZFSet.pair]) (by simp)
  have h0 : (∅ : ZFSet.{u}) = {∅} ∨ (∅ : ZFSet.{u}) = {∅, y} := by
    simpa [ZFSet.pair] using h0
  have hz : (∅ : ZFSet.{u}) ∈ (∅ : ZFSet.{u}) := by
    rcases h0 with h0 | h0
    · exact (congrArg (fun a : ZFSet.{u} ↦ (∅ : ZFSet.{u}) ∈ a) h0).mpr
        (ZFSet.mem_singleton.mpr rfl)
    · exact (congrArg (fun a : ZFSet.{u} ↦ (∅ : ZFSet.{u}) ∈ a) h0).mpr
        (by simp)
  exact ZFSet.mem_irrefl _ hz

end TopologyByExample.Forcing.CaptureFormula
