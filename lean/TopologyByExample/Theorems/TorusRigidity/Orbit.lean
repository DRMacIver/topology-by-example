/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.MulAction
public import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Algebra.Group.Action.Pretransitive
public import Mathlib.Topology.Connected.Clopen

/-!
# Open subgroups of compact transitive groups

The orbit maps of a transitive compact group on a Hausdorff space are quotient maps.
Under these maps an open subgroup has clopen orbits, so it acts transitively if the
space is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.TorusRigidity

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]

/-- An open subgroup of a compact group acting transitively on a connected Hausdorff space
still acts transitively. -/
theorem open_pretransitive (X : Type*) [TopologicalSpace X] [T2Space X] [PreconnectedSpace X]
    [MulAction G X] [ContinuousSMul G X] [MulAction.IsPretransitive G X]
    {K : Subgroup G} (hK : IsOpen (K : Set G)) : MulAction.IsPretransitive K X := by
  constructor
  intro x y
  let q : G → X := fun g ↦ g • x
  have hq : Continuous q := by unfold q; fun_prop
  have hquot := IsQuotientMap.of_surjective_continuous (MulAction.surjective_smul G x) hq
  have ho : IsOpen (q '' K) := by
    apply hquot.isCoinducing.isOpen_preimage.mp
    rw [isOpen_iff_mem_nhds]
    rintro a ⟨b, hb, he⟩
    have hm : a * a⁻¹ ∈ K := by simp
    filter_upwards [(hK.preimage (continuous_id.mul continuous_const)).mem_nhds hm]
      with g hg
    refine ⟨g * a⁻¹ * b, K.mul_mem hg hb, ?_⟩
    change b • x = a • x at he
    change (g * a⁻¹ * b) • x = g • x
    rw [mul_smul, he, mul_smul, inv_smul_smul]
  have hc : IsClosed (q '' K) := hq.isClosedMap _ (K.isClosed_of_isOpen hK)
  have h : q '' K = univ :=
    IsClopen.eq_univ ⟨hc, ho⟩ ⟨q 1, 1, K.one_mem, rfl⟩
  obtain ⟨g, hg, he⟩ := (show y ∈ q '' K by rw [h]; trivial)
  exact ⟨⟨g, hg⟩, he⟩

end TopologyByExample.TorusRigidity
