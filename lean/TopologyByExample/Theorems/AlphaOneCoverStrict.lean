/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeFrechet
public import TopologyByExample.Theorems.CpDevelopable
import all TopologyByExample.Theorems.AlphaTypeThreeFrechet

/-!
# Testing strict Fréchet selection on compact subspaces

At a point of countable type, a sequence of sets approaching the point
by sequences continues to approach it on the traces on a single compact
set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Countably many sequential closures through a point of countable
type have a common compact witness for the corresponding closures. -/
theorem compact_closures {x : X} (h : HasCountableTypeAt x) {A : ℕ → Set X}
    (hs : ∀ n, x ∈ seqClosure (A n)) :
    ∃ (C : Set X) (_ : IsCompact C) (p : C), p.val = x ∧
      ∀ n, p ∈ closure ((Subtype.val : C → X) ⁻¹' A n) := by
  obtain ⟨K, hx, hk, hb⟩ := h
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose L hl hsub hcl using fun n ↦ compact_row (hs n) ((ho n).1.mem_nhds ((ho n).2 hx))
  let C := K ∪ ⋃ n, L n
  have hC : IsCompact C := by
    refine compact_pieces hk hl fun U hU ↦ ?_
    obtain ⟨N, hn⟩ := hh.mem_iff.mp hU
    exact (eventually_ge_atTop N).mono fun n hle ↦ (hsub n).trans ((hh.antitone hle).trans hn)
  refine ⟨C, hC, ⟨x, .inl hx⟩, rfl, fun n ↦ ?_⟩
  rw [closure_subtype, Subtype.image_preimage_val]
  exact closure_mono (inter_subset_inter_left _ ((subset_iUnion L n).trans
    (subset_union_right (s := K)))) (hcl n)

/-- In a compactly coherent space of pointwise countable type, strict
Fréchet selection on every compact subspace suffices. -/
theorem strict_of_pointwise_compact [CompactlyCoherentSpace X] (h : PointwiseCountableType X)
    (hc : ∀ K : Set X, IsCompact K → StrictlyFrechetUrysohn K) :
    StrictlyFrechetUrysohn X := by
  have := frechet_of_pointwise_compact h fun K hk ↦ (hc K hk).frechet
  intro A x hx
  obtain ⟨C, hC, p, he, hp⟩ := compact_closures (h x) (A := A) fun n ↦
    mem_closure_iff_seq_limit.mp (hx n)
  obtain ⟨v, hv, ht⟩ := hc C hC _ p hp
  exact ⟨fun n ↦ (v n).val, hv, he ▸ tendsto_subtype_rng.mp ht⟩

end TopologyByExample.Alpha
