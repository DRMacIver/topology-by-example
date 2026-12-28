/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Demand
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointAgreement
public import TopologyByExample.Forcing.Capture.Signs.Tests.Parameters

/-!
# Sign and evaluation requirements for a configuration guide

For a moving variable ask for the sign of its label when all its
values belong to a prescribed countable list. The variable and list
may have different parameters. Numerical fields use the ordinary
test for small evaluation on diffuse fields of bounded weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel Capture.Trace Germ Program
open Levels (Valid Numeric Moving Wanted TestAt)
open Check (BasisAt)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B D L A U E Q c v f t x e d n k s w Z q : ZFSet.{u}} {N : Device.{u}}

/-- Every value of this variable is on the specified support list. -/
def Supported (S v t f x : ZFSet.{u}) :=
  ∀ z ∈ S, ∃ i ∈ ZFSet.omega, atLetter v t i = atLetter f x z

theorem supported_iff : Supported S v t f x ↔ ∀ z ∈ S, atLetter f x z ∈ Set.range (seq v t) := by
  constructor
  · intro h z hz
    obtain ⟨i, hi, he⟩ := h z hz
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨i, he⟩
  intro h z hz
  obtain ⟨i, hi⟩ := h z hz
  exact ⟨_, zfNat_mem_omega i, hi⟩

/-- The parameter gives both the basis parameter and the array parameter. -/
def Literal (S A E Q s w c k Z v f u z : ZFSet.{u}) :=
  Supported S v (unpack u).1 f (unpack u).2 → Moving S Q f (unpack u).2 →
    (atLetter f (unpack u).2 z ∈ Z ↔ Wanted S A E Q s w c k Z f (unpack u).2)

/-- A single scheme enforces all applicable earlier requirements. -/
def Requests (N : Device.{u}) (S B D L A s w q k Y Z U E Q c b : ZFSet.{u}) :=
  ∀ W ∈ L, ZFSet.omega ⊆ W → W ⊆ Y → ∀ v ∈ L, BasisAt S B W v →
    (∀ f ∈ L, f ∈ A → Refines S (row b) (Literal S A E Q s w c k Z v f) D) ∧
    ∀ e ∈ L, ∀ d ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      Refines S (row b) (Numeric N q U Z v e d n) D

omit [TransitiveModel V] in
theorem supported_test (F : Frame V S X B) (hv : Array S B v) (hf : f ∈ arraysOn S B S) :
    Binary S B fun t x ↦ Supported S v t f x := by
  have a := F.alg
  have hω := F.naturals
  have hh : Binary S B fun t x ↦ ∀ z ∈ S, ∃ i ∈ ZFSet.omega,
      ∃ y ∈ S, row v (ZFSet.pair t i) y ∧ row f (ZFSet.pair x z) y := by
    trace_def a [binary_row a hv.mem, binary_row a (ZFSet.mem_sep.mp hf).1]
  refine Read.of_iff a.toDomain hh fun ρ hρ ↦ forall_congr' fun z ↦ forall_congr' fun hz ↦
    exists_congr fun i ↦ and_congr_right fun hi ↦ ?_
  simp only [hv.at_iff (hρ 0) hi, row_atLetter hf (hρ 1) hz]
  exact ⟨fun ⟨_, _, he, he'⟩ ↦ he.trans he'.symm,
    fun he ↦ ⟨_, atLetter_mem hf (hρ 1) hz, he, rfl⟩⟩

theorem literal_test (F : Frame V S X B) (hs : Stored V S B)
    (H : Catalogue V S X B (arraysOn S B S) E Q s w c) (hk : k ∈ S) (hz : Z ∈ B)
    (hv : Array S B v) (hf : f ∈ arraysOn S B S) :
    Binary S B (Literal S (arraysOn S B S) E Q s w c k Z v f) := by
  have a := F.alg
  have h : Binary S B fun x z ↦ TestAt Z f x z := by
    unfold TestAt
    trace_def a [binary_row a (ZFSet.mem_sep.mp hf).1]
  have he : Binary S B fun x z ↦ atLetter f x z ∈ Z := by
    refine Read.of_iff a.toDomain h fun ρ hρ ↦ ?_
    simp only [TestAt, row_atLetter hf (hρ 0) (hρ 1)]
    exact ⟨fun ⟨_, hy, hh⟩ ↦ hh.symm ▸ hy, fun h ↦ ⟨_, h, rfl⟩⟩
  have hm : Unary S B (Moving S Q f) := by unfold Moving; trace_def a [H.scalar a hf]
  have hw : Unary S B (Wanted S (arraysOn S B S) E Q s w c k Z f) := by
    unfold Wanted
    trace_def a [H.graph_test F hs hk hf]
  unfold Literal
  trace_def a [supported_test F hv hf, hm, he, hw]

theorem valid_test (F : Frame V S X B) (hs : Stored V S B) (hn : N.Correct q)
    (hd : D ⊆ S) (hu : TestFilter B D U) (hm : Measurable S B U)
    (he : e ∈ B) (hd' : d ∈ ZFSet.omega) : Unary S B fun t ↦ Valid N q U e t d := by
  let _ := Language.numerical F hs
  obtain ⟨g, hg, hg'⟩ := Device.joint_sizes (m := language F) hn he
  obtain ⟨b, hb, hb'⟩ := Device.joint_smalls (m := language F) hn he
  have a := F.alg
  have hr : Unary S B fun t ↦ Large U (row g (ZFSet.pair t d)) ∧
      ∀ m ∈ ZFSet.omega, Large U (row b (ZFSet.pair t m)) := by
    refine Read.and a ((hm _ (binary_row a hg)).app (.pair (.var 0) (.const (a.nat hd')))) ?_
    exact Read.ballA a F.naturals ((hm _ (binary_row a hb)).app (.pair (.var 1) (.var 0)))
  refine Read.of_iff a.toDomain hr fun ρ hρ ↦ and_congr ?_
    (forall_congr' fun _ ↦ forall_congr' fun hi ↦
      large_congr hu hd fun _ hz ↦ hb' _ (hρ 0) _ hz _ hi)
  exact large_congr hu hd fun _ hz ↦ hg' _ (hρ 0) _ hz _ hd'

theorem numeric_test (F : Frame V S X B) (hs : Stored V S B) (hn : N.Correct q)
    (hd : D ⊆ S) (hu : TestFilter B D U) (hm : Measurable S B U) (hz : Z ∈ B)
    (hv : Array S B v) (he : e ∈ B) (hd' : d ∈ ZFSet.omega) (hn' : n ∈ ZFSet.omega) :
    Binary S B (Numeric N q U Z v e d n) := by
  let _ := Language.numerical F hs
  obtain ⟨b, hb, hb'⟩ := Device.joint_passes (m := language F) hn he hv hz
  have a := F.alg
  have hx := a.nat hn'
  have hr : Binary S B fun t z ↦ Valid N q U e t d → row b (ZFSet.pair t n) z := by
    trace_def a [valid_test F hs hn hd hu hm he hd', binary_row a hb]
  exact Read.of_iff a.toDomain hr fun _ hρ ↦ imp_congr_right fun _ ↦ hb' _ (hρ 0) _ (hρ 1) _ hn'

end TopologyByExample.Forcing.CaptureSmall.JointCheck
