/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Coding
public import TopologyByExample.Forcing.ContinuumPartition.Sentence
public import TopologyByExample.Theorems.ContinuumPartitions

/-!
# The continuum partition principle in the universe

Identify each initial segment with the ordinal coding its endpoint.
In the universe the two injections express equality with the continuum,
and the other injections give the powerset bounds on initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

open TransitiveModel Set
open Cardinal hiding univ

namespace ContinuumPartitionIn

theorem indexed_iff {I : Type} [LinearOrder I] {κ : ZFSet.{0}} (c : UniverseCode I κ)
    (ho : ZFSet.IsOrdinal κ) (hm : ∀ i j, c.enc i ∈ c.enc j ↔ i < j) :
    (HasInjectionIn univ κ (powersetIn univ ZFSet.omega) ∧
      HasInjectionIn univ (powersetIn univ ZFSet.omega) κ ∧
      (∀ i ∈ κ, HasInjectionIn univ (powersetIn univ i) κ) ∧ PartitionAtIn univ κ) ↔
      #I = 𝔠 ∧ (∀ i : I, 2 ^ #(Iio i) ≤ 𝔠) ∧ On I := by
  have hb : (∀ i ∈ κ, HasInjectionIn univ (powersetIn univ i) κ) ↔
      ∀ i : I, 2 ^ #(Iio i) ≤ #I := by
    refine c.all_iff.trans (forall_congr' fun i ↦ ?_)
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, c.card_eq,
      ← predecessors c ho hm i, c.card_subsetCode]
  rw [hasInjectionIn_univ_iff, hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
    c.card_eq, hb, on_iff c hm]
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄⟩
    have he := le_antisymm h₁ h₂
    exact ⟨he, fun i ↦ (h₃ i).trans h₁, h₄⟩
  rintro ⟨he, h₁, h₂⟩
  exact ⟨he.le, he.ge, fun i ↦ (h₁ i).trans he.ge, h₂⟩

/-- The ordinal formulation and the well-ordered type formulation agree. -/
theorem univ_iff : ContinuumPartitionIn (univ : Set ZFSet.{0}) ↔ ContinuumPartition := by
  constructor
  · rintro ⟨κ, _, ho, h⟩
    let c := UniverseCode.ord ho.toZFSet_rank_eq.symm
    exact ⟨κ.rank.ToType, inferInstance, inferInstance,
      (indexed_iff c ho fun _ _ ↦ UniverseCode.ord_mem_ord).mp h⟩
  rintro ⟨I, lo, wf, h⟩
  have ho := ZFSet.isOrdinal_toZFSet (Ordinal.type (α := I) (· < ·))
  exact ⟨_, mem_univ _, ho, (indexed_iff (code I) ho mem_code).mpr h⟩

end ContinuumPartitionIn

/-- Faithfulness of the closed sentence in the full universe. -/
theorem satisfies_continuumPartitionSentence_univ_iff :
    Satisfies (univ : Set ZFSet.{0}) continuumPartitionSentence ↔ ContinuumPartition :=
  satisfies_continuumPartitionSentence_iff.trans ContinuumPartitionIn.univ_iff

end TopologyByExample.Forcing
