/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ChainExtension
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PrivateExtension

/-!
# Coherence passes from an extension to the original space

Suppose that every point of a space specialises to its image under a retraction onto a closed
subspace. Inverse images of compact saturated sets are again compact and saturated, so
coherence of the larger space passes to the subspace. This applies to the chain extension and
to the private extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

universe u

namespace TopologyByExample

/-- Coherence passes to a closed subspace onto which there is a retraction sending each point
to one of its specialisations. -/
theorem CoherentSpace.of_specializing_retraction {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CoherentSpace Y] {i : X → Y} {r : Y → X} (hi : IsClosedEmbedding i)
    (hr : Continuous r) (hri : Function.LeftInverse r i) (hs : ∀ z, z ⤳ i (r z)) :
    CoherentSpace X := by
  have hc {K : Set X} (hk : IsCompact K) : IsCompact (r ⁻¹' K) := by
    refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
    have h : i '' K ⊆ r ⁻¹' K := by
      rintro _ ⟨x, hx, rfl⟩
      rwa [mem_preimage, hri x]
    obtain ⟨F, hf⟩ := (hk.image hi.continuous).elim_finite_subcover U ho (h.trans hcov)
    exact ⟨F, fun z hz ↦ (hs z).mem_open (isOpen_biUnion fun j _ ↦ ho j)
      (hf (mem_image_of_mem _ hz))⟩
  have hsat {K : Set X} (hk : IsSaturated K) : IsSaturated (r ⁻¹' K) := by
    rw [isSaturated_iff_forall_specLE] at hk ⊢
    exact fun x hx y hy ↦ hk _ hx _
      (specLE_iff_specializes.mpr ((specLE_iff_specializes.mp hy).map hr))
  refine ⟨fun K L hk hk' hl hl' ↦ ?_⟩
  have h := hi.isCompact_preimage
    (CoherentSpace.isCompact_inter _ _ (hc hk) (hsat hk') (hc hl) (hsat hl'))
  rwa [preimage_inter, ← preimage_comp, ← preimage_comp, hri.comp_eq_id, preimage_id,
    preimage_id] at h

/-- Coherence of a private extension passes to the original space. -/
theorem PrivateExtension.coherent_base {X : Type*} [TopologicalSpace X]
    [CoherentSpace (PrivateExtension X)] : CoherentSpace X :=
  .of_specializing_retraction embedding continuous_proj (fun _ ↦ rfl) fun _ ↦
    specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h

/-- Coherence of a chain extension passes to the original space. -/
theorem ChainExtension.coherent_base {X : Type u} [TopologicalSpace X]
    (h : CoherentSpace (ChainExtension X)) : CoherentSpace X := by
  revert h
  exact induction (P := fun T _ ↦ CoherentSpace T → CoherentSpace X)
    (fun d _ _ ↦ .of_specializing_retraction (isClosedEmbedding_base (d := d))
      continuous_retract (fun _ ↦ rfl) specializes_retract) fun _ ↦ id

end TopologyByExample
