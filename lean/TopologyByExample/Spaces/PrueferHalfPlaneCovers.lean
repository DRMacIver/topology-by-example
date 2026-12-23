/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferHalfPlane
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.TailCleanupMainClosures
import all TopologyByExample.Theorems.Consolidated.Sweep30Part02

/-!
# Covering properties of the Prüfer half-plane

The height is a continuous unbounded function on the Prüfer half-plane. The boundary is a closed
topological sum of lines, and each closed set of points of height at least `ε > 0` is metrizable.
Hence the half-plane is countably metacompact. It is separable and has a closed discrete set of
cardinality `𝔠`, so it is not countably paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E1.PruferHalf

private def height : PruferHalf → ℝ
  | .upper _ y _ => y
  | .bdy _ _ => 0

private theorem height_chart (a : ℝ) (p : ℝ × Ici (0 : ℝ)) : height (chart a p) = p.2 := by
  by_cases h : 0 < (p.2 : ℝ)
  · simp only [chart, dite_eq_left h, height]
  · simp only [chart, dite_eq_right h, height]
    exact le_antisymm p.2.property (not_lt.1 h)

private theorem continuous_height : Continuous height := by
  refine continuous_def.2 fun V hV a ↦ ?_
  have h : chart a ⁻¹' (height ⁻¹' V) = {p | (p.2 : ℝ) ∈ V} := by
    ext p
    simp only [mem_preimage, height_chart, mem_ofPred_eq]
  rw [h]
  exact hV.preimage (continuous_subtypeVal.comp continuous_snd)

/-- The Prüfer half-plane is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace PruferHalf := fun h ↦ by
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨height, continuous_height⟩).1
  have h1 : height (.upper 0 (|M| + 1) (by positivity)) ≤ M :=
    hM ⟨.upper 0 (|M| + 1) (by positivity), rfl⟩
  change |M| + 1 ≤ M at h1
  linarith [le_abs_self M]

private def line (y : Ioi (0 : ℝ)) : Set PruferHalf := range fun x : ℝ ↦ .upper x y.val y.property

private theorem isPreconnected_line (y : Ioi (0 : ℝ)) : IsPreconnected (line y) := by
  refine isPreconnected_range ?_
  have h : (fun x : ℝ ↦ PruferHalf.upper x y.val y.property) =
      fun x ↦ chart 0 ((x - 0) / y.val, ⟨y.val, y.property.le⟩) :=
    funext fun x ↦ mem_range_chart_upper 0 x y.val y.property
  rw [h]
  exact (continuous_chart 0).comp (by fun_prop)

/-- The Prüfer half-plane has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet PruferHalf := by
  have : Uncountable (Ioi (0 : ℝ)) := by
    rw [← not_countable_iff, countable_coe_iff, ← Cardinal.le_aleph0_iff_set_countable,
      Cardinal.mk_Ioi_real, not_le]
    exact Cardinal.aleph0_lt_continuum
  refine TailCleanupMainClosures.not_hasCountableDispersionSet_of_disjoint_preconnected line
    (fun y z hyz ↦ ?_)
    isPreconnected_line fun y h ↦ ?_
  · refine disjoint_left.2 ?_
    rintro _ ⟨x, rfl⟩ ⟨x', h⟩
    exact hyz (Subtype.ext (congrArg height h).symm)
  · have h1 := h ⟨0, rfl⟩ ⟨1, rfl⟩
    injection h1 with h2
    exact zero_ne_one h2

private def boundary (p : Σ _ : ℝ, ℝ) : PruferHalf := .bdy p.1 p.2

private theorem isClosedEmbedding_boundary : IsClosedEmbedding boundary := by
  have hb (a u : ℝ) : PruferHalf.bdy a u = chart a (u, ⟨0, le_rfl⟩) := by
    simp only [chart, lt_self_iff_false, ↓reduceDIte]
  have hc : Continuous boundary := continuous_sigma fun a ↦ by
    have h : (fun u ↦ boundary ⟨a, u⟩) = fun u ↦ chart a (u, ⟨0, le_rfl⟩) := funext (hb a)
    rw [h]
    exact (continuous_chart a).comp (by fun_prop)
  have hi : Function.Injective boundary := by
    rintro ⟨a, u⟩ ⟨b, v⟩ h
    cases h
    rfl
  refine ⟨⟨⟨le_antisymm hc.le_induced fun W hW ↦ ?_⟩, hi⟩, ?_⟩
  · refine ⟨{p | ∀ a u, p = .bdy a u → (⟨a, u⟩ : Σ _ : ℝ, ℝ) ∈ W}, fun a ↦ ?_, ?_⟩
    · have h : chart a ⁻¹' {p | ∀ a u, p = .bdy a u → (⟨a, u⟩ : Σ _ : ℝ, ℝ) ∈ W} =
          {p : ℝ × Ici (0 : ℝ) | 0 < (p.2 : ℝ)} ∪ Prod.fst ⁻¹'
            ((fun u : ℝ ↦ (⟨a, u⟩ : Σ _ : ℝ, ℝ)) ⁻¹' W) := by
        ext p
        by_cases h : 0 < (p.2 : ℝ)
        · simp [chart, h]
        · simp only [mem_preimage, chart, mem_ofPred_eq, mem_union, h, false_or]
          constructor
          · exact fun h ↦ h _ _ rfl
          · rintro h b v ⟨⟩
            exact h
      rw [h]
      exact (isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)).union
        ((isOpen_sigma_iff.1 hW a).preimage continuous_fst)
    · ext ⟨a, u⟩
      constructor
      · exact fun h ↦ h a u rfl
      · rintro h b v ⟨⟩
        exact h
  · have h : range boundary = height ⁻¹' {0} := by
      ext p
      cases p with
      | upper x y hy => simp [boundary, height, hy.ne']
      | bdy a u => simp [boundary, height]
    rw [h]
    exact isClosed_singleton.preimage continuous_height

private theorem metrizableSpace_layer {ε : ℝ} (hε : 0 < ε) :
    MetrizableSpace (height ⁻¹' Ici ε) := by
  have hsub : height ⁻¹' Ici ε ⊆ range (chart 0) := by
    intro p hp
    cases p with
    | upper x y hy => exact ⟨_, (mem_range_chart_upper 0 x y hy).symm⟩
    | bdy a u => exact (hε.not_ge hp).elim
  have : MetrizableSpace (range (chart 0)) :=
    (isOpenEmbedding_chart 0).isEmbedding.toHomeomorph.symm.isEmbedding.metrizableSpace
  exact (IsEmbedding.inclusion hsub).metrizableSpace

/-- The Prüfer half-plane is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace PruferHalf := by
  refine countablyMetacompactSpace_of_countable_closed_cover
    (fun k ↦ Nat.casesOn k (range boundary) fun n ↦ height ⁻¹' Ici (1 / ((n : ℝ) + 1)))
    (fun k ↦ ?_) ?_ fun k ↦ ?_
  · cases k with
    | zero => exact isClosedEmbedding_boundary.isClosed_range
    | succ n => exact isClosed_Ici.preimage continuous_height
  · refine eq_univ_of_forall fun p ↦ mem_iUnion.2 ?_
    cases p with
    | upper x y hy =>
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hy
      exact ⟨n + 1, hn.le⟩
    | bdy a u => exact ⟨0, ⟨a, u⟩, rfl⟩
  · cases k with
    | zero =>
      have : MetrizableSpace (Σ _ : ℝ, ℝ) := inferInstance
      have : MetrizableSpace (range boundary) :=
        isClosedEmbedding_boundary.isEmbedding.toHomeomorph.symm.isEmbedding.metrizableSpace
      change CountablyMetacompactSpace (range boundary)
      infer_instance
    | succ n =>
      have := metrizableSpace_layer (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
      change CountablyMetacompactSpace (height ⁻¹' Ici (1 / ((n : ℝ) + 1)))
      infer_instance

/-- The Prüfer half-plane is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace PruferHalf := by
  have := separableSpace
  let D : Set PruferHalf := Set.range fun a : ℝ ↦ PruferHalf.bdy a 0
  have hDclosed : IsClosed D := by
    rw [← isOpen_compl_iff]
    intro b
    have hpre : chart b ⁻¹' Dᶜ = ({(0, (⟨0, le_rfl⟩ : Set.Ici (0 : ℝ)))} : Set _)ᶜ := by
      ext p
      simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff, D, Set.mem_range]
      constructor
      · intro h hp
        apply h
        refine ⟨b, ?_⟩
        rw [hp]
        simp only [chart, lt_self_iff_false, ↓reduceDIte]
      · rintro h ⟨a, ha⟩
        apply h
        by_cases hp : 0 < (p.2 : ℝ)
        · simp only [chart, dite_eq_left hp] at ha
          cases ha
        · simp only [chart, dite_eq_right hp] at ha
          injection ha with _ hu
          exact Prod.ext hu.symm (Subtype.ext (le_antisymm (not_lt.1 hp) p.2.property))
    rw [hpre]
    exact isClosed_singleton.isOpen_compl
  have hDdisc : IsDiscrete D := by
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, a, rfl⟩
    have hU : IsOpen (Set.range (chart a)) := (isOpenEmbedding_chart a).isOpen_range
    have heq : ({⟨PruferHalf.bdy a 0, ⟨a, rfl⟩⟩} : Set D) =
        (Subtype.val : D → PruferHalf) ⁻¹' Set.range (chart a) := by
      ext ⟨_, b, rfl⟩
      simp only [Set.mem_singleton_iff, Set.mem_preimage, Set.mem_range]
      constructor
      · intro h
        have h' : PruferHalf.bdy b 0 = PruferHalf.bdy a 0 := congrArg Subtype.val h
        injection h' with hab _
        subst hab
        exact ⟨(0, ⟨0, le_rfl⟩), by simp only [chart, lt_self_iff_false, ↓reduceDIte]⟩
      · rintro ⟨p, hp⟩
        by_cases hpos : 0 < (p.2 : ℝ)
        · simp only [chart, dite_eq_left hpos] at hp
          cases hp
        · simp only [chart, dite_eq_right hpos] at hp
          injection hp with hab _
          exact Subtype.ext (by rw [hab])
    rw [heq]
    exact hU.preimage continuous_subtypeVal
  have hDcard : Cardinal.continuum ≤ Cardinal.mk D := by
    have hinj : Function.Injective (fun a : ℝ ↦ PruferHalf.bdy a 0) := fun _ _ h ↦ by
      injection h
    rw [Cardinal.mk_range_eq _ hinj, Cardinal.mk_real]
  exact not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le
    ⟨D, hDclosed, hDdisc, hDcard⟩

end TopologyByExample.OpenProblems.Solutions.Sweep30E1.PruferHalf
