/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StepPieces
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.StepPeel
import TopologyByExample.Theorems.StepCut
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Countable dimension of finite step functions

Compact countable-dimensional pieces can grow by a pulse with a new final cut.
Choose a rational separator between the last two cuts. Restrict the old functions
to those trivial beyond this separator and let the new endpoint range over the
remaining closed interval. The terminal label recovers the endpoint, so this
parameterisation is an embedding. Countably many choices suffice at each stage
for countable label groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.StepOrbits

open Set Topology PolishSpaces OpenProblems.Solutions.TbeOp3572.StepGroup

variable {G : Type} [Group G]

private abbrev Piece (G : Type) [Group G] :=
  {K : Set (Total G) // IsCompact K ∧ CountableDimensionalSpace K}

private abbrev Parameter (G : Type) [Group G] :=
  {p : G × ℚ // p.1 ≠ 1 ∧ (p.2 : ℝ) ∈ Icc (0 : ℝ) 1}

private def initial (K : Set (Total G)) (r : ℝ) :=
  K ∩ {f | ∀ s : ℝ, r ≤ s → f.val s = 1}

private def appendPulse (K : Set (Total G)) (a : G) (r : ℝ) :
    initial K r × Icc r 1 → Total G := fun x ↦ x.1.val * segment a x.2.val

private theorem appendPulse_injective (K : Set (Total G)) {a : G} (ha : a ≠ 1)
    {r : ℝ} (hr : 0 ≤ r) : Function.Injective (appendPulse K a r) := by
  have cmp (x y : initial K r × Icc r 1)
      (h : appendPulse K a r x = appendPulse K a r y) : y.2.val ≤ x.2.val := by
    by_contra! hlt
    have he := congrArg (fun f : Total G ↦ f.val x.2.val) h
    change x.1.val.val x.2.val * pulse G a x.2.val x.2.val =
      y.1.val.val x.2.val * pulse G a y.2.val x.2.val at he
    have hx := hr.trans x.2.property.1
    have hy := hr.trans y.2.property.1
    simp only [x.1.property.2 _ x.2.property.1, y.1.property.2 _ x.2.property.1,
      one_mul, pulse_apply, min_eq_left x.2.property.2, min_eq_left y.2.property.2,
      max_eq_right hx, max_eq_right hy, hx, lt_irrefl, hlt, and_true, and_false, ↓reduceIte] at he
    exact ha he.symm
  intro x y h
  have ht : x.2 = y.2 := Subtype.ext (le_antisymm (cmp y x h.symm) (cmp x y h))
  refine Prod.ext (Subtype.ext ?_) ht
  unfold appendPulse at h
  rw [ht] at h
  exact mul_right_cancel h

private def grow (K : Piece G) (p : Parameter G) : Piece G := by
  let r : ℝ := p.val.2
  have : CompactSpace (initial K.val r) :=
    isCompact_iff_compactSpace.mp (K.property.1.inter_right (isClosed_tail r p.property.2))
  have : CountableDimensionalSpace K.val := K.property.2
  have : CountableDimensionalSpace (initial K.val r) :=
    countableDimensionalSpace_of_isEmbedding (IsEmbedding.inclusion
      (show initial K.val r ⊆ K.val from inter_subset_left))
  have : EmbeddableInRealLine (Icc r 1) := ⟨⟨_, IsEmbedding.subtypeVal⟩⟩
  have : CountableDimensionalSpace (Icc r 1) := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (initial K.val r × Icc r 1) := prod_countableDimensional
  have h : Continuous (appendPulse K.val p.val.1 r) :=
    (continuous_subtypeVal.comp continuous_fst).mul
      ((continuous_segment _).comp (continuous_subtypeVal.comp continuous_snd))
  have he := h.isClosedEmbedding (appendPulse_injective K.val p.property.1 p.property.2.1)
  exact ⟨range (appendPulse K.val p.val.1 r), isCompact_range h,
    countableDimensionalSpace_of_isEmbedding he.isEmbedding.toHomeomorph.symm.isEmbedding⟩

private def box : List (Parameter G) → Piece G
  | [] => ⟨{1}, isCompact_singleton, countableDimensional_of_subsingleton⟩
  | p :: ps => grow (box ps) p

private theorem mem_box (f : Total G) (T : Finset ℝ) (h : Controlled T f.val) :
    ∃ ps : List (Parameter G), f ∈ (box ps).val := by
  by_cases hne : T.Nonempty
  · obtain ⟨g, S, hS, hg, he⟩ := peel h hne
    obtain ⟨ps, hps⟩ := mem_box g S hg
    rcases he with rfl | ⟨a, q, t, ha, hq, hqt, ht, htail, rfl⟩
    · exact ⟨ps, hps⟩
    · let p : Parameter G := ⟨(a, q), ha, hq.le, hqt.le.trans ht⟩
      refine ⟨p :: ps, ?_⟩
      change g * segment a t ∈ range (appendPulse (box ps).val a q)
      exact ⟨(⟨g, hps, htail⟩, ⟨t, hqt.le, ht⟩), rfl⟩
  · rw [Finset.not_nonempty_iff_eq_empty.mp hne] at h
    exact ⟨[], eq_one_of_controlled_empty h⟩
termination_by T.card

private theorem box_cover : ⋃ ps : List (Parameter G), (box ps).val = univ := by
  refine eq_univ_of_forall fun f ↦ ?_
  obtain ⟨T, hT⟩ := f.property
  exact mem_iUnion.mpr (mem_box f T hT)

/-- Countably many compact pieces suffice when the label group is countable. -/
public theorem sigmaCompact [Countable G] : SigmaCompactSpace (Total G) := by
  rw [← isSigmaCompact_univ_iff, ← box_cover]
  exact isSigmaCompact_iUnion_of_isCompact _ fun ps ↦ (box ps).property.1

/-- The pieces indexed by finite lists of labels and separators are countable-dimensional. -/
public theorem countableDimensional [Countable G] : CountableDimensionalSpace (Total G) :=
  countableDimensional_of_countable_cover (fun ps ↦ (box ps).val) box_cover
    (fun ps ↦ (box ps).property.2)

end TopologyByExample.StepOrbits
