/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Partitions
public import Mathlib.Topology.Connected.Basic

/-!
# Minimal closed witnesses to essentiality

If no choice of partitions for a given family misses a compact set, some
compact connected subset already has this property. We keep the closed
pairs fixed during the argument by minimality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {P : Type*} [TopologicalSpace P] [CompactSpace P] [T2Space P]
  {d : ℕ} {K : Set P} {A B : Fin d → Set P}

omit [T2Space P] in
/-- Intersecting a nonempty chain preserves a fixed obstruction. -/
theorem not_avoids_sInter {c : Set (Set P)} (hc : ∀ S ∈ c, IsClosed S ∧ ¬ Avoids S A B)
    (hch : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : ¬ Avoids (⋂₀ c) A B := by
  rintro ⟨U, V, he, hu⟩
  let W := ⋃ i, U i ∪ V i
  have ho : IsOpen W := isOpen_iUnion fun i ↦ (he i).1.union (he i).2.1
  have : Nonempty c := hne.to_subtype
  have hn (s : c) : (s.val \ W).Nonempty := by
    by_contra! h
    exact (hc _ s.property).2 ⟨U, V, he, sdiff_eq_empty.mp h⟩
  have hdir : Directed (· ⊇ ·) (fun s : c ↦ s.val \ W) := by
    intro a b
    rcases hch.total a.property b.property with h | h
    · exact ⟨a, subset_rfl, sdiff_subset_sdiff_left h⟩
    · exact ⟨b, sdiff_subset_sdiff_left h, subset_rfl⟩
  have hcl (s : c) : IsClosed (s.val \ W) := (hc _ s.property).1.sdiff ho
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    _ hdir hn (fun s ↦ (hcl s).isCompact) hcl
  obtain ⟨s, hs⟩ := hne
  exact (mem_iInter.mp hx ⟨s, hs⟩).2 (hu (fun t ht ↦ (mem_iInter.mp hx ⟨t, ht⟩).1))

/-- A compact set failing the partition test contains a nonempty subcontinuum
failing the same test. -/
theorem connected_of_not_thin (hc : IsClosed K) (h : ¬ Thin K d) :
    ∃ L ⊆ K, IsClosed L ∧ IsConnected L ∧ ¬ Thin L d := by
  classical
  unfold Thin at h
  push Not at h
  obtain ⟨A, B, ht, hn⟩ := h
  let S := {M : Set P | IsClosed M ∧ ¬ Avoids M A B}
  obtain ⟨L, hl, hm⟩ := zorn_superset_nonempty S (fun c hs hch hne ↦
    ⟨⋂₀ c, ⟨isClosed_sInter fun _ hi ↦ (hs hi).1,
      not_avoids_sInter (fun _ hi ↦ hs hi) hch hne⟩, fun _ hi ↦ sInter_subset_of_mem hi⟩)
    K ⟨hc, hn⟩
  obtain ⟨hlc, hla⟩ := hm.prop
  have hlt : ¬ Thin L d := fun t ↦ hla (t A B ht)
  refine ⟨L, hl, hlc, ⟨nonempty_of_not_thin hlt, isPreconnected_closed_iff.mpr ?_⟩, hlt⟩
  intro U V hu hv hcov hU hV
  by_contra! he
  have hd : Disjoint (L ∩ U) (L ∩ V) := by
    apply disjoint_left.mpr
    exact fun x hx hy ↦ notMem_empty x (he ▸ (show x ∈ L ∩ (U ∩ V) from ⟨hx.1, hx.2, hy.2⟩))
  have ha : Avoids (L ∩ U) A B := by
    by_contra h
    obtain ⟨x, hx⟩ := hV
    exact disjoint_left.mp hd (hm.2 ⟨hlc.inter hu, h⟩ inter_subset_left hx.1) hx
  have hb : Avoids (L ∩ V) A B := by
    by_contra h
    obtain ⟨x, hx⟩ := hU
    exact disjoint_left.mp hd hx (hm.2 ⟨hlc.inter hv, h⟩ inter_subset_left hx.1)
  apply hla
  exact (ha.union hb (hlc.inter hu) (hlc.inter hv) hd).mono
    (fun _ hx ↦ (hcov hx).imp (fun hu ↦ ⟨hx, hu⟩) (fun hv ↦ ⟨hx, hv⟩))

end TopologyByExample.NFoldCells
