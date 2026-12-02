/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADPositive

/-!
# Positive pseudointersections for maximal almost-disjoint families

The positive sets of an infinite maximal almost-disjoint family form a
P-collection. This is the actual diagonal argument of van Douwen's Lemma 7.3,
using maximality to preserve infinitely many supported members at a limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- An almost-disjoint member has finite intersection with a finite union of other members. -/
theorem finite_inter_sUnion {𝒜 F : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) {A : Set ℕ} (hA : A ∈ 𝒜) (hnot : A ∉ F) :
    (A ∩ ⋃₀ F).Finite := by
  have h := hF.biUnion fun B hB ↦ h𝒜.finite_inter hA (hFA hB)
    (fun he ↦ hnot (he ▸ hB))
  apply h.subset
  rintro x ⟨hxA, B, hBF, hxB⟩
  exact mem_iUnion₂.mpr ⟨B, hBF, hxA, hxB⟩

/-- Removing finitely many family members leaves infinitely many points of a positive set. -/
theorem Positive.infinite_sdiff_sUnion {𝒜 F : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) : (S \ ⋃₀ F).Infinite := by
  obtain ⟨A, hAS, hnot⟩ := (hS.sdiff hF).nonempty
  have hsmall := finite_inter_sUnion h𝒜 hF hFA hAS.1 hnot
  apply (hAS.2.sdiff hsmall).mono
  rintro x ⟨hx, hnot⟩
  exact ⟨hx.2, fun h ↦ hnot ⟨hx.1, h⟩⟩

/-- The positive sets of a family are closed under decreasing countable pseudointersections. -/
def PositivePCollection (𝒜 : Set (Set ℕ)) : Prop :=
  ∀ Q : ℕ → Set ℕ, Antitone Q → (∀ n, Positive 𝒜 (Q n)) →
    ∃ S : Set ℕ, Positive 𝒜 S ∧ ∀ n, S ⊆* Q n

/-- Maximality forces a positive pseudointersection of every decreasing positive sequence. -/
theorem positivePCollection_of_maximal {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) : PositivePCollection 𝒜 := by
  classical
  intro Q hQ hpos
  let F : Set (Set ℕ) := ⋂ n, support 𝒜 (Q n)
  have hFA : F ⊆ 𝒜 := fun A hA ↦ (mem_iInter.mp hA 0).1
  have hFinf : F.Infinite := by
    by_contra hFinf
    have hF : F.Finite := not_infinite.mp hFinf
    let T : ℕ → Set ℕ := fun n ↦ Q n \ ⋃₀ F
    have hTinf (n : ℕ) : (T n).Infinite :=
      (hpos n).infinite_sdiff_sUnion h𝒜.toIsAlmostDisjointFamily hF hFA
    have hT : Antitone T := fun i j hij ↦ sdiff_subset_sdiff_left (hQ hij)
    obtain ⟨P, hPinf, hPT⟩ := exists_infinite_forall_almostSubset hTinf
      (fun _ _ hij ↦ almostSubset_of_subset (hT hij))
    obtain ⟨A, hA, hAP⟩ := h𝒜.meets_infinite P hPinf
    have hAF : A ∈ F := by
      apply mem_iInter.mpr
      intro n
      exact support_mono_almost ((hPT n).trans_subset sdiff_subset) ⟨hA, hAP⟩
    apply hAP
    apply (hPT 0).subset
    rintro x ⟨hxA, hxP⟩
    exact ⟨hxP, fun hxT ↦ hxT.2 (mem_sUnion.mpr ⟨A, hAF, hxA⟩)⟩
  let e : ℕ ↪ F := hFinf.natEmbedding
  obtain ⟨S, hSQ, hmeet⟩ := exists_almostSubset_meeting_infinite hQ
    (K := fun k ↦ (e k).val) (fun k n ↦ (mem_iInter.mp (e k).property n).2)
  refine ⟨S, ?_, hSQ⟩
  apply (infinite_range_of_injective (f := fun k ↦ (e k).val)
    (Subtype.val_injective.comp e.injective)).mono
  rintro A ⟨k, rfl⟩
  exact ⟨hFA (e k).property, hmeet k⟩

end TopologyByExample.MADSlicing
