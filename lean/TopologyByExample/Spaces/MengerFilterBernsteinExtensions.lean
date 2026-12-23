/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BernsteinExtensionKCovers
public import TopologyByExample.Spaces.CantorCubeFaceLimits
public import TopologyByExample.Spaces.CantorCubeFaceSequences
public import TopologyByExample.Spaces.SpikedHurewiczSet
import TopologyByExample.Theorems.CompactTests

/-!
# Bernstein extensions of a Menger filter with isolated points

A filter on `ℕ` with a member whose complement is infinite contains, as a subspace of the Cantor
space, the uncountable compact set of all supersets of this member. So the Bernstein extensions of
a Menger filter with isolated points by the two spaces made from faces of the Cantor cube have
k-covers without countable k-subcovers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames GapFilter

/-- The set with isolated points made from a Menger filter has an uncountable compact subset. -/
theorem SpikedFilter.exists_uncountable_compact :
    ∃ C : Set SpikedFilter.Isolated, IsCompact C ∧ ¬C.Countable := by
  let F := exists_menger_filter_zfc.choose
  have hF : Gaps F := exists_menger_filter_zfc.choose_spec.2.1
  obtain ⟨A, hA, hgap⟩ := hF id
  have hinf : (Aᶜ).Infinite := infinite_of_forall_exists_gt fun k ↦ by
    obtain ⟨n, hn, hd⟩ := hgap (k + 1)
    exact ⟨n, fun h ↦ disjoint_left.mp hd h (by simp), hn⟩
  let D : Set (ℕ → Bool) := {x | ∀ n ∈ A, x n = true}
  have hD : IsCompact D := by
    have : IsClosed D := by
      simp only [D, ofPred_forall]
      exact isClosed_biInter fun n _ ↦ isClosed_eq (continuous_apply n) continuous_const
    exact this.isCompact
  have hDF : D ⊆ SpikedFilter.filterSet := fun x hx ↦ mem_of_superset hA hx
  have hDu : ¬D.Countable := by
    classical
    intro hc
    have := hinf.to_subtype
    let g (S : Set (Aᶜ : Set ℕ)) : D := ⟨fun n ↦ decide (∀ h : n ∈ Aᶜ, ⟨n, h⟩ ∈ S), fun n hn ↦
      decide_eq_true fun h ↦ (h hn).elim⟩
    have hg : Function.Injective g := fun S T h ↦ by
      ext n
      have := congrFun (congrArg Subtype.val h) n.val
      simpa [g, n.property] using this
    have := hc.to_subtype
    have h1 := Cardinal.mk_le_aleph0_iff.mpr hg.countable
    rw [Cardinal.mk_set] at h1
    exact (Cardinal.cantor _).not_ge (h1.trans (Cardinal.aleph0_le_mk _))
  let i : SpikedFilter.filterSet → SpikedFilter.Isolated := SpikedSet.base
  have hi : IsEmbedding i := .of_comp (by unfold i SpikedSet.base; fun_prop)
    continuous_subtypeVal.fst .subtypeVal
  refine ⟨i '' (Subtype.val ⁻¹' D), ?_, fun hc ↦ hDu ?_⟩
  · refine IsCompact.image ?_ hi.continuous
    rw [IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe, inter_eq_right.mpr hDF]
    exact hD
  · have := (countable_of_injective_of_countable_image hi.injective.injOn hc).image Subtype.val
    rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hDF] at this

/-- The spaces made from faces of the Cantor cube are not countably compact. -/
theorem CubeFaces.not_countablyCompactSpace (R : CubeFaces.Rule) :
    ¬CountablyCompactSpace (CubeFaces.Points R) := by
  intro _
  have hs : SigmaCompactSpace (CubeFaces.Points R) := by
    obtain ⟨K, -, hK, -, hu, -⟩ := (CubeFaces.kOmega (R := R)).out
    exact ⟨K, hK, hu⟩
  have : CompactSpace (CubeFaces.Points R) := LindelofSpace.compactSpace
  obtain ⟨N, hN⟩ := CubeFaces.exists_stage (isCompact_univ (X := CubeFaces.Points R))
  simpa [CubeFaces.stage] using hN (mem_univ (.top N 0))

instance (R : CubeFaces.Rule) : Nontrivial (CubeFaces.Points R) :=
  ⟨⟨.top 0 0, .top 0 1, nofun⟩⟩

/-- The Bernstein extension of a Menger filter with isolated points by the Cantor cube with limit
points for faces. -/
abbrev MengerFilterFaceLimits : Type :=
  BernsteinExtension SpikedFilter.Isolated CubeFaces.Space

/-- The Bernstein extension of a Menger filter with isolated points by the Cantor cube with limits
of sequences in faces. -/
abbrev MengerFilterFaceSequences : Type :=
  BernsteinExtension SpikedFilter.Isolated CubeFaces.SeqSpace

/-- Some k-cover of the space has no countable k-subcover. -/
theorem MengerFilterFaceLimits.not_kLindelof :
    ¬CountableSubcover .compact MengerFilterFaceLimits := by
  obtain ⟨C, hC, hu⟩ := SpikedFilter.exists_uncountable_compact
  exact BernsteinExtension.not_kLindelof (CubeFaces.not_countablyCompactSpace _) hC hu

/-- Some k-cover of the space has no countable k-subcover. -/
theorem MengerFilterFaceSequences.not_kLindelof :
    ¬CountableSubcover .compact MengerFilterFaceSequences := by
  obtain ⟨C, hC, hu⟩ := SpikedFilter.exists_uncountable_compact
  exact BernsteinExtension.not_kLindelof (CubeFaces.not_countablyCompactSpace _) hC hu

end TopologyByExample
