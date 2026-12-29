/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Resolution
public import TopologyByExample.Theorems.Consolidated.Lefschetz
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.Kunneth

/-!
# Exactness of the augmented chains of a contractible space

Paths to a base point fill the augmentation kernel in degree zero.
In positive degrees exactness follows from vanishing of reduced
singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

open Lefschetz (Simplex)
open CWComplexes.CyclicChains

variable (U : Type) [TopologicalSpace U]

private theorem aug_boundary :
    (aug (Simplex U 0)).comp (concreteBoundary ℤ U 0) = 0 := by
  apply on_atoms
  intro s
  rw [LinearMap.comp_apply, atom, concreteBoundary_zero_single]
  change aug _ (atom _ - atom _) = 0
  rw [map_sub, aug_atom, aug_atom, sub_self]

theorem exact_zero [PathConnectedSpace U] (z : ConcreteChain ℤ U 0) :
    z ∈ LinearMap.range (concreteBoundary ℤ U 0) ↔ augmentation (Simplex U 0) z = 0 := by
  rw [augmentation_eq]
  constructor
  · rintro ⟨w, rfl⟩
    exact DFunLike.congr_fun (aug_boundary U) w
  intro hz
  obtain ⟨x⟩ := (inferInstance : Nonempty U)
  let p (s : Simplex U 0) := PathConnectedSpace.somePath x (s (.single 0))
  let h := lin fun s ↦ pathChain (p s)
  have he : (concreteBoundary ℤ U 0).comp h =
      LinearMap.id - (aug (Simplex U 0)).smulRight (atom (constSimplex 0 x)) := by
    apply on_atoms
    intro s
    unfold h
    rw [LinearMap.comp_apply, lin_atom, concreteBoundary_zero_pathChain,
      LinearMap.sub_apply, LinearMap.id_apply, LinearMap.smulRight_apply, aug_atom, one_smul]
    have hc : constSimplex 0 (s (.single 0)) = s :=
      ContinuousMap.ext fun t ↦ congrArg s (Subsingleton.elim _ t)
    rw [hc]
    rfl
  refine ⟨h z, ?_⟩
  rw [← LinearMap.comp_apply, he, LinearMap.sub_apply, LinearMap.id_apply,
    LinearMap.smulRight_apply, hz, zero_smul, sub_zero]

attribute [local instance] Kunneth.integral

open CWComplexes.Hopf.Splitting

theorem exact_positive [ContractibleSpace U] (n : ℕ) (z : ConcreteChain ℤ U (n + 1))
    (hz : concreteBoundary ℤ U n z = 0) : z ∈ LinearMap.range (concreteBoundary ℤ U (n + 1)) := by
  have : Subsingleton (SingularHomology ℤ U (n + 1)) :=
    contractible_singularHomology_subsingleton ℤ (Nat.succ_pos _)
  exact (boundary U (n + 1) ⟨z, (cycle U n z).mpr hz⟩).mp (Subsingleton.elim _ _)

end TopologyByExample.OrbitLefschetz
