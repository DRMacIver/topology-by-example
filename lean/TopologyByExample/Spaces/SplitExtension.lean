/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitProjection

/-!
# An Arens–Fort extension with a non-Lindelöf square

Apply the isolated extension construction after distinguishing the
two sides of the oscillating pairs. The matching sits in a closed
subspace of the new square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.SplitRows

open ArensFortExtension

theorem old_nonempty : Nonempty Old := ⟨mark (⊥, false)⟩

theorem old_vanDouwen : VanDouwenDSpace Old := by
  have := old_hereditarilyLindelof
  have := old_countableSetsClosed
  exact CountableSetsClosed.vanDouwen

theorem old_no_gdelta_diagonal : ¬ IsGδ (diagonal Old) := by
  intro hg
  have := OscillatingPairs.hereditarilyLindelof
  have h := OscillatingPairs.countable_image (X := side false) .subtypeVal hg
    (tag false) (continuous_tag false)
  let f (a : Ω) := mark (a, false)
  have hi : Function.Injective f :=
    fun _ _ he ↦ congrArg Prod.fst (injective_mark he)
  have hs : Set.univ ⊆ f ⁻¹' range (tag false) :=
    fun a _ ↦ ⟨⟨OscillatingPairs.point (a, false), ⟨a, rfl⟩⟩, rfl⟩
  exact not_countable (countable_univ_iff.mp ((h.preimage hi).mono hs))

/-- A dense sequence in the tagged ambient product. -/
noncomputable def sequence : ℕ → (Ω → ℕ) × Bool := by
  have := OscillatingPairs.ambient_separable
  exact denseSeq _

theorem dense_sequence : DenseRange sequence := by
  have := OscillatingPairs.ambient_separable
  exact denseRange_denseSeq _

/-- The extension of the tagged space. -/
abbrev Extension := ArensFortExtension.Space
  (range (fun p : Ω × Bool ↦ (OscillatingPairs.row p, p.2))) sequence

/-- The original tagged rows are a closed subspace whose complement
consists of countably many isolated points and is dense. -/
theorem structure_of_extension :
    ∃ i : Old → Extension, IsClosedEmbedding i ∧ (range i)ᶜ.Countable ∧
      Dense (range i)ᶜ ∧ ∀ x ∈ (range i)ᶜ, IsOpen ({x} : Set Extension) := by
  let i : Old → Extension := includeBase sequence
  refine ⟨i, closedEmbedding, ?_⟩
  have he : (range i)ᶜ = dots _ sequence := by
    ext x
    rw [mem_dots]
    exact not_congr (mem_base_iff (x := x))
  rw [he]
  exact ⟨countable_dots, dense_dots dense_sequence, fun _ h ↦ isolated h⟩

namespace Extension

theorem nonempty : Nonempty Extension := ⟨includeBase sequence old_nonempty.some⟩

theorem cardinality : #Extension = ℵ₁ :=
  (ArensFortExtension.cardinality (d := sequence)
    (show ℵ₀ ≤ #Old from old_cardinality.symm ▸ aleph0_le_aleph 1)).trans old_cardinality

theorem dense_isolated : DenseIsolatedPoints Extension := by
  obtain ⟨_, -, -, hd, ho⟩ := structure_of_extension
  exact hd.mono fun x hx ↦ ho x hx

theorem countablePiWeight : CountablePiWeight Extension :=
  ArensFortExtension.countablePiWeight dense_sequence

theorem hereditarilyLindelof : HereditarilyLindelofSpace Extension := by
  have := old_hereditarilyLindelof
  exact ArensFortExtension.hereditarilyLindelof

theorem zeroDimensional : ZeroDimensionalSpace Extension := ArensFortExtension.zeroDimensional

theorem anticompact : AnticompactSpace Extension := by
  have := old_countableSetsClosed
  have : AnticompactSpace Old := ⟨fun _ h ↦ CountableSetsClosed.finite h.isCountablyCompact⟩
  exact ArensFortExtension.anticompact

theorem vanDouwen : VanDouwenDSpace Extension :=
  old_vanDouwen.of_discrete_compl closedEmbedding discrete_compl

theorem functionallyCountable : FunctionallyCountable Extension :=
  ArensFortExtension.functionallyCountable old_functionallyCountable

theorem not_countablyTight : ¬ CountablyTightSpace Extension := by
  intro h
  have := old_hereditarilyLindelof
  obtain ⟨_, hi, -⟩ := structure_of_extension
  exact OscillatingPairs.not_tight_of_rows old_countableSetsClosed
    (fun hc ↦ OscillatingPairs.uncountable (bijective_forget.2.countable))
    (CompactHausdorff.countablyTight_of_isEmbedding hi.isEmbedding)

theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected Extension :=
  ArensFortExtension.not_extremallyDisconnected dense_sequence old_nonempty

theorem not_lindelofSquare : ¬ LindelofSquare Extension := by
  intro h
  obtain ⟨_, hi, -⟩ := structure_of_extension
  exact old_not_lindelofSquare (hi.prodMap hi).LindelofSpace

theorem no_gdelta_diagonal : ¬ IsGδ (diagonal Extension) := by
  intro hg
  obtain ⟨i, hi, -⟩ := structure_of_extension
  have he : diagonal Old = Prod.map i i ⁻¹' diagonal Extension := by
    ext p
    exact hi.injective.eq_iff.symm
  apply old_no_gdelta_diagonal
  rw [he]
  exact hg.preimage (hi.continuous.prodMap hi.continuous)

end Extension

end TopologyByExample.SplitRows
