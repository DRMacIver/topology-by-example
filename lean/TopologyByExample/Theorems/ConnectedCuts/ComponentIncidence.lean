/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CertificateValidity

/-!
# The projective bound for component incidence

In a Borel family of subspaces of a Polish space, the parameters at
which two given points belong to one component form a Π¹₂ set. This
holds uniformly for continuously varying endpoints, including the
two coordinate projections on the square of a fixed space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open MeasureTheory DescriptiveSetTheory

variable {X : Type} {Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
  [PolishSpace X] [PolishSpace Z] {x y : Z → X} {Y : Z → Set X}

theorem component_incidence (hY : BorelFamily Y) (hx : Continuous x) (hy : Continuous y) :
    Pi12 {z | y z ∈ connectedComponentIn (Y z) (x z)} := by
  have := code_polish X
  let R := {w : Z × Code X | Evidence (Y w.1) (x w.1) (y w.1) w.2}
  have hr : AnalyticSet Rᶜ := evidence_coanalytic (hY.comp continuous_fst)
    (hx.comp continuous_fst) (hy.comp continuous_fst) continuous_snd
  exact ⟨Code X, inferInstance, R, inferInstance, hr, fun _ ↦ evidence_iff⟩

theorem component_relation (hY : BorelFamily Y) :
    Pi12 {p : Z × X × X | p.2.2 ∈ connectedComponentIn (Y p.1) p.2.1} :=
  component_incidence (hY.comp continuous_fst) (continuous_fst.comp continuous_snd)
    (continuous_snd.comp continuous_snd)

theorem fixed_relation {S : Set X} (hS : MeasurableSet[borel X] S) :
    Pi12 {p : X × X | p.2 ∈ connectedComponentIn S p.1} :=
  component_incidence (Y := fun _ ↦ S) (borel_preimage hS continuous_snd)
    continuous_fst continuous_snd

theorem component_pairs (X : Type) [TopologicalSpace X] [PolishSpace X] :
    Pi12 {p : X × X | p.2 ∈ connectedComponent p.1} := by
  simpa only [connectedComponentIn_univ] using
    (fixed_relation (X := X) (borel_closed isClosed_univ))

end Components

end TopologyByExample.ConnectedCuts
