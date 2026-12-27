/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.WeakCoverDegrees

/-!
# Lindelöf degrees in nodec spaces

The complement of a dense open set is closed discrete. Thus a selection
with dense union can be completed to a subcover using at most the extent
of the space in additional members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a nodec space the weak Lindelöf degree and extent together bound
the Lindelöf degree. -/
theorem lindelofDegree_le_of_nodec (h : NodecSpace X)
    {κ : Cardinal.{u}} (hw : weakLindelofDegree X ≤ κ) (he : extent X ≤ κ) :
    lindelofDegree X ≤ κ := by
  have hk := (aleph0_le_extent X).trans he
  refine (lindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hm, hd⟩ := (weakLindelofDegree_le_iff hk).mp hw U ho hu
  let B := (⋃₀ V)ᶜ
  have hb : IsClosed B ∧ IsNowhereDense B :=
    isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨isOpen_sUnion fun _ hv' ↦ ho _ (hv hv'), hd⟩
  have hc : #B ≤ κ := (mk_le_extent hb.1 (NodecSpace.iff_discrete.mp h B hb.2)).trans he
  choose f hf hx using fun x : B ↦ mem_sUnion.mp
    (show x.val ∈ ⋃₀ U from hu.symm ▸ mem_univ _)
  refine ⟨V ∪ range f, union_subset hv (range_subset_iff.mpr hf),
    (mk_union_le _ _).trans ((add_le_add hm (mk_range_le.trans hc)).trans (add_eq_self hk).le),
    eq_univ_of_forall fun x ↦ ?_⟩
  by_cases hxb : x ∈ ⋃₀ V
  · exact sUnion_mono subset_union_left hxb
  exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self _), hx ⟨x, hxb⟩⟩

/-- The Lindelöf degree of a nodec space is the larger of its weak
Lindelöf degree and extent. -/
theorem lindelofDegree_eq_max_of_nodec (h : NodecSpace X) :
    lindelofDegree X = max (weakLindelofDegree X) (extent X) :=
  le_antisymm (lindelofDegree_le_of_nodec h (le_max_left _ _) (le_max_right _ _))
    (max_le ((weakLindelofDegree_le_almostLindelofDegree X).trans
      (almostLindelofDegree_le_lindelofDegree X)) (extent_le_lindelofDegree X))

/-- Spread bounds Lindelöf degree in every nodec space. -/
theorem lindelofDegree_le_spread_of_nodec (h : NodecSpace X) :
    lindelofDegree X ≤ spread X :=
  lindelofDegree_le_of_nodec h ((weakLindelofDegree_le_cellularity X).trans
    (cellularity_le_spread X)) (extent_le_spread X)

/-- The hereditary Lindelöf degree of a nodec space equals its spread. -/
theorem hereditaryLindelof_eq_spread_of_nodec (h : NodecSpace X) :
    hereditaryLindelof X = spread X := by
  refine le_antisymm (max_le (aleph0_le_spread X) (ciSup_le' fun Y ↦ ?_))
    (spread_le_hereditaryLindelof X)
  have hy : NodecSpace Y := NodecSpace.of_isEmbedding IsEmbedding.subtypeVal h
  exact (lindelofDegree_le_spread_of_nodec hy).trans (spread_le_of_isEmbedding
    IsEmbedding.subtypeVal)

/-- Spread bounds the Lindelöf degree uniformly across the subspaces of a nodec space. -/
theorem hereditaryLindelof_le_spread_of_nodec (h : NodecSpace X) :
    hereditaryLindelof X ≤ spread X :=
  (hereditaryLindelof_eq_spread_of_nodec h).le

/-- In a nodec space, weak Lindelöfness and countable extent give Lindelöfness. -/
theorem lindelof_of_nodec_weaklyLindelof [WeaklyLindelofSpace X] (h : NodecSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelofDegree_eq_aleph0_iff.mp (le_antisymm (lindelofDegree_le_of_nodec h
    (weakLindelofDegree_eq_aleph0_iff.mpr inferInstance).le
    (extent_eq_aleph0_iff.mpr he).le) (aleph0_le_lindelofDegree X))

/-- Countable spread suffices for hereditary Lindelöfness in nodec spaces. -/
theorem hereditarilyLindelof_of_nodec [CountableSpread X] (h : NodecSpace X) :
    HereditarilyLindelofSpace X :=
  hereditaryLindelof_countable_iff.mp ((hereditaryLindelof_eq_spread_of_nodec h).trans
    (spread_eq_aleph0_iff.mpr inferInstance))

end TopologyByExample.Cardinals
