/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Open
public import TopologyByExample.Spaces.ArcFibres.Connected

/-!
# A continuum crossing levels contains every level it meets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open SequentialInverseLimit

variable {K : Set Space}

theorem contains_inner (hk : IsCompact K) (hp : IsPreconnected K)
    {a b : Space} (ha : a ∈ K) (hb : b ∈ K) {x : Space}
    (ha' : height a < height x) (hb' : height x < height b) : x ∈ K := by
  apply (mem_compact_iff_projections (X := fun _ ↦ I) bond hk x).mpr
  intro k
  obtain ⟨n, hn, hl, hr⟩ := ((eventually_ge_atTop k).and
    (((tendsto_height a).eventually_lt (tendsto_height x) ha').and
      ((tendsto_height x).eventually_lt (tendsto_height b) hb'))).exists
  have h : coord n x ∈ coord n '' K :=
    (hp.image _ (coord n).continuous.continuousOn).ordConnected.out
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb) ⟨hl.le, hr.le⟩
  obtain ⟨y, hy, he⟩ := h
  exact ⟨y, hy, by rw [← prev_coord hn y, ← prev_coord hn x, he]⟩

theorem contains_between (hk : IsCompact K) (hp : IsPreconnected K)
    {a b : Space} (ha : a ∈ K) (hb : b ∈ K) (hlt : height a < height b) {t : I}
    (ht : t ∈ Icc (height a) (height b)) : level t ⊆ K := by
  have h : Ioo (height a) (height b) ⊆ (height '' Kᶜ)ᶜ := by
    rintro _ ⟨ha', hb'⟩ ⟨x, hx, rfl⟩
    exact hx (contains_inner hk hp ha hb ha' hb')
  have hs := closure_minimal h (height_open _ hk.isClosed.isOpen_compl).isClosed_compl
  rw [closure_Ioo hlt.ne] at hs
  intro x hx
  by_contra h'
  exact hs ht ⟨x, h', hx⟩

theorem terminal (hk : IsCompact K) (hp : IsPreconnected K) {t : I}
    (h : (K ∩ level t).Nonempty) : K ⊆ level t ∨ level t ⊆ K := by
  obtain ⟨x, hx, hxt⟩ := h
  change height x = t at hxt
  subst t
  refine or_iff_not_imp_left.mpr fun h' ↦ ?_
  obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp h'
  rcases lt_or_gt_of_ne (show height y ≠ height x from hy') with hl | hl
  · exact contains_between hk hp hy hx hl (right_mem_Icc.mpr hl.le)
  · exact contains_between hk hp hx hy hl (left_mem_Icc.mpr hl.le)

end TopologyByExample.ArcFibres
