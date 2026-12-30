/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Density
public import TopologyByExample.Theorems.Networks
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Maps of spaces with a countable network

Each visit to a fibre must come from a network member whose
image fails to accumulate on that whole fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

theorem basic_properties (E : Set ℝ) :
    CompactSpace (Space E) ∧ T2Space (Space E) ∧ FirstCountableTopology (Space E) :=
  ⟨inferInstance, inferInstance, inferInstance⟩

variable {E : Set ℝ}

/-- Every map from a space with a countable network meets only
countably many exceptional fibres. No compactness is needed. -/
theorem Thin.network_sites {M : Type*} [TopologicalSpace M] [hM : CountableNetwork M]
    (h : Thin E) {f : M → Space E} (hf : Continuous f) :
    (sites (range f)).Countable := by
  obtain ⟨N, hn, hN⟩ := hM.out
  let S (A : Set M) := sites (f '' A)
  refine (hn.biUnion (fun A _ ↦ h (S A))).mono ?_
  rintro x ⟨_, ⟨m, rfl⟩, hx⟩
  have hn' : ∃ q, Over q x ∧ f m ≠ q := by
    obtain ⟨q, hq, hq'⟩ := hx.exists_value 0 (by simp)
    by_cases he : f m = q
    · obtain ⟨r, hr, hr'⟩ := hx.exists_value 1 (by simp)
      exact ⟨r, hr, fun h ↦ zero_ne_one
        (hq'.symm.trans ((congrArg (z x) (he.symm.trans h)).trans hr'))⟩
    exact ⟨q, hq, he⟩
  obtain ⟨q, hq, hne⟩ := hn'
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (isOpen_compl_singleton.mem_nhds hne)
  obtain ⟨A, ha, hm, hA⟩ := hN m _ (isOpen_interior.preimage hf)
    (mem_interior_iff_mem_nhds.mpr hk)
  refine mem_iUnion₂.mpr ⟨A, ha, ⟨f m, mem_image_of_mem _ hm, hx⟩, fun hi ↦ ?_⟩
  have hsub : f '' A ⊆ K := image_subset_iff.mpr (hA.trans (preimage_mono interior_subset))
  exact hs (closure_minimal hsub hc (hq.forced hi fun _ hy _ ↦ hy)) rfl

/-- In particular this holds for second countable domains. -/
theorem Thin.countable_sites {M : Type*} [TopologicalSpace M]
    [SecondCountableTopology M] (h : Thin E) {f : M → Space E} (hf : Continuous f) :
    (sites (range f)).Countable := by
  have : CountableNetwork M :=
    ⟨_, countable_countableBasis _, (IsKNetwork.of_basis (isBasis_countableBasis _)).network⟩
  exact h.network_sites hf

/-- A subspace of a thin resolution has a countable network if and
only if it is second countable. -/
theorem Thin.network_iff (h : Thin E) (K : Set (Space E)) :
    CountableNetwork K ↔ SecondCountableTopology K := by
  constructor
  · intro hn
    have h' := h.network_sites (continuous_subtypeVal (p := fun p : Space E ↦ p ∈ K))
    rw [Subtype.range_val] at h'
    exact secondCountable_of_sites h'
  intro h'
  exact ⟨_, countable_countableBasis _, (IsKNetwork.of_basis (isBasis_countableBasis _)).network⟩

/-- Detecting second countability by the sites met works for all
subspaces, with no closedness assumption. -/
theorem Thin.sites_iff (h : Thin E) (K : Set (Space E)) :
    (sites K).Countable ↔ SecondCountableTopology K := by
  refine ⟨secondCountable_of_sites, fun _ ↦ ?_⟩
  have hs := h.countable_sites (continuous_subtypeVal (p := fun x : Space E ↦ x ∈ K))
  rwa [Subtype.range_val] at hs

private theorem secondCountable_of_separable_metric (Y : Type*) [TopologicalSpace Y]
    [MetrizableSpace Y] [SeparableSpace Y] : SecondCountableTopology Y := by
  let := TopologicalSpace.metrizableSpaceMetric Y
  exact UniformSpace.secondCountable_of_separable Y

/-- Every metrizable subspace is separable. -/
theorem Thin.sites_metrizable_iff (h : Thin E) (K : Set (Space E)) :
    (sites K).Countable ↔ MetrizableSpace K := by
  rw [h.sites_iff]
  have := h.hereditarilySeparable.out K
  constructor
  · intro ht
    infer_instance
  intro hm
  exact secondCountable_of_separable_metric K

/-- Specialising the countable-sites theorem to the identity gives
failure of second countability. -/
theorem Thin.not_secondCountable (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1)
    (he : ¬E.Countable) : ¬SecondCountableTopology (Space E) := by
  intro hs
  have hc := h.countable_sites (continuous_id (X := Space E))
  apply he
  refine (hc.image Subtype.val).mono ?_
  intro x hx
  obtain ⟨p, hp⟩ := exists_over (⟨x, hx⟩ : E) (hb x hx)
  exact ⟨⟨x, hx⟩, ⟨p, mem_range_self p, hp⟩, rfl⟩

end TopologyByExample.LuzinResolution
