/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Mark
public import TopologyByExample.Forcing.Tracked.OneStep

/-!
# Continuity along the single-mark extensions

For each fixed branch and positive integer, move the new mark to later and
later ordinals. At a limit of these ordinals the new point is determined by
the tests at lower levels and by one prescription at each subsequent split.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a b c d p s x i j : ZFSet.{u}}

/-- The earlier single-mark extensions of `p` with value `i`. -/
def Segment (p d i x : ZFSet.{u}) : Prop :=
  ∃ c ∈ d, dom p ⊆ c ∧ x = mark p c i

/-- Points on which the colour at a node is prescribed near that node. At the
first split of a limit of marks the prescribed colour is the value of the mark.
At a later split it is the continuation colour. -/
def Wing (V : Set ZFSet.{u}) [TransitiveModel V] (a s i x : ZFSet.{u}) : Prop :=
  (i ≠ ∅ ∧ Segment s a i x) ∨
  (i = ∅ ∧ ∃ d ∈ a, ∃ p ∈ branches V, dom p ⊆ d ∧
    ∃ j ∈ ZFSet.omega, j ≠ ∅ ∧ s = mark p d j ∧ Segment p d j x)

/-- Each prescribed colour is used sufficiently near the corresponding node. -/
def Follows (V : Set ZFSet.{u}) [TransitiveModel V] (H a : ZFSet.{u}) : Prop :=
  ∀ b ∈ a, ∀ s ∈ nodes V b, ∀ i ∈ ZFSet.omega, ∃ B ∈ base V H b, s ∈ B ∧
    ∀ x ∈ paths V, Wing V b s i x → x ∈ B → read H b s x = i

/-- Continuity from below of all the single-mark tracks in this projection. -/
def Lines (V : Set ZFSet.{u}) [TransitiveModel V] (H a : ZFSet.{u}) : Prop :=
  ∀ d ∈ aleph1In V, d ≠ ∅ → ∀ p ∈ nodes V d, ∀ i ∈ ZFSet.omega, i ≠ ∅ →
    ∀ B ∈ base V H a, mark p d i ∈ B →
      ∃ e ∈ d, ∀ c ∈ d, e ∈ c → dom p ⊆ c → mark p c i ∈ B

theorem Follows.sub (h : Follows V H a) (hs : b ⊆ a) : Follows V H b :=
  fun c hc ↦ h c (hs hc)

theorem mark_agrees (hc : c ∈ d) (he : b ⊆ c) :
    restrict (mark p d i) b = restrict (mark p c i) b := by
  have hn : c ∉ b := fun h ↦ ZFSet.mem_irrefl _ (he h)
  have hn' : d ∉ b := fun h ↦ ZFSet.mem_asymm hc (he h)
  rw [mark_restrict hn, mark_restrict hn']

theorem wing_at (hb : b ∈ aleph1In V) (hd : d ∈ aleph1In V)
    (hp : p ∈ nodes V d) (hi : i ∈ ZFSet.omega) (hn : i ≠ ∅) (hdb : d ⊆ b) :
    apply (mark p d i) b ∈ ZFSet.omega ∧
      ∀ c ∈ d, dom p ⊆ c →
        Wing V b (restrict (mark p d i) b) (apply (mark p d i) b) (mark p c i) := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases ((ho.mem hd).subset_iff_eq_or_mem (ho.mem hb)).mp hdb with rfl | h
  · rw [mark_value hp, mark_initial hp]
    exact ⟨hi, fun c hc hpc ↦ .inl ⟨hn, c, hc, hpc, rfl⟩⟩
  · have hq : mark p d i ∈ nodes V b :=
      mem_nodes.mpr ⟨mark_branch hp hd hi hn, mark_dom_sub (mem_nodes.mp hp).2 h (ho.mem hb)⟩
    rw [nodes_full hq, apply_eq_empty_of_notMem_dom (fresh hq)]
    exact ⟨ZFSet.omega_zero, fun c hc hpc ↦ .inr
      ⟨rfl, d, h, p, (mem_nodes.mp hp).1, (mem_nodes.mp hp).2, i, hi, hn, rfl, c, hc, hpc, rfl⟩⟩

private theorem lines_step (hb : b ∈ aleph1In V) (h : Splits V H (insert b b))
    (hf : Follows V H (insert b b)) (hl : Lines V H b) : Lines V H (insert b b) := by
  intro d hd hne p hp i hi hn A hA hx
  have ho := isOrdinal_aleph1In (M := V)
  have hm := trans aleph1In_mem hb
  have hbo := ho.mem hb
  have hbo' := ZFSet.isOrdinal_succ hbo
  have hpm := (mem_nodes.mp hp).1
  have hq := mark_branch hp hd hi hn
  have hq' := mem_paths.mpr (mem_branches.mp hq).1
  have hpt (c) (hc : c ∈ d) (hpc : dom p ⊆ c) : mark p c i ∈ paths V :=
    mem_paths.mpr (mem_branches.mp (mark_branch (mem_nodes.mpr ⟨hpm, hpc⟩)
      (mem_aleph1_trans hc hd) hi hn)).1
  rcases hbo.mem_or_subset (ho.mem hd) with hbd | hdb
  · refine ⟨b, hbd, fun c hc hbc hpc ↦ h.agree (insert_mem hm hm) hbo' hq' (hpt c hc hpc)
      (mark_agrees hc ?_) hA hx⟩
    intro z hz
    exact (ZFSet.mem_insert_iff.mp hz).elim (fun he ↦ he ▸ hbc)
      (fun hz' ↦ (ho.mem (mem_aleph1_trans hc hd)).isTransitive.mem_trans hz' hbc)
  obtain ⟨hv, hw⟩ := wing_at hb hd hp hi hn hdb
  obtain ⟨B, hB, hqB, _, -, -, hu⟩ := h.one_step hm hA hx
  have hs := branch_node hq hm
  obtain ⟨C, hC, hsC, hr⟩ := hf b (ZFSet.mem_insert _ _) _ hs _ hv
  have hqC := (h.sub (show b ⊆ insert b b from fun _ hz ↦ ZFSet.mem_insert_of_mem _ hz)).agree
    hm hbo (mem_paths.mpr (nodes_path hs)) hq' (nodes_full hs) hC hsC
  obtain ⟨e, he, ht⟩ := hl d hd hne p hp i hi hn _ (base_inter h.mem hm hB hC)
    (ZFSet.mem_inter.mpr ⟨hqB, hqC⟩)
  refine ⟨e, he, fun c hc hec hpc ↦ ?_⟩
  obtain ⟨hyB, hyC⟩ := ZFSet.mem_inter.mp (ht c hc hec hpc)
  have eq := hr _ (hpt c hc hpc) (hw c hc hpc) hyC
  exact hu _ hyB fun _ _ _ ↦ by rw [eq]

theorem Follows.lines (hf : Follows V H a) (h : Splits V H a)
    (ha : a ∈ V) (hs : a ⊆ aleph1In V) (ho : ZFSet.IsOrdinal a) : Lines V H a := by
  have hw := isOrdinal_aleph1In (M := V)
  have h0 : (∅ : ZFSet.{u}) ⊆ a := fun z hz ↦ (ZFSet.notMem_empty z hz).elim
  refine climb (P := Lines V H) ZFSet.isOrdinal_empty ho h0 ?_ ?_ ?_
  · intro d hd hne p hp i hi hn A hA hx
    refine ⟨_, empty_mem_of_isOrdinal (hw.mem hd) hne, fun c hc _ hpc ↦ ?_⟩
    have hy := mark_branch (mem_nodes.mpr ⟨(mem_nodes.mp hp).1, hpc⟩)
      (mem_aleph1_trans hc hd) hi hn
    exact (h.sub h0).agree (empty_mem V) ZFSet.isOrdinal_empty (base_sub hA hx)
      (mem_paths.mpr (mem_branches.mp hy).1)
      (mark_agrees hc fun _ he ↦ (ZFSet.notMem_empty _ he).elim) hA hx
  · intro b hb _
    have hb' : insert b b ⊆ a := fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
      (fun he ↦ he ▸ hb) (fun hu ↦ ho.isTransitive.mem_trans hu hb)
    exact lines_step (hs hb) (h.sub hb') (hf.sub hb')
  · intro b hb hl _ ih d hd hne p hp i hi hn A hA hx
    have hm : b ∈ V := by
      rcases (hl.1.subset_iff_eq_or_mem ho).mp hb with rfl | hh
      · exact ha
      exact trans ha hh
    obtain ⟨c, hc, hC⟩ := base_limit h.mem hm hl hA
    exact ih c hc (fun _ he ↦ (ZFSet.notMem_empty _ he).elim) d hd hne p hp i hi hn A hC hx

end TopologyByExample.Forcing.Tracked
