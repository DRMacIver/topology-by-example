/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchRequests

/-!
# Extent and countable decreasing tests

Constant rows give accumulation points of uncountable sets. For
decreasing closed sets with empty intersection, the common limits
of the projected sets can have only countably many codes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set Filter Topology

variable {M : System}

theorem large_image {S : Set M.Space} (hs : ¬S.Countable) :
    ¬(M.code '' S).Countable :=
  fun h ↦ hs ((M.small_preimage h).mono (subset_preimage_image _ _))

theorem Rich.pair (h : M.Rich) {S : Set M.Space} (hs : ¬S.Countable)
    (c : M.Space → Code) :
    ∃ a t : Code, ∀ b : Bool, ∃ x : ℕ → M.Space,
      (∀ n, x n ∈ S) ∧ (∀ n, M.code (x n) ≠ a) ∧
      Tendsto x atTop (𝓝 (M.point (a, b))) ∧ Tendsto (c ∘ x) atTop (𝓝 t) := by
  refine h.sequences (A := fun _ ↦ S) (fun _ _ _ ↦ Subset.rfl) ?_ c
  simpa only [iInter_const] using
    (show ¬(closure (M.code '' S)).Countable from fun hc ↦ large_image hs (hc.mono subset_closure))

theorem Rich.extent (h : M.Rich) (S : Set M.Space) (hs : ¬S.Countable) :
    ∃ x, AccPt x (𝓟 S) := by
  obtain ⟨a, _, ht⟩ := h.pair hs M.code
  obtain ⟨x, hx, hn, he, -⟩ := ht false
  refine ⟨M.point (a, false), accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨k, hk⟩ := (he.eventually hu).exists
  exact ⟨x k, ⟨hk, hx k⟩, fun e ↦ hn k (congrArg M.code e)⟩

theorem Rich.decreasing (h : M.Rich) {F : ℕ → Set M.Space}
    (ha : Antitone F) (hf : ∀ n, IsClosed (F n)) (he : ⋂ n, F n = ∅) :
    (⋂ n, closure (M.code '' F n)).Countable := by
  by_contra hn
  obtain ⟨a, _, ht⟩ := h.sequences ha hn M.code
  obtain ⟨x, hx, _, hu, -⟩ := ht false
  have hm : M.point (a, false) ∈ ⋂ n, F n :=
    mem_iInter.mpr fun n ↦ (hf n).mem_of_tendsto hu
      ((eventually_ge_atTop n).mono fun k hk ↦ ha hk (hx k))
  exact (notMem_empty _ (he ▸ hm))

end TopologyByExample.TwinPatches.System
