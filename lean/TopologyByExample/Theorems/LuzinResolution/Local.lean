/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Basis
public import TopologyByExample.Theorems.LuzinResolution.Criterion
public import TopologyByExample.Theorems.LuzinResolution.Condensation
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalCountability
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.HomologyPairs
import Mathlib.Tactic.TFAE

/-!
# Weakly contractible neighbourhoods and the semilocal obstruction

Every point has arbitrarily small weakly contractible open
neighbourhoods. A nullhomotopic neighbourhood inclusion exists
precisely at points admitting a second countable neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- For thin sites all maps of spheres contract. -/
theorem Thin.weak (h : Thin E) : LocalHomotopy.WeakContractible (Space E) :=
  ⟨inferInstance, fun _ f ↦ h.null f⟩

/-- The same argument works on a basis of open neighbourhoods. -/
theorem Thin.localWeak (h : Thin E) (p : Space E) {U : Set (Space E)} (hu : U ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 p, IsOpen V ∧ V ⊆ U ∧ LocalHomotopy.WeakContractible V := by
  obtain ⟨V, hv, ho, hs, hn⟩ := neighbourhoods p hu
  exact ⟨V, hv, ho, hs, ⟨⟨p, mem_of_mem_nhds hv⟩⟩, fun _ f ↦ h.null_of_above ho hn f⟩

theorem Thin.simplyConnected (h : Thin E) : SimplyConnectedSpace (Space E) :=
  LocalHomotopy.simplyConnected_of_weak h.weak

theorem Thin.localSimple (h : Thin E) : LocalHomotopy.LocalSimple (Space E) := by
  intro p U hu
  obtain ⟨V, hv, ho, hs, hn⟩ := h.localWeak p hu
  exact ⟨V, hv, ho, hs, LocalHomotopy.simplyConnected_of_weak hn⟩

/-- The topological description of condensation points. -/
theorem Thin.condensation_iff (h : Thin E) (p : Space E) :
    Condensation p ↔ ∀ U ∈ 𝓝 p, ¬SecondCountableTopology U :=
  forall_congr' fun U ↦ forall_congr' fun _ ↦ not_congr (h.sites_iff U)

/-- At each point with a second countable neighbourhood one has a
basis of contractible open neighbourhoods. -/
theorem Thin.local_contractible (h : Thin E) (p : Space E)
    (hp : ∃ U ∈ 𝓝 p, SecondCountableTopology U) {V : Set (Space E)} (hv : V ∈ 𝓝 p) :
    ∃ W ∈ 𝓝 p, IsOpen W ∧ W ⊆ V ∧ ContractibleSpace W := by
  obtain ⟨U, hu, hs⟩ := hp
  obtain ⟨W, hw, ho, hm, hc⟩ := neighbourhoods p (inter_mem hu hv)
  have : SecondCountableTopology W :=
    (IsEmbedding.inclusion (hm.trans inter_subset_left)).secondCountableTopology
  exact ⟨W, hw, ho, hm.trans inter_subset_right, (contractible_iff_id_nullhomotopic W).mpr
    (h.null_of_above ho hc (ContinuousMap.id W))⟩

/-- Having a nullhomotopic neighbourhood inclusion is equivalent
to having a second countable neighbourhood. -/
theorem Thin.local_null_iff (h : Thin E) (p : Space E) :
    (∃ U ∈ 𝓝 p, (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, Space E)).Nullhomotopic) ↔
      ∃ U ∈ 𝓝 p, SecondCountableTopology U := by
  constructor
  · rintro ⟨U, hu, hn⟩
    obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset hu
    have : CompactSpace K := isCompact_iff_compactSpace.mp hc.isCompact
    have hi : (⟨Subtype.val, continuous_subtypeVal⟩ : C(K, Space E)).Nullhomotopic :=
      hn.comp_left (⟨inclusion hsub, (IsEmbedding.inclusion hsub).continuous⟩ : C(K, U))
    have hs := h.countable_of_null hi
    change (sites (range (Subtype.val : K → Space E))).Countable at hs
    rw [Subtype.range_val] at hs
    exact ⟨K, hk, secondCountable_of_sites hs⟩
  rintro ⟨U, hu, hs⟩
  exact ⟨U, hu, h.null _⟩

/-- The four descriptions of the locus of local contractibility. -/
theorem Thin.local_tfae (h : Thin E) (p : Space E) : List.TFAE [
    ∃ U ∈ 𝓝 p, (sites U).Countable,
    ∃ U ∈ 𝓝 p, SecondCountableTopology U,
    ∀ V ∈ 𝓝 p, ∃ W ∈ 𝓝 p, IsOpen W ∧ W ⊆ V ∧ ContractibleSpace W,
    ∃ U ∈ 𝓝 p, (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, Space E)).Nullhomotopic] := by
  tfae_have 1 ↔ 2 := exists_congr fun U ↦ and_congr_right fun _ ↦ h.sites_iff U
  tfae_have 2 → 3 := fun hp _ hv ↦ h.local_contractible p hp hv
  tfae_have 3 → 4 := fun hc ↦ by
    obtain ⟨W, hw, -, -, hW⟩ := hc univ univ_mem
    exact ⟨W, hw, (id_nullhomotopic W).comp_right ⟨Subtype.val, continuous_subtypeVal⟩⟩
  tfae_have 4 → 2 := (h.local_null_iff p).mp
  tfae_finish

theorem Thin.not_locallySecondCountable (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1)
    (he : ¬E.Countable) : ¬LocallySecondCountableSpace (Space E) := by
  intro hl
  obtain ⟨p, _, hp, -, -⟩ := h.two_points hb he
  obtain ⟨U, hu, hs⟩ := hl.out p
  exact (h.condensation_iff p).mp hp U hu hs

theorem Thin.not_semi (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1) (he : ¬E.Countable) :
    ¬LocalHomotopy.SemiContractible (Space E) := by
  intro hl
  exact h.not_locallySecondCountable hb he ⟨fun p ↦ (h.local_null_iff p).mp (hl p)⟩

end TopologyByExample.LuzinResolution
