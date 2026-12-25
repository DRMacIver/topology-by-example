/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Resolved.ZeroModels
import TopologyByExample.OpenProblems.Resolved.TrivialField

/-!
# Uniquely homogeneous graphs of additive functions

We construct uniquely homogeneous spaces whose homeomorphism group is a topological group in the
compact-open topology. The spaces are graphs of additive functions defined on a dense subspace of a
path connected vector space over a countable field, or on the union of such a subspace and one of
its translates. A transfinite recursion makes the graph meet the graph of every continuous function
on a Cantor set which is not excluded for algebraic reasons. The method goes back to J. van Mill,
*A topological group having no homeomorphisms other than translations*, Trans. Amer. Math. Soc. 280
(1983), 491–498.

The field determines the orders of the homeomorphisms. If the graph is the union of a subspace and
a translate, then the homeomorphism group is a generalised dihedral group. A target which is not
first countable gives spaces which are not metrizable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs

open SharpGraphs HomeomorphismProfiles

private theorem mk_punit_le : #PUnit.{1} ≤ 𝔠 := by
  rw [mk_punit]
  exact one_lt_aleph0.le.trans aleph0_le_continuum

private theorem not_cdh {X : Type} [TopologicalSpace X] (h : UniquelyHomogeneousSpace X)
    (hs : SeparableSpace X) (hu : Uncountable X) : ¬ CountableDenseHomogeneousSpace X :=
  not_cdh_of_uniquelyHomogeneous h hu

theorem op6182 : HomeomorphismProfile00000110011100101101100 := by
  obtain ⟨S⟩ := nonempty_zeroSkeleton FQ ℕ PUnit mk_punit_le
  have hc := compatible_zero (F := FQ) (D := ℕ) (U := PUnit) fun _ ↦ True
  have ha := anchored_true S
  exact ⟨Sharp S fun _ ↦ True, inferInstance, uniquelyHomogeneous hc ha, not_compactSpace S _,
    inferInstance, inferInstance, not_countableHomeo hc,
    not_abelian hc (k := ()) trivial two_ne_zero, not_torsion hc,
    compactOpen_of_polar_eq_zero hc ha fun _ _ ↦ rfl,
    cdh_of_not_separable (not_separableSpace S _ not_separable_top)⟩

theorem op6195 : HomeomorphismProfile00001110011100001101100 := by
  obtain ⟨S⟩ := nonempty_zeroSkeleton F₃ Unit PUnit mk_punit_le
  have hc := compatible_zero (F := F₃) (D := Unit) (U := PUnit) fun _ ↦ True
  have ha := anchored_true S
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ True, inferInstance, hu, not_compactSpace S _,
    inferInstance, inferInstance, not_countableHomeo hc,
    not_abelian hc (k := ()) trivial F₃.two_ne_zero, torsion hc ha three_pos F₃.three_eq_zero,
    compactOpen_of_polar_eq_zero hc ha fun _ _ ↦ rfl,
    not_cdh hu (separable_graph _) (uncountable_sharp S _)⟩

theorem op6199 : HomeomorphismProfile00001110011100101101000 := by
  obtain ⟨S⟩ := nonempty_zeroSkeleton F₃ ℕ (fineTarget F₃) mk_fineTarget_le
  have hc := compatible_zero (F := F₃) (D := ℕ) (U := fineTarget F₃) fun _ ↦ True
  have ha := anchored_true S
  exact ⟨Sharp S fun _ ↦ True, inferInstance, uniquelyHomogeneous hc ha, not_compactSpace S _,
    inferInstance, not_metrizable_fine S _, not_countableHomeo hc,
    not_abelian hc (k := ()) trivial F₃.two_ne_zero, torsion hc ha three_pos F₃.three_eq_zero,
    compactOpen_of_polar_eq_zero hc ha fun _ _ ↦ rfl,
    cdh_of_not_separable (not_separableSpace S _ not_separable_top)⟩

theorem op6200 : HomeomorphismProfile00001110011100101101100 := by
  obtain ⟨S⟩ := nonempty_zeroSkeleton F₃ ℕ PUnit mk_punit_le
  have hc := compatible_zero (F := F₃) (D := ℕ) (U := PUnit) fun _ ↦ True
  have ha := anchored_true S
  exact ⟨Sharp S fun _ ↦ True, inferInstance, uniquelyHomogeneous hc ha, not_compactSpace S _,
    inferInstance, inferInstance, not_countableHomeo hc,
    not_abelian hc (k := ()) trivial F₃.two_ne_zero, torsion hc ha three_pos F₃.three_eq_zero,
    compactOpen_of_polar_eq_zero hc ha fun _ _ ↦ rfl,
    cdh_of_not_separable (not_separableSpace S _ not_separable_top)⟩

theorem op6244 : HomeomorphismProfile00011111011100111101000 := by
  obtain ⟨S⟩ := nonempty_zeroSkeleton F₂ ℕ (fineTarget F₂) mk_fineTarget_le
  have hc := compatible_zero (F := F₂) (D := ℕ) (U := fineTarget F₂) fun _ ↦ False
  have ha := anchored_false S F₂.eq_one
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  exact ⟨Sharp S fun _ ↦ False, inferInstance, uniquelyHomogeneous hc ha, not_compactSpace S _,
    inferInstance, not_metrizable_fine S _, not_countableHomeo hc, abelian hc ha hr,
    torsion hc ha two_pos F₂.two_eq_zero, bihomogeneous hc hr F₂.two_eq_zero,
    compactOpen_of_polar_eq_zero hc ha fun _ _ ↦ rfl,
    cdh_of_not_separable (not_separableSpace S _ not_separable_top),
    admitsTopologicalGroup hr fun _ ↦ rfl⟩

theorem op6245 : HomeomorphismProfile00011111011100111101100 := by
  obtain ⟨S⟩ := nonempty_zeroSkeleton F₂ ℕ PUnit mk_punit_le
  have hc := compatible_zero (F := F₂) (D := ℕ) (U := PUnit) fun _ ↦ False
  have ha := anchored_false S F₂.eq_one
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  exact ⟨Sharp S fun _ ↦ False, inferInstance, uniquelyHomogeneous hc ha, not_compactSpace S _,
    inferInstance, inferInstance, not_countableHomeo hc, abelian hc ha hr,
    torsion hc ha two_pos F₂.two_eq_zero, bihomogeneous hc hr F₂.two_eq_zero,
    compactOpen_of_polar_eq_zero hc ha fun _ _ ↦ rfl,
    cdh_of_not_separable (not_separableSpace S _ not_separable_top),
    admitsTopologicalGroup hr fun _ ↦ rfl⟩

end TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs
