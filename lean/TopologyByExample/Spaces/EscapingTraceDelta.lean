/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceOldDelta
public import TopologyByExample.Theorems.SeparationMore

/-!
# The exact test for closed sets to be Gδ

The part outside the embedded space is always Gδ. Within the old
copy use its own open sets and the avoidance condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem outside_gdelta (S : Set M.Space) : IsGδ (S ∩ (range old)ᶜ) := by
  let U := (⋃ a : {a | limit a ∈ S}, M.tail a.val 0) ∪
    (⋃ n : {n | added n ∈ S}, ({added n.val} : Set M.Space))
  let T := {n : ℕ | added n ∉ S}
  have ho : IsOpen U := (isOpen_iUnion fun _ ↦ M.tail_open _ _).union
    (isOpen_iUnion fun _ ↦ M.singleton_open _)
  have hg : IsGδ (⋂ n : T, ({added n.val} : Set M.Space)ᶜ) :=
    .iInter_of_isOpen fun n ↦ (M.singleton_closed _).isOpen_compl
  convert ho.isGδ.inter hg using 1
  ext p
  cases p with
  | old x => simp [U, T, mem_range]
  | limit a => simp [U, T, mem_range]
  | added n =>
    constructor
    · rintro ⟨hn, _⟩
      refine ⟨Or.inr (mem_iUnion.mpr ⟨⟨n, hn⟩, rfl⟩), mem_iInter.mpr fun i hi ↦ ?_⟩
      have he := Space.added.inj (mem_singleton_iff.mp hi)
      exact i.property (he ▸ hn)
    rintro ⟨_, ht⟩
    refine ⟨?_, by simp [mem_range]⟩
    by_contra hn
    exact mem_iInter.mp ht ⟨n, hn⟩ rfl

theorem gdelta_iff (ha : M.Avoidance) (S : Set M.Space) :
    IsGδ S ↔ IsGδ (old ⁻¹' S) := by
  refine ⟨fun h ↦ h.preimage M.old_continuous, fun h ↦ ?_⟩
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  have h₁ : IsGδ (⋂ n, (old '' (U n)ᶜ : Set M.Space)ᶜ) :=
    .iInter_of_isOpen fun n ↦ (M.old_closed _ (hu n).isClosed_compl).isOpen_compl
  have h₂ := ((M.old_gdelta.mpr ha).inter h₁).union (M.outside_gdelta S)
  convert h₂ using 1
  ext p
  cases p with
  | old x =>
    have hx : old x ∈ S ↔ ∀ n, x ∈ U n := by
      change x ∈ old ⁻¹' S ↔ _
      rw [he, mem_iInter]
    simp [mem_range, hx]
  | added n => simp [mem_range]
  | limit a => simp [mem_range]

theorem gdelta_space_iff : GDeltaSpace M.Space ↔ GDeltaSpace X ∧ M.Avoidance := by
  refine ⟨fun _ ↦ ⟨GDeltaSpace.of_isInducing M.embedding.isEmbedding.isInducing,
    M.old_gdelta.mp (GDeltaSpace.out M.embedding.isClosed_range)⟩, ?_⟩
  rintro ⟨_, ha⟩
  exact ⟨fun S hs ↦ (M.gdelta_iff ha S).mpr (GDeltaSpace.out (hs.preimage M.old_continuous))⟩

end TopologyByExample.EscapingTraces.Data
