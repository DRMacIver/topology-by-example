/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.ConnectorCore

/-!
# Relabelling connector extensions up to homotopy

A function on the underlying sets acts continuously after the deformation.
For continuous functions the resulting map is homotopic to the ordinary lift.
In particular, any bijection of underlying sets gives a homotopy equivalence.

Written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology ContinuousMap

namespace TopologyByExample.ConnectorExtension

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Relabel the connectors after collapsing onto the common points and connectors.
No continuity hypothesis is needed on the labelling function. -/
def relabel (f : X → Y) : C(ConnectorExtension X, ConnectorExtension Y) where
  toFun p := map f (collapse p)
  continuous_toFun := by
    refine continuous_def.mpr fun _ h ↦
      ⟨h.preimage (continuous_const (y := hub)), fun _ hx ↦ hx, fun x hx ↦ ?_⟩
    obtain ⟨a, b, _⟩ := h.2.2 (f x) hx
    exact ⟨h.2.1 (f x) a, b, b⟩

theorem relabel_comp (f : X → Y) (g : Y → Z) :
    (relabel g).comp (relabel f) = relabel (g ∘ f) := by
  ext1 z
  cases z <;> rfl

theorem relabel_id :
    (relabel (_root_.id : X → X)).HomotopicRel (ContinuousMap.id _) (core X) := by
  have he : relabel (_root_.id : X → X) = (includeCore X).comp (project X) := by
    ext1 z
    cases z <;> rfl
  rw [he]
  exact deformation.symm

theorem relabel_of_continuous {f : X → Y} (h : Continuous f) :
    (relabel f).HomotopicRel ⟨map f, continuous_map h⟩ (core X) :=
  deformation.symm.comp_continuousMap ⟨map f, continuous_map h⟩

/-- A bijection of underlying sets suffices for homotopy equivalence. -/
def equivOfBijection (e : X ≃ Y) : ConnectorExtension X ≃ₕ ConnectorExtension Y where
  toFun := relabel e
  invFun := relabel e.symm
  left_inv := by
    rw [relabel_comp, e.symm_comp_self]
    exact relabel_id.homotopic
  right_inv := by
    rw [relabel_comp, e.self_comp_symm]
    exact relabel_id.homotopic

end TopologyByExample.ConnectorExtension
