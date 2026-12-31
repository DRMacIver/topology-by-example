/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanHurewicz
public import TopologyByExample.Theorems.DenseCubeSeparation
public import TopologyByExample.Theorems.DenseCubeMonotone
public import TopologyByExample.Theorems.DenseCubeDifferences

/-!
# The Luzin Boolean group as a dense subspace of its cube

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

noncomputable section

open Cardinal

variable (h : continuum.{0} = ℵ₁)

theorem not_fSpace : ¬FSpace (Space h) :=
  DenseCube.not_fSpace (dense_luzin h).1

theorem not_monotonicallyNormal : ¬MonotonicallyNormalSpace (Space h) := by
  have := baire h
  exact DenseCube.not_monotonicallyNormal mk_index.ge (dense_luzin h).1

theorem not_countableSetsClosed : ¬CountableSetsClosed (Space h) := by
  have := infinite h
  exact DenseCube.not_countableSetsClosed (subgroup (rows h))

theorem weight : WeightAtMostContinuum (Space h) := by
  let U (p : Pattern) := (fun x : Space h => x.val) ⁻¹' cylinder p
  refine ⟨range U, isTopologicalBasis_of_isOpen_of_nhds
    (forall_mem_range.mpr fun p => (isOpen_cylinder p).preimage continuous_subtypeVal)
    ?_, mk_range_le.trans ?_⟩
  · intro x V hx ho
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨p, hp, hpw⟩ := exists_cylinder hw hx
    exact ⟨U p, mem_range_self p, hp, preimage_mono hpw⟩
  · rw [mk_pattern, mk_index, h]

end

end TopologyByExample.LuzinBoolean
