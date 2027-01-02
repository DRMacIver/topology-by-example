/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Both
public import TopologyByExample.Theorems.Transversal.Band.Factor
public import TopologyByExample.Theorems.Transversal.Grid.Models
import TopologyByExample.Theorems.Transversal.Coordinates
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Failure of the partial dichotomy on the product

A single grid embedded injectively in both factors exhibits a failure
of the partial dichotomy. The first factor restricts the support over
each first coordinate and the second tests the heights.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

open Topology Grid

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}
    {p : D → X} {q : D → Y} {f : BoundingIndex → ℕ → ℕ}

/-- The two factor conditions on the same grid suffice to defeat
the partial transversal dichotomy in the product. -/
theorem failure (hf : Fast f) (hp : Injective p)
    (ha : ∀ A, Converges x (p '' A) ↔ ∀ n, {k | ∃ m, ((n, k), m) ∈ A}.Finite)
    (hq : Injective q) (hb : ∀ A, Converges y (q '' A) ↔ Good f A) :
    ¬PartialAt (x, y) := by
  have hm : Models (x, y) (fun z ↦ (p z, q z)) (bands f) := by
    refine ⟨fun _ _ h ↦ hp (congrArg Prod.fst h), fun A ↦ ?_⟩
    rw [converges_paired hp hq, ha, hb, passes_iff hf]
  obtain ⟨r⟩ : Nonempty (ℕ ≃ ℕ × ℕ) := nonempty_equiv_of_countable
  have hu := hf.dominating.isUnbounded
  exact hm.not_partial bands_finite r (partial_graph hf.increasing hu)
    (fun _ ↦ Grid.finite_sections hf.strict hu)

end TopologyByExample.Alpha.Transversal.Band
