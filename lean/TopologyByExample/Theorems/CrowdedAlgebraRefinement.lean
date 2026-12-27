/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CrowdedAlgebraIrresolvable
import Mathlib.Tactic.TypeStar

/-!
# Crowded zero-dimensional refinements

Refine a crowded zero-dimensional Hausdorff space by extending its
clopen algebra. The new topology is extremally disconnected and
every dense set has dense interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CrowdedAlgebra

variable {X : Type*} [t : TopologicalSpace X]

/-- A crowded zero-dimensional Hausdorff space admits a finer zero-dimensional
extremally disconnected topology in which every dense set has dense interior. -/
theorem exists_refinement [T2Space X] [ZeroDimensionalSpace X] (hi : ¬ HasIsolatedPoint X) :
    ∃ u : TopologicalSpace X, u ≤ t ∧
      letI := u
      T2Space X ∧ ZeroDimensionalSpace X ∧ ExtremallyDisconnected X ∧
        (∀ U : Set X, IsOpen U → U.Nonempty → U.Infinite) ∧
        ∀ A : Set X, Dense A → Dense (interior A) := by
  have ha : Good {U : Set X | IsClopen U} := by
    refine ⟨isClopen_univ, fun _ h ↦ IsClopen.compl h,
      fun _ _ h k ↦ IsClopen.inter h k, ?_⟩
    rintro U hu ⟨x, hx⟩ hf
    exact hi ⟨x, isOpen_singleton_of_finite_mem_nhds x
      ((IsClopen.isOpen hu).mem_nhds hx) hf⟩
  obtain ⟨B, hs, hm⟩ := exists_maximal ha
  have hle : generateFrom B ≤ t :=
    (generateFrom_anti hs).trans_eq isTopologicalBasis_isClopen.eq_generateFrom.symm
  have ht : @T2Space X (generateFrom B) := t2Space_antitone hle inferInstance
  let u := generateFrom B
  refine ⟨u, hle, ht, ?_⟩
  have hb : IsTopologicalBasis B := by
    simpa [insert_eq_of_mem hm.1.univ_mem] using
      (isTopologicalBasis_of_subbasis_of_inter (t := u) rfl
        (fun {_} h {_} k ↦ hm.1.inter_mem h k))
  exact ⟨ZeroDimensionalSpace.of_isTopologicalBasis (fun _ h ↦
    ⟨isOpen_compl_iff.mp (hb.isOpen (hm.1.compl_mem h)), hb.isOpen h⟩) hb,
    extremallyDisconnected hm hb, fun _ ↦ hm.1.infinite_of_open hb,
    fun _ ↦ dense_interior hm hb⟩

end TopologyByExample.CrowdedAlgebra
