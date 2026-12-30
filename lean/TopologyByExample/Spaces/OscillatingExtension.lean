/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArensFortInheritance
public import TopologyByExample.Spaces.OscillatingDiagonal
public import TopologyByExample.Theorems.IsolatedKernels
import TopologyByExample.Theorems.SparseTwin007

/-!
# The isolated extension of the oscillating pairs

There are at most continuum many coordinates, so the ambient product is
separable. The Arens–Fort extension therefore gives a separable example
with the same obstruction to a Gδ diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingPairs

theorem cardinality : #Space = ℵ₁ := by
  rw [← Cardinal.mk_congr (Equiv.ofBijective point ⟨injective_point, surjective_point⟩),
    mk_prod, lift_id, lift_id, mk_bool]
  have hm : #Ω = ℵ₁ := by simp [OmegaOne]
  rw [hm]
  have h : (2 : Cardinal.{0}) ≤ ℵ₀ := by simp
  exact Cardinal.mul_eq_left (aleph0_le_aleph _) (h.trans (aleph0_le_aleph _)) two_ne_zero

theorem anticompact : AnticompactSpace Space := by
  have : CountableSetsClosed Space := countableSetsClosed
  exact ⟨fun _ h ↦ CountableSetsClosed.finite h.isCountablyCompact⟩

theorem vanDouwen : VanDouwenDSpace Space := by
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  have : CountableSetsClosed Space := countableSetsClosed
  exact CountableSetsClosed.vanDouwen

theorem ambient_separable : SeparableSpace (Ω → ℕ) := by
  have h : #Ω ≤ #(ℕ → Bool) := by
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0]
    have hm : #Ω = ℵ₁ := by simp [OmegaOne]
    exact hm.le.trans aleph_one_le_continuum
  obtain ⟨e⟩ := h
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

/-- A dense sequence labelling the columns of the extension. -/
noncomputable def sequence : ℕ → Ω → ℕ := by
  letI := ambient_separable
  exact denseSeq (Ω → ℕ)

theorem dense_sequence : DenseRange sequence := by
  let _ := ambient_separable
  exact denseRange_denseSeq _

/-- The original rows placed over the base point, with a dense set of isolated points. -/
abbrev Extension := ArensFortExtension.Space (range row) sequence

namespace Extension

open ArensFortExtension

theorem nonempty : Nonempty Extension :=
  ⟨includeBase sequence (point (⊥, false))⟩

theorem cardinality : #Extension = ℵ₁ :=
  (ArensFortExtension.cardinality (S := range row) (d := sequence)
    (OscillatingPairs.cardinality.symm ▸ aleph0_le_aleph 1)).trans OscillatingPairs.cardinality

theorem countablePiWeight : CountablePiWeight Extension :=
  ArensFortExtension.countablePiWeight dense_sequence

theorem hereditarilyLindelof : HereditarilyLindelofSpace Extension := by
  have : HereditarilyLindelofSpace Space := OscillatingPairs.hereditarilyLindelof
  exact ArensFortExtension.hereditarilyLindelof

theorem zeroDimensional : ZeroDimensionalSpace Extension := ArensFortExtension.zeroDimensional

theorem not_countableDenseHomogeneous : ¬ CountableDenseHomogeneousSpace Extension :=
  ArensFortExtension.not_countableDenseHomogeneous dense_sequence OscillatingPairs.nonempty

theorem anticompact : AnticompactSpace Extension := by
  have : AnticompactSpace Space := OscillatingPairs.anticompact
  exact ArensFortExtension.anticompact

theorem vanDouwen : VanDouwenDSpace Extension :=
  OscillatingPairs.vanDouwen.of_discrete_compl closedEmbedding discrete_compl

theorem no_gdelta_diagonal : ¬ IsGδ (diagonal Extension) := by
  intro hg
  let i : Space → Extension := includeBase sequence
  have hi : IsClosedEmbedding i := closedEmbedding
  have he : diagonal Space = Prod.map i i ⁻¹' diagonal Extension := by
    ext p
    exact hi.injective.eq_iff.symm
  apply OscillatingPairs.no_gdelta_diagonal
  rw [he]
  exact hg.preimage (hi.continuous.prodMap hi.continuous)

theorem functionallyCountable : FunctionallyCountable Extension :=
  ArensFortExtension.functionallyCountable OscillatingPairs.functionallyCountable

end Extension

end TopologyByExample.OscillatingPairs
