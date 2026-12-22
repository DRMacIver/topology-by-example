/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.TreeData
public import TopologyByExample.Theorems.CantorTree.Interface

/-!
# Graphs selected from compact bundles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section
open Set Topology Cardinal
namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

variable {D : Core} (T : Tree D)

/-- A branch is recognised off the core by its membership pattern. -/
structure Branch (V : Set cantorSet) (L F : Set carrier) where
  /-- Continuous height function. -/
  f : C(cantorSet, ℝ)
  /-- The graph stays in the root. -/
  root : ∀ x : cantorSet, (x.val, f x) ∈ T.root
  /-- Dense interpolation on the open window. -/
  dense : V ⊆ closure {x : cantorSet | (x.val, f x) ∈ pins D}
  /-- The trace has the required colour. -/
  color : ∀ (x : cantorSet), x ∈ V → ∀ p ∈ D.points, p.val = (x.val, f x) → p ∈ L
  /-- The selected branch avoids earlier points. -/
  avoids : ∀ x : cantorSet, ∀ p ∈ F, p ∉ D.points → p.val ≠ (x.val, f x)
  /-- The pattern of nodes containing a point recognises this graph off the pins. -/
  code : ∃ c : Set (Set (ℝ × ℝ)), ∀ x : cantorSet, ∀ y : ℝ, (x.val, y) ∉ pins D →
    (y = f x ↔ ∀ B ∈ T.nodes, ((x.val, y) ∈ B ↔ B ∈ c))

/-- The selection property for a pair of separated graphs. -/
def HasBranches : Prop :=
  ∀ (R F : Set carrier), #F < continuum →
    ∃ (V : Set cantorSet) (L : Set carrier), IsOpen V ∧ V.Nonempty ∧
      (L = R ∨ L = Rᶜ) ∧
      ∃ a b : Branch T V L F, ∀ x ∈ V, a.f x < b.f x

end TopologyByExample.MetricZFC
