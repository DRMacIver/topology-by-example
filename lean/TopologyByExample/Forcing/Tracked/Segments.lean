/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Lines

/-!
# Closed initial tracks at a projection

A track including its endpoint can be separated from any distinct projected
point. Indeed a neighbourhood at the endpoint takes care of a final interval
of the track, leaving just a shorter initial track.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a b c d p s x i : ZFSet.{u}}

private theorem avoid_track (ha : a ∈ aleph1In V) (h : Splits V H a)
    (hl : Lines V H a) (hx : x ∈ paths V) (hp : p ∈ branches V)
    (hi : i ∈ ZFSet.omega) (hn : i ≠ ∅) (hd : d ∈ aleph1In V)
    (he : ∀ c ∈ insert d d, dom p ⊆ c → restrict (mark p c i) a ≠ restrict x a) :
    ∃ B ∈ base V H a, x ∈ B ∧ ∀ c ∈ insert d d, dom p ⊆ c → mark p c i ∉ B := by
  have ho := isOrdinal_aleph1In (M := V)
  have hm := trans aleph1In_mem ha
  induction d using ZFSet.inductionOn with
  | _ d ih =>
    have hdo := ho.mem hd
    by_cases hpd : dom p ⊆ d
    · have hp' := mem_nodes.mpr ⟨hp, hpd⟩
      have hy := mem_paths.mpr (mem_branches.mp (mark_branch hp' hd hi hn)).1
      obtain ⟨C, hc, hyC, hxC⟩ :=
        h.separate hm (ho.mem ha) hy hx (he d (ZFSet.mem_insert _ _) hpd)
      obtain ⟨B, hb, hxB, hbc⟩ := base_compl h.mem hm hc hx hxC
      have hyB : mark p d i ∉ B := fun h' ↦ hbc _ h' hyC
      by_cases h0 : d = ∅
      · refine ⟨B, hb, hxB, fun c hcd _ ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hcd with rfl | h'
        · exact hyB
        exact (ZFSet.notMem_empty _ (h0 ▸ h')).elim
      obtain ⟨e, hed, ht⟩ := hl d hd h0 p hp' i hi hn _ hc hyC
      have hsub : insert e e ⊆ d := fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
        (fun eq ↦ eq ▸ hed) (fun h' ↦ hdo.isTransitive.mem_trans h' hed)
      obtain ⟨D, hd', hxD, hu⟩ := ih e hed (mem_aleph1_trans hed hd)
        (fun c h' ↦ he c (ZFSet.mem_insert_of_mem _ (hsub h')))
      refine ⟨_, base_inter h.mem hm hb hd', ZFSet.mem_inter.mpr ⟨hxB, hxD⟩, ?_⟩
      intro c hcd hpc hy'
      obtain ⟨hyb, hyd⟩ := ZFSet.mem_inter.mp hy'
      rcases ZFSet.mem_insert_iff.mp hcd with rfl | h'
      · exact hyB hyb
      rcases (hdo.mem hed).mem_or_subset (hdo.mem h') with hec | hce
      · exact hbc _ hyb (ht c h' hec hpc)
      exact hu c (ZFSet.mem_insert_iff.mpr
        (((hdo.mem h').subset_iff_eq_or_mem (hdo.mem hed)).mp hce)) hpc hyd
    · refine ⟨_, base_top h.mem hm, hx, fun c hcd hpc ↦ ?_⟩
      have hs := ((ZFSet.isOrdinal_succ hdo |>.mem hcd).subset_iff_eq_or_mem hdo).mpr
        (ZFSet.mem_insert_iff.mp hcd)
      exact (hpd (fun _ hz ↦ hs (hpc hz))).elim

/-- In the puncture the track without its endpoint is closed in projection. -/
theorem segment_closed (ha : a ∈ aleph1In V) (h : Splits V H a)
    (hl : Lines V H a) (hx : x ∈ paths V) (hp : p ∈ branches V)
    (hi : i ∈ ZFSet.omega) (hn : i ≠ ∅) (hd : d ∈ aleph1In V) (hs : d ⊆ a)
    (he : restrict (mark p d i) a ≠ restrict x a)
    (hit : ∀ B ∈ base V H a, x ∈ B → ∃ y, Segment p d i y ∧ y ∈ B) :
    Segment p d i (restrict x a) := by
  by_contra hh
  have hne : ∀ c ∈ insert d d, dom p ⊆ c → restrict (mark p c i) a ≠ restrict x a := by
    intro c hcd hpc eq
    rcases ZFSet.mem_insert_iff.mp hcd with rfl | hc
    · exact he eq
    rw [mark_full (mem_nodes.mpr ⟨hp, hpc⟩) (hs hc) (isOrdinal_aleph1In.mem ha)] at eq
    exact hh ⟨c, hc, hpc, eq.symm⟩
  obtain ⟨B, hb, hxb, hu⟩ := avoid_track ha h hl hx hp hi hn hd hne
  obtain ⟨_, ⟨c, hc, hpc, rfl⟩, hm⟩ := hit B hb hxb
  exact hu c (ZFSet.mem_insert_of_mem _ hc) hpc hm

theorem Segment.node (ha : a ∈ aleph1In V) (hs : d ⊆ a) (hp : p ∈ branches V)
    (hi : i ∈ ZFSet.omega) (hn : i ≠ ∅) (h : Segment p d i x) : x ∈ nodes V a := by
  obtain ⟨c, hc, hpc, rfl⟩ := h
  exact mem_nodes.mpr ⟨mark_branch (mem_nodes.mpr ⟨hp, hpc⟩)
    (mem_aleph1_trans (hs hc) ha) hi hn, mark_dom_sub hpc (hs hc) (isOrdinal_aleph1In.mem ha)⟩

variable {j : ZFSet.{u}}

theorem Wing.node (ha : a ∈ aleph1In V) (hs : s ∈ nodes V a)
    (hi : i ∈ ZFSet.omega) (h : Wing V a s i x) : x ∈ nodes V a := by
  rcases h with ⟨hn, he⟩ | ⟨-, d, hd, p, hp, -, j, hj, hn, -, he⟩
  · exact he.node ha subset_rfl (mem_nodes.mp hs).1 hi hn
  exact he.node ha ((isOrdinal_aleph1In.mem ha).subset_of_mem hd) hp hj hn

theorem Wing.ne (hs : s ∈ nodes V a) (h : Wing V a s i x) : x ≠ s := by
  rcases h with ⟨-, c, _, hsc, rfl⟩ | ⟨-, d, _, p, hp, hpd, j, _, _, rfl, c, hc, hpc, rfl⟩
  · exact mark_neq (mem_nodes.mpr ⟨(mem_nodes.mp hs).1, hsc⟩)
  · intro e
    have he : d ∈ dom (mark p c j) := by rw [e, mark_dom]; exact ZFSet.mem_insert _ _
    rw [mark_dom] at he
    rcases ZFSet.mem_insert_iff.mp he with rfl | he'
    · exact ZFSet.mem_irrefl _ hc
    exact ZFSet.mem_asymm hc (hpc he')

private theorem no_mixing (ha : a ∈ aleph1In V) (hs : s ∈ nodes V a)
    (h : Segment s a i x) (h' : Wing V a s ∅ x) : False := by
  obtain ⟨c, hc, hsc, rfl⟩ := h
  rcases h' with ⟨he, -⟩ | ⟨-, d, hd, p, hp, hpd, k, _, _, he, b, hb, hpb, eq⟩
  · exact he rfl
  have hm := mark_inj (mem_nodes.mpr ⟨(mem_nodes.mp hs).1, hsc⟩)
    (mem_nodes.mpr ⟨hp, hpb⟩) (mem_aleph1_trans hc ha)
    (mem_aleph1_trans hb (mem_aleph1_trans hd ha)) eq
  exact mark_neq (mem_nodes.mpr ⟨hp, hpd⟩) (he.symm.trans hm.1)

theorem Wing.unique (ha : a ∈ aleph1In V) (hs : s ∈ nodes V a)
    (h : Wing V a s i x) (h' : Wing V a s j x) : i = j := by
  by_cases hi : i = ∅
  · subst i
    rcases h' with ⟨_, h''⟩ | ⟨hj, _⟩
    exacts [(no_mixing ha hs h'' h).elim, hj.symm]
  have hw := (h.resolve_right fun he ↦ hi he.1).2
  rcases h' with ⟨_, d, hd, hsd, e⟩ | ⟨rfl, hrest⟩
  · obtain ⟨c, hc, hsc, rfl⟩ := hw
    have hb := (mem_nodes.mp hs).1
    exact (mark_inj (mem_nodes.mpr ⟨hb, hsc⟩) (mem_nodes.mpr ⟨hb, hsd⟩)
      (mem_aleph1_trans hc ha) (mem_aleph1_trans hd ha) e).2.2
  exact (no_mixing ha hs hw (.inr ⟨rfl, hrest⟩)).elim

theorem wing_closed (ha : a ∈ aleph1In V) (h : Splits V H a) (hl : Lines V H a)
    (hs : s ∈ nodes V a) (hi : i ∈ ZFSet.omega) (hx : x ∈ paths V)
    (hne : restrict x a ≠ s)
    (hit : ∀ B ∈ base V H a, x ∈ B → ∃ y, Wing V a s i y ∧ y ∈ B) :
    Wing V a s i (restrict x a) := by
  by_cases hn : i = ∅
  · subst i
    obtain ⟨y, hy, -⟩ := hit _ (base_top h.mem (trans aleph1In_mem ha)) hx
    obtain ⟨-, d, hd, p, hp, hpd, j, hj, hj', he, -⟩ :=
      hy.resolve_left fun e ↦ e.1 rfl
    have hda := (isOrdinal_aleph1In.mem ha).subset_of_mem hd
    have hd' := mem_aleph1_trans hd ha
    refine .inr ⟨rfl, d, hd, p, hp, hpd, j, hj, hj', he,
      segment_closed ha h hl hx hp hj hj' hd' hda ?_ ?_⟩
    · rw [← he, nodes_full hs]
      exact hne.symm
    · intro B hb hxb
      obtain ⟨z, hz, hm⟩ := hit B hb hxb
      obtain ⟨-, e, he', q, hq, hqe, k, -, -, hq', hu⟩ := hz.resolve_left fun e ↦ e.1 rfl
      obtain ⟨rfl, rfl, rfl⟩ := mark_inj (mem_nodes.mpr ⟨hp, hpd⟩) (mem_nodes.mpr ⟨hq, hqe⟩)
        hd' (mem_aleph1_trans he' ha) (he.symm.trans hq')
      exact ⟨z, hu, hm⟩
  · refine .inl ⟨hn, segment_closed ha h hl hx (mem_nodes.mp hs).1 hi hn ha subset_rfl ?_ ?_⟩
    · rw [mark_initial hs]
      exact hne.symm
    · intro B hb hxb
      obtain ⟨z, hz, hm⟩ := hit B hb hxb
      exact ⟨z, (hz.resolve_right fun e ↦ hn e.1).2, hm⟩

end TopologyByExample.Forcing.Tracked
