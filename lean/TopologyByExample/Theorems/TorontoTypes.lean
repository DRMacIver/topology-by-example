/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.HomeomorphInvariance
import TopologyByExample.Theorems.LeafBundle004
import TopologyByExample.Theorems.SparseTwin013
import all TopologyByExample.Theorems.LeafBundle026
import all TopologyByExample.Theorems.TorontoTraces
import Mathlib.Tactic.TypeStar

/-!
# Classification and covering properties of Toronto spaces

A pair of indistinguishable points forces an entire indistinguishability
class of full size. In the countable T₁ case, density of isolated points
forces discreteness, and in their absence all proper closed sets are finite.
In any infinite Toronto space without isolated points, every set with
nonempty interior is homeomorphic to the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Filter Topology TopologicalSpace

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

/-- An infinite Toronto space failing T₀ is indiscrete. -/
theorem indiscrete_of_not_t0 (ht : ¬T0Space X) (hn : ¬Finite X) : IndiscreteTopology X := by
  have := not_finite_iff_infinite.mp hn
  let R (x y : X) := x ≠ y ∧ Inseparable x y
  have edge : ∃ x y, R x y := by
    by_contra! h
    refine ht ((t0Space_iff_inseparable X).mpr fun x y hxy ↦ ?_)
    exact by_contra fun hne ↦ h x y ⟨hne, hxy⟩
  apply IndiscreteTopology.of_forall_inseparable
  intro x y
  have large : #X ≤ #{z | R x z} := by
    by_contra! h
    obtain ⟨z, hz, hxz⟩ := neighbour R (fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩)
      (fun f hf a b ↦ by simp only [R, hf.injective.ne_iff, hf.isInducing.inseparable_iff])
      edge (mk_compl_of_infinite _ h).ge x (fun h ↦ h.1 rfl)
    exact hz hxz
  obtain ⟨e⟩ := full large
  exact e.isInducing.inseparable_iff.mp ((subtype_inseparable_iff _ _).mpr
    ((e x).property.2.symm.trans (e y).property.2))

section Countable

variable [Countable X] [T1Space X]

/-- Isolated points in a countable T₁ Toronto space force discreteness. -/
theorem discrete_of_countable_isolated [HasIsolatedPoint X] : DiscreteTopology X := by
  cases finite_or_infinite X with
  | inl _ => infer_instance
  | inr _ =>
    by_contra hd
    have hf : (TorontoTraces.iso X).Finite := finite_coe_iff.mp
      (mk_lt_aleph0_iff.mp ((TorontoTraces.small_iso hd).trans_le mk_le_aleph0))
    have h := TorontoTraces.dense_iso (X := X) HasIsolatedPoint.exists_isOpen_singleton
    exact hd (discreteTopology_iff_isOpen_singleton.mpr fun x ↦
      hf.isClosed.closure_eq.subset (h x))

/-- A countable nondiscrete T₁ Toronto space carries the cofinite topology. -/
theorem cofinite_of_countable (hd : ¬DiscreteTopology X) : HasCofiniteTopology X := by
  have hi : ¬HasIsolatedPoint X := fun _ ↦ hd discrete_of_countable_isolated
  constructor
  intro U
  constructor
  · rintro hu ⟨x, hx⟩
    have hne : Uᶜ ≠ Set.univ := fun h ↦ (show x ∈ Uᶜ by rw [h]; trivial) hx
    exact finite_coe_iff.mp (mk_lt_aleph0_iff.mp
      ((TorontoBeta.small_closed hi hu.isClosed_compl hne).trans_le mk_le_aleph0))
  intro h
  rcases U.eq_empty_or_nonempty with rfl | hu
  · exact isOpen_empty
  exact isClosed_compl_iff.mp (h hu).isClosed

end Countable

/-- Every subset with nonempty interior is homeomorphic to an infinite Toronto
space without isolated points. -/
theorem homeomorph_of_interior [Infinite X] (hi : ¬HasIsolatedPoint X) {A : Set X}
    (ha : (interior A).Nonempty) : Nonempty (X ≃ₜ A) := by
  have hs := TorontoBeta.small_closed hi isOpen_interior.isClosed_compl
    (compl_ne_univ.mpr ha)
  have he : #(interior A) = #X := by simpa using mk_compl_of_infinite _ hs
  exact full (he.ge.trans (mk_le_mk_of_subset interior_subset))

/-- A noncompact Toronto space without isolated points has no compact neighbourhoods. -/
theorem nowhereLocallyCompact (hi : ¬HasIsolatedPoint X) (hc : ¬CompactSpace X) :
    NowhereLocallyCompactSpace X := by
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦ hc inferInstance
  refine ⟨fun K hk ↦ not_nonempty_iff_eq_empty.mp fun h ↦ ?_⟩
  obtain ⟨e⟩ := homeomorph_of_interior hi h
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact hc e.symm.compactSpace

/-- Every open subspace inherits the Lindelöf property, hence so does every subspace. -/
theorem hereditarilyLindelof [LindelofSpace X] (hi : ¬HasIsolatedPoint X) :
    HereditarilyLindelofSpace X := by
  refine HereditarilyLindelofSpace.of_forall_isOpen fun U hu ↦ ?_
  rcases finite_or_infinite X with h | h
  · exact (U.toFinite).isCompact.isLindelof
  rcases U.eq_empty_or_nonempty with rfl | hU
  · exact isLindelof_empty
  obtain ⟨e⟩ := homeomorph_of_interior hi (hu.interior_eq.symm ▸ hU : (interior U).Nonempty)
  exact isLindelof_iff_lindelofSpace.mpr ((Homeomorph.lindelofSpace_iff e).mp inferInstance)

/-- Countable compactness passes to open subspaces, so increasing sequences of
open sets must stabilise. -/
theorem noetherian [CountablyCompactSpace X] (hi : ¬HasIsolatedPoint X) :
    NoetherianSpace X := by
  rcases finite_or_infinite X with h | h
  · infer_instance
  refine wellFoundedGT_iff_monotone_chain_condition.mpr fun U ↦ ?_
  let V (n : ℕ) := (U n : Set X)
  have ho : ∀ n, IsOpen (V n) := fun n ↦ (U n).isOpen
  have hc : IsCountablyCompact (⋃ n, V n) := by
    rcases (⋃ n, V n).eq_empty_or_nonempty with he | hn
    · rw [he]
      exact isCountablyCompact_empty
    obtain ⟨e⟩ := homeomorph_of_interior hi (A := ⋃ n, V n)
      (by rwa [(isOpen_iUnion ho).interior_eq])
    exact isCountablyCompact_iff_countablyCompactSpace.mpr
      ((Homeomorph.countablyCompactSpace_iff e).mp inferInstance)
  have hm : Monotone V := fun _ _ h ↦ U.monotone h
  obtain ⟨n, hn⟩ := hc.elim_directed_cover V ho Subset.rfl hm.directed_le
  exact ⟨n, fun m h ↦ le_antisymm (U.monotone h) ((subset_iUnion V m).trans hn)⟩

/-- A discrete subspace, after deleting one point, becomes closed in a copy of the
whole space. Thus countable extent implies countable spread. -/
theorem countableSpread (hi : ¬HasIsolatedPoint X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableSpread X := by
  refine ⟨fun D hd ↦ ?_⟩
  rcases finite_or_infinite X with h | h
  · exact D.to_countable
  rcases D.eq_empty_or_nonempty with rfl | ⟨d, hD⟩
  · exact countable_empty
  obtain ⟨U, hu, heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd d hD
  have hdU : d ∈ U := (show d ∈ U ∩ D from heq.symm ▸ mem_singleton d).1
  let A := U ∪ D
  obtain ⟨e⟩ := homeomorph_of_interior hi (A := A)
    ⟨d, interior_maximal subset_union_left hu hdU⟩
  let S := (Subtype.val : A → X) ⁻¹' Uᶜ
  have hs : S.Countable := by
    refine countableExtent_iff.mp ((Homeomorph.countableExtent_iff e).mp he) _
      (hu.isClosed_compl.preimage continuous_subtypeVal) ?_
    exact (hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective).mono
      fun x hx ↦ x.property.resolve_left hx
  refine ((hs.image Subtype.val).insert d).mono fun x hx ↦ ?_
  by_cases h : x ∈ U
  · exact Or.inl (show x ∈ ({d} : Set X) by rw [← heq]; exact ⟨h, hx⟩)
  exact Or.inr ⟨⟨x, Or.inr hx⟩, h, rfl⟩

end TopologyByExample.TorontoSpace
