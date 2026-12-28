/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.Components
import TopologyByExample.OpenProblems.Resolved.Diagonal
import TopologyByExample.OpenProblems.Resolved.ZeroSet

/-!
# A light map which is not injective on any nondegenerate subcontinuum

There are a metrizable continuum `X` of dimension greater than two and a light map from `X` into a
metrizable space which is not injective on any nondegenerate subcontinuum of `X`. This answers a
question of Pol in the negative.

Let `Z` be the product of the spheres of the dimensions `2 ^ 3, 2 ^ 4, …`, and let `f` be the map
on `Z` which identifies two points if their coordinates agree up to signs; this map is light. For
`k ≥ 1`, let `sₖ` be a continuous real function on `Z` which is odd in the factor with index `k`
and even in all other factors. The set of the common zeros of all `sₖ` has dimension greater than
two, since six more functions which are odd in the factor with index `0` always have a common zero
in this set. By a diagonal argument, we can choose the functions `sₖ` such that `f` is not
injective on any nondegenerate continuum in this set. Then a component of dimension greater than
two is the continuum `X`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LightMaps

open OrbitZeros

private theorem coveringDimLe_of_subsingleton {X : Type} [TopologicalSpace X] [Subsingleton X]
    (n : ℕ) : CoveringDimLe n X := by
  intro k U hU hc
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x⟩⟩
  · exact ⟨0, fun j ↦ j.elim0, fun j ↦ j.elim0, (Set.eq_univ_of_forall fun x ↦ hX.elim x),
      fun x ↦ hX.elim x⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hc.symm.subset (mem_univ x))
    refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i, fun y _ ↦ Subsingleton.elim x y ▸ hi⟩,
      iUnion_const _, fun y ↦ ?_⟩
    refine (ncard_le_ncard (subset_univ _) (toFinite _)).trans ?_
    rw [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin]
    omega

/-- **TBE-OP-1238**: a light map on a metrizable continuum of dimension greater than two need not be
injective on any nondegenerate subcontinuum. -/
theorem op1238 : ¬ PearlTopologyProceedings2.OxfordPolLightMapDimGtTwoInjectiveOnSubcontinuum := by
  intro H
  obtain ⟨s, hs, hodd, hkill⟩ := exists_functions
  let X : Set Spheres := {z | ∀ k, s k z = 0}
  have hX : IsClosed X := by
    rw [show X = ⋂ k, {z | s k z = 0} from by ext; simp [X]]
    exact isClosed_iInter fun k ↦ isClosed_eq (hs k) continuous_const
  have : CompactSpace X := isCompact_iff_compactSpace.1 hX.isCompact
  obtain ⟨x, hx⟩ : ∃ x : X, ¬ CoveringDimLe 2 (connectedComponent x) := by
    by_contra! h
    exact not_coveringDimLe hs hodd (coveringDimLe_of_components h)
  let K : Set X := connectedComponent x
  have h1 : CompactSpace K := isCompact_iff_compactSpace.1 isClosed_connectedComponent.isCompact
  have h2 : ConnectedSpace K := isConnected_iff_connectedSpace.1 isConnected_connectedComponent
  have h3 : Nontrivial K := by
    rcases subsingleton_or_nontrivial K with h | h
    · exact absurd (coveringDimLe_of_subsingleton 2) hx
    · exact h
  let ι (z : K) : Spheres := z.val.val
  have hι : Continuous ι := continuous_subtypeVal.comp continuous_subtypeVal
  have hι' : Function.Injective ι := Subtype.val_injective.comp Subtype.val_injective
  have hlight : IsLightMap (pairs ∘ ι) := by
    refine ⟨continuous_pairs.comp hι, fun y ↦ totallyDisconnectedSpace_subtype_iff.2
      fun t ht htc ↦ ?_⟩
    refine Set.subsingleton_of_image hι' _
      (subsingleton_of_pairs (htc.image _ hι.continuousOn) ?_)
    rintro - ⟨z, hz, rfl⟩ - ⟨z', hz', rfl⟩
    exact (ht hz').trans (ht hz).symm
  obtain ⟨C, hC, hCc, hCn, hinj⟩ := H K Matrices (pairs ∘ ι)
    ⟨⟨h3, h1, h2, inferInstance⟩, inferInstance⟩ inferInstance hx hlight
  have h4 : (ι '' C).Subsingleton := by
    refine hkill _ (hC.image hι) (hCc.isPreconnected.image _ hι.continuousOn) ?_
      hinj.image_of_comp
    rintro - ⟨z, -, rfl⟩
    exact z.val.property
  exact Set.not_subsingleton_iff.2 hCn (Set.subsingleton_of_image hι' _ h4)

end TopologyByExample.OpenProblems.Resolved.LightMaps
