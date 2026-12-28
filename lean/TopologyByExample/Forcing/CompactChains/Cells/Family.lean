/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Cluster
public import TopologyByExample.Forcing.CompactChains.Cells.Shift

/-!
# A countable family for the neighbourhoods of a cluster point

A set is negligible if no point of some cell contains it. Each
neighbourhood of the cluster point avoids this ideal, so we can
apply the countable family lemma to the filter of neighbourhoods.
Every member of the resulting family restricts the cells to a
usable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K A x W G : ZFSet.{u}}

private theorem usable_restrict (S : PointSetting V R k I) (hF : NoFree V R)
    (h : Params V θ K R k I) (hW : W ∈ realsIn V) (hG : G ∈ realsIn V)
    (hfar : Far R (co W) G) (hg : Hits V R k I K A G) :
    Usable V R k I K (restrict k A W) := fun t ht ↦ by
  obtain ⟨y, -, hc, hi⟩ := hg t ht
  exact hc.exists_restrict S hF h hW ⟨G, hG, hi, hfar⟩

theorem Params.exists_apart (S : PointSetting V R k I) (P : PointList V R k)
    (hL : LevelClosed V R k I) (hF : NoFree V R) (hP : Pointed V R k I)
    (h : Params V θ K R k I) (hAV : A ∈ V) (hA : Usable V R k I K A) :
    ∃ W ∈ realsIn V, Usable V R k I K (restrict k A W) ∧
      ∃ b ∈ realsIn V, Far R W b ∧ ∃ γ ∈ aleph1In V, Within V k I γ b := by
  obtain ⟨x, hx, -, hh⟩ := h.exists_cluster S P hL hAV hA
  obtain ⟨W, hW, ⟨F, hf, hxf, hfar⟩, hb⟩ := hP x hx
  obtain ⟨G, hG, h1, h2⟩ := S.between (co_mem hW) hf hfar
  exact ⟨W, hW, usable_restrict S hF h hW hG h1 (hh G hG ⟨F, hf, hxf, h2⟩), hb⟩

theorem Params.exists_family (S : PointSetting V R k I) (hF : NoFree V R)
    (h : Params V θ K R k I) (hAV : A ∈ V) (hx : x ∈ aleph1In V)
    (hh : ∀ W ∈ realsIn V, Inside V R k x W → Hits V R k I K A W) :
    ∃ C ∈ V, C ⊆ realsIn V ∧ IsCountableIn V C ∧
      (∀ G ∈ C, Usable V R k I K (restrict k A G)) ∧
      ∀ W ∈ realsIn V, Inside V R k x W → ∃ G ∈ C, ∃ t ∈ labels V K,
        ∀ y ∈ Model.height V K, Cell V R k I K A t y → In k y G → In k y W := by
  have hK := h.elem.1
  have hr := realsIn_mem (V := V)
  have hδ := trans aleph1In_mem h.height_mem
  let J := ZFSet.sep (fun X ↦ ¬ Hits V R k I K A X) (realsIn V)
  have hdJ : Definable1 V fun X ↦ ¬ Hits V R k I K A X := by
    unfold Hits
    exact .not (.ball' (.const (labels_mem hK))
      (.bex' (.const hδ) (.and ((definable_cell S hK).app (.const hAV) (.var 1) (.var 0))
        (.mem' (.pair (.var 0) (.var 2)) (.const S.filt_mem)))))
  have hJV : J ∈ V := sep_mem_of_definable hdJ hr
  have hJ0 : ∅ ∈ J := by
    refine ZFSet.mem_sep.mpr ⟨mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩, fun hj ↦ ?_⟩
    obtain ⟨t, ht⟩ := h.one
    obtain ⟨_, _, _, hi⟩ := hj t ht
    obtain ⟨n, hn⟩ := S.nonempty hi
    exact ZFSet.notMem_empty n hn
  let z := ZFSet.sep (Inside V R k x) (realsIn V)
  have hz : z ∈ V := sep_mem_of_definable
    (S.definable_inside.app (.const (trans aleph1In_mem hx)) (.var 0)) hr
  have hzJ : ∀ F ∈ z, F ∉ J := fun F hF hj ↦
    (ZFSet.mem_sep.mp hj).2 (hh F (ZFSet.mem_sep.mp hF).1 (ZFSet.mem_sep.mp hF).2)
  have hzi : ∀ F ∈ z, ∀ G ∈ z, F ∩ G ∈ z := fun F hF G hG ↦ by
    obtain ⟨hf, hi⟩ := ZFSet.mem_sep.mp hF
    obtain ⟨hg, hi'⟩ := ZFSet.mem_sep.mp hG
    exact ZFSet.mem_sep.mpr ⟨inter_reals hf hg, S.inside_inter hf hg hi hi'⟩
  have hco : co (ZFSet.omega : ZFSet.{u}) = ∅ :=
    (ZFSet.eq_empty _).mpr fun n hn ↦ (mem_co.mp hn).2 (mem_co.mp hn).1
  have hfar : Far R (co ZFSet.omega) ZFSet.omega := hco ▸ S.far_empty
  have hw : ZFSet.omega ∈ z := ZFSet.mem_sep.mpr ⟨omega_reals, _, omega_reals, S.in_omega hx, hfar⟩
  obtain ⟨C, hC, hCs, hCc, hCp, hdes⟩ := S.toFarRel.exists_family hF hJV hJ0 hz hzJ hzi
    omega_reals ⟨_, omega_reals, hw, hfar⟩
  refine ⟨C, hC, hCs, hCc, fun G hG ↦ ?_, fun W hW hi ↦ ?_⟩
  · obtain ⟨F, hf, hGF, hFJ⟩ := (hCp G hG).1
    exact usable_restrict S hF h (hCs hG) hf hGF fun t ht ↦ by
      by_contra hno
      exact hFJ (ZFSet.mem_sep.mpr ⟨hf, fun hh ↦ hno (hh t ht)⟩)
  · obtain ⟨F, hf, hxf, hfar⟩ := hi
    obtain ⟨U, hU, h1, h2⟩ := S.between (co_mem hW) hf hfar
    obtain ⟨G, hG, hJ⟩ := hdes W hW
      ⟨U, hU, ZFSet.mem_sep.mpr ⟨hU, F, hf, hxf, h2⟩, h1⟩
    have hh := (ZFSet.mem_sep.mp hJ).2
    unfold Hits at hh
    push Not at hh
    obtain ⟨t, ht, hno⟩ := hh
    exact ⟨G, hG, t, ht, fun y hy hc hi ↦ (S.ultra (ZFSet.mem_inter.mp hy).2 hW).resolve_right
      fun hn ↦ hno y hy hc (S.inter hi hn)⟩

end TopologyByExample.Forcing.CompactPoints.Cells
