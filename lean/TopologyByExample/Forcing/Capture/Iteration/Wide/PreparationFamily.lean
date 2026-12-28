/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.ForcingFamily
public import TopologyByExample.Forcing.Capture.Iteration.Wide.ProjectedRows
public import TopologyByExample.Forcing.Model.Elements

/-!
# The family of restricted preparations

The conditions at a cut are precisely those conditions of the whole
preparation supported below the cut. This gives a uniform definition
of the condition set and order from a single parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : ZFSet.{u}}

/-- Definability of the condition and order sets as functions of the cut. -/
theorem prep_graph (hd : D ∈ V) (ho : D.IsOrdinal) (wide : Bool) :
    Definable3 V fun i A l ↦ ∃ h : i ∈ D,
      A = (prep (trans hd h) wide).P ∧ l = (prep (trans hd h) wide).le := by
  have hp := (prep hd wide).P_mem
  have h : Definable3 V fun i A l ↦ i ∈ D ∧
      (∀ p ∈ V, p ∈ A ↔ p ∈ (prep hd wide).P ∧ ∀ t ∈ p, dom t ⊆ i) ∧
      (∀ z ∈ V, z ∈ l ↔ ∃ p ∈ A, ∃ q ∈ A, z = ZFSet.pair p q ∧ q ⊆ p) := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  beta_reduce
  by_cases hi : ρ 0 ∈ D
  · let P := prep (trans hd hi) wide
    have ha : ∀ p, p ∈ P.P ↔ p ∈ (prep hd wide).P ∧ ∀ t ∈ p, dom t ⊆ ρ 0 := by
      intro p
      refine ⟨fun h ↦ ?_, fun h ↦ (prep_at h.1 (trans hd hi)).mpr h.2⟩
      have hp := prep_mono hd (ho.isTransitive _ hi) h
      exact ⟨hp, (prep_at hp (trans hd hi)).mp h⟩
    constructor
    · rintro ⟨_, hA, hl⟩
      have e := (eq_iff_forall_mem (hρ 1) P.P_mem).mpr fun p h ↦ (hA p h).trans (ha p).symm
      rw [e] at hl
      exact ⟨hi, e, (eq_iff_forall_mem (hρ 2) P.le_mem).mpr fun z h ↦
        (hl z h).trans ZFSet.mem_pairSep.symm⟩
    rintro ⟨_, e, e'⟩
    rw [e, e']
    exact ⟨hi, fun p _ ↦ ha p, fun _ _ ↦ ZFSet.mem_pairSep⟩
  exact ⟨fun h ↦ (hi h.1).elim, fun ⟨hi', _⟩ ↦ (hi hi').elim⟩

/-- The restricted preparations form a definable family below the full order. -/
def prepFamily (hd : D ∈ V) (ho : D.IsOrdinal) (wide : Bool) : ForcingFamily V D where
  poset _ hi := prep (trans hd hi) wide
  graph := prep_graph hd ho wide
  bound := (prep hd wide).P
  bound_mem := (prep hd wide).P_mem
  sub i hi _ := prep_mono hd (ho.isTransitive i hi)
  one := ∅
  one_mem := empty_mem _
  top _ _ := rfl

end TopologyByExample.Forcing.CapturePatterns
