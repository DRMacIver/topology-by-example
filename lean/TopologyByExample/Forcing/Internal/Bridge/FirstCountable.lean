/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Separation
public import Mathlib.Topology.DiscreteSubset

/-!
# First countability and disjoint expansions in the full universe

The chosen open neighbourhoods form a single function on the discrete set.
The cardinal bound on its domain is translated separately, so the expansion
lemma also applies at other cardinal bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Filter Internal Topology TopologicalSpace

variable {α : Type} [TopologicalSpace α] {X : ZFSet.{0}} (c : UniverseCode α X)
  {D : Set α}

/-- The open neighbourhood test for the T₁ axiom. -/
theorem t1_iff : T1 X c.opens ↔ T1Space α := by
  simp only [T1, c.all_iff, ne_eq, c.inj.eq_iff, c.ex_open, c.enc_mem,
    t1Space_iff_exists_open, Pairwise]

/-- Local bases can be made of open sets. -/
theorem firstCountable_iff : FirstCountable univ X c.opens ↔ FirstCountableTopology α := by
  simp only [FirstCountable, c.all_iff, c.ex_family, c.pow.isCountable_iff, c.pow.all_subset_iff,
    c.all_opens, c.pow.ex_subset_iff, c.pow_enc, c.enc_mem, c.subsetCode_subset_iff]
  constructor
  · refine fun h ↦ ⟨fun x ↦ ?_⟩
    obtain ⟨B, ho, hc, hx, hr⟩ := h x
    have := hc.to_subtype
    have hb : (𝓝 x).HasBasis (fun _ : B ↦ True) Subtype.val := by
      rw [hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨V, hv, hvo, hxv⟩ := mem_nhds_iff.mp hU
        obtain ⟨W, hw, hwv⟩ := hr V hvo hxv
        exact ⟨⟨W, hw⟩, trivial, hwv.trans hv⟩
      · rintro ⟨V, _, hv⟩
        exact mem_of_superset ((ho _ V.property).mem_nhds (hx _ V.property)) hv
    exact hb.isCountablyGenerated
  · intro h x
    obtain ⟨b, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
    refine ⟨range b, forall_mem_range.mpr fun n ↦ (ho n).2, countable_range b,
      forall_mem_range.mpr fun n ↦ (ho n).1, fun U hu hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := hb.mem_iff.mp (hu.mem_nhds hx)
    exact ⟨_, mem_range_self n, hn⟩

/-- The condition that each point is isolated in the subspace. -/
theorem discreteIn_iff : DiscreteIn c.opens (c.subsetCode D) ↔ IsDiscrete D := by
  simp only [DiscreteIn, c.all_subset_iff, c.ex_open, c.enc_mem, c.inj.eq_iff,
    isDiscrete_iff_forall_mem_exists_isOpen]
  refine forall_congr' fun x ↦ forall_congr' fun hx ↦ exists_congr fun U ↦
    and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨hu, h⟩
    exact Set.ext fun y ↦ ⟨fun hy ↦ h y hy.2 hy.1, fun he ↦
      (mem_singleton_iff.mp he).symm ▸ (show x ∈ U ∩ D from ⟨hu, hx⟩)⟩
  · intro he
    refine ⟨(show x ∈ U ∩ D from he.symm ▸ mem_singleton _).1, fun y hy hyu ↦ ?_⟩
    exact mem_singleton_iff.mp (he ▸ (show y ∈ U ∩ D from ⟨hyu, hy⟩))

/-- Assignments of pairwise disjoint open neighbourhoods correspond in both directions. -/
theorem disjointExpansion_iff : DisjointExpansion univ X c.opens (c.subsetCode D) ↔
    ∃ U : D → Set α, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
      Pairwise (fun x y ↦ Disjoint (U x) (U y)) := by
  let d := c.restrict D
  have hv (a : D) : d.enc a = c.enc a.val := rfl
  simp only [DisjointExpansion, d.ex_maps c.pow, d.all_iff, d.apply_graph, c.pow_enc,
    c.mem_opens, c.disjoint_iff, ne_eq, d.inj.eq_iff, Pairwise]
  simp only [hv, c.enc_mem]

end TopologyByExample.Forcing.UniverseCode
