/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SineLoop
import Mathlib.Tactic

/-!
# The subcontinua of the sine loop

The subcontinua of the sine loop are the parts `seg c d` of the bar, the arcs `ray a b` of the open
ray, the unions of a part of the bar which contains the middle point with an arc of the ray which
begins there, and the unions of the bar with an initial and a final part of the ray.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

/-- The points whose parameters lie in an interval. -/
@[expose] public def ray (a b : ℝ) : Set Loop := {x | ∃ β ∈ Icc a b, At β x}

/-- The points of the bar whose heights lie in an interval. -/
@[expose] public def seg (c d : ℝ) : Set Loop := {x | At 1 x ∧ height x ∈ Icc c d}

public theorem isClosed_ray (a b : ℝ) : IsClosed (ray a b) := by
  have h1 : IsCompact ({p : ℝ × Loop | At p.1 p.2} ∩ Icc a b ×ˢ univ) :=
    (isCompact_Icc.prod isCompact_univ).inter_left isClosed_at
  convert! (h1.image continuous_snd).isClosed using 1
  ext x
  exact ⟨fun ⟨β, h, h'⟩ ↦ ⟨(β, x), ⟨h', h, mem_univ _⟩, rfl⟩,
    fun ⟨⟨β, y⟩, ⟨h', h, _⟩, hy⟩ ↦ ⟨β, h, hy ▸ h'⟩⟩

theorem isClosed_at_one : IsClosed {x : Loop | At 1 x} :=
  isClosed_at.preimage (f := fun x : Loop ↦ ((1 : ℝ), x)) (by fun_prop)

public theorem isClosed_seg (c d : ℝ) : IsClosed (seg c d) :=
  isClosed_at_one.inter (isClosed_Icc.preimage continuous_height)

public theorem eq_of_height {x y : Loop} (hx : At 1 x) (hy : At 1 y) (h : height x = height y) :
    x = y := by
  rw [(at_one_iff x).1 hx, (at_one_iff y).1 hy, h]

public theorem mem_ray {a b β : ℝ} (hβ : β ∈ Ico (0 : ℝ) 1) (h : β ∈ Icc a b) :
    phi β ∈ ray a b := ⟨β, h, (at_iff hβ _).2 rfl⟩

public theorem bar_mem_seg {c d s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) (h : s ∈ Icc c d) :
    bar s ∈ seg c d := ⟨at_one_bar s, by rwa [height_bar hs]⟩

public theorem phi_mem_ray_iff {a b β : ℝ} (hβ : β ∈ Ioo (0 : ℝ) 1) :
    phi β ∈ ray a b ↔ β ∈ Icc a b := by
  refine ⟨fun ⟨γ, h, h'⟩ ↦ ?_, mem_ray ⟨hβ.1.le, hβ.2⟩⟩
  rwa [((at_iff ⟨hβ.1.le, hβ.2⟩ _).2 rfl).eq h' hβ.1 hβ.2] at h

public theorem not_at_one {β : ℝ} (hβ : β ∈ Ioo (0 : ℝ) 1) : ¬ At 1 (phi β) := fun h ↦
  hβ.2.ne (((at_iff ⟨hβ.1.le, hβ.2⟩ _).2 rfl).eq h hβ.1 hβ.2).symm

public theorem seg_eq {c d : ℝ} (hc : -1 ≤ c) (hd : d ≤ 1) : seg c d = bar '' Icc c d := by
  ext x
  constructor
  · rintro ⟨h, h'⟩
    exact ⟨_, h', ((at_one_iff x).1 h).symm⟩
  · rintro ⟨s, hs, rfl⟩
    exact bar_mem_seg ⟨hc.trans hs.1, hs.2.trans hd⟩ hs

public theorem ray_eq {a b : ℝ} (ha : 0 ≤ a) (hb : b < 1) : ray a b = phi '' Icc a b := by
  ext x
  constructor
  · rintro ⟨β, h, h'⟩
    exact ⟨β, h, ((at_iff ⟨ha.trans h.1, h.2.trans_lt hb⟩ x).1 h').symm⟩
  · rintro ⟨β, hβ, rfl⟩
    exact mem_ray ⟨ha.trans hβ.1, hβ.2.trans_lt hb⟩ hβ

/-- The points of the bar are limits of the ray. -/
public theorem exists_phi_mem {O : Set Loop} (hO : IsOpen O) {x : Loop} (hx : At 1 x) (hxO : x ∈ O)
    {a : ℝ} (ha : a < 1) : ∃ β ∈ Ioo (max 0 a) 1, phi β ∈ O := by
  have h1 := height_mem x
  obtain ⟨a', ha', h0, h2⟩ := exists_late (c := height x) (d := height x) hO fun s hs ↦ by
    rw [le_antisymm hs.2 hs.1, ← (at_one_iff x).1 hx]
    exact hxO
  obtain ⟨u, v, hau, hu0, huv, hv, hu, -, -, -⟩ := exists_sweep
    (max_lt ha ha') h1.1 le_rfl h1.2
  exact ⟨u, ⟨max_lt hu0 ((le_max_left _ _).trans_lt hau), huv.trans_lt hv⟩,
    h2 u ⟨(le_max_right _ _).trans_lt hau, huv.trans_lt hv⟩ (hu ▸ ⟨le_rfl, le_rfl⟩)⟩

public theorem isConnected_seg {c d : ℝ} (hc : -1 ≤ c) (hcd : c ≤ d) (hd : d ≤ 1) :
    IsConnected (seg c d) := by
  rw [seg_eq hc hd]
  exact (isConnected_Icc hcd).image _ continuous_bar.continuousOn

public theorem isConnected_ray {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
    IsConnected (ray a b) := by
  rcases hb.lt_or_eq with hb | rfl
  · rw [ray_eq ha hb]
    exact (isConnected_Icc hab).image _ (continuousOn_phi.mono fun β h ↦ h.2.trans_lt hb)
  rcases hab.lt_or_eq with hab | rfl
  · refine IsConnected.subset_closure (s := phi '' Ico a 1) ((isConnected_Ico hab).image _
      (continuousOn_phi.mono fun β h ↦ h.2)) ?_ ?_
    · rintro _ ⟨β, h, rfl⟩
      exact mem_ray ⟨ha.trans h.1, h.2⟩ ⟨h.1, h.2.le⟩
    · rintro x ⟨β, h, h'⟩
      rcases h.2.lt_or_eq with h1 | rfl
      · rw [(at_iff ⟨ha.trans h.1, h1⟩ x).1 h']
        exact subset_closure ⟨β, ⟨h.1, h1⟩, rfl⟩
      · refine mem_closure_iff.2 fun O hO hxO ↦ ?_
        obtain ⟨β, hβ, h2⟩ := exists_phi_mem hO h' hxO hab
        exact ⟨_, h2, β, ⟨((le_max_right _ _).trans_lt hβ.1).le, hβ.2⟩, rfl⟩
  · convert! isConnected_seg (c := -1) (d := 1) le_rfl (by norm_num) le_rfl using 1
    ext x
    exact ⟨fun ⟨β, h, h'⟩ ↦ ⟨le_antisymm h.1 h.2 ▸ h', height_mem x⟩,
      fun h ↦ ⟨1, ⟨le_rfl, le_rfl⟩, h.1⟩⟩

/-- A connected set which avoids two points of the ray and meets the arc between them is contained
in this arc. -/
public theorem trap {K : Set Loop} (hK : IsPreconnected K) {u v β : ℝ} (hu : 0 ≤ u) (hv : v < 1)
    (huK : phi u ∉ K) (hvK : phi v ∉ K) (hβ : β ∈ Ioo u v) (hβK : phi β ∈ K) :
    ∀ x ∈ K, ∃ γ ∈ Ioo u v, x = phi γ := by
  have h1 : K ⊆ {x : Loop | ∃ γ ∈ Ioo u v, x = phi γ} ∪ (ray u v)ᶜ := by
    intro x hx
    by_cases h : x ∈ ray u v
    · obtain ⟨γ, h2, h3⟩ := h
      have h4 : x = phi γ := (at_iff ⟨hu.trans h2.1, h2.2.trans_lt hv⟩ x).1 h3
      refine Or.inl ⟨γ, ⟨h2.1.lt_of_ne ?_, h2.2.lt_of_ne ?_⟩, h4⟩
      · rintro rfl
        exact huK (h4 ▸ hx)
      · rintro rfl
        exact hvK (h4 ▸ hx)
    · exact Or.inr h
  refine hK.subset_left_of_subset_union (isOpen_ray hu hv.le) (isClosed_ray u v).isOpen_compl ?_ h1
    ⟨phi β, hβK, β, hβ, rfl⟩
  rw [disjoint_compl_right_iff_subset]
  rintro _ ⟨γ, hγ, rfl⟩
  exact mem_ray ⟨hu.trans hγ.1.le, hγ.2.trans hv⟩ ⟨hγ.1.le, hγ.2.le⟩

end TopologyByExample.OpenProblems.Resolved.SineLoop
