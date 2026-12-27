/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BardylaOsipov.Wallman

/-!
# The Wallman embedding and the regularity criterion

The closure of the canonical image of A is given by membership of the
closure of A. This gives the converse in Bardyla–Osipov, Proposition 3,
as well as the criterion in Lemma 1 for the restricted extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.BardylaOsipov

universe u

variable {κ : Cardinal.{u}} {H : Type u} [TopologicalSpace H]

/-- A κ-bounded regular space is totally κ-normal. -/
theorem KappaBounded.totallyKappaNormal [RegularSpace H] (h : KappaBounded κ H) :
    TotallyKappaNormal κ H := by
  intro C hC F hF hFC U hU hFU
  exact ((h C hC).of_isClosed_subset hF hFC).exists_isOpen_closure_subset
    (hU.mem_nhdsSet.2 hFU)

namespace Wallman

variable (hκ : ℵ₀ ≤ κ) [T1Space H]
include hκ

/-- The principal closed families give a topological embedding. -/
theorem isEmbedding_embed : IsEmbedding (embed H hκ) := by
  refine ⟨⟨TopologicalSpace.ext_iff.mpr fun U ↦ ?_⟩, embed_injective hκ⟩
  rw [isOpen_induced_iff]
  refine ⟨fun h ↦ ⟨_, isOpen_basicOpen (κ := κ) h, embed_preimage_basicOpen hκ⟩, ?_⟩
  rintro ⟨V, hV, rfl⟩
  exact hV.preimage (continuous_embed hκ)

/-- A family is adherent to the canonical image of A precisely when it
contains the closure of A. -/
theorem closure_image_embed (A : Set H) :
    closure (embed H hκ '' A) = {p : Wallman H κ | closure A ∈ p.val} := by
  refine Subset.antisymm (closure_minimal ?_ (isClosed_setOf_mem isClosed_closure)) ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨isClosed_closure, subset_closure hx⟩
  intro p hp
  refine mem_closure_iff.2 fun V hV hpV ↦ ?_
  obtain ⟨_, ⟨U, hU, rfl⟩, ⟨F, hFp, hFU⟩, hUV⟩ :=
    (isTopologicalBasis (κ := κ)).mem_nhds_iff.1 (hV.mem_nhds hpV)
  obtain ⟨x, hxF, hxA⟩ := p.property.nonempty_of_mem (p.property.inter_mem F hFp _ hp)
  obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.1 hxA _ hU (hFU hxF)
  refine ⟨_, hUV ?_, y, hyA, rfl⟩
  exact ⟨{y}, ⟨isClosed_singleton, rfl⟩, singleton_subset_iff.2 hyU⟩

/-- Regularity of the Wallman κ-bounded extension is equivalent to total
κ-normality of the original T₁ space. -/
theorem regularSpace_iff : RegularSpace (Wallman H κ) ↔ TotallyKappaNormal κ H := by
  refine ⟨fun h ↦ ?_, regularSpace_of_total⟩
  intro C hC F hF hFC U hU hFU
  have hK : IsCompact {p : Wallman H κ | F ∈ p.val} :=
    (isCompact_setOf_closure_mem hC).of_isClosed_subset (isClosed_setOf_mem hF)
      fun p hp ↦ p.property.mem_of_subset hp isClosed_closure hFC
  obtain ⟨V, hV, hFV, hVU⟩ := hK.exists_isOpen_closure_subset
    ((isOpen_basicOpen hU).mem_nhdsSet.2 fun p hp ↦ ⟨F, hp, hFU⟩)
  have hc := continuous_embed (H := H) hκ
  refine ⟨embed H hκ ⁻¹' V, hV.preimage hc, fun x hx ↦ hFV ⟨hF, hx⟩, ?_⟩
  have hsub := preimage_mono (f := embed H hκ) hVU
  rw [embed_preimage_basicOpen hκ] at hsub
  exact (hc.closure_preimage_subset V).trans hsub

end Wallman

end TopologyByExample.BardylaOsipov
