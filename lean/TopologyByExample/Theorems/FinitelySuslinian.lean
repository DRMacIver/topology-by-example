/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Bounded
public import Mathlib.Topology.Connected.Basic
import Mathlib.Data.Set.Finite.Powerset

/-!
# Finitely Suslinian subsets of metric spaces

At each positive diameter scale a pairwise disjoint family of large
subcontinua must be finite. One way to establish this is to distinguish
two disjoint large continua by the members of a fixed finite collection
that they meet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {S T : Set X}

/-- A subset is finitely Suslinian if every pairwise disjoint family
of subcontinua whose diameters have a positive lower bound is finite.
The ambient metric supplies the scale. -/
def IsFinitelySuslinian (S : Set X) : Prop :=
  ∀ ε > 0, ∀ 𝒜 : Set (Set X), 𝒜.PairwiseDisjoint id →
    (∀ A ∈ 𝒜, A ⊆ S ∧ IsCompact A ∧ IsConnected A ∧ ε ≤ diam A) → 𝒜.Finite

/-- The condition passes to arbitrary subsets with the inherited metric. -/
theorem IsFinitelySuslinian.mono (hs : IsFinitelySuslinian S) (h : T ⊆ S) :
    IsFinitelySuslinian T := by
  intro ε hε 𝒜 hd ha
  exact hs ε hε 𝒜 hd fun A hA ↦ ⟨(ha A hA).1.trans h, (ha A hA).2⟩

/-- A family of subcontinua which can be distinguished by a finite list
of intersection tests at each scale is finitely Suslinian. The tests
can come from images of sets under an arbitrary map. -/
theorem isFinitelySuslinian_of_intersections {Y : Type*} {F : Y → X}
    (h : ∀ ε > 0, ∃ 𝒰 : Set (Set Y), 𝒰.Finite ∧
      ∀ A ⊆ S, IsCompact A → IsConnected A → ε ≤ diam A →
        ∀ B ⊆ S, IsCompact B → IsConnected B → Disjoint A B →
          ∃ U ∈ 𝒰, (U ∩ F ⁻¹' A).Nonempty ∧ ¬ (U ∩ F ⁻¹' B).Nonempty) :
    IsFinitelySuslinian S := by
  intro ε hε 𝒜 hd ha
  obtain ⟨𝒰, hu, ht⟩ := h ε hε
  let code (A : Set X) := {U ∈ 𝒰 | (U ∩ F ⁻¹' A).Nonempty}
  have hm : MapsTo code 𝒜 (𝒫 𝒰) := fun _ _ _ hU ↦ hU.1
  refine hu.powerset.of_injOn hm ?_
  intro A hA B hB he
  by_contra hn
  obtain ⟨hs, hk, hc, hε⟩ := ha A hA
  obtain ⟨hs', hk', hc', -⟩ := ha B hB
  obtain ⟨U, hU, hUA, hUB⟩ := ht A hs hk hc hε B hs' hk' hc' (hd hA hB hn)
  have hm : U ∈ code A := ⟨hU, hUA⟩
  exact hUB (show U ∈ code B from he ▸ hm).2

end TopologyByExample
