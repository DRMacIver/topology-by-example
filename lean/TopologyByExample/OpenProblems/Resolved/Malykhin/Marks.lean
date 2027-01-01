/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Run

/-!
# Values favoured by stems

For a table of decisions below a condition, mark a number at a
stem if every permitted condition with that stem can still put the
number into the set. Failure to mark a number has a witness whose
assignment precludes its appearance at almost all immediate successors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

/-- The marks of Y in the cone below p. -/
def Marks (R O F e Y p W : ZFSet.{u}) : Prop :=
  ∀ t ∈ natSeqs.{u}, ∀ j ∈ ZFSet.omega, ZFSet.pair t j ∈ W ↔
    ∀ q ∈ O, ∀ φ ∈ F, ZFSet.pair q (ZFSet.pair t φ) ∈ e → ZFSet.pair q p ∈ R →
      ∃ r ∈ O, ZFSet.pair r q ∈ R ∧ ZFSet.pair r j ∈ Y

namespace Run

variable (g : Run V I O R e H) {W : ZFSet.{u}}

include g

theorem marks (hp : p ∈ O) (hy : Y ∈ V) :
    ∃ W ∈ V, Marks R O (assignments V I) e Y p W := by
  have ho := g.omem
  have hf := assignments_mem g.imem
  have he := g.emem
  have hr := g.rmem
  have hpV := trans ho hp
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let P (s j : ZFSet.{u}) := ∀ q ∈ O, ∀ φ ∈ assignments V I,
    ZFSet.pair q (ZFSet.pair s φ) ∈ e → ZFSet.pair q p ∈ R →
      ∃ r ∈ O, ZFSet.pair r q ∈ R ∧ ZFSet.pair r j ∈ Y
  have hd : Definable2 V P := by unfold P; zfdef
  exact ⟨_, pairSep_mem hd natSeqs_mem hw, fun s hs j hj ↦
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hs, hj, h⟩⟩⟩

theorem positive_marked (hm : Marks R O (assignments V I) e Y p W) (hr : Reads R H X Y)
    (hq : q ∈ O) (hd : Entry (assignments V I) e q s φ) (hj : j ∈ ZFSet.omega)
    (h : ZFSet.pair q j ∈ Y) : ZFSet.pair s j ∈ W := by
  refine (hm s hd.1 j hj).mpr fun r hro ψ hψ he _ ↦ ?_
  obtain ⟨v, hv, hvq, hvr⟩ := g.common hq hro hd ⟨hd.1, hψ, he⟩
  exact ⟨v, hv, hvr, hr.1 _ _ _ hvq h⟩

theorem small_gap (hm : Marks R O (assignments V I) e Y p W) (hs : s ∈ natSeqs.{u})
    (hj : j ∈ ZFSet.omega) : ¬ Positive I fun k ↦ Avoid.Gap W s k j := by
  intro h
  by_cases hsj : ZFSet.pair s j ∈ W
  · exact h ⟨∅, g.ideal.2.2.1 _ ZFSet.omega_zero, fun _ _ hk ↦ (hk.2 hsj).elim⟩
  rw [hm _ hs _ hj] at hsj
  push Not at hsj
  obtain ⟨q, hq, φ, hφ, he, hqp, hno⟩ := hsj
  refine (mem_assignments.mp hφ).2.2 s hs (positive_mono h fun k hk hg ↦ ?_)
  by_contra hfree
  obtain ⟨v, hv, hvq, hd⟩ := g.extend hq ⟨hs, hφ, he⟩ hk hfree
  obtain ⟨t, ht, htv, hty⟩ := (hm _ hd.1 j hj).mp hg.1 v hv φ hφ hd.2.2 (g.compose hvq hqp)
  exact hno t ht (g.compose htv hvq) hty

/-- A condition and a side assignment can be required at the same time. -/
theorem refine_with (hp : p ∈ H) (hψ : ψ ∈ assignments V I) :
    ∃ q ∈ H, ZFSet.pair q p ∈ R ∧
      ∃ t φ, Entry (assignments V I) e q t φ ∧ ψ ⊆ φ := by
  obtain ⟨v, hv, u, χ, hχ, hs⟩ := g.add_assignment hψ
  obtain ⟨q, hq, hqp, hqv⟩ := g.directed _ hp _ hv
  obtain ⟨t, φ, hd⟩ := g.decode (g.carrier hq)
  exact ⟨q, hq, hqp, t, φ, hd,
    hs.trans ((g.below (g.carrier hq) (g.carrier hv) hd hχ).mp hqv).2.1⟩

end Run

end TopologyByExample.Forcing.Malykhin
