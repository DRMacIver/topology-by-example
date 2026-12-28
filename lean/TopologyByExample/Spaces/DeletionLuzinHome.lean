/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CondensedLuzinDeletion
public import TopologyByExample.Spaces.DeletionBasics
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Restricting countable deletions to the condensed part

Restricting the generic Luzin deletion to its condensed part gives the
same topology as first restricting and then refining.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CondensedLuzinDeletion

open CountableDeletion

/-- The nested presentation of the condensed deletion agrees with
countable deletion on the condensed set itself. -/
noncomputable def deletionHomeomorph :
    CondensedLuzinDeletion ≃ₜ CountableDeletion CondensedGenericLuzin := by
  let f := CountableDeletion.mk ∘ forget
  have hf : Bijective f := ⟨fun _ _ h ↦ injective_forget h, fun y ↦ by
    obtain ⟨x, hx⟩ := surjective_forget (out y)
    exact ⟨x, congrArg CountableDeletion.mk hx⟩⟩
  refine (Equiv.ofBijective f hf).toHomeomorphOfContinuousOpen ?_ ?_
  · change Continuous f
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    obtain ⟨V, hv, hxv, hc⟩ := near_open hu (show f x ∈ U from hx)
    let C := f ⁻¹' (out ⁻¹' V \ U)
    have hC : IsClosed C := countableSetsClosed.out _ (hc.preimage hf.1)
    refine ⟨forget ⁻¹' V \ C, fun y hy ↦ by_contra fun e ↦ hy.2 ⟨hy.1, e⟩,
      (hv.preimage continuous_forget).sdiff hC, hxv, ?_⟩
    exact fun h ↦ h.2 hx
  change IsOpenMap f
  intro U hu
  refine isOpenIff.mpr ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨V, hv, hxv, hc⟩ := exists_open hu hx
  refine ⟨V, hv, hxv, _, hc.image forget, ?_⟩
  intro y hy h
  obtain ⟨p, rfl⟩ := hf.2 y
  exact ⟨p, by_contra fun e ↦ h (mem_image_of_mem forget ⟨hy, e⟩), rfl⟩

/-- Restriction to the condensed part commutes with countable deletions. -/
theorem deletion_equiv :
    Nonempty (CondensedLuzinDeletion ≃ₜ CountableDeletion CondensedGenericLuzin) :=
  ⟨deletionHomeomorph⟩

/-- The metric topology of the condensed part has no isolated points. -/
theorem original_crowded : ¬HasIsolatedPoint CondensedGenericLuzin := by
  rintro ⟨x, hx⟩
  obtain ⟨p, rfl⟩ := surjective_forget x
  have he : forget ⁻¹' {forget p} = {p} := Set.ext fun _ ↦ injective_forget.eq_iff
  exact not_hasIsolatedPoint ⟨p, he ▸ hx.preimage continuous_forget⟩

/-- The original second-countable topology gives hereditary Lindelöfness. -/
theorem hereditarilyLindelof : HereditarilyLindelofSpace CondensedLuzinDeletion :=
  (TopologyByExample.Homeomorph.hereditarilyLindelofSpace_iff deletionHomeomorph).mpr
    CountableDeletion.hereditarilyLindelof

end TopologyByExample.CondensedLuzinDeletion
