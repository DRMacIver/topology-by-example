/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityCompact
public import TopologyByExample.Theorems.CompactOuterCharacter
import Mathlib.Tactic.TypeStar

/-!
# Countable outer character of compact sets in spaces with point-countable bases

Removing redundant members from a finite basic cover of a compactum
leaves only members indispensable to some finite cover of that compactum.
Countable type follows without a separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*}

namespace BasisMultiplicity

/-- Redundant members can be dropped from a finite cover. -/
theorem thin_cover {B : Set (Set X)} {K : Set X} {F : Finset (Set X)}
    (hf : ∀ U ∈ F, U ∈ B) (hc : ∀ x ∈ K, ∃ U ∈ F, x ∈ U) :
    ∃ G : Finset (Set X), G ⊆ F ∧ (∀ x ∈ K, ∃ U ∈ G, x ∈ U) ∧
      (∀ U ∈ G, U ∈ Essential B K G.card) := by
  classical
  induction F using Finset.strongInductionOn with
  | _ F ih =>
    by_cases hr : ∃ V ∈ F, ∀ x ∈ K, ∃ U ∈ F.erase V, x ∈ U
    · obtain ⟨V, hv, h⟩ := hr
      obtain ⟨G, hG, hc', ht⟩ := ih _ (Finset.erase_ssubset hv)
        (fun U hu ↦ hf U (Finset.mem_of_mem_erase hu)) h
      exact ⟨G, hG.trans (Finset.erase_subset _ _), hc', ht⟩
    refine ⟨F, Finset.Subset.refl _, hc, fun U hu ↦ ⟨F, le_rfl, hf, hc, hu, ?_⟩⟩
    by_contra! h
    refine hr ⟨U, hu, fun x hx ↦ ?_⟩
    obtain ⟨V, hv, hxv, hn⟩ := h x hx
    exact ⟨V, Finset.mem_erase.mpr ⟨hn, hv⟩, hxv⟩

end BasisMultiplicity

open BasisMultiplicity

variable [TopologicalSpace X]

/-- A point-countable base gives each compact subset countable outer character. -/
theorem HasPointCountableBase.countableCharacter (h : HasPointCountableBase X)
    {K : Set X} (hk : IsCompact K) : (𝓝ˢ K).IsCountablyGenerated := by
  classical
  obtain ⟨B, hb, hc⟩ := h
  let E := ⋃ n, Essential B K n
  let C := {G : Set (Set X) | (G.Finite ∧ G ⊆ E) ∧ K ⊆ ⋃₀ G}
  have he : E.Countable := countable_iUnion (countable_essential hc K)
  have hC : C.Countable := (countable_ofPred_finite_subset he).mono fun _ h ↦ h.1
  have ht : (𝓝ˢ K).HasBasis (· ∈ C) sUnion := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨U, hu, hku, huw⟩ := mem_nhdsSet_iff_exists.mp hw
      let D := {V ∈ B | V ⊆ U}
      have hcov : K ⊆ ⋃ V : D, (V : Set X) := by
        intro x hx
        obtain ⟨V, hv, hxv, hs⟩ := hb.exists_subset_of_mem_open (hku hx) hu
        exact mem_iUnion.mpr ⟨⟨V, hv, hs⟩, hxv⟩
      obtain ⟨F, hf⟩ := hk.elim_finite_subcover _ (fun V : D ↦ hb.isOpen V.property.1) hcov
      have hs : ∀ V ∈ F.image Subtype.val, V ∈ D := by
        intro V hv
        obtain ⟨A, -, rfl⟩ := Finset.mem_image.mp hv
        exact A.property
      obtain ⟨G, hgf, hg, hi⟩ := thin_cover (K := K) (B := B) (F := F.image Subtype.val)
        (fun V hv ↦ (hs V hv).1) (fun x hx ↦ by
          obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (hf hx)
          exact ⟨_, Finset.mem_image_of_mem _ hv, hxv⟩)
      refine ⟨↑G, ⟨⟨G.finite_toSet, fun V hv ↦ mem_iUnion.mpr ⟨_, hi V hv⟩⟩, ?_⟩, ?_⟩
      · exact fun x hx ↦ mem_sUnion.mpr (hg x hx)
      · exact sUnion_subset fun V hv ↦ (hs V (hgf hv)).2.trans huw
    · rintro ⟨G, ⟨⟨_, hge⟩, hs⟩, hgw⟩
      have ho : IsOpen (⋃₀ G) := by
        refine isOpen_sUnion fun V hv ↦ ?_
        obtain ⟨_, F, _, hf, _, hm, _⟩ := mem_iUnion.mp (hge hv)
        exact hb.isOpen (hf V hm)
      exact mem_of_superset (ho.mem_nhdsSet.mpr hs) hgw
  exact (HasCountableBasis.mk ht hC).isCountablyGenerated

/-- Spaces with point-countable bases are of countable type. -/
theorem HasPointCountableBase.countableType (h : HasPointCountableBase X) :
    CountableTypeSpace X :=
  fun K hk ↦ ⟨K, Subset.rfl, hk, h.countableCharacter hk⟩

end TopologyByExample
