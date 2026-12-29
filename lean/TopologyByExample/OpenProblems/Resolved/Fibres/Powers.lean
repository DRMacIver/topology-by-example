/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Split

/-!
# Sizes of multiples after quotienting by a small subgroup

If the kernel of a surjective homomorphism is small, then every multiple
of either group larger than this bound has the same size on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths MixedGroups

variable {G D R : Type} [AddCommGroup G] [AddCommGroup D] [AddCommGroup R]
    {K : Cardinal.{0}}

/-- All sufficiently large multiples have cardinality fixed by countable powers. -/
def Stable (G : Type) [AddCommGroup G] (K : Cardinal.{0}) :=
  ∀ n : ℕ, K < #(times G n).range → #(times G n).range ^ ℵ₀ ≤ #(times G n).range

/-- A nonzero multiple of the group has bounded size. -/
def Small (G : Type) [AddCommGroup G] (K : Cardinal.{0}) :=
  ∃ n : ℕ, 0 < n ∧ #(times G n).range ≤ K

theorem range_bounds (hK : ℵ₀ ≤ K) {φ : G →+ R}
    (hs : Surjective φ) (hk : #φ.ker ≤ K) (d : ℕ) :
    #(times R d).range ≤ #(times G d).range ∧
      #(times G d).range ≤ max K #(times R d).range := by
  let f := φ.comp (times G d).range.subtype
  have he : f.range = (times R d).range := by
    ext y
    constructor
    · rintro ⟨⟨_, x, rfl⟩, rfl⟩
      exact ⟨φ x, (map_nsmul φ d x).symm⟩
    rintro ⟨z, rfl⟩
    obtain ⟨x, rfl⟩ := hs z
    exact ⟨⟨d • x, ⟨x, rfl⟩⟩, map_nsmul φ d x⟩
  have hker : #f.ker ≤ K := le_trans (mk_le_of_injective
    (f := fun x : f.ker ↦ (⟨x.val.val, x.property⟩ : φ.ker))
    (fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun z : φ.ker ↦ z.val) h)))) hk
  rw [← he]
  refine ⟨mk_le_of_surjective f.rangeRestrict_surjective, ?_⟩
  rw [size_of_map f]
  exact mul_le_of_le (hK.trans (le_max_left _ _)) (le_max_right _ _)
    (hker.trans (le_max_left _ _))

theorem stable_of_surjective (hK : ℵ₀ ≤ K) {φ : G →+ R}
    (hs : Surjective φ) (hk : #φ.ker ≤ K) (hg : Stable G K) : Stable R K := by
  intro n hn
  obtain ⟨hle, hle'⟩ := range_bounds hK hs hk n
  exact (power_le_power_right hle).trans ((hg n (hn.trans_le hle)).trans
    (hle'.trans_eq (max_eq_right hn.le)))

theorem divisible_small (δ : D →+ G) (hi : Injective δ)
    (hd : ∀ x : D, ∀ n : ℕ, 0 < n → ∃ y, n • y = x) (h : Small G K) : #D ≤ K := by
  obtain ⟨n, hn, he⟩ := h
  have hm (x : D) : δ x ∈ (times G n).range := by
    obtain ⟨y, rfl⟩ := hd x n hn
    exact ⟨δ y, (map_nsmul δ n y).symm⟩
  exact (mk_le_of_injective (f := fun x ↦ (⟨δ x, hm x⟩ : (times G n).range))
    (fun _ _ h ↦ hi (congrArg Subtype.val h))).trans he

theorem stable_pseudo [TopologicalSpace G] [IsTopologicalAddGroup G]
    [T2Space G] [PseudocompactSpace G] (h : Cardinals.GCH.{0}) (hK : ℵ₀ ≤ K) :
    Stable G K := by
  intro d hd
  have : Infinite (times G d).range := aleph0_le_mk_iff.mp (hK.trans hd.le)
  have : PseudocompactSpace (times G d).range := pseudo_range (continuous_times _)
  exact power_le h

end TopologyByExample.OpenProblems.Resolved.Fibres
