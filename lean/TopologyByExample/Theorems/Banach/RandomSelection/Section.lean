/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomSelection.Selection
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Parameterized sections of open surjections

The fibers of an open surjection are lower hemicontinuous. Continuous
surjections onto a Hausdorff space have closed fibers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.RandomSelection

universe u v w z

open TopologicalSpace

variable {X : Type u} [TopologicalSpace X] [MetrizableSpace X]
  {Y : Type v} [TopologicalSpace Y] [PolishSpace Y]

/-- Parameterized selection in the topological formulation. -/
theorem polish_selection {F : X → Set Y} (hF : LowerHemicontinuous F)
    (hn : ∀ x, (F x).Nonempty) (hc : ∀ x, IsClosed (F x)) :
    ∃ f : X × unitInterval → Y, (∀ p, f p ∈ F p.1) ∧
      ∀ x, {t | ¬ ContinuousAt f (x, t)}.Countable := by
  let := metrizableSpaceMetric X
  let := upgradeIsCompletelyMetrizable Y
  exact selection hF hn hc

/-- Every continuous open surjection from a Polish space to a metrizable
space has a family of sections, jointly continuous at each point for
all but countably many parameters there. -/
theorem exists_section (p : Y → X) (hp : Continuous p) (ho : IsOpenMap p) (hs : Surjective p) :
    ∃ f : X × unitInterval → Y, (∀ q, p (f q) = q.1) ∧
      ∀ x, {t | ¬ ContinuousAt f (x, t)}.Countable := by
  let F (x : X) := p ⁻¹' {x}
  have hl : LowerHemicontinuous F := by
    rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
    intro U hu
    have h : {x | (F x ∩ U).Nonempty} = p '' U := by
      ext x
      simp only [F, mem_ofPred_eq, Set.Nonempty, mem_inter_iff, mem_preimage,
        mem_singleton_iff, mem_image, and_comm]
    rw [h]
    exact ho U hu
  exact polish_selection hl hs (fun _ ↦ isClosed_singleton.preimage hp)

end TopologyByExample.Banach.RandomSelection
