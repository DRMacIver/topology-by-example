/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlumbergTransfer
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.Sum
import TopologyByExample.Operators.CountablePower

/-!
# Splitting the isolated points of a convergent sequence

Write a convergent sequence as two interleaved sequences with a single
limit point. Change the topology by making one of the two sequences a
closed discrete summand. The identity to the original sequence is a
continuous bijection. Every nonempty open set upstairs contains an
isolated point downstairs, so sections of arbitrary powers preserve
density. The respective countable powers are Baire and Cantor space.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open TopologyByExample.PolishSpaces TopologicalSpace Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Blumberg

private abbrev Split := OnePoint ℕ ⊕ ℕ
private abbrev Whole := OnePoint (ℕ ⊕ ℕ)

private def join : Split → Whole :=
  Sum.elim (OnePoint.map Sum.inl) (fun n : ℕ ↦ (Sum.inr n : ℕ ⊕ ℕ))

private theorem continuous_join : Continuous join := by
  refine continuous_sum_dom.mpr ⟨?_, continuous_of_discreteTopology⟩
  change Continuous (OnePoint.map (Sum.inl : ℕ → ℕ ⊕ ℕ))
  apply OnePoint.continuous_map continuous_inl
  rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact,
    cocompact_eq_cofinite, cocompact_eq_cofinite]
  exact Sum.inl_injective.tendsto_cofinite

private theorem join_surj : Function.Surjective join := by
  intro x
  cases x using OnePoint.rec with
  | infty => exact ⟨.inl OnePoint.infty, rfl⟩
  | coe a =>
    cases a with
    | inl n => exact ⟨.inl ↑n, rfl⟩
    | inr n => exact ⟨.inr n, rfl⟩

private theorem join_inj : Function.Injective join := by
  intro x y
  rcases x with x | x <;> rcases y with y | y
  · cases x <;> cases y <;> simp [join]
  · cases x <;> simp [join]
  · cases y <;> simp [join]
  · simp [join]

private theorem covers_join : Covers join := by
  intro U hu hn
  have hex : ∃ x ∈ U, ∃ a : ℕ ⊕ ℕ, join x = ↑a := by
    obtain ⟨x | n, hx⟩ := hn
    · have hd : Dense (range ((↑) : ℕ → OnePoint ℕ)) := OnePoint.denseRange_coe
      obtain ⟨_, hw, n, rfl⟩ := dense_iff_inter_open.mp hd (Sum.inl ⁻¹' U)
        (hu.preimage continuous_inl) ⟨x, hx⟩
      exact ⟨.inl ↑n, hw, .inl n, rfl⟩
    exact ⟨.inr n, hx, .inr n, rfl⟩
  obtain ⟨x, hx, a, ha⟩ := hex
  refine ⟨{↑a}, ?_, singleton_nonempty _, fun y hy ↦ ?_⟩
  · simpa using OnePoint.isOpenEmbedding_coe.isOpenMap {a} (isOpen_discrete _)
  · have e : join y = ↑a := hy
    exact (join_inj (e.trans ha.symm)).symm ▸ hx

private theorem second (A : Type) [TopologicalSpace A] [DiscreteTopology A] [Countable A] :
    SecondCountableTopology (OnePoint A) := by
  have : EmbeddableInRealLine (OnePoint A) :=
    onePoint_embeddableInRealLine_of_discrete_countable
  obtain ⟨_, h⟩ := EmbeddableInRealLine.out (X := OnePoint A)
  exact h.secondCountableTopology

private theorem cantor : Nonempty ((ℕ → Whole) ≃ₜ (ℕ → Bool)) := by
  have : SecondCountableTopology Whole := second _
  have : Nontrivial Whole := ⟨OnePoint.infty, ↑(Sum.inl 0 : ℕ ⊕ ℕ), by simp⟩
  exact nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
    piNat_not_hasIsolatedPoint

private theorem baire : Nonempty ((ℕ → Split) ≃ₜ (ℕ → ℕ)) := by
  have : SecondCountableTopology (OnePoint ℕ) := second _
  have : MetrizableSpace (OnePoint ℕ) := metrizableSpace_of_t3_secondCountable _
  have : IsCompletelyMetrizableSpace (OnePoint ℕ) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  have : NoncompactSpace Split := IsClosedEmbedding.inr.noncompactSpace
  have : NowhereLocallyCompactSpace (ℕ → Split) :=
    piNat_nowhereLocallyCompact (not_compactSpace_iff.mpr inferInstance)
  exact nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish

/-- Passing to a Baire column in every coordinate preserves Blumberg's property. -/
public theorem toBaire (ι : Type) :
    Property (ι → ℕ → Bool) → Property (ι → ℕ → ℕ) := by
  obtain ⟨c⟩ := cantor
  obtain ⟨b⟩ := baire
  intro h
  have h' : Property (ι → ℕ → Whole) := along (Homeomorph.piCongrRight fun _ ↦ c.symm) h
  have h'' : Property (ι × ℕ → Whole) := along Homeomorph.piCurry.symm h'
  have hs : Property (ι × ℕ → Split) :=
    section_power _ continuous_join join_surj covers_join h''
  exact along (Homeomorph.piCongrRight fun _ ↦ b) (along Homeomorph.piCurry hs)

end TopologyByExample.OpenProblems.Resolved.Blumberg
