/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.LadderRows.Souslin
public import TopologyByExample.Forcing.LadderRows.TwoIterands
import TopologyByExample.Forcing.LadderRows.Stationary
import TopologyByExample.Forcing.OstaszewskiFull.Meets

/-!
# Ladder uniformisation preserves systems with hits

As for Souslin trees, it suffices to meet dense sets at suitable submodels.
The systems may have any width kept by both companion forcings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel ProperIteration PPointLimit SubOstaszewski

variable {M : CTM.{u}} {E L T κ : ZFSet.{u}} {w : ℕ∞} {A B : CSIterSpec M (aleph2In M.carrier)}

/-- The ladder poset preserves systems with hits in each extension where a fixed stationary
set disjoint from the index set remains stationary. -/
theorem System.supplies_keepsHit (S : System M.carrier E L)
    (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) (hTE : ∀ δ ∈ T, δ ∉ E) :
    Supplies (S.spec hκ ho) fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier →
      IsStationaryIn N.carrier T → KeepsHit w N Q := by
  refine S.supplies hκ ho fun N hMN h1 hT ↦ ?_
  rw [← h1]
  have S' := S.up hMN h1
  intro Y hY h hf G hG
  refine isHitIn_of_meeting (fun xs hxs ↦ ?_) hY h hf hG
    (proper_preserves_aleph1 N _ (S'.totallyProper (Set.Subset.rfl)).isProperIn hG)
  obtain ⟨a, ha, hf, he⟩ := exists_isFiniteIn_of_finite (M := N.carrier) (K := {x | x ∈ xs})
    (List.finite_toSet xs) hxs
  obtain ⟨θ, hθ, hr, hθ1, hH⟩ := exists_regular_uncountable_cardinal_with ha
  obtain ⟨K, hK, haK, hKT⟩ := exists_model_height hθ hr hθ1 ha
    (heredCardLtIn_isTransitive hθ hr.1 _ hH) (isCountableIn_of_isFiniteIn ha hf) hT
  exact ⟨θ, K, hK, fun x hx ↦ haK ((he x).mpr hx), S'.meetingAt hK (hTE _ hKT)⟩

/-- The stages of the mixed iteration preserve the common width of both companions. -/
theorem System.mixedTwo_keepsHit {tree : Bool} (S : System M.carrier E L)
    (hA : Supplies A (KeepsHit w)) (hB : Supplies B (KeepsHit w))
    (hTM : T ∈ M.carrier) (hT : IsStationaryIn M.carrier T) (hd : ∀ δ ∈ T, δ ∉ E)
    (hAll : CHStages (S.mixedTwo tree A B)) (ξ) (hξ : ξ ∈ aleph2In M.carrier) (K)
    (hK : IsGeneric (csIterPoset M (S.mixedTwo tree A B) (ZFSet.mem_insert_of_mem _ hξ)) K) :
    KeepsHit w (M.extend _ hK) ((csIterStageQ M (S.mixedTwo tree A B) hξ).eval hK) := by
  have hS := S.supplies_keepsHit (w := w) A.κ_mem A.κ_ord hd
  refine PartitionPromise.alternate_stage
    (Φ := fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier →
      IsStationaryIn N.carrier T → KeepsHit w N Q)
    ((supplies_limitMix hA hB).mono fun _ _ h _ _ ↦ h) (supplies_limitSuccMix hS ?_) hξ hK
    (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hξ) hK)
    (hT.extend hTM (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hξ)) hK)
  split
  · exact hS
  · exact (supplies_treePoset_keepsHit _ _).mono fun _ _ h _ _ ↦ h

end TopologyByExample.Forcing.LadderPoset
