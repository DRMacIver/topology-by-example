/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Projection

/-!
# The maps collapsing unselected intervals

The stretched projection descends through the endpoint quotient.
Equality under all finite projections determines a point completely.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

variable (F : Finset Transversal)

/-- A map to the Knaster continuum which retains precisely the
base coordinate and the additional coordinates chosen by `F`. -/
theorem collapse (F : Finset Transversal) : ∃ f : C(Space, Base), Surjective f ∧
    ∀ x y, f x = f y ↔ base x = base y ∧ ∀ j ∈ F, coord j x = coord j y := by
  obtain ⟨s, hs⟩ := resolve_surjective.hasRightInverse
  have hd (z : Graph) : Graph.project F (s (resolve z)) = Graph.project F z :=
    Graph.project_eq F (congrArg base (hs _)) (fun j _ ↦ congrArg (coord j) (hs _))
  have hc : Continuous (Graph.project F ∘ s) := resolve_quotient.continuous_iff.mpr
    ((Graph.project F).continuous.congr (fun z ↦ (hd z).symm))
  let f : C(Space, Base) := ⟨_, hc⟩
  refine ⟨f, ?_, ?_⟩
  · intro x
    obtain ⟨z, rfl⟩ := Graph.project_surjective F x
    exact ⟨resolve z, hd z⟩
  · intro x y
    obtain ⟨z, rfl⟩ := resolve_surjective x
    obtain ⟨w, rfl⟩ := resolve_surjective y
    rw [show f (resolve z) = Graph.project F z from hd z,
      show f (resolve w) = Graph.project F w from hd w]
    exact ⟨Graph.equal_of_project F, fun ⟨h, k⟩ ↦ Graph.project_eq F h k⟩

/-- Projection obtained by retaining the selected additional coordinates. -/
def factor : C(Space, Base) := (collapse F).choose

theorem factor_surjective : Surjective (factor F) := (collapse F).choose_spec.1

theorem factor_eq {x y : Space} :
    factor F x = factor F y ↔ base x = base y ∧ ∀ j ∈ F, coord j x = coord j y :=
  (collapse F).choose_spec.2 x y

theorem factor_mono {F G : Finset Transversal} (h : F ⊆ G) {x y : Space}
    (e : factor G x = factor G y) : factor F x = factor F y :=
  (factor_eq F).mpr ⟨((factor_eq G).mp e).1, fun j hj ↦ ((factor_eq G).mp e).2 j (h hj)⟩

theorem factor_separates {x y : Space} (h : ∀ F, factor F x = factor F y) : x = y :=
  space_ext ((factor_eq ∅).mp (h ∅)).1
    (fun j ↦ ((factor_eq {j}).mp (h {j})).2 j (Finset.mem_singleton_self j))

end TopologyByExample.SnakeDg
