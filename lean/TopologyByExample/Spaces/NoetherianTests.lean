/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOneTopNoetherian
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Compact Hausdorff tests on the upper-ray ordinal space

The singleton consisting of the endpoint is not open. But every map from
a compact Hausdorff space pulls it back to an open set, by a sequence of
successively stronger lower bounds near any preimage of the endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OmegaOneTopNoetherian

private theorem coe_ne_top (a : OmegaOne) : coe a ≠ ⊤ := WithTop.coe_ne_top

instance : Nontrivial OmegaOneTopNoetherian := ⟨coe ⊥, ⊤, coe_ne_top _⟩

/-- The open sets are upper sets in a linear order. -/
theorem hereditarilyConnected : HereditarilyConnectedSpace OmegaOneTopNoetherian := by
  apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
  intro U hu V hv _
  exact (show IsOpen U from hu).1.total (show IsOpen V from hv).1

private theorem preimage_top {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (f : K → OmegaOneTopNoetherian) (hf : Continuous f) : IsOpen (f ⁻¹' {⊤}) := by
  classical
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change f x = ⊤ at hx
  by_contra hn
  choose L hl hc hs using fun a : OmegaOne ↦ exists_mem_nhds_isClosed_subset
    (((isOpen_Ici_coe a).preimage hf).mem_nhds
      (show coe a ≤ f x by rw [hx]; exact le_top))
  have aux (F : Finset OmegaOne) :
      ∃ z ∈ ⋂ i ∈ F, L i, ∃ a : OmegaOne, f z = coe a := by
    by_contra! h
    apply hn
    refine mem_of_superset ((biInter_finset_mem F).mpr fun i _ ↦ hl i) fun z hz ↦ ?_
    exact (eq_top_or_exists_coe (f z)).resolve_right fun ⟨a, he⟩ ↦ h z hz a he
  choose z hz a he using aux
  choose b hb using fun F ↦ exists_gt (a F)
  let B : ℕ → Finset OmegaOne := fun n ↦ Nat.rec ∅ (fun _ F ↦ insert (b F) F) n
  have hm : Monotone B := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace (map (z ∘ B) atTop)
  have hcl : MapClusterPt y atTop (z ∘ B) := hy
  have hall (n : ℕ) : coe (b (B n)) ≤ f y := by
    apply hs _
    apply (hc _).mem_of_mapClusterPt hcl
    filter_upwards [eventually_ge_atTop (n+1)] with i hi
    exact mem_iInter₂.mp (hz (B i)) _ (hm hi (Finset.mem_insert_self _ _))
  obtain ⟨u, hu, hlt⟩ : ∃ u : OmegaOne, coe u ≤ f y ∧ ∀ n, a (B n) < u := by
    rcases eq_top_or_exists_coe (f y) with hy | ⟨u, hu⟩
    · obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable (countable_range (a ∘ B))
      obtain ⟨u, hu⟩ := exists_gt r
      exact ⟨u, hy.symm ▸ le_top, fun n ↦ lt_of_le_of_lt (hr (mem_range_self n)) hu⟩
    refine ⟨u, hu.ge, fun n ↦ (hb _).trans_le (coe_le_coe.mp ?_)⟩
    exact (hall n).trans hu.le
  obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hcl _
    (((isOpen_Ici_coe u).preimage hf).mem_nhds hu)).exists
  exact (hlt n).not_ge (coe_le_coe.mp ((show coe u ≤ f (z (B n)) from hn).trans (he _).le))

/-- The endpoint singleton passes the tests for openness but is not open. -/
theorem not_k2 : ¬CompactlyGeneratedSpace OmegaOneTopNoetherian := by
  intro _
  have ho := CompactlyGeneratedSpace.isOpen' (s := ({⊤} : Set OmegaOneTopNoetherian))
    (fun _ _ _ _ f hf ↦ preimage_top f hf)
  obtain ⟨a, ha⟩ := ho.2 rfl
  exact coe_ne_top a ha

end TopologyByExample.OmegaOneTopNoetherian
