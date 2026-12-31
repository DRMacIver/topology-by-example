/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Join

/-!
# Realisation at a successor stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book

variable {hβ : β ∈ aleph2In M.carrier}

/-- An aligned tuple gives matching labels when read at its prefix filters. -/
theorem Aligned.ready (ha : Aligned B e T A K ξ m c p)
    (hg : Realises B e T A K ξ m c (B.index_lt hβ) (earlier p β) G) :
    Ready B e T A K ξ m c β G (column p β) := by
  refine ⟨fun h ↦ by rw [h]; exact ha.sync, fun hpos hb ↦ ?_⟩
  obtain ⟨t, hv⟩ := ha.later β hβ hpos hb
  exact ⟨t, fun i ↦ hv i _ (hg.generic i) (hg.mem i)⟩

/-- At a successor use the full induction hypothesis at its predecessor, including
realisation for elementary submodels other than the one currently in use. -/
theorem Setup.succ (h : Setup B R e T A) (hk : Frame B e T A θ K ξ)
    (hβ : β ∈ aleph2In M.carrier) (ih : ∅ ∈ β → Strong B e T A (B.index_lt hβ)) :
    Weak B e T A K ξ m (B.index_succ hβ) := by
  intro ι hf hn c p hp ha
  have hi := B.index_lt hβ
  have hj := B.index_succ hβ
  have hd (i) := restrict_mem_domain hj hi (subset_insert_self β) (hp i)
  obtain ⟨G, hg, ho⟩ : ∃ G, Realises B e T A K ξ m c hi (earlier p β) G ∧
      (∅ ∈ β → Fresh B T K β G) := by
    by_cases hz : β = ∅
    · subst β
      obtain ⟨G, hg⟩ := h.empty (K := K) (ξ := ξ) (m := m) (c := c) hi
        (p := earlier p ∅) hd
      exact ⟨G, hg, fun h ↦ (ZFSet.mem_irrefl _ h).elim⟩
    have hpos := empty_mem_of_isOrdinal (B.index_ordinal hi) hz
    obtain ⟨G, hg, ho⟩ := ih hpos hk m ι c (earlier p β) hd
      (ha.initial h.names hj hi hpos (subset_insert_self β) hp)
    exact ⟨G, hg, fun _ ↦ ho⟩
  obtain ⟨g, hm, hl⟩ := h.last (hβ := hβ) hk hg.generic hg.agree ho
    (fun hpos ↦ (ih hpos).rows h) (fun i ↦ label_mem hj (hp i) β) (ha.ready (hβ := hβ) hg)
  choose H hH hres hcoord using fun i ↦
    exists_combine hβ (h.stages.good _ hβ) (hg.generic i) (hl.generic i)
  have hj : Joined B hβ G g H := ⟨hH, hres, hcoord⟩
  exact ⟨H, hj.realises h hk hp hg hl hm⟩

end TopologyByExample.Forcing.FreeQSet
