/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable

/-!
# Countable networks modulo compact covers

A single countable family approximates the members of a compact
cover from outside. The compact sets can be singletons, or the values
of an upper semicontinuous cover indexed by a second countable space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable family refines every neighbourhood of each compact set
of a cover, with no separation hypothesis. -/
@[expose] def LindelofSigma (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ N : Set (Set X), N.Countable ∧ ∀ x : X,
    ∃ K : Set X, x ∈ K ∧ IsCompact K ∧ ∀ U ∈ 𝓝ˢ K, ∃ V ∈ N, K ⊆ V ∧ V ⊆ U

namespace LindelofSigma

/-- A countable network works with the cover by singletons. -/
theorem of_countableNetwork [CountableNetwork X] : LindelofSigma X := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  refine ⟨N, hc, fun x ↦ ⟨{x}, rfl, isCompact_singleton, fun U hu ↦ ?_⟩⟩
  obtain ⟨V, ho, hx, hv⟩ := mem_nhdsSet_iff_exists.mp hu
  obtain ⟨W, hw, hxw, hws⟩ := hn x V ho (singleton_subset_iff.mp hx)
  exact ⟨W, hw, singleton_subset_iff.mpr hxw, hws.trans hv⟩

/-- Unions over a network in the index space suffice for an upper
semicontinuous cover by compact sets. -/
theorem of_upperSemicontinuous [CountableNetwork Y] (K : Y → Set X)
    (hc : ∀ y, IsCompact (K y))
    (hu : ∀ y U, IsOpen U → K y ⊆ U → ∀ᶠ z in 𝓝 y, K z ⊆ U)
    (he : ∀ x, ∃ y, x ∈ K y) : LindelofSigma X := by
  obtain ⟨N, hn, h⟩ := CountableNetwork.out (X := Y)
  let f := fun t : Set Y ↦ ⋃ z ∈ t, K z
  refine ⟨f '' N, hn.image f, fun x ↦ ?_⟩
  obtain ⟨y, hy⟩ := he x
  refine ⟨K y, hy, hc y, fun U hU ↦ ?_⟩
  obtain ⟨V, ho, hs, hv⟩ := mem_nhdsSet_iff_exists.mp hU
  obtain ⟨W, hw, hw', hyw⟩ := mem_nhds_iff.mp (hu y V ho hs)
  obtain ⟨A, ha, hya, haw⟩ := h y W hw' hyw
  exact ⟨_, mem_image_of_mem f ha, subset_iUnion₂_of_subset y hya Subset.rfl,
    iUnion₂_subset fun z hz ↦ (show K z ⊆ V from hw (haw hz)).trans hv⟩

/-- K-analytic spaces have a countable network modulo compact sets. -/
theorem of_compactlyAnalytic (h : CompactlyAnalytic X) : LindelofSigma X := by
  obtain ⟨K, hc, hu, he⟩ := h
  have : CountableKNetwork (ℕ → ℕ) := CountableKNetwork.of_secondCountable
  have : CountableNetwork (ℕ → ℕ) := CountableKNetwork.network
  exact of_upperSemicontinuous K hc hu he

/-- Choose a finite selection for every network member admitting one. -/
theorem lindelof (h : LindelofSigma X) : LindelofSpace X := by
  obtain ⟨N, hn, h⟩ := h
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hc ↦ ?_⟩
  let A := {V ∈ N | ∃ F : Finset ι, V ⊆ ⋃ i ∈ F, U i}
  have : Countable A := hn.mono (fun _ hv ↦ hv.1)
  choose F hF using fun V : A ↦ V.property.2
  refine ⟨⋃ V : A, (F V : Set ι), countable_iUnion fun V ↦ (F V).finite_toSet.countable,
    fun x _ ↦ ?_⟩
  obtain ⟨K, hx, hk, hkn⟩ := h x
  obtain ⟨G, hg⟩ := hk.elim_finite_subcover U ho ((subset_univ K).trans hc)
  have hgo := isOpen_biUnion (s := (G : Set ι)) fun i _ ↦ ho i
  obtain ⟨V, hv, hkv, hgv⟩ := hkn _ (hgo.mem_nhdsSet.mpr hg)
  let v : A := ⟨V, hv, G, hgv⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hF v (hkv hx))
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨v, hi⟩, hxi⟩

end LindelofSigma

end TopologyByExample
