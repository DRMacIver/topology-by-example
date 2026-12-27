/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Relative homotopies by specialisation

The homotopy from a continuous map to a pointwise specialisation can be taken
constant on any prescribed set of coincidences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.SpecializationContractions

open scoped unitInterval

/-- The jump at the last instant fixes every point where the two maps agree. -/
theorem homotopicRel_of_specializes {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f g : C(X, Y)} {A : Set X} (h : ∀ x, f x ⤳ g x) (ha : EqOn f g A) :
    f.HomotopicRel g A := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact ⟨{
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun p ↦ h p.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := fun t x hx ↦ by simp [Set.piecewise, ha hx] }⟩

end TopologyByExample.SpecializationContractions
