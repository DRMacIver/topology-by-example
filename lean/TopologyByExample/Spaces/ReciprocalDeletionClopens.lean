/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Spaces.LeafBundle021
import all TopologyByExample.Spaces.LeafBundle021

/-!
# The clopen sets of the line with unit fractions removed

A clopen set missing zero sees only finitely many cuts among the
deleted points. All clopen sets are obtained from these by taking
complements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishLineGap

/-- Density makes the subspace topology equal the inherited order topology. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder := by
  refine ⟨inferInstance, induced_orderTopology (Subtype.val : Space → ℝ)
    (fun {_ _} ↦ Iff.rfl) ?_⟩
  intro a b hab
  obtain ⟨x, hx, h⟩ := ((countable_range puncture).dense_compl ℝ).exists_between hab
  exact ⟨⟨x, hx⟩, h⟩

/-- The indices of the deleted points above `x`. -/
private def cuts (x : Space) : Set ℕ := {n | x.val < puncture n}

private theorem avoids {x y : Space} (he : cuts x = cuts y) (n : ℕ)
    (hx : x.val ≤ puncture n) (hy : puncture n ≤ y.val) : False := by
  have hn : n ∈ cuts x := lt_of_le_of_ne hx (fun e ↦ x.property ⟨n, e.symm⟩)
  rw [he] at hn
  exact hy.not_gt hn

private theorem same_cuts {U : Set Space} (hu : IsClopen U)
    {x y : Space} (hx : x ∈ U) (he : cuts x = cuts y) : y ∈ U := by
  have ht : uIcc x.val y.val ⊆ (range puncture)ᶜ := by
    rintro _ h ⟨n, rfl⟩
    rcases mem_uIcc.mp h with ha | ha
    · exact avoids he n ha.1 ha.2
    · exact avoids he.symm n ha.1 ha.2
  have hc : IsPreconnected ((Subtype.val : Space → ℝ) ⁻¹' uIcc x.val y.val) := by
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact ht)]
    exact isPreconnected_uIcc
  exact hc.subset_isClopen hu ⟨x, left_mem_uIcc, hx⟩ (show y.val ∈ _ from right_mem_uIcc)

private theorem few_cuts {U : Set Space} (hu : IsClopen U)
    (hz : (⟨0, zero_mem⟩ : Space) ∉ U) :
    ∃ N : ℕ, ∀ x ∈ U, cuts x ⊆ Iio N := by
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hu.isClosed.isOpen_compl
  have h0 : (0 : ℝ) ∈ V := show (⟨0, zero_mem⟩ : Space) ∈ Subtype.val ⁻¹' V by
    rw [he]
    exact hz
  obtain ⟨a, b, ⟨ha, hb⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds h0)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (tendsto_puncture.eventually (gt_mem_nhds hb))
  refine ⟨N, fun x hx n hn ↦ ?_⟩
  have hp : 0 < x.val := by
    by_contra! h
    apply hz
    apply same_cuts hu hx
    ext i
    exact iff_of_true (h.trans_lt (puncture_pos i)) (puncture_pos i)
  change n < N
  refine lt_of_not_ge fun h ↦ ?_
  have hxv : x ∈ Subtype.val ⁻¹' V := hs ⟨ha.trans hp,
    (show x.val < puncture n from hn).trans (hN n h)⟩
  rw [he] at hxv
  exact hxv hx

/-- There are only countably many clopen sets. -/
theorem countablyManyClopenSets : CountablyManyClopenSets Space := by
  let T := {U : Set Space | IsClopen U ∧ (⟨0, zero_mem⟩ : Space) ∉ U}
  have ht : T.Countable := by
    have hc (n : ℕ) : (preimage cuts '' 𝒫 (𝒫 (Iio n))).Countable :=
      ((finite_Iio n).powerset.powerset.image _).countable
    refine (countable_iUnion hc).mono fun U hu ↦ ?_
    obtain ⟨n, hn⟩ := few_cuts hu.1 hu.2
    refine mem_iUnion.mpr ⟨n, cuts '' U, ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact hn x hx
    apply Subset.antisymm _ (subset_preimage_image _ _)
    rintro y ⟨x, hx, he⟩
    exact same_cuts hu.1 hx he
  refine Set.Countable.to_subtype ((ht.union (ht.image compl)).mono fun U hu ↦ ?_)
  by_cases hz : (⟨0, zero_mem⟩ : Space) ∈ U
  · exact Or.inr ⟨Uᶜ, ⟨hu.compl, fun h ↦ h hz⟩, compl_compl U⟩
  · exact Or.inl ⟨hu, hz⟩

end TopologyByExample.PolishLineGap

end
