/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Extent
public import TopologyByExample.Theorems.BooleanSierpinski.Category
public import TopologyByExample.Theorems.BooleanSierpinski.OuterMeasure
public import TopologyByExample.Axioms.CichonDiagram
public import Mathlib.Tactic.TFAE

/-!
# Countable extent and hereditary Hurewicz selection on measure traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open BooleanTrace SelectionPrinciples SetTheory

/-- The Lindelöf subspaces of a measure refinement admit a purely
measure-theoretic description. -/
theorem classification {S : Set ℝ} (hf : volume S ≠ ∞) {Y : Type} [TopologicalSpace Y]
    {e : Y → Space S} (he : IsEmbedding e) :
    List.TFAE [∀ D : Set Y, ¬ D.Countable → ∃ x, AccPt x (𝓟 D),
      ∀ N : Set ℝ, volume N = 0 → (range (project ∘ e) ∩ N).Countable,
      EventuallyFinite Y, ∀ D : Set Y, Hurewicz D, HereditarilyLindelofSpace Y,
      LindelofSpace Y, Hurewicz Y] := by
  tfae_have 1 → 2 := fun h _ hn ↦ countable_inter_of_extent he h hn
  tfae_have 2 → 3 := selection_of_countable_inter hf he
  tfae_have 3 → 4 := fun h D ↦ EventuallyFinite.subspace h D
  tfae_have 4 → 5 := fun h ↦ ⟨fun D _ ↦ isLindelof_iff_lindelofSpace.mpr (h D).lindelof⟩
  tfae_have 5 → 6 := fun _ ↦ inferInstance
  tfae_have 6 ↔ 7 := lindelof_iff_hurewicz hf he
  tfae_have 6 → 1 := fun _ ↦ countableExtent_of_lindelofSpace
  tfae_finish

/-- Some bounded part of a Sierpiński set is still uncountable. -/
theorem bounded_sierpinski (h : ExistsSierpinskiSet) :
    ∃ S : Set ℝ, IsSierpinskiSet S ∧ volume S ≠ ∞ := by
  obtain ⟨S, hs, hn⟩ := h
  let T := fun n : ℕ ↦ S ∩ Icc (-(n : ℝ)) n
  obtain ⟨n, ht⟩ : ∃ n, ¬ (T n).Countable := by
    by_contra! hh
    apply hs
    refine (countable_iUnion hh).mono fun x hx ↦ ?_
    obtain ⟨n, h⟩ := exists_nat_gt |x|
    exact mem_iUnion.mpr ⟨n, hx, abs_le.mp h.le⟩
  exact ⟨T n, ⟨ht, fun N hN ↦ (hn N hN).mono (inter_subset_inter_left _ inter_subset_left)⟩,
    ne_top_of_le_ne_top (isCompact_Icc.measure_ne_top) (measure_mono inter_subset_right)⟩

/-- With just a Sierpiński set, its refinement is uncountable,
hereditarily Hurewicz and not projectively Rothberger. -/
theorem sierpinski_refinement {S : Set ℝ} (hs : IsSierpinskiSet S) (hf : volume S ≠ ∞) :
    Uncountable (Space S) ∧ EventuallyFinite (Space S) ∧ ¬ ProjectivelyRothberger (Space S) := by
  have hp : volume S ≠ 0 := fun h ↦ hs.1 (by simpa using hs.2 S h)
  refine ⟨uncountable hp, selection_of_countable_inter hf (.id (X := Space S))
    (fun N hn ↦ (hs.2 N hn).mono ?_), not_projectivelyRothberger hp⟩
  rintro _ ⟨⟨y, rfl⟩, hy⟩
  exact ⟨mem_base y, hy⟩

/-- Existence of an uncountable measure refinement of countable extent is
equivalent to existence of a Sierpiński set. -/
theorem exists_iff : ExistsSierpinskiSet ↔
    ∃ S : Set ℝ, volume S ≠ ∞ ∧ Uncountable (Space S) ∧
      ∀ D : Set (Space S), ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  constructor
  · intro h
    obtain ⟨S, hs, hf⟩ := bounded_sierpinski h
    obtain ⟨hu, ht, _⟩ := sierpinski_refinement hs hf
    have := (EventuallyFinite.hurewicz ht).lindelof
    exact ⟨S, hf, hu, countableExtent_of_lindelofSpace⟩
  rintro ⟨S, _, hu, he⟩
  refine ⟨_, ?_, fun _ hn ↦ countable_inter_of_extent (.id (X := Space S)) he hn⟩
  exact fun h ↦ not_countable (countable_univ_iff.mp
    ((h.preimage project_injective).mono fun _ _ ↦ mem_range_self _))

/-- In the measure refinement the meagre sets are the null sets. They are closed,
discrete and nowhere dense, and the space is Baire. -/
theorem null_ideal {S : Set ℝ} (hf : volume S ≠ ∞) :
    (∀ D : Set (Space S), (IsMeagre D ↔ volume (project '' D) = 0) ∧
      (volume (project '' D) = 0 → IsClosed D ∧ IsDiscrete D ∧ IsNowhereDense D)) ∧
      BaireSpace (Space S) ∧ CountableSetsClosed (Space S) ∧ NodecSpace (Space S) := by
  refine ⟨fun D ↦ ⟨meagre_iff hf, fun hz ↦ ?_⟩, baire hf, countableSetsClosed S, nodec hf⟩
  have h : IsClosed D ∧ IsDiscrete D := closed_discrete_of_null (.id (X := Space S)) hz
  exact ⟨h.1, h.2, (nowhereDense_iff hf).mpr hz⟩

end TopologyByExample.BooleanSierpinski
