/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.Sober
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Noetherian quasi-sober spaces are locally path-connected (TBE-OP-11067)

In any space a point is joined by a path to each of its specialisations. Let `U` be open in a
Noetherian quasi-sober space and `x ∈ U`. The subspace `U` is again Noetherian and quasi-sober, so
each of its points lies in an irreducible component of `U`, which is the closure of a generic
point; hence two points of one component are joined in `U` through that generic point. The
complement of the path component of `x` in `U` is therefore the union of the finitely many
components of `U` that it meets, which is closed in `U`, so the path component is open. Hence
no Noetherian sober space fails to be locally path-connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11067

variable {X : Type*} [TopologicalSpace X]

/-- In a Noetherian quasi-sober space, path components of open sets are open. -/
theorem isOpen_pathComponentIn [NoetherianSpace X] [QuasiSober X] (x : X) {U : Set X}
    (hU : IsOpen U) : IsOpen (pathComponentIn U x) := by
  have : QuasiSober U := hU.isOpenEmbedding_subtypeVal.quasiSober
  set S : Set U := {y | (y : X) ∈ pathComponentIn U x}
  -- membership in `S` is invariant under specialisation in `U`
  have hspec : ∀ a b : U, a ⤳ b → ((a ∈ S) ↔ (b ∈ S)) := by
    intro a b hab
    have hj : JoinedIn U (a : X) b := (hab.map continuous_subtypeVal).joinedIn a.property b.property
    exact ⟨fun ha ↦ JoinedIn.trans ha hj, fun hb ↦ JoinedIn.trans hb hj.symm⟩
  have hcompl : Sᶜ = ⋃ C ∈ irreducibleComponents U, ⋃ (_ : C ⊆ Sᶜ), C := by
    refine Subset.antisymm (fun y hy ↦ ?_) (iUnion₂_subset fun C _ ↦ iUnion_subset id)
    refine mem_biUnion (irreducibleComponent_mem_irreducibleComponents y) ?_
    refine mem_iUnion.mpr ⟨fun z hz hzS ↦ hy ?_, mem_irreducibleComponent⟩
    have hirr : IsIrreducible (irreducibleComponent y) := isIrreducible_irreducibleComponent
    have hcl := hirr.closure_genericPoint
      (isClosed_of_mem_irreducibleComponents _ (irreducibleComponent_mem_irreducibleComponents y))
    have hgz : hirr.genericPoint ⤳ z := specializes_iff_mem_closure.mpr (hcl.symm ▸ hz)
    have hgy : hirr.genericPoint ⤳ y :=
      specializes_iff_mem_closure.mpr (hcl.symm ▸ (mem_irreducibleComponent : y ∈ _))
    exact (hspec _ _ hgy).mp ((hspec _ _ hgz).mpr hzS)
  have hSopen : IsOpen S := by
    rw [← isClosed_compl_iff, hcompl]
    refine NoetherianSpace.finite_irreducibleComponents.isClosed_biUnion fun C hC ↦ ?_
    by_cases h : C ⊆ Sᶜ
    · simpa [h] using isClosed_of_mem_irreducibleComponents C hC
    · simp [h]
  have himage : (Subtype.val '' S : Set X) = pathComponentIn U x := by
    refine Subset.antisymm (by rintro _ ⟨y, hy, rfl⟩; exact hy) fun y hy ↦ ?_
    exact ⟨⟨y, pathComponentIn_subset hy⟩, hy, rfl⟩
  rw [← himage]
  exact hU.isOpenEmbedding_subtypeVal.isOpenMap _ hSopen

/-- Every Noetherian quasi-sober space is locally path-connected. -/
theorem locallyPathConnectedSpace [NoetherianSpace X] [QuasiSober X] :
    LocallyPathConnectedSpace X :=
  locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x _ hU ↦
    isOpen_pathComponentIn x hU

/-- `TBE-OP-11067` has a negative answer: every Noetherian sober space is locally
path-connected. -/
theorem not_curated100Frontier11067 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11067 := by
  rintro ⟨X, _, hN, hS, hL⟩
  exact hL locallyPathConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp11067
