/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.FiniteArcCovers
public import TopologyByExample.Theorems.MetricOrbitCounts
import all TopologyByExample.Theorems.MetricOrbitCounts
public import TopologyByExample.Spaces.UniversalDendrite

/-!
# Puncturing compact CW-complexes

Each open cell meets only finitely many components of a puncture.
In the cell containing the puncture, cut the coordinate ball along
the coordinate hyperplanes through the removed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric Function

namespace TopologyByExample.CWComplexes

open DendriteTheory

variable {X : Type*} [TopologicalSpace X]

private theorem trace_ball (c : X) {n : ℕ} (f : (Fin n → ℝ) → X)
    (hf : ContinuousOn f (ball 0 1)) (hi : InjOn f (ball 0 1)) :
    (componentTrace c (f '' ball 0 1)).Finite := by
  by_cases h : c ∈ f '' ball 0 1
  · obtain ⟨a, ha, rfl⟩ := h
    let A (j : Fin n) : Set (Fin n → ℝ) := ball 0 1 ∩ {x | x j < a j}
    let B (j : Fin n) : Set (Fin n → ℝ) := ball 0 1 ∩ {x | a j < x j}
    have aux {U : Set (Fin n → ℝ)} (hu : U ⊆ ball 0 1) (hc : Convex ℝ U) (hm : a ∉ U) :
        (componentTrace (f a) (f '' U)).Finite := by
      refine (subsingleton_componentTrace _ (hc.isPreconnected.image _ (hf.mono hu)) ?_).finite
      rintro ⟨y, hy, he⟩
      exact hm (hi (hu hy) ha he ▸ hy)
    have hl (j : Fin n) : IsLinearMap ℝ (fun x : Fin n → ℝ ↦ x j) := ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
    have hh (j) : (componentTrace (f a) (f '' A j) ∪ componentTrace (f a) (f '' B j)).Finite :=
      (aux inter_subset_left ((convex_ball _ _).inter (convex_halfSpace_lt (hl j) (a j)))
        (fun h ↦ lt_irrefl (a j) h.2)).union
      (aux inter_subset_left ((convex_ball _ _).inter (convex_halfSpace_gt (hl j) (a j)))
        (fun h ↦ lt_irrefl (a j) h.2))
    apply (finite_iUnion hh).subset
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := hx
    have hne : y ≠ a := fun h ↦ x.property (he.symm.trans (congrArg f h))
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hne
    refine mem_iUnion.mpr ⟨j, ?_⟩
    rcases lt_or_gt_of_ne hj with hlt | hgt
    · exact Or.inl ⟨x, ⟨y, ⟨hy, hlt⟩, he⟩, rfl⟩
    exact Or.inr ⟨x, ⟨y, ⟨hy, hgt⟩, he⟩, rfl⟩
  exact (subsingleton_componentTrace _ ((convex_ball _ _).isPreconnected.image _ hf) h).finite

/-- Removing a single point from a compact CW-complex leaves finitely many components. -/
theorem finite_puncture [CompactSpace X] [h : CWComplexSpace X] (c : X) :
    Finite (ConnectedComponents ({c}ᶜ : Set X)) := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  have : Finite (Σ n, cw.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  have aux (i : Σ n, cw.cell n) :
      (componentTrace c (CWComplex.openCell (C := (univ : Set X)) i.1 i.2)).Finite := by
    apply trace_ball c (cw.map i.1 i.2)
    · exact (cw.continuousOn i.1 i.2).mono ball_subset_closedBall
    rw [← cw.source_eq i.1 i.2]
    exact (cw.map i.1 i.2).injOn
  refine finite_univ_iff.mp ((finite_iUnion aux).subset ?_)
  intro k _
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe k
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp
    ((CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).symm.subset (mem_univ x.val))
  exact mem_iUnion.mpr ⟨⟨n, i⟩, x, hi, rfl⟩

open UniversalDendriteConstruction in
/-- Every retained port has infinitely many complementary components. -/
theorem universalDendrite_not_cw : ¬ CWComplexSpace UniversalDendriteConstruction.Space := by
  intro h
  have := infinite_components_at_port 0 0
  exact this.not_finite (finite_puncture _)

open HomeoGroups in
/-- The circles of the earring give distinct components after removing the origin. -/
theorem hawaiianEarring_not_cw : ¬ CWComplexSpace HawaiianEarring := by
  intro h
  let P := ({HawaiianEarring.origin}ᶜ : Set HawaiianEarring)
  let e : (ℕ × ℝ) ≃ₜ P := circles_embedding.toHomeomorph.trans (Homeomorph.setCongr circles_range)
  have hf : Continuous (fun y : P ↦ (e.symm y).1) := e.symm.continuous.fst
  have hi : Injective (fun n : ℕ ↦ ConnectedComponents.mk (e (n, 0))) := by
    intro i j hij
    have he := hf.image_eq_of_connectedComponent_eq _ _ (ConnectedComponents.coe_eq_coe.mp hij)
    simpa using he
  have := finite_puncture HawaiianEarring.origin
  have : Finite ℕ := Finite.of_injective _ hi
  exact not_finite ℕ

end TopologyByExample.CWComplexes
