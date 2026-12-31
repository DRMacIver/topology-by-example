/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.MulAction
public import Mathlib.Algebra.Group.Action.Pretransitive
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Separation.Hausdorff

/-!
# Pulling back the orbit map

The orbit map of a transitive compact group action on a Hausdorff space is both
open and proper. These properties are preserved on pulling back along a covering.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.TorusRigidity

variable {X G E : Type*} [TopologicalSpace X] [T2Space X] [TopologicalSpace G]
    [TopologicalSpace E] [Group G] [IsTopologicalGroup G] [CompactSpace G]
    [MulAction G X] [ContinuousSMul G X] [MulAction.IsPretransitive G X]

private theorem orbit_open (x : X) : IsOpenMap fun g : G ↦ g • x := by
  have hq := IsQuotientMap.of_surjective_continuous (MulAction.surjective_smul G x)
    (by fun_prop)
  intro s hs
  apply hq.isCoinducing.isOpen_preimage.mp
  rw [isOpen_iff_mem_nhds]
  rintro g ⟨k, hk, he⟩
  have hm : g * (g⁻¹ * k) ∈ s := by simpa
  filter_upwards [(hs.preimage (continuous_id.mul continuous_const)).mem_nhds hm] with t ht
  refine ⟨t * (g⁻¹ * k), ht, ?_⟩
  change k • x = g • x at he
  change (t * (g⁻¹ * k)) • x = t • x
  rw [mul_smul, mul_smul, he, inv_smul_smul]

/-- Over an arbitrary continuous map into the transitive space, the pullback of the
orbit map still carries open sets to open sets and closed sets to closed sets. -/
theorem pullback_orbit (G : Type*) [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [CompactSpace G] [MulAction G X] [ContinuousSMul G X] [MulAction.IsPretransitive G X]
    (x : X) {p : E → X} (hp : Continuous p) :
    let q := fun z : {z : G × E // z.1 • x = p z.2} ↦ z.val.2
    IsOpenMap q ∧ IsClosedMap q := by
  let Z := {z : G × E | z.1 • x = p z.2}
  have hZ : IsClosed Z :=
    isClosed_eq (continuous_fst.smul continuous_const) (hp.comp continuous_snd)
  refine ⟨?_, isClosedMap_snd_of_compactSpace.comp hZ.isClosedEmbedding_subtypeVal.isClosedMap⟩
  intro s hs
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hs
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨⟨⟨g, u⟩, h⟩, hv, rfl⟩
  obtain ⟨A, B, hA, hg, hB, hu, hin⟩ :=
    mem_nhds_prod_iff'.mp (hV.mem_nhds (show (g, u) ∈ V from hv))
  have hmem : p u ∈ (fun k : G ↦ k • x) '' A := ⟨g, hg, h⟩
  have ho := orbit_open (G := G) x A hA
  filter_upwards [hB.mem_nhds hu, (ho.preimage hp).mem_nhds hmem] with v hv h'
  obtain ⟨k, hk, he⟩ := h'
  exact ⟨⟨(k, v), he⟩, hin ⟨hk, hv⟩, rfl⟩

end TopologyByExample.TorusRigidity
