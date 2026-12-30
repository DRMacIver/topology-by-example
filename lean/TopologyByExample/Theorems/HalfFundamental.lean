/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathsWithoutSequences
public import TopologyByExample.Theorems.SubmaximalFundamental
import TopologyByExample.Theorems.CoarseningSingular
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Free fundamental groups of T₁⁄₂ spaces without converging injections

The upper set topology of the specialisation order preserves convergence
of sequences, since each convergent sequence has finite range. Thus it
preserves fundamental groups. The order has height at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology WithUpperSet

namespace TopologyByExample.THalfSpace

variable {X : Type*} [TopologicalSpace X]

private theorem seqContinuous_toUpperSet [T0Space X] (hs : ¬ HasNontrivialConvergentSequence X) :
    let _ := specializationOrder X
    SeqContinuous (toUpperSet : X → WithUpperSet X) := by
  intro inst u x hu
  let K := insert x (range u)
  have : SeqCompactSpace K := isSeqCompact_iff_seqCompactSpace.mp
    (isSeqCompact_of_isCompact_countable hu.isCompact_insert_range ((countable_range u).insert x))
  have hf := finite_range_of_seqCompact_of_no_injective_sequence
    (continuous_subtypeVal (p := (· ∈ K))) hs
  rw [Subtype.range_coe] at hf
  have : Finite K := hf
  have hK : Continuous (fun a : K ↦ toUpperSet a.val) := by
    refine continuous_def.mpr fun U ho ↦ isOpen_iff_forall_specializes.mpr fun a b hab ↦ ?_
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ho
      (show toUpperSet b.val ≤ toUpperSet a.val from hab.map continuous_subtypeVal)
  let v (n : ℕ) : K := ⟨u n, .inr (mem_range_self n)⟩
  have hv : Tendsto v atTop (𝓝 (⟨x, mem_insert _ _⟩ : K)) := tendsto_subtype_rng.mpr hu
  exact (hK.tendsto _).comp hv

/-- The fundamental group at each point of a T₁⁄₂ space without injective convergent
sequences is free. -/
theorem free_fundamentalGroup_of_no_sequence (h : THalfSpace X)
    (hs : ¬ HasNontrivialConvergentSequence X) (x : X) : IsFreeGroup (FundamentalGroup X x) := by
  have : TDSpace X := h.td
  have : T0Space X := t0Space_of_tdSpace
  let := specializationOrder X
  have hc : Continuous (ofUpperSet : WithUpperSet X → X) :=
    continuous_def.mpr fun U hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      fun a b hab ha ↦ (show ofUpperSet b ⤳ ofUpperSet a from hab).mem_open hu ha
  let e : SeqEquiv X (WithUpperSet X) :=
    ⟨toUpperSet, seqContinuous_toUpperSet hs, hc.seqContinuous⟩
  have := FinitePoset.free_fundamentalGroup h.height x
  exact IsFreeGroup.ofMulEquiv (e.fundamentalEquiv x).symm

/-- A T₁⁄₂ space without injective convergent sequences has torsion-free fundamental groups. -/
theorem torsionFree_fundamentalGroup_of_no_sequence (h : THalfSpace X)
    (hs : ¬ HasNontrivialConvergentSequence X) : TorsionFreeFundamentalGroupSpace X :=
  FinitePoset.torsionFreeFundamentalGroup_of_freeFundamentalGroup
    (h.free_fundamentalGroup_of_no_sequence hs)

end TopologyByExample.THalfSpace
