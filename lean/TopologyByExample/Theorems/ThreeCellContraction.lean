/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellExteriorSimple
public import TopologyByExample.Theorems.ManifoldLowHomology
import TopologyByExample.Theorems.ManifoldCellHomology
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Contracting the puncture of a simply connected three-manifold

A simply connected compact three-manifold with Euler characteristic
zero has no second rational homology. All prime-field third homology
disappears at a puncture, so field detection suffices to contract
a CW exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CWComplexes

open LocalModels Fundamental

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [CWComplexSpace X]
  [SimplyConnectedSpace X] {A : Set X} (a : CellAttach X A 3)
  (h : ∀ x : X, At x (Fin 3 → ℝ))

include a h

omit [CWComplexSpace X] in
/-- The exterior of an open three-cell has trivial homology above degree
two over every field. -/
theorem CellAttach.exterior_high (K : Type) [Field K] {j : ℕ} (hj : 3 ≤ j) :
    Subsingleton (SingularHomology K A j) := by
  rcases hj.eq_or_lt with rfl | hj
  · exact a.exterior_top (by decide) K h
  have := simplyConnected_trivialFirstHomology (X := X)
  have := top_of_trivialFirstHomology K (n := 2) (by decide) h
  have := above_dimension K (n := 2) (by decide) h hj
  exact (a.injective_of_top (by decide) K h j (by omega)).subsingleton

/-- In the zero Euler characteristic case, the closed exterior is acyclic. -/
theorem CellAttach.exterior_acyclic (hχ : EulerCharacteristicZeroSpace X) :
    AcyclicSpace A := by
  have := simplyConnected_trivialFirstHomology (X := X)
  have := a.simple_exterior
  refine ⟨inferInstance, fun j hj ↦ ?_⟩
  rcases hj.eq_or_lt with rfl | hj
  · exact (simplyConnected_trivialFirstHomology (X := A)).out
  apply singularHomology_subsingleton_of_fields (by omega)
  · by_cases h₂ : j = 2
    · subst j
      have := top_of_trivialFirstHomology ℚ (n := 2) (by decide) h
      have := three_second h hχ
      exact (a.injective_of_top (by decide) ℚ h 2 (by decide)).subsingleton
    · exact a.exterior_high h ℚ (by omega)
  · intro p hp
    have : Fact p.Prime := ⟨hp⟩
    exact a.exterior_high h (ZMod p) (by omega)

/-- If the exterior is a CW complex, deleting the centre of the cell
leaves a contractible space. -/
theorem CellAttach.puncture_contractible [CWComplexSpace A] (hχ : EulerCharacteristicZeroSpace X) :
    ContractibleSpace ({a.center}ᶜ : Set X) := by
  have := a.simple_exterior
  have := a.exterior_acyclic h hχ
  have := asphericalSpace_of_acyclic_simplyConnected (X := A)
  have := cw_simplyConnected_aspherical_contractible (X := A)
  exact a.puncturedHomotopyEquiv.contractibleSpace

assert_standard_axioms CellAttach.exterior_high
assert_standard_axioms CellAttach.exterior_acyclic
assert_standard_axioms CellAttach.puncture_contractible

end TopologyByExample.CWComplexes
