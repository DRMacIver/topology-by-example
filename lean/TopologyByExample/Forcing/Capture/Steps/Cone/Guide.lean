/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.TestGuide
public import TopologyByExample.Forcing.Capture.Steps.Cone.Tests
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored

/-!
# Measurable guides on positive cones

The positive predicates on the cone have an internal presentation,
and the fibre theorem provides the uniform test. A guide on the
configuration algebra then selects a filter of conditions. Its
decisions on jointly Borel relations are Borel in the parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureFrame
open Capture.Trace (Large TestGuide Presents Scheme row binary_row)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m n U A I : ZFSet.{u}}
  {R Γ : ZFSet.{u} → ZFSet.{u} → Prop}
variable (C : PositiveCone V X n)

/-- The ideal on a cone satisfies the uniform positivity axioms. -/
theorem positivity (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X) :
    Capture.Trace.Positive S (tests V X S) C.accepts C.base where
  letters := h.tuple_borel hs C.arity C.base_borel
  witness _ hp := by
    obtain ⟨z, -, -, -, hz⟩ := hp _ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
    exact ⟨z, ZFSet.mem_sep.mp hz⟩
  mono _ _ hp he := positive_mono hp fun _ hz ↦ by
    obtain ⟨hz, hr⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.mem_sep.mpr ⟨hz, he _ hz hr⟩
  cover R T _ hp he := by
    by_cases ht : C.accepts T
    · exact .inl ht
    have hn : ¬ Positive V X n (ZFSet.sep T (ZFSet.sep R C.base)) := by
      intro hh
      exact ht (positive_mono hh fun _ hz ↦ ZFSet.mem_sep.mpr
        ⟨(ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hz).1).1, (ZFSet.mem_sep.mp hz).2⟩)
    refine .inr (positive_mono (Positive.remove hp hn) fun z hz ↦ ?_)
    obtain ⟨hz, hnot⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨hz, hr⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.mem_sep.mpr ⟨hz, (he z hz hr).resolve_left hnot⟩
  test _ := C.accepts_test h hs hf

/-- Internal subsets, including non-Borel ones, suffice to code positivity. -/
theorem presents : ∃ I, Presents V C.accepts I C.base := by
  have hx := C.ground
  have hn := C.arity_mem
  refine ⟨ZFSet.sep (Positive V X n) (powersetIn V C.base),
    sep_mem_of_definable (by zfdef [def_positive]) (powersetIn_mem C.base_mem), fun R hr ↦ ?_⟩
  exact (ZFSet.mem_sep.trans
    (and_iff_right ((mem_powersetIn C.base_mem).mpr ⟨hr, ZFSet.sep_subset⟩))).symm

/-- An internal filter of conditions deciding Borel sets, with Borel limits. -/
structure Guide (C : PositiveCone V X n) (U : ZFSet.{u}) : Prop where
  /-- The filter belongs to the model. -/
  mem : U ∈ V
  /-- The chosen sets form a filter in the forcing order. -/
  filter : IsFilter C.poset U.toSet
  /-- Every Borel subset of the base is decided. -/
  decide : ∀ A ∈ borel V X n, A ⊆ C.base → A ∈ U ∨ C.base \ A ∈ U
  /-- Guide limits of joint Borel tests are Borel. -/
  limits : ∀ m ∈ ZFSet.omega.{u}, ∀ R, BorelPair V X m n R →
    Test V X m fun x ↦ Large U (R x)

/-- A configuration guide on this alphabet is a guide on the cone. -/
theorem guide_of_testGuide (h : Base V X S) (hs : Sections V X)
    (hu : TestGuide V S (tests V X S) C.base C.accepts Γ U) : C.Guide U := by
  have hsub {A} (ha : A ∈ U) : A ∈ C.poset.P := by
    have he : ZFSet.sep (fun t ↦ t ∈ A) (tuples V X n) = A := by
      ext z
      exact ZFSet.mem_sep.trans (and_iff_right_of_imp fun hz ↦ C.base_subset (hu.sub _ ha hz))
    exact C.mem_iff.mpr ⟨he ▸ h.read_tuples C.arity (hu.test ha),
      positive_mono (hu.positive _ ha) fun _ hz ↦ (ZFSet.mem_sep.mp hz).2, hu.sub _ ha⟩
  refine ⟨hu.mem, ⟨fun _ ha ↦ hsub ha, hu.univ, ?_, ?_⟩,
    fun A ha ↦ hu.decide A (h.tuple_borel hs C.arity ha), ?_⟩
  · intro A D ha hd hle
    exact hu.mono _ ha _ (h.tuple_borel hs C.arity (C.borel_of_mem hd)) (C.sub hd)
      ((C.le_iff (hsub ha) hd).mp hle)
  · intro A D ha hd
    have hi := hu.inter _ ha _ hd
    exact ⟨_, hi, (C.le_iff (hsub hi) (hsub ha)).mpr fun _ hz ↦ (ZFSet.mem_inter.mp hz).1,
      (C.le_iff (hsub hi) (hsub hd)).mpr fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩
  intro m hm R hr
  let e := ZFSet.pairSep R (tuples V X m) (tuples V X n)
  have ht := hu.limits (row e) (binary_row (h.algebra hs) (h.joint_test hs hm C.arity hr))
  refine (h.read_tuples hm ht.test).of_iff fun x hx ↦ ?_
  rw [ZFSet.mem_sep, and_iff_right (h.tuples_sub hm hx)]
  have he {A z} (ha : A ∈ U) (hz : z ∈ A) : row e x z ↔ R x z := by
    rw [row, Filling.pair_mem_pairSep, and_iff_right hx, and_iff_right (C.tuple (hsub ha) hz)]
  exact ⟨fun ⟨_, ha, hh⟩ ↦ ⟨_, ha, fun _ hz ↦ (he ha hz).mp (hh _ hz)⟩,
    fun ⟨_, ha, hh⟩ ↦ ⟨_, ha, fun _ hz ↦ (he ha hz).mpr (hh _ hz)⟩⟩

end TopologyByExample.Forcing.PositiveCone
