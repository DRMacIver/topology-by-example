/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Size
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Evaluate

/-!
# Selecting the ambient pool of a stage record

The order names have already been chosen. For any preceding forcing
we can select a full pool, taking one of size at most ℵ₂ whenever
available. This test is definable even for variable forcing.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageChoice

variable {ξ η z u v d e y : ZFSet.{u}} {φ : ZFFormula}

/-- Fullness stated with a variable forcing. -/
def Envelope (V : Set ZFSet.{u}) (C L A B : ZFSet.{u}) :=
  ∅ ∈ B ∧ (∀ τ ∈ B, IsName C τ) ∧
  ∀ r ∈ C, ∀ σ ∈ V, IsName C σ → UniformForcesMem V C L r σ A →
    ∃ τ ∈ B, UniformForcesEq V C L r τ σ

/-- Uniform definition in the ground model. -/
theorem envelope_def : DefinablePred V fun ρ ↦ Envelope V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hn : Definable2 V IsName := DefinablePred.isName 0 1
  unfold Envelope
  zfdef [hn]
  · exact definable5_uniformForcesMem.reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 0 | _ => 4)
  exact definable5_uniformForcesEq.reindex (fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 0 | _ => 1)

/-- Fullness is exactly the last field of the iteration datum. -/
theorem envelope_iff (ha : A ∈ M.carrier) (hb : B ∈ M.carrier) :
    Envelope M.carrier P.P P.le A B ↔
      ∅ ∈ B ∧ (∀ τ ∈ B, IsName P.P τ) ∧ Covers P A B := by
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  unfold Covers
  refine forall_congr' fun r ↦ forall_congr' fun hr ↦ forall_congr' fun σ ↦
    forall_congr' fun hs ↦ ?_
  rw [uniformForcesMem_iff_forcesMem P (trans P.P_mem hr) hs ha]
  exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ exists_congr fun τ ↦ and_congr_right
    fun ht ↦ uniformForcesEq_iff_forcesEq P (trans P.P_mem hr) (trans hb ht) hs

/-- Prefer a small full pool whenever there is one. -/
def Preferred (V : Set ZFSet.{u}) [TransitiveModel V] (C L A B : ZFSet.{u}) :=
  Envelope V C L A B ∧
    ((∃ Z ∈ V, Envelope V C L A Z ∧ HasInjectionIn V Z (aleph2In V)) →
      HasInjectionIn V B (aleph2In V))

/-- Definability of the preference. -/
theorem preferred_def : DefinablePred V fun ρ ↦ Preferred V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h₂ : aleph2In V ∈ V := aleph2In_mem
  unfold Preferred
  zfdef [envelope_def (V := V), PartitionForcing.definable_hasInjectionIn (V := V)]
  exact envelope_def.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)

/-- Every named set has a preferred pool. -/
theorem preferred (ha : A ∈ M.carrier) (hn : IsName P.P A) :
    ∃ B ∈ M.carrier, Preferred M.carrier P.P P.le A B := by
  by_cases h : ∃ Z ∈ M.carrier, Envelope M.carrier P.P P.le A Z ∧
      HasInjectionIn M.carrier Z (aleph2In M.carrier)
  · obtain ⟨B, hb, he, hs⟩ := h
    exact ⟨B, hb, he, fun _ ↦ hs⟩
  have hb := niceNamePool_mem P.P_mem ha
  exact ⟨_, hb, (envelope_iff ha hb).mpr ⟨empty_in_pool ha P,
    fun _ ht ↦ ((mem_niceNamePool P.P_mem ha).mp ht).2.2, niceNamePool_full M P ha hn⟩,
    fun h' ↦ (h h').elim⟩

/-- The preferred pool is small under the induction hypotheses on the prefix. -/
theorem preferred_size (hgc : GCHIn M.carrier) (hcc : HasAleph2CC M.carrier P)
    (hp : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
    (ha : A ∈ M.carrier) (hn : IsName P.P A)
    (h : ∀ G, ∀ hg : IsGeneric P G,
      HasInjectionIn (M.extend _ hg).carrier (val G A) (aleph2In M.carrier))
    (he : Preferred M.carrier P.P P.le A B) :
    HasInjectionIn M.carrier B (aleph2In M.carrier) := by
  obtain ⟨Z, hz, hz', h₀, hf, hs⟩ := small_pool hgc hcc hp ha hn h
  exact he.2 ⟨Z, hz, (envelope_iff ha hz).mpr ⟨h₀,
    fun _ ht ↦ ((mem_niceNamePool P.P_mem ha).mp (hz' ht)).2.2, hf⟩, hs⟩

end TopologyByExample.Forcing.TightIteration
