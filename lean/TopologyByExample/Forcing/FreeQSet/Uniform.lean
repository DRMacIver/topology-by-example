/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Basic
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula

/-!
# A formula for presentations of the separation order

In the conflict test for the two finite coordinates one need only quantify over
points occurring in the range of the second coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel TreePoset CaptureFormula

/-- The compatibility test between a stem and a set of promises is absolute. -/
theorem uniform_noConflict : Uniform.{u} fun _ _ ρ ↦ NoConflict (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun _ _ ρ ↦
      ∀ n ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs, ZFSet.pair n s ∈ ρ 0 →
        ∀ x ∈ ran (ρ 1), ZFSet.pair n x ∈ ρ 1 → ¬ s ⊆ x := by
    unfold rndBinSeqs
    uform_auto [CaptureIteration.words_term]
  exact h.of_iff fun _ _ _ _ ↦
    ⟨fun f n hn s hs ha x hx ↦ f n hn s hs ha x (mem_ran.mpr ⟨n, hx⟩) hx,
      fun f n hn s hs ha x _ ↦ f n hn s hs ha x⟩

private theorem term_sepP : Term.{u} fun V _ ρ ↦ sepP V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ sepP_mem (h 0)) ?_
  simp only [sepP, ZFSet.mem_pairSep, sepA, sepB, rndBinSeqs]
  uform_auto [uniform_noConflict, CaptureIteration.words_term]

private theorem uniform_sepLe : Uniform.{u} fun _ _ ρ ↦
    SepLe (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold SepLe
  uform_auto

/-- A formula for a surjective enumeration respecting the order in both directions. -/
theorem uniform_copy : Uniform.{u} fun V _ ρ ↦ Copy V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ZFSet.IsFunc (aleph1In V) (sepP V (ρ 0)) (ρ 2) ∧
      apply (ρ 2) ∅ = ZFSet.pair ∅ ∅ ∧
      (∀ p ∈ sepP V (ρ 0), ∃ i ∈ aleph1In V, apply (ρ 2) i = p) ∧
      ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V, ZFSet.pair i j ∈ ρ 1 ↔
        SepLe (sepA V) (sepB V (ρ 0)) (apply (ρ 2) i) (apply (ρ 2) j) := by
    unfold sepA sepB rndBinSeqs
    uform_auto [term_sepP, uniform_sepLe, CaptureIteration.words_term]
  exact h.of_iff fun _ _ _ _ ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩,
    fun h ↦ ⟨h.func, h.top, h.onto, h.le⟩⟩

/-- A term for all the reals available for promises at this stage. -/
theorem term_cantor : Term.{u} fun V _ _ ↦ cantorRealsIn V := by
  unfold cantorRealsIn
  uform_auto

/-- Reading out one row from the table is uniform in the generic set. -/
theorem uniform_reads : Uniform.{u} fun _ _ ρ ↦ Reads (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Reads
  uform_auto

/-- A choice of positive promises with an exceptional set contained in the given rows. -/
@[expose] def Allowed (V : Set ZFSet.{u}) [TransitiveModel V] (T G Y : ZFSet.{u}) : Prop :=
  Y ⊆ cantorRealsIn V ∧
    ∀ x ∈ cantorRealsIn V, x ∉ Y → ∃ ξ ∈ aleph1In V, Reads T G ξ x

/-- The restriction on the exceptional set can be imposed by a formula. -/
theorem uniform_allowed : Uniform.{u} fun V _ ρ ↦ Allowed V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Allowed
  uform_auto [uniform_reads, term_cantor]

end TopologyByExample.Forcing.FreeQSet
