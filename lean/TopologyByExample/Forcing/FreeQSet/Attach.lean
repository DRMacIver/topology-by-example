/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Last

/-!
# Attaching a column of matching conditions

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

variable {hβ : β ∈ aleph2In M.carrier} {x : ι → ZFSet.{u}}

/-- All earlier filters can be strengthened so that the tuple of labels has a
common visible part forced at this coordinate, if it is a coordinate to be matched. -/
private theorem Ready.decisions (hr : Ready B e T A K ξ m c β G x)
    (h : Setup B R e T A) (hk : Frame B e T A θ K ξ)
    (hg : ∀ i, IsGeneric (B.poset (B.index_lt hβ)) (G i))
    (hx : ∀ i, x i ∈ aleph1In M.carrier) (hq : ∀ i, q i ∈ G i) :
    ∃ t, ∀ i, ∃ a ∈ G i, (B.poset (B.index_lt hβ)).Le a (q i) ∧
      (∅ ∈ β → β ∈ K → Shows B T A (K ∩ aleph1In M.carrier) hβ a (x i) t) := by
  by_cases hb : ∅ ∈ β ∧ β ∈ K
  · obtain ⟨t, ht⟩ := hr.2 hb.1 hb.2
    refine ⟨t, fun i ↦ ?_⟩
    obtain ⟨v, hv, hs⟩ := h.names.stable hβ hb.1 (h.stages.good _ hβ) (hg i)
      (inter_mem hk.internal aleph1In_mem) (hx i) (ht i)
    obtain ⟨a, ha, ha₁, ha₂⟩ := (hg i).directed (hq i) hv
    exact ⟨a, ha, ha₁, fun _ _ ↦ hs.mono ha₂⟩
  exact ⟨∅, fun i ↦ ⟨_, hq i, .refl ((hg i).subset (hq i)),
    fun hpos hk ↦ (hb ⟨hpos, hk⟩).elim⟩⟩

/-- Attach the labels after taking an aligned refinement in the prefix. -/
theorem Ready.attach (hr : Ready B e T A K ξ m c β G x)
    (h : Setup B R e T A) (hk : Frame B e T A θ K ξ)
    (hg : Realises B e T A K ξ m c (B.index_lt hβ) p G)
    (hx : ∀ i, x i ∈ aleph1In M.carrier) (hq : ∀ i, q i ∈ G i) :
    ∃ y, (∀ i, y i ∈ G i) ∧ (∀ i, (B.poset (B.index_lt hβ)).Le (y i) (q i)) ∧
      Aligned B e T A K ξ m c (append y β x) := by
  obtain ⟨t, ht⟩ := hr.decisions (hβ := hβ) h hk hg.generic hx hq
  choose a ha hl hv using ht
  obtain ⟨y, hy, hle, hal⟩ := hg.cofinal a ha
  have hm i := (hg.generic i).subset (hy i)
  have hs (hpos : ∅ ∈ β) (hb : β ∈ K) :=
    fun i ↦ (hv i hpos hb).mono (hle i)
  refine ⟨y, hy, fun i ↦ (B.poset (B.index_lt hβ)).le_trans (hle i) (hl i), ?_⟩
  by_cases hz : β = ∅
  · subst β
    refine ⟨?_, hal.later.attach h.names hβ hm hx fun ht ↦ (ZFSet.mem_irrefl _ ht).elim⟩
    rw [column_append B hβ hm hx]
    exact hr.1 rfl
  have hpos := empty_mem_of_isOrdinal (B.index_ordinal (B.index_lt hβ)) hz
  exact hal.attach h.names hβ hpos hm hx fun hb ↦ ⟨_, hs hpos hb⟩

/-- Appending a label already below the old top label gives an extension once
the prefix has forced the comparison. -/
theorem can_append {H : Set ZFSet.{u}} (hh : IsGeneric (B.poset (B.index_lt hβ)) H)
    {b a : ZFSet.{u}} (ha : a ∈ fsDomain M.carrier (insert β β)) (hp : restrict a β ∈ H)
    (hb : b ∈ aleph1In M.carrier) (hl : ZFSet.pair b (apply a β) ∈ B.rel hβ H) :
    ∃ u ∈ H, ∀ v, (B.poset (B.index_lt hβ)).Le v u →
      (B.poset (B.index_succ hβ)).Le (insert (ZFSet.pair β b) v) a := by
  let P := B.poset (B.index_lt hβ)
  obtain ⟨u, hu, hf⟩ := exists_forces_rel hβ hh hl
  obtain ⟨z, hz, hz₁, hz₂⟩ := hh.directed hu hp
  refine ⟨z, hz, fun v hv ↦ insert_le hβ hv.mem_left hb ha (P.le_trans hv hz₂) ?_⟩
  exact fun _ _ ↦ fsNameMem_of_le (fun _ _ _ h h' ↦ P.le_trans h h') (P.le_trans hv hz₁) hf

end TopologyByExample.Forcing.FreeQSet
