/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Envelope
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Compactness of the ultrafilter extension

The remainder is compact with a generic point. An ultrafilter supported on the
original copy either concentrates on a compact subset or converges to the
added point representing its restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Envelope

variable {X : Type} [TopologicalSpace X]

private theorem continuous_added : Continuous (added : Ultrafilter X → Envelope X) := by
  apply (continuous_generateFrom_iff (b := {s : Set (Envelope X) | Subbasic s})).mpr
  intro S hS
  change Subbasic S at hS
  cases hS with
  | orig U _ => simp [preimage]
  | avoid K _ => simp [preimage]
  | check U _ => exact ultrafilter_isOpen_basic U

private theorem compact_rest : IsCompact (rest X) := by
  have he : rest X = insert tip (range added) := by
    ext z
    cases z <;> simp [rest]
  rw [he]
  exact (isCompact_range continuous_added).insert _

/-- The tip specialises to every point of the remainder, giving a contraction. -/
theorem contractible : ContractibleSpace (rest X) := by
  refine SpecializationContractions.contractible_of_extremum ⟨tip, by simp [rest]⟩
    (Or.inr fun z ↦ (subtype_specializes_iff _ _).mpr ?_)
  rw [specializes_iff_pure, nhds_generateFrom]
  refine le_iInf₂ fun S hS ↦ le_principal_iff.mpr ?_
  obtain ⟨hz, hS⟩ := hS
  change Subbasic S at hS
  change tip ∈ S
  cases hS with
  | orig U _ => exact (z.property (image_subset_range _ _ hz)).elim
  | avoid K _ => simp
  | check U _ => trivial

variable [T2Space X]

/-- The original copy is an open subspace with its original topology. -/
theorem old_embedding : IsOpenEmbedding (old : X → Envelope X) := by
  have hi : Function.Injective (old : X → Envelope X) := fun _ _ ↦ old.inj
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ hi fun U ho ↦
    isOpen_generateFrom_of_mem (g := {s | Subbasic s}) (Subbasic.orig U ho)
  apply (continuous_generateFrom_iff (b := {s : Set (Envelope X) | Subbasic s})).mpr
  intro S hS
  change Subbasic S at hS
  cases hS with
  | orig U ho => rwa [preimage_image_eq _ hi]
  | avoid K hk =>
    rw [preimage_compl, preimage_image_eq _ hi]
    exact hk.isClosed.isOpen_compl
  | check U ho => exact ho

/-- The extension of a Hausdorff space is compact. -/
theorem compact : CompactSpace (Envelope X) := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds'.mpr fun u _ ↦ ?_⟩
  by_cases hr : rest X ∈ u
  · obtain ⟨z, -, hz⟩ := isCompact_iff_ultrafilter_le_nhds'.mp compact_rest u hr
    exact ⟨z, mem_univ _, hz⟩
  by_cases hk : ∃ K : Set X, IsCompact K ∧ old '' K ∈ u
  · obtain ⟨K, hK, hm⟩ := hk
    obtain ⟨z, -, hz⟩ := isCompact_iff_ultrafilter_le_nhds'.mp
      (hK.image old_embedding.continuous) u hm
    exact ⟨z, mem_univ _, hz⟩
  have h : range (old : X → Envelope X) ∈ u := by
    simpa [rest, Ultrafilter.compl_mem_iff_notMem] using hr
  let v := u.comap old_embedding.injective h
  refine ⟨added v, mem_univ _, ?_⟩
  rw [nhds_generateFrom]
  refine le_iInf₂ fun S hS ↦ le_principal_iff.mpr ?_
  obtain ⟨hz, hS⟩ := hS
  change Subbasic S at hS
  cases hS with
  | orig U _ => simp at hz
  | avoid K hK => exact Ultrafilter.compl_mem_iff_notMem.mpr fun hm ↦ hk ⟨K, hK, hm⟩
  | check U _ =>
    have hm : old '' U ∈ u := (u.mem_comap old_embedding.injective h).mp hz
    exact mem_of_superset hm (image_subset_iff.mpr (fun _ hx ↦ hx))

end TopologyByExample.Envelope
