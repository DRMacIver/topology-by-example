/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Putting a Polish group topology on a subgroup

An additive bijection from a Polish group to a Hausdorff topological
group, continuous in the forward direction, transports a Polish topology
with the same Borel sets. This is the Lusin–Souslin theorem applied to
the bijection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

/-- Admitting a Polish group topology with the given Borel sets. -/
def Polishable (G : Type*) [AddGroup G] [t : TopologicalSpace G] : Prop :=
  ∃ u : TopologicalSpace G, @PolishSpace G u ∧ @IsTopologicalAddGroup G u _ ∧
    @borel G u = @borel G t

theorem polishable_of_equiv {P G : Type*} [AddGroup P] [TopologicalSpace P]
    [IsTopologicalAddGroup P] [PolishSpace P] [AddGroup G] [TopologicalSpace G] [T2Space G]
    (e : P ≃+ G) (he : Continuous e) : Polishable G := by
  refine ⟨TopologicalSpace.induced e.symm inferInstance, e.symm.toEquiv.polishSpace_induced,
    isTopologicalAddGroup_induced e.symm, ?_⟩
  let := borel P
  let := borel G
  have : BorelSpace P := ⟨rfl⟩
  have : BorelSpace G := ⟨rfl⟩
  have hm : (borel G).comap e = borel P := (he.measurableEmbedding e.injective).comap_eq
  have hi : e ∘ e.symm = id := funext fun x ↦ e.apply_symm_apply x
  rw [borel_comap, ← hm, MeasurableSpace.comap_comp, hi, MeasurableSpace.comap_id]

end TopologyByExample.ConnectedCuts
