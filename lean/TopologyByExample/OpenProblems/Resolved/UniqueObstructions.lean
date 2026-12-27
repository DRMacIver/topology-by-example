/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.OpenProblems.Resolved.ZeroModels
import TopologyByExample.OpenProblems.Resolved.RowCompactOpen
import TopologyByExample.OpenProblems.Resolved.TrivialField
import TopologyByExample.OpenProblems.Resolved.SharpConnected

/-!
# Periodic metrizable spaces with prescribed homeomorphism actions

The uniquely homogeneous graphs over the fields with two and three elements have periodic
homeomorphism groups. We record that the graphs are connected and that they realise several
combinations of properties of the homeomorphism group. The method of construction goes back to
J. van Mill, *A topological group having no homeomorphisms other than translations*, Trans. Amer.
Math. Soc. 280 (1983), 491–498.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs

open SharpGraphs FrontierMined

private theorem homogeneous {X : Type} [TopologicalSpace X] (h : UniquelyHomogeneousSpace X) :
    HomogeneousSpace X :=
  ⟨fun x y ↦ (h.out x y).exists⟩

private theorem openOrbits {X : Type} [TopologicalSpace X] (h : UniquelyHomogeneousSpace X) :
    OpenOrbitsSpace X :=
  ⟨fun x ↦ by
    have h1 : {y : X | ∃ h : X ≃ₜ X, h x = y} = Set.univ :=
      eq_univ_of_forall fun y ↦ (h.out x y).exists
    rw [h1]
    exact isOpen_univ⟩

private theorem mk_punit_le : #PUnit.{1} ≤ 𝔠 := by
  rw [mk_punit]
  exact one_lt_aleph0.le.trans aleph0_le_continuum

private theorem anchored_unit {F D L : Type} [NormedField F] [TrivialNorm F]
    [TopologicalSpace D] [TopologicalSpace L] [DiscreteTopology L] [Nonempty L]
    (S : RowSkeleton F D L Unit ()) : Anchored S fun _ ↦ False :=
  anchored_row S fun _ h ↦ (h rfl).elim

theorem op11507 : HomeomorphismObstructionRowMUA11507 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₂ Unit Unit Unit ()
  have hc := compatible_row (F := F₂) (D := Unit) (L := Unit) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  exact ⟨Sharp S fun _ ↦ False, inferInstance, inferInstance, not_countableHomeo hc,
    torsion hc ha two_pos F₂.two_eq_zero, homogeneous (uniquelyHomogeneous hc ha),
    not_admits_row S hc ha fun _ ↦ not_false, inferInstance⟩

theorem op11510 : HomeomorphismObstructionRowMUA11510 := by
  obtain ⟨S⟩ := nonempty_zeroSkeleton F₂ ℕ PUnit mk_punit_le
  have hc := compatible_zero (F := F₂) (D := ℕ) (U := PUnit) fun _ ↦ False
  have ha := anchored_false S F₂.eq_one
  exact ⟨Sharp S fun _ ↦ False, inferInstance, inferInstance, not_countableHomeo hc,
    torsion hc ha two_pos F₂.two_eq_zero, openOrbits (uniquelyHomogeneous hc ha),
    cdh_of_not_separable (not_separableSpace S _ not_separable_top), inferInstance⟩

theorem op11512 : HomeomorphismObstructionRowMUA11512 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₂ Unit ℕ Unit ()
  have hc := compatible_row (F := F₂) (D := Unit) (L := ℕ) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  exact ⟨Sharp S fun _ ↦ False, inferInstance, inferInstance,
    torsion hc ha two_pos F₂.two_eq_zero, not_compactOpen_row S hc,
    openOrbits (uniquelyHomogeneous hc ha), inferInstance⟩

theorem op11513 : HomeomorphismObstructionRowMUA11513 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₂ Unit ℕ Unit ()
  have hc := compatible_row (F := F₂) (D := Unit) (L := ℕ) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha := anchored_unit S
  exact ⟨Sharp S fun _ ↦ False, inferInstance, inferInstance,
    torsion hc ha two_pos F₂.two_eq_zero, not_compactOpen_row S hc, preconnectedSpace_sharp S _,
    inferInstance⟩

theorem op11566 : HomeomorphismObstructionRowMUA11566 := by
  obtain ⟨S⟩ := nonempty_zeroSkeleton F₃ ℕ PUnit mk_punit_le
  have hc := compatible_zero (F := F₃) (D := ℕ) (U := PUnit) fun _ ↦ True
  have ha := anchored_true S
  exact ⟨Sharp S fun _ ↦ True, inferInstance, inferInstance,
    not_abelian hc (k := ()) trivial F₃.two_ne_zero, torsion hc ha three_pos F₃.three_eq_zero,
    compactOpen_of_polar_eq_zero hc ha fun _ _ ↦ rfl, uniquelyHomogeneous hc ha,
    cdh_of_not_separable (not_separableSpace S _ not_separable_top), inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs
