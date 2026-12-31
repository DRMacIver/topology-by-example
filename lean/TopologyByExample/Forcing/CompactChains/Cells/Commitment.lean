/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Family
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# Restricting a family of cells to keep a promise

Apply the countable family at a cluster point of the cells. Some
member of this family and some index serve for unboundedly many
sets of the promise. The restricted cells are still usable and
now keep this promise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K A p f : ZFSet.{u}}

theorem Params.exists_kept (S : PointSetting V R k I) (P : PointList V R k)
    (hL : LevelClosed V R k I) (hF : NoFree V R) (hC : Close V R k I)
    (h : Params V θ K R k I) (hAV : A ∈ V) (hA : Usable V R k I K A)
    (hp : p ∈ conds V R k I) (hpK : p ∈ K) (hf : f ∈ proms V R k I) (hfK : f ∈ K) :
    ∃ G ∈ realsIn V, Usable V R k I K (restrict k A G) ∧ ∃ t ∈ labels V K,
      Often V (fun W ↦ ∀ y ∈ Model.height V K, Cell V R k I K (restrict k A G) t y →
        In k y W) f := by
  have hK := h.elem.1
  have hr := realsIn_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  have hδ := trans h1 h.height_mem
  have hT := labels_mem hK
  have hTc := labels_countable hK h.elem.2.1
  have hk := S.filt_mem
  have hfV := h.trans hfK
  obtain ⟨β, hβ, hb⟩ := S.exists_bound_model hC h.toModel hp hpK hf hfK
  obtain ⟨x, hx, hat, hh⟩ := h.exists_cluster S P hL hAV hA
  obtain ⟨C, hC, hCs, hCc, hu, hcov⟩ := h.exists_family S hF hAV hx hh
  have hxV := trans h1 hx
  have hin := S.definable_inside
  let H := ZFSet.sep (fun α ↦ ∃ W ∈ realsIn V, ZFSet.pair α W ∈ f ∧ Inside V R k x W) (aleph1In V)
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hin]) h1
  let B (i ξ : ZFSet.{u}) := ∃ W ∈ realsIn V, ZFSet.pair ξ W ∈ f ∧ ∀ y ∈ Model.height V K,
    Cell V R k I K A (snd i) y → In k y (fst i) → In k y W
  have hB : Definable2 V B := .bex' (.const hr) (.and (.mem' (.pair (.var 2) (.var 0)) (.const hfV))
    (.ball' (.const hδ) (.imp ((definable_cell S hK).app (.const hAV) (defTerm_snd (.var 2))
      (.var 0)) (.imp (.mem' (.pair (.var 0) (defTerm_fst (.var 2))) (.const hk))
        (.mem' (.pair (.var 0) (.var 1)) (.const hk))))))
  obtain ⟨i, hi, he⟩ := exists_unbounded_piece (I := ZFSet.prod C (labels V K)) (A := H) (R := B)
    (prod_mem hC hT) (isCountableIn_prod hC hT hCc hTc) hH hB (fun γ hγ ↦ by
      obtain ⟨α, hα, W, hW, h, hi, h'⟩ := hb x hx (hat β hβ) γ hγ
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hα, W, hW, h, hi⟩, h'⟩) ZFSet.sep_subset fun ξ hξ ↦ by
      obtain ⟨-, W, hW, h, hi⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨G, hG, t, ht, hs⟩ := hcov W hW hi
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hG, ht⟩, W, hW, h, ?_⟩
      rwa [fst_pair, snd_pair]
  obtain ⟨G, hG, t, ht, rfl⟩ := ZFSet.mem_prod.mp hi
  refine ⟨G, hCs hG, hu G hG, t, ht, fun γ hγ ↦ ?_⟩
  obtain ⟨ξ, hξ, ⟨W, hW, h, hs⟩, hγξ⟩ := he γ hγ
  rw [fst_pair, snd_pair] at hs
  refine ⟨ξ, ZFSet.sep_subset hξ, W, hW, h, fun y hy hc ↦ hs y hy
    (hc.mono ZFSet.sep_subset ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h⟩) ?_, hγξ⟩
  exact (ZFSet.mem_sep.mp (hc.mem S)).2

end TopologyByExample.Forcing.CompactPoints.Cells
