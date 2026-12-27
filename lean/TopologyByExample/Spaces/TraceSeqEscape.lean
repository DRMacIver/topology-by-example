/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqReturns

/-!
# Eventual escape from each analytic copy

A copy visited infinitely often would have the avoided series.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Trials

variable {A : Set ℝ} {x : ℝ} {T : Trials A x} (p : ∀ n, T.Pick n)
  {l : Filter ℕ} {h : Motion}

theorem determined [l.NeBot] (hx : x ∉ A) (hl : l ≤ atTop)
    (he : ∀ᶠ n in l, point p n ∈ h.copy) : h.seriesAt (code T.t) = T.L := by
  obtain ⟨b, v, hb, hv, ht⟩ := in_copy p hl he
  have hv' := same_indices p hx hl hb hv ht
  have hj := tends_first p hl
  have hm : T.t = b := equal_centre (u := fun n ↦ (p n).u) (T.aLim.mono_left hl)
    hj (hv'.mono fun n hn ↦ ⟨(p n).first, hn⟩)
  subst b
  have ha : ∀ᶠ n in l, T.a n = T.t :=
    hv'.mono fun n hn ↦ (p n).check _ (p n).first _ hn
  have hu : ∀ᶠ n in l, First (p n).u T.t (p n).j :=
    ha.mono fun n hn ↦ hn ▸ (p n).first
  have h₁ := tends_code hj hu
  have h₂ : ∀ᶠ n in l, code (p n).u ≠ code T.t :=
    hu.mono fun n hn ↦ sub_ne_zero.mp
      (abs_pos.mp ((half_pos (scale_pos _)).trans_le hn.lower))
  have h₃ : ∀ᶠ n in l, Tuned T.L n (T.g n) (code T.t) (code (p n).u) :=
    ha.mono fun n hn ↦ hn ▸ (p n).tune
  refine recover hl h₁ h₂ h₃ ((T.seriesLim.mono_left hl).congr'
    (ha.mono fun n hn ↦ congrArg (T.g n).seriesAt (congrArg code hn))) ?_
  intro k
  filter_upwards [hv, flip_small h k hj hu hv'] with n hn hh
  rw [hn] at hh
  exact hh

theorem escape (hx : x ∉ A) (h : Motion) : ∀ᶠ n in atTop, point p n ∉ h.copy := by
  by_contra he
  have hf : ∃ᶠ n in atTop, point p n ∈ h.copy := he
  let l := atTop ⊓ 𝓟 {n | point p n ∈ h.copy}
  have : l.NeBot := frequently_mem_iff_neBot.mp hf
  have hl : l ≤ atTop := inf_le_left
  have hm : ∀ᶠ n in l, point p n ∈ h.copy :=
    (eventually_mem_principal _).filter_mono inf_le_right
  have hh := determined p hx hl hm
  have hg : ∀ᶠ n in l, T.g n = h :=
    hm.mono fun n hn ↦ by_contra fun hne ↦ (p n).avoid h hh hne hn
  obtain ⟨m, hm⟩ := hg.exists
  obtain ⟨n, hn, hi⟩ := (hg.and ((eventually_gt_atTop m).filter_mono hl)).exists
  exact hi.ne (T.distinct (hm.trans hn.symm))

end Trials

end TopologyByExample.RankedTrace
