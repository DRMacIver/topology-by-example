/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Resolved.ZeroModels
import TopologyByExample.OpenProblems.Resolved.RowCompactOpen
import TopologyByExample.OpenProblems.Resolved.TrivialField

/-!
# Uniquely homogeneous graphs over a discontinuous quadratic function

We construct uniquely homogeneous metrizable spaces that carry no topological group structure,
and others whose homeomorphism group is the product of an abelian group and a generalised dihedral
group. The spaces are graphs of
the sum of a quadratic function and an additive function, defined on a dense subspace of a path
connected vector space over a countable field. The quadratic function is not continuous, but its
polar form is separately continuous, so that the translations of the domain still give
homeomorphisms of the graph. The additive function comes from a transfinite recursion which makes
the graph meet the graph of every continuous function on a Cantor set which is not excluded for
algebraic reasons. The method goes back to J. van Mill, *A topological group having no
homeomorphisms other than translations*, Trans. Amer. Math. Soc. 280 (1983), 491–498.

The quadratic function is the coordinatewise product of two finitely supported families indexed by
`ℕ × L`, where the families have the topology of uniform convergence on each row. If `L` has one
element, then the homeomorphism group is a topological group in the compact-open topology; if `L`
is infinite, then it is not. For the nonabelian groups we add a second coordinate, in which the
graph is the union of a subspace and a translate.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs

open SharpGraphs HomeomorphismProfiles

private theorem not_cdh {X : Type} [TopologicalSpace X] (h : UniquelyHomogeneousSpace X)
    (hs : SeparableSpace X) (hu : Uncountable X) : ¬ CountableDenseHomogeneousSpace X :=
  not_cdh_of_uniquelyHomogeneous h hu

private theorem anchored_bool {F D : Type} [NormedField F] [TrivialNorm F]
    [TopologicalSpace D] (S : RowSkeleton F D ℕ Bool false) : Anchored S (· = true) :=
  anchored_row S fun _ h ↦ Bool.eq_true_of_not_eq_false h

private theorem anchored_unit {F D L : Type} [NormedField F] [TrivialNorm F]
    [TopologicalSpace D] [TopologicalSpace L] [DiscreteTopology L] [Nonempty L]
    (S : RowSkeleton F D L Unit ()) : Anchored S fun _ ↦ False :=
  anchored_row S fun _ h ↦ (h rfl).elim

theorem op6172 : HomeomorphismProfile00000010011100001101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton FQ Unit ℕ Bool false
  have := separableSpace_finPairs (F := FQ) (D := Unit) (L := ℕ)
  have hc := compatible_row (F := FQ) (D := Unit) (L := ℕ) (k₀ := false) (refl := (· = true))
    Bool.false_ne_true
  have ha := anchored_bool S
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S (· = true), inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    not_abelian hc (k := true) rfl two_ne_zero,
    not_torsion hc,
    not_compactOpen_row S hc,
    not_cdh hu (separable_graph _) (uncountable_sharp S _)⟩

theorem op6175 : HomeomorphismProfile00000010011100101101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton FQ ℕ ℕ Bool false
  have hc := compatible_row (F := FQ) (D := ℕ) (L := ℕ) (k₀ := false) (refl := (· = true))
    Bool.false_ne_true
  have ha := anchored_bool S
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S (· = true), inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    not_abelian hc (k := true) rfl two_ne_zero,
    not_torsion hc,
    not_compactOpen_row S hc,
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid))⟩

theorem op6187 : HomeomorphismProfile00001010011100001101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₃ Unit ℕ Bool false
  have := separableSpace_finPairs (F := F₃) (D := Unit) (L := ℕ)
  have hc := compatible_row (F := F₃) (D := Unit) (L := ℕ) (k₀ := false) (refl := (· = true))
    Bool.false_ne_true
  have ha := anchored_bool S
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S (· = true), inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    not_abelian hc (k := true) rfl F₃.two_ne_zero,
    torsion hc ha three_pos F₃.three_eq_zero,
    not_compactOpen_row S hc,
    not_cdh hu (separable_graph _) (uncountable_sharp S _)⟩

theorem op6191 : HomeomorphismProfile00001010011100101101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₃ ℕ ℕ Bool false
  have hc := compatible_row (F := F₃) (D := ℕ) (L := ℕ) (k₀ := false) (refl := (· = true))
    Bool.false_ne_true
  have ha := anchored_bool S
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S (· = true), inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    not_abelian hc (k := true) rfl F₃.two_ne_zero,
    torsion hc ha three_pos F₃.three_eq_zero,
    not_compactOpen_row S hc,
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid))⟩

theorem op6206 : HomeomorphismProfile00010010011100101101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton FQ ℕ ℕ Unit ()
  have hc := compatible_row (F := FQ) (D := ℕ) (L := ℕ) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    not_torsion hc,
    not_compactOpen_row S hc,
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid))⟩

theorem op6209 : HomeomorphismProfile00010110011100001101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton FQ Unit Unit Unit ()
  have := separableSpace_finPairs (F := FQ) (D := Unit) (L := Unit)
  have hc := compatible_row (F := FQ) (D := Unit) (L := Unit) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    not_torsion hc,
    compactOpen_row S hc ha hr,
    not_cdh hu (separable_graph _) (uncountable_sharp S _)⟩

theorem op6212 : HomeomorphismProfile00010110011100101101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton FQ ℕ Unit Unit ()
  have hc := compatible_row (F := FQ) (D := ℕ) (L := Unit) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    not_torsion hc,
    compactOpen_row S hc ha hr,
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid))⟩

theorem op6216 : HomeomorphismProfile00011010011100001101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₃ Unit ℕ Unit ()
  have := separableSpace_finPairs (F := F₃) (D := Unit) (L := ℕ)
  have hc := compatible_row (F := F₃) (D := Unit) (L := ℕ) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    torsion hc ha three_pos F₃.three_eq_zero,
    not_bihomogeneous hc ha F₃.two_ne_zero,
    not_compactOpen_row S hc,
    not_cdh hu (separable_graph _) (uncountable_sharp S _)⟩

theorem op6220 : HomeomorphismProfile00011010011100101101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₃ ℕ ℕ Unit ()
  have hc := compatible_row (F := F₃) (D := ℕ) (L := ℕ) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    torsion hc ha three_pos F₃.three_eq_zero,
    not_bihomogeneous hc ha F₃.two_ne_zero,
    not_compactOpen_row S hc,
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid))⟩

theorem op6227 : HomeomorphismProfile00011011011100101101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₂ ℕ ℕ Unit ()
  have hc := compatible_row (F := F₂) (D := ℕ) (L := ℕ) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    torsion hc ha two_pos F₂.two_eq_zero,
    bihomogeneous hc hr F₂.two_eq_zero,
    not_compactOpen_row S hc,
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid)),
    not_admits_row S hc ha hr⟩

theorem op6231 : HomeomorphismProfile00011110011100001101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₃ Unit Unit Unit ()
  have := separableSpace_finPairs (F := F₃) (D := Unit) (L := Unit)
  have hc := compatible_row (F := F₃) (D := Unit) (L := Unit) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    torsion hc ha three_pos F₃.three_eq_zero,
    not_bihomogeneous hc ha F₃.two_ne_zero,
    compactOpen_row S hc ha hr,
    not_cdh hu (separable_graph _) (uncountable_sharp S _)⟩

theorem op6235 : HomeomorphismProfile00011110011100101101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₃ ℕ Unit Unit ()
  have hc := compatible_row (F := F₃) (D := ℕ) (L := Unit) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    torsion hc ha three_pos F₃.three_eq_zero,
    not_bihomogeneous hc ha F₃.two_ne_zero,
    compactOpen_row S hc ha hr,
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid))⟩

theorem op6243 : HomeomorphismProfile00011111011100101101100 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₂ ℕ Unit Unit ()
  have hc := compatible_row (F := F₂) (D := ℕ) (L := Unit) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  have hr : ∀ _ : Unit, ¬ False := fun _ ↦ not_false
  have hu := uniquelyHomogeneous hc ha
  exact ⟨Sharp S fun _ ↦ False, inferInstance,
    hu,
    not_compactSpace S _,
    inferInstance,
    inferInstance,
    not_countableHomeo hc,
    abelian hc ha hr,
    torsion hc ha two_pos F₂.two_eq_zero,
    bihomogeneous hc hr F₂.two_eq_zero,
    compactOpen_row S hc ha hr,
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid)),
    not_admits_row S hc ha hr⟩

end TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs
