/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPPlan

/-!
# Replacing external negative tests in a cover

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A ι : Type} (U : ι → Set (Space A .sparse))

/-- The cover admits sufficiently many refining cylinders supported on a set of
cardinality at most continuum, allowing one rank cutoff per cylinder. -/
theorem reflected_cylinders (ho : ∀ i, IsOpen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    ∃ M : Set (Label A), #M ≤ 𝔠 ∧ ∀ a, Valid a →
      ∃ r ∈ bounds M, ∃ P ∈ parts M, ∃ N ∈ parts M,
        ↑(rank a) ≤ r ∧ P ⊆ supp a ∧ Disjoint N (supp a) ∧ ∃ i, Refines U r P N i := by
  obtain ⟨M, hm, hcl⟩ := cover_hull U
  refine ⟨M, hm, fun a ha ↦ ?_⟩
  obtain ⟨r, hr, hle, hlt⟩ := pick_bound M a
  obtain ⟨b, _, hb, hv⟩ := truncate ha M
  obtain ⟨i, hi⟩ := hcov (point b hv)
  obtain ⟨K, hk, hpat⟩ := isOpen_iff.mp (ho i) _ hi
  let P := K ∩ supp b
  let N := {d ∈ K | d ∉ supp b ∧ Valid d ∧ ↑(rank d) < r}
  have hp : P ∈ parts M :=
    ⟨hk.mono inter_subset_left, fun _ h ↦ (show _ ∈ supp a ∩ M from hb ▸ h.2).2⟩
  have hpa : P ⊆ supp a := fun _ h ↦ (show _ ∈ supp a ∩ M from hb ▸ h.2).1
  have hn : N.Countable := hk.mono fun _ h ↦ h.1
  have hn' : N ∩ M ∈ parts M := ⟨hn.mono inter_subset_left, inter_subset_right⟩
  have hmiss : Disjoint (N ∩ M) (supp a) := Set.disjoint_left.mpr fun d hd hda ↦
    hd.1.2.1 (hb.symm ▸ (show d ∈ supp a ∩ M from ⟨hda, hd.2⟩))
  have href : Refines U r P N i := by
    intro c hc hcr hpc hnc
    apply hpat
    change Agree (supp c) (supp b) K
    intro d hd
    refine ⟨fun hdc ↦ ?_, fun hdb ↦ hpc ⟨hd, hdb⟩⟩
    by_contra hdb
    obtain ⟨hdc', hvd⟩ := ((valid_iff c).mp hc).1 d hdc
    exact Set.disjoint_left.mp hnc
      ⟨hd, hdb, hvd, (WithTop.coe_lt_coe.mpr hdc').trans_le hcr⟩ hdc
  have hN : N ∩ M ∪ (N \ M) = N := by grind
  by_cases hex : (N \ M).Nonempty
  · obtain ⟨t, ht⟩ := (hn.mono sdiff_subset).exists_eq_range hex
    have ht' (j) : t j ∈ N \ M := ht.symm ▸ mem_range_self j
    have hfamily : t ∈ tuples U r P (N ∩ M) :=
      ⟨fun j ↦ (ht' j).1.2.2, i, by rwa [← ht, hN]⟩
    obtain ⟨u, hu, hsub, hneg⟩ := hcl r hr P hp _ hn' t hfamily (fun j ↦ (ht' j).2)
      a ha hlt
    refine ⟨r, hr, P, hp, (N ∩ M) ∪ range u, ⟨hn'.1.union (countable_range u),
      union_subset hn'.2 hsub⟩, hle, hpa, disjoint_union_left.mpr ⟨hmiss, ?_⟩, hu.2⟩
    exact Set.disjoint_left.mpr fun _ ⟨j, he⟩ ↦ he ▸ hneg j
  rw [not_nonempty_iff_eq_empty.mp hex, union_empty] at hN
  exact ⟨r, hr, P, hp, N ∩ M, hn', hle, hpa, hmiss, i, hN.symm ▸ href⟩

end TopologyByExample.RankedP
