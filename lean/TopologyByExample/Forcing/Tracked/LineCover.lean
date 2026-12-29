/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.AvoidingLine

/-!
# Clopen covers of bounded segments of an avoiding line

At the last point pick a basic clopen set disjoint from the prescribed
closed set. By continuity this covers a final segment. Induction on the
last point supplies a clopen set for the rest.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H G p a i c B W : ZFSet.{u}}

private theorem clopen_union (h : Splits V H (aleph1In V))
    (hw : (space V H).Clopen W) (hb : B ∈ base V H (aleph1In V)) :
    (space V H).Clopen (W ∪ B) := by
  have hc := h.clopen hb
  refine ⟨⟨fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hw.1.1 h) (fun h ↦ hc.1.1 h),
    fun x hx hh ↦ ?_⟩, ⟨fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1, fun x hx hh ↦ ?_⟩⟩
  · by_cases hxB : x ∈ B
    · exact ZFSet.mem_union.mpr (.inr hxB)
    obtain ⟨C, hC, hxc, hcb⟩ := base_compl h.mem aleph1In_mem hb hx hxB
    refine ZFSet.mem_union.mpr (.inl (hw.1.2 _ hx ?_))
    intro A hA hxa
    obtain ⟨y, hy, hey⟩ := hh _ (base_inter h.mem aleph1In_mem hA hC)
      (ZFSet.mem_inter.mpr ⟨hxa, hxc⟩)
    obtain ⟨hya, hyc⟩ := ZFSet.mem_inter.mp hey
    exact ⟨_, (ZFSet.mem_union.mp hy).resolve_right (hcb y hyc), hya⟩
  · have hmiss (D) (hd : (space V H).Clopen D) (hs : D ⊆ W ∪ B) : x ∉ D := by
      refine (ZFSet.mem_sdiff.mp (hd.2.2 _ hx ?_)).2
      intro A hA hxa
      obtain ⟨y, hy, hya⟩ := hh A hA hxa
      obtain ⟨hy', hn⟩ := ZFSet.mem_sdiff.mp hy
      exact ⟨y, ZFSet.mem_sdiff.mpr ⟨hy', fun h ↦ hn (hs h)⟩, hya⟩
    exact ZFSet.mem_sdiff.mpr ⟨hx, fun hm ↦ (ZFSet.mem_union.mp hm).elim
      (hmiss W hw fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
      (hmiss B hc fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

theorem Avoids.branch (ht : Avoids V G p a i) (hc : c ∈ aleph1In V) (hac : a ⊆ c) :
    mark p c i ∈ branches V :=
  mark_branch (nodes_mono hac ht.node) hc ht.value ht.pos

private theorem Avoids.neighbourhood (ht : Avoids V G p a i)
    (hg : (space V H).Closed G) (hc : c ∈ aleph1In V) (hac : a ⊆ c) :
    ∃ B ∈ base V H (aleph1In V), mark p c i ∈ B ∧ ∀ x ∈ B, x ∉ G := by
  have hx := mem_paths.mpr (mem_branches.mp (ht.branch hc hac)).1
  have hn : ¬ (space V H).Adh G (mark p c i) := fun he ↦ ht.disjoint c hc hac (hg.2 _ hx he)
  unfold Space.Adh at hn
  push Not at hn
  obtain ⟨B, hB, hxB, h'⟩ := hn
  exact ⟨B, hB, hxB, fun x hxb hxg ↦ h' x hxg hxb⟩

/-- One clopen set disjoint from `G` contains all the marks from the
starting height to a given countable height, as well as the starting point. -/
theorem Avoids.cover (ht : Avoids V G p a i) (hl : Lines V H (aleph1In V))
    (h : Splits V H (aleph1In V)) (hg : (space V H).Closed G)
    (d) (hd : d ∈ aleph1In V) :
    ∃ W ∈ V, (space V H).Clopen W ∧ (∀ x ∈ W, x ∉ G) ∧ mark p a i ∈ W ∧
      ∀ c ∈ insert d d, a ⊆ c → mark p c i ∈ W := by
  have hm := base_mem h.mem aleph1In_mem
  have hoa := isOrdinal_aleph1In.mem ht.height
  induction d using ZFSet.inductionOn with
  | _ d ih =>
    have ho := isOrdinal_aleph1In.mem hd
    by_cases had : a ∈ d
    · have hs := ho.subset_of_mem had
      obtain ⟨B, hb, hxb, hb'⟩ := ht.neighbourhood hg hd hs
      obtain ⟨e, he, htail⟩ := hl d hd (fun h ↦ ZFSet.notMem_empty _ (h ▸ had))
        p (nodes_mono hs ht.node) i ht.value ht.pos B hb hxb
      obtain ⟨W, hw, hw', hwg, hwx, hstart⟩ := ih e he (mem_aleph1_trans he hd)
      refine ⟨W ∪ B, union_mem hw (trans hm hb), clopen_union h hw' hb,
        fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hwg x) (hb' x),
        ZFSet.mem_union.mpr (.inl hwx), fun c hc hac ↦ ZFSet.mem_union.mpr ?_⟩
      rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
      · exact .inr hxb
      rcases (ho.mem he).mem_trichotomous (ho.mem hc) with hec | rfl | hce
      · exact .inr (htail c hc hec (mem_nodes.mp (nodes_mono hac ht.node)).2)
      · exact .inl (hstart _ (ZFSet.mem_insert _ _) hac)
      exact .inl (hstart _ (ZFSet.mem_insert_of_mem _ hce) hac)
    obtain ⟨B, hb, hxb, hb'⟩ := ht.neighbourhood hg ht.height (fun _ h ↦ h)
    refine ⟨B, trans hm hb, h.clopen hb, hb', hxb, fun c hc hac ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
    · obtain rfl := ((hoa.subset_iff_eq_or_mem ho).mp hac).resolve_right had
      exact hxb
    exact (had (hoa.mem_of_subset_of_mem ho hac hc)).elim

end TopologyByExample.Forcing.Tracked
