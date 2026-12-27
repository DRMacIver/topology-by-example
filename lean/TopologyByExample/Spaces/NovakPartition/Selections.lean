/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakPartition.Complete
public import TopologyByExample.Spaces.TinyBundle014

/-!
# Two legal selections partitioning the remainder

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NovakPartition

open Set Filter Topology
open NovakAccumulation NovakInvolution NovakSpace Cardinals.Standard

/-- The involution on countably infinite subsets. -/
def swapFamily (S : Family) : Family :=
  ⟨extension '' S.val, S.property.1.image _,
    S.property.2.image extension_involutive.injective.injOn⟩

theorem swapFamily_involutive : Function.Involutive swapFamily :=
  fun S ↦ Subtype.ext (extension_involutive.leftInverse.image_image S.val)

/-- Reindex the enumeration by the image of each countably infinite set. -/
def swapStage (a : Stage) : Stage := enumeration.symm (swapFamily (enumeration a))

theorem enumeration_swapStage (a : Stage) :
    enumeration (swapStage a) = swapFamily (enumeration a) :=
  enumeration.apply_symm_apply _

theorem swapStage_involutive : Function.Involutive swapStage := by
  intro a
  apply enumeration.injective
  rw [enumeration_swapStage, enumeration_swapStage, swapFamily_involutive]

theorem eligible_swap {p : Ultrafilter ℕ} {S : Family} (h : p ∈ eligible (swapFamily S)) :
    extension p ∈ eligible S := by
  refine ⟨?_, ?_⟩
  · have he : extension p ∈ closure (extension '' (extension '' S.val)) :=
      image_closure_subset_closure_image continuous_extension (mem_image_of_mem _ h.1)
    rwa [extension_involutive.leftInverse.image_image] at he
  · rintro (hp | hp)
    · exact h.2 (Or.inl ⟨extension p, hp, extension_involutive p⟩)
    · exact h.2 (Or.inr ((extension_mem_principals_iff p).mp hp))

variable {f : Stage → Ultrafilter ℕ}

/-- The second sequence, with its choices indexed by the original sets. -/
def partner (f : Stage → Ultrafilter ℕ) (a : Stage) := extension (f (swapStage a))

theorem range_partner (f : Stage → Ultrafilter ℕ) :
    range (partner f) = extension '' range f := by
  rw [← range_comp]
  exact swapStage_involutive.surjective.range_comp (extension ∘ f)

theorem partner_selection (h : NovakSelection f) : NovakSelection (partner f) := by
  refine ⟨extension_involutive.injective.comp (h.1.comp swapStage_involutive.injective), ?_, ?_⟩
  · intro a
    apply eligible_swap
    rw [← enumeration_swapStage]
    exact h.2.1 _
  · rw [range_partner, extension_involutive.leftInverse.image_image]
    exact h.2.2.symm

theorem free (h : NovakSelection f) : Disjoint (range f) principals := by
  apply disjoint_left.mpr
  rintro _ ⟨a, rfl⟩ hp
  exact (h.2.1 a).2 (Or.inr hp)

/-- The two enumerations select distinct eligible points at every step.
Their ranges partition the entire remainder, and the first contains the old choices. -/
theorem enlarge (h : NovakSelection f) :
    ∃ g k, NovakSelection g ∧ NovakSelection k ∧ range f ⊆ range g ∧
      range k = extension '' range g ∧ Disjoint (range g) (range k) ∧
      range g ∪ range k = principalsᶜ := by
  obtain ⟨g, hg, he⟩ := exists_selection (complete_free (free h))
    (complete_disjoint h.2.2) h.1 (fun a ↦ Or.inl (mem_range_self a)) h.2.1
  refine ⟨g, partner g, hg, partner_selection hg, he ▸ subset_union_left,
    range_partner g, ?_, ?_⟩
  · rw [range_partner]
    exact hg.2.2
  · rw [range_partner, he]
    exact complete_union (free h)

end TopologyByExample.NovakPartition
