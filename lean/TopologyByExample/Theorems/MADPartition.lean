/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADPositive
public import TopologyByExample.Theorems.MADPCollection

/-!
# A partition into two positive sets

Choose countably many distinct members of an infinite almost-disjoint family,
remove earlier members to make them disjoint, and divide each remainder into
two infinite pieces. The union of one piece from each remainder and its
complement are both positive for the original family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Every infinite almost-disjoint family admits two complementary positive sets. -/
theorem exists_positive_compl {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ S : Set ℕ, Positive 𝒜 S ∧ Positive 𝒜 Sᶜ := by
  classical
  let e : ℕ ↪ 𝒜 := hInf.natEmbedding
  let A : ℕ → Set ℕ := fun n ↦ (e n).val
  have hA (n : ℕ) : A n ∈ 𝒜 := (e n).property
  have hi : Function.Injective A := Subtype.val_injective.comp e.injective
  let F : ℕ → Set (Set ℕ) := fun n ↦ A '' Iio n
  let B : ℕ → Set ℕ := fun n ↦ A n \ ⋃₀ F n
  have hBinf (n : ℕ) : (B n).Infinite := by
    have hF : (F n).Finite := (finite_Iio n).image A
    have hFA : F n ⊆ 𝒜 := by
      rintro C ⟨k, _, rfl⟩
      exact hA k
    have hn : A n ∉ F n := by
      rintro ⟨k, hk, heq⟩
      exact (Nat.ne_of_lt hk) (hi heq)
    have hsmall := finite_inter_sUnion h𝒜 hF hFA (hA n) hn
    apply ((h𝒜.infinite_members _ (hA n)).sdiff hsmall).mono
    rintro x ⟨hx, hnot⟩
    exact ⟨hx, fun h ↦ hnot ⟨hx, h⟩⟩
  have hd : Pairwise (fun m n ↦ Disjoint (B m) (B n)) := by
    intro m n hmn
    apply disjoint_left.mpr
    rintro x hxm hxn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hxn.2 (mem_sUnion.mpr ⟨A m, mem_image_of_mem _ h, hxm.1⟩)
    · exact hxm.2 (mem_sUnion.mpr ⟨A n, mem_image_of_mem _ h, hxn.1⟩)
  choose D hD hDinf hDcomp using fun n ↦ exists_infinite_subset_infinite_sdiff (hBinf n)
  let S : Set ℕ := ⋃ n, D n
  have hS (n : ℕ) : (A n ∩ S).Infinite :=
    (hDinf n).mono (fun x hx ↦ ⟨(hD n hx).1, mem_iUnion.mpr ⟨n, hx⟩⟩)
  have hSc (n : ℕ) : (A n ∩ Sᶜ).Infinite := by
    apply (hDcomp n).mono
    rintro x ⟨hxB, hxD⟩
    refine ⟨hxB.1, ?_⟩
    intro hxS
    obtain ⟨k, hxk⟩ := mem_iUnion.mp hxS
    by_cases hkn : k = n
    · exact hxD (hkn ▸ hxk)
    · exact disjoint_left.mp (hd hkn) (hD k hxk) hxB
  have hr := infinite_range_of_injective hi
  refine ⟨S, hr.mono ?_, hr.mono ?_⟩
  · rintro C ⟨n, rfl⟩
    exact ⟨hA n, hS n⟩
  · rintro C ⟨n, rfl⟩
    exact ⟨hA n, hSc n⟩

end TopologyByExample.MADSlicing
