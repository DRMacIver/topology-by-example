/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PeriodicEmbedding
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PeriodicTrace
import TopologyByExample.Theorems.CompactCharacterGroups

/-!
# A connected strongly locally homogeneous group cannot have only periodic motions

Left translations turn periodicity of homeomorphisms into periodicity of
the underlying group. Strong local homogeneity forces a compact group
embedding. The Peter–Weyl detector of
`TopologyByExample.CompactGroup.exists_unitary_detector`
then contradicts constancy of the trace of each unitary representation.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.HomeoGroups.PeriodicGroup

/-- A connected strongly locally homogeneous Hausdorff space supporting
a topological group law and having only periodic homeomorphisms is trivial. -/
public theorem subsingleton {X : Type*} [TopologicalSpace X] [PreconnectedSpace X] [T2Space X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X]
    [AdmitsTopologicalGroupStructure X] : Subsingleton X := by
  apply not_nontrivial_iff_subsingleton.mp
  intro hn
  obtain ⟨group, top⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have period (x : X) : ∃ k : ℕ, 0 < k ∧ x ^ k = 1 := by
    obtain ⟨k, hk, he⟩ := TorsionHomeomorphismGroup.out (Homeomorph.mulLeft x)
    change (x * ·)^[k] = id at he
    exact ⟨k, hk, (mul_left_iterate_apply_one x).symm.trans (congrFun he 1)⟩
  obtain ⟨K, grp, t, tk, ck, hk, ι, hc, hi⟩ := compact_embedding X inferInstance inferInstance
  obtain ⟨x, hx⟩ := exists_ne (1 : X)
  have hx' : ι x ≠ 1 := fun he ↦ hx (hi (he.trans (map_one ι).symm))
  obtain ⟨n, ρ, hr, hne⟩ :=
    TopologyByExample.CompactGroup.exists_unitary_detector _ hx'
  exact hne (unitary_trivial period (ρ.comp ι) (hr.comp hc) x)

end TopologyByExample.HomeoGroups.PeriodicGroup
