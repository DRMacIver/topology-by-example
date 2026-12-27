/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Relabel
public import TopologyByExample.Forcing.Capture.Signs.Small.Settled

/-!
# The demands of a sign row

For each earlier list of moving variables prescribe the sign of
its label. For each earlier field with uniformly vanishing coefficients
prescribe a small value. The conditions of each demand are trace tests
on all parameters at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

variable {W Y Z U A v l : ZFSet.{u}}

/-- Every letter supplies a variable in the proposed pool. -/
def Inside (W i t : ZFSet.{u}) :=
  ∀ l ∈ ZFSet.omega, atLetter (array i) t l ∈ W

/-- The germ does not have a constant value. -/
def Moving (S Q i t : ZFSet.{u}) := ¬ ∃ y ∈ S, fixed Q i t y

/-- The germ receives a positive sign. -/
def Wanted (S A E Q s w c k Z i t : ZFSet.{u}) :=
  ∃ z ∈ Z, Tagged S A E Q s w c k i t z

/-- A prescription for the sign of a variable. -/
def Literal (S A E Q s w c k Z W i t l : ZFSet.{u}) :=
  Inside W i t → Moving S Q i t →
    (atLetter (array i) t l ∈ Z ↔ Wanted S A E Q s w c k Z i t)

/-- A prescription for the value of a numerical field. -/
def Numeric (N : Device.{u}) (q U Z v e d n t l : ZFSet.{u}) :=
  Valid N q U e t d → N.pass q e t v Z l n

/-- A test code describes exactly the required letters. -/
def Describes (S g : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∀ t ∈ S, ∀ l ∈ ZFSet.omega, row g t l ↔ R t l

/-- A statement about the value of an array at one letter. -/
def TestAt (W f t l : ZFSet.{u}) := ∃ z ∈ W, row f (ZFSet.pair t l) z

theorem at_iff (h : Array S B f) (ht : t ∈ S) (hl : l ∈ ZFSet.omega) :
    TestAt W f t l ↔ atLetter f t l ∈ W := by
  simp [TestAt, h.at_iff ht hl]

theorem literal_code (F : Frame V S X B) (hs : Stored V S B)
    (H : Catalogue V S X B A E Q s w c) (hk : k ∈ S) (hz : Z ∈ B) (hw : W ∈ B)
    (hi : i ∈ A) (hf : Array S B (array i)) :
    ∃ g ∈ B, Describes S g (Literal S A E Q s w c k Z W i) := by
  have a := F.alg
  have hω := F.naturals
  have hin : Unary S B (Inside W i) := by
    have he : Unary S B fun t ↦ ∀ l ∈ ZFSet.omega, TestAt W (array i) t l := by
      unfold TestAt
      trace_def a [binary_row a hf.mem]
    exact Read.of_iff a.toDomain he fun _ hρ ↦
      forall_congr' fun _ ↦ forall_congr' fun hl ↦ at_iff hf (hρ 0) hl
  let R t l := Inside W i t → Moving S Q i t →
    (TestAt Z (array i) t l ↔ Wanted S A E Q s w c k Z i t)
  have hr : Binary S B R := by
    unfold R Moving TestAt Wanted
    trace_def a [hin, H.scalar a hi, binary_row a hf.mem, H.graph_test F hs hk hi]
  refine ⟨_, hr.test, fun t ht l hl ↦ (row_code (Γ := R) a.toDomain ht (a.nat hl)).trans ?_⟩
  simp only [R, Literal, at_iff hf ht hl]

theorem valid_test (F : Frame V S X B) (hs : Stored V S B) (hn : N.Correct q)
    (hu : Ultra V U) (hm : Measurable S B U) (he : e ∈ B) (hd : d ∈ ZFSet.omega) :
    Unary S B fun t ↦ Valid N q U e t d := by
  let _ := Language.numerical F hs
  obtain ⟨g, hg, hg'⟩ := Device.sizes (m := language F) hn he
  obtain ⟨b, hb, hb'⟩ := Device.smalls (m := language F) hn he
  have a := F.alg
  have hω := F.naturals
  have hd' := a.nat hd
  have hr : Unary S B fun t ↦ Large U (row g (ZFSet.pair t d)) ∧
      ∀ m ∈ ZFSet.omega, Large U (row b (ZFSet.pair t m)) := by
    refine Read.and a ((hm _ (binary_row a hg)).app (.pair (.var 0) (.const hd'))) ?_
    exact Read.ballA a hω ((hm _ (binary_row a hb)).app (.pair (.var 1) (.var 0)))
  refine Read.of_iff a.toDomain hr fun ρ hρ ↦ and_congr ?_
    (forall_congr' fun _ ↦ forall_congr' fun hh ↦ congr hu fun l hl ↦ hb' _ (hρ 0) _ hl _ hh)
  exact congr hu fun l hl ↦ hg' _ (hρ 0) _ hl _ hd

theorem numeric_code (F : Frame V S X B) (hs : Stored V S B) (hn : N.Correct q)
    (hu : Ultra V U) (hm : Measurable S B U) (hz : Z ∈ B)
    (hv : Array S B v) (he : e ∈ B) (hd : d ∈ ZFSet.omega) (hn' : n ∈ ZFSet.omega) :
    ∃ g ∈ B, Describes S g (Numeric N q U Z v e d n) := by
  let _ := Language.numerical F hs
  obtain ⟨b, hb, hb'⟩ := Device.passes (m := language F) hn he hv hz
  have a := F.alg
  have hx := a.nat hn'
  let R t l := Valid N q U e t d → row b (ZFSet.pair t n) l
  have hr : Binary S B R := by
    unfold R
    trace_def a [valid_test F hs hn hu hm he hd, binary_row a hb]
  refine ⟨_, hr.test, fun t ht l hl ↦ (row_code (Γ := R) a.toDomain ht (a.nat hl)).trans ?_⟩
  exact imp_congr_right fun _ ↦ hb' _ ht _ hl _ hn'

end Levels

end TopologyByExample.Forcing.CaptureSmall
