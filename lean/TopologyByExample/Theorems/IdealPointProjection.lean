/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointProductChart
public import TopologyByExample.Theorems.SparseCubeModel

/-!
# Strong local homogeneity from finite projections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.IdealPoint

namespace Chart

variable {X D Y : Type} [TopologicalSpace X] [AddGroup X] [IsTopologicalAddGroup X]
    [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y]

omit [AddGroup X] [IsTopologicalAddGroup X] [IsTopologicalAddGroup Y] in
/-- Extend a tuple by zero off its finite domain. -/
theorem section_exists (M : SparseCube.Model X D Y) (F : Finset D) :
    ∃ s : (F → Y) → X, Continuous s ∧ ∀ t, ∀ i : F, M.f (s t) i = t i := by
  classical
  let u (t : F → Y) (d : D) := if h : d ∈ F then t ⟨d, h⟩ else 0
  have ex (t : F → Y) : ∃ x, M.f x = u t := by
    apply M.finite
    refine F.finite_toSet.subset fun d hd ↦ ?_
    exact Classical.byContradiction fun hn ↦ hd (dite_eq_right hn)
  choose s hs using ex
  refine ⟨s, M.embedding.isInducing.continuous_iff.mpr ?_, fun t i ↦ ?_⟩
  · rw [show M.f ∘ s = u from funext hs]
    refine continuous_pi fun d ↦ ?_
    by_cases hd : d ∈ F
    · simp only [u, dite_eq_left hd]
      exact continuous_apply (⟨d, hd⟩ : F)
    · simp only [u, dite_eq_right hd]
      exact continuous_const
  rw [hs]
  exact dite_eq_left i.property

omit [IsTopologicalAddGroup Y] in
/-- In a path connected group of sparse tuples, strong local homogeneity
of the finite powers suffices. -/
theorem slh [PathConnectedSpace X] [CompletelyRegularSpace Y]
    (M : SparseCube.Model X D Y) (ha : ∀ x z, M.f (x + z) = M.f x + M.f z)
    (hs : ∀ F : Finset D, StronglyLocallyHomogeneousSpace (F → Y)) :
    StronglyLocallyHomogeneousSpace X := by
  constructor
  intro x W hw hx
  obtain ⟨O, ho, rfl⟩ := M.embedding.isInducing.isOpen_iff.mp hw
  obtain ⟨F, U, hu, hsub⟩ := isOpen_pi_iff.mp ho (M.f x) hx
  let p : X →+ (F → Y) :=
    { toFun := fun z i ↦ M.f z i
      map_zero' := by
        have h := ha 0 0
        rw [add_zero, left_eq_add] at h
        ext i
        exact congrFun h i.val
      map_add' := fun a b ↦ funext fun i ↦ congrFun (ha a b) i.val }
  have hp : Continuous p := continuous_pi fun i ↦ M.eval i
  obtain ⟨s, hs', h⟩ := section_exists M F
  let B := {v : F → Y | ∀ i : F, v i ∈ U i}
  have hB : IsOpen B := by
    simp only [B, ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦ (hu i i.property).1.preimage (continuous_apply i)
  have := hs F
  obtain ⟨V, hv, hxv, hV, ht⟩ :=
    refine_cylinder p hp s hs' (fun t ↦ funext (h t)) hB
      (show p x ∈ B from fun i ↦ (hu i i.property).2)
  exact ⟨V, hv, hxv, fun z hz ↦ hsub (fun i hi ↦ hV hz ⟨i, hi⟩), ht⟩

end Chart

end TopologyByExample.IdealPoint
