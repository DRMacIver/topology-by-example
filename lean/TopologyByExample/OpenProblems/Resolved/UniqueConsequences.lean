/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.OpenProblems.Resolved.UniqueQuadratic
import TopologyByExample.OpenProblems.Resolved.ZeroModels
import TopologyByExample.OpenProblems.Resolved.RowCompactOpen
import TopologyByExample.OpenProblems.Resolved.TrivialField
import TopologyByExample.OpenProblems.Resolved.SharpConnected

/-!
# Uniquely homogeneous metrizable spaces: further combinations of properties

The uniquely homogeneous graphs over the rational numbers and over the field with three elements
realise some further combinations of properties of the homeomorphism group. In a uniquely
homogeneous space there is only one orbit, so the orbits are open and finite in number.

The graphs come from a transfinite recursion; the method goes back to J. van Mill, *A topological
group having no homeomorphisms other than translations*, Trans. Amer. Math. Soc. 280 (1983),
491–498.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UniqueConsequences

open SharpGraphs FrontierMined

private theorem openOrbits {X : Type} [TopologicalSpace X] (h : UniquelyHomogeneousSpace X) :
    OpenOrbitsSpace X :=
  ⟨fun x ↦ by
    have h1 : {y : X | ∃ h : X ≃ₜ X, h x = y} = Set.univ :=
      eq_univ_of_forall fun y ↦ (h.out x y).exists
    rw [h1]
    exact isOpen_univ⟩

private theorem finitelyManyOrbits {X : Type} [TopologicalSpace X]
    (h : UniquelyHomogeneousSpace X) : FinitelyManyOrbitsSpace X := by
  have : Subsingleton (Quotient (homeoOrbitSetoid X)) :=
    ⟨fun a b ↦ Quotient.inductionOn₂ a b fun x y ↦ Quotient.sound (h.out x y).exists⟩
  exact ⟨inferInstance⟩

/-- **TBE-OP-11534**: some homogeneous metrizable space that is not bihomogeneous has a
homeomorphism group that is not topological in the compact-open topology. -/
theorem op11534 : HomeomorphismObstructionRowMUA11534 := by
  obtain ⟨X, _, hu, -, -, hm, -, -, -, hb, hc, -⟩ := UniquelyHomogeneousGraphs.op6216
  exact ⟨X, inferInstance, inferInstance, hc, ⟨fun x y ↦ (hu.out x y).exists⟩, hb, hm⟩

/-- **TBE-OP-11535**: some metrizable space with open orbits has an abelian homeomorphism group
that is not torsion. -/
theorem op11535 : HomeomorphismObstructionRowMUA11535 := by
  obtain ⟨X, _, hu, -, -, hm, -, ha, ht, -⟩ := UniquelyHomogeneousGraphs.op6209
  exact ⟨X, inferInstance, inferInstance, ha, ht, openOrbits hu, hm⟩

/-- **TBE-OP-11520**: some metrizable space with finitely many orbits has an abelian homeomorphism
group that is not torsion. -/
theorem op11520 : HomeomorphismObstructionRowMUA11520 := by
  obtain ⟨X, _, hu, -, -, hm, -, ha, ht, -⟩ := UniquelyHomogeneousGraphs.op6209
  exact ⟨X, inferInstance, inferInstance, ha, ht, finitelyManyOrbits hu, hm⟩

/-- **TBE-OP-11544**: some connected metrizable countable dense homogeneous space with finitely
many orbits is not bihomogeneous and has a topological homeomorphism group. -/
theorem op11544 : HomeomorphismObstructionRowMUA11544 := by
  obtain ⟨S⟩ := nonempty_rowSkeleton F₃ ℕ Unit Unit ()
  have hc := compatible_row (F := F₃) (D := ℕ) (L := Unit) (k₀ := ()) (refl := fun _ ↦ False)
    not_false
  have ha : Anchored S fun _ ↦ False := anchored_row S fun _ h ↦ (h rfl).elim
  exact ⟨Sharp S fun _ ↦ False, inferInstance, inferInstance,
    compactOpen_row S hc ha fun _ ↦ not_false, not_bihomogeneous hc ha F₃.two_ne_zero,
    finitelyManyOrbits (uniquelyHomogeneous hc ha),
    cdh_of_not_separable
      (not_separableSpace S _ (not_separableSpace_finPairs not_separableSpace_grid)),
    preconnectedSpace_sharp S _, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.UniqueConsequences
