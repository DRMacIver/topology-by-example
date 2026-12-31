/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.Dense

/-!
# Extending an off-node value

At a point away from the node we can restrict to a clopen set disjoint
from its fibre. The trace of this set has a cover in the old model by
basic sets of constant colour. The lifted cover still covers, so some
neighbourhood of the new point has constant old colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y s i A B C D : ZFSet.{u}}

namespace Agrees

/-- An old cover by basic sets covers the lift of the clopen set as well. -/
theorem cover (g : Agrees V W H F a) (h0 : Splits V H (aleph1In V))
    (h : Splits W F a) (ho : ZFSet.IsOrdinal a) (hs : a ⊆ aleph1In W)
    (hA : A ∈ base W F a) (hx : x ∈ A) (hD : D ∈ V) (hd : D ⊆ base V H a)
    (hc : ∀ y ∈ A ∩ paths V, ∃ B ∈ D, y ∈ B) :
    ∃ U ∈ base W F a, x ∈ U ∧ U ∩ paths V ∈ D := by
  let L := ZFSet.sep (fun C ↦ ∃ B ∈ D, ∀ y ∈ paths V, y ∈ C ↔ y ∉ B)
    (powersetIn V (paths V))
  have hm := paths_mem (V := V)
  have hL : L ∈ V := sep_mem_of_definable (by zfdef) (powersetIn_mem hm)
  have hv : a ⊆ aleph1In V := g.ord ▸ hs
  have he {C} (hC : C ∈ L) : ∃ B ∈ D, C = paths V \ B := by
    obtain ⟨hp, B, hb, hh⟩ := ZFSet.mem_sep.mp hC
    have hsub := ((mem_powersetIn hm).mp hp).2
    exact ⟨B, hb, ZFSet.ext fun y ↦ ⟨fun hy ↦ ZFSet.mem_sdiff.mpr
      ⟨hsub hy, (hh y (hsub hy)).mp hy⟩, fun hy ↦ (hh y (ZFSet.mem_sdiff.mp hy).1).mpr
      (ZFSet.mem_sdiff.mp hy).2⟩⟩
  by_contra! hn
  have hl (C) (hC : C ∈ L) : ∃ B ∈ base W F a, x ∈ B ∧ B ∩ paths V ⊆ C := by
    obtain ⟨B, hb, rfl⟩ := he hC
    obtain ⟨U, hu, rfl⟩ := g.lift (hd hb)
    have hxu : x ∉ U := fun hx' ↦ hn U hu hx' hb
    obtain ⟨P, hp, hxp, hx'⟩ := base_compl h.mem (g.sub g.stage) hu (base_sub hA hx) hxu
    exact ⟨P, hp, hxp, fun y hy ↦ ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_inter.mp hy).2,
      fun he' ↦ hx' y (ZFSet.mem_inter.mp hy).1 (ZFSet.mem_inter.mp he').1⟩⟩
  obtain ⟨y, hy, hya, hp⟩ := g.realise h0 h ho hs hA hx hL (fun C hC ↦ by
    obtain ⟨B, hb, rfl⟩ := he hC
    exact (h0.clopen (base_mono g.old g.stage aleph1In_mem hv (hd hb))).2) hl
  obtain ⟨B, hb, hyb⟩ := hc y (ZFSet.mem_inter.mpr ⟨hya, hy⟩)
  have hB : paths V \ B ∈ L := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hm).mpr
    ⟨sdiff_mem hm (trans hD hb), fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1⟩,
    B, hb, fun _ hz ↦ ZFSet.mem_sdiff.trans (and_iff_right hz)⟩
  exact (ZFSet.mem_sdiff.mp (hp _ hB)).2 hyb

end Agrees

/-- All colours of the ground table lie in the fixed alphabet. -/
def Labelled (V : Set ZFSet.{u}) [TransitiveModel V] (H : ZFSet.{u}) : Prop :=
  ∀ a ∈ aleph1In V, ∀ s ∈ nodes V a, ∀ x ∈ paths V, read H a s x ∈ labels

/-- A point off the node has a neighbourhood of constant old colour. -/
theorem Agrees.constant (g : Agrees V W H F a) (h0 : Splits V H (aleph1In V))
    (hr : Labelled V H) (h : Splits W F a) (ha : a ∈ aleph1In W)
    (hs : s ∈ nodes W a) (hx : x ∈ paths W) (hn : restrict x a ≠ s) :
    ∃ i ∈ labels, ∃ U ∈ base W F a, x ∈ U ∧ ∀ y ∈ paths V, y ∈ U → read H a s y = i := by
  have hm := g.sub g.stage
  have ho := isOrdinal_aleph1In.mem ha
  have hs' := mem_paths.mpr (nodes_path hs)
  have hv : a ∈ aleph1In V := g.ord ▸ ha
  have hvt : s ∈ nodes V a := nodes_eq g.ord a ▸ hs
  have he : restrict x a ≠ restrict s a := by rwa [nodes_full hs]
  obtain ⟨A, hA, hxa, hsa⟩ := h.separate hm ho hx hs' he
  let D := ZFSet.sep (fun B ↦ ∃ i ∈ labels, ∀ y ∈ B, read H a s y = i) (base V H a)
  have hD : D ∈ V := by
    have := g.old
    have := g.stage
    have := (nodes_path hvt).mem
    have := labels_mem (V := V)
    exact sep_mem_of_definable (by unfold read; zfdef) (base_mem g.old g.stage)
  have hc (y) (hy : y ∈ A ∩ paths V) : ∃ B ∈ D, y ∈ B := by
    obtain ⟨hyA, hy'⟩ := ZFSet.mem_inter.mp hy
    have hne : restrict y a ≠ s := fun he' ↦
      hsa (h.agree hm ho (g.paths_sub hy') hs' (he'.trans (nodes_full hs).symm) hA hyA)
    obtain ⟨B, hb, hyb, hu⟩ := h0.off_node a hv s hvt y hy' hne
    exact ⟨B, ZFSet.mem_sep.mpr ⟨hb, _, hr a hv s hvt y hy', hu⟩, hyb⟩
  obtain ⟨U, hu, hxu, h'⟩ :=
    g.cover h0 h ho (isOrdinal_aleph1In.subset_of_mem ha) hA hxa hD ZFSet.sep_subset hc
  obtain ⟨i, hi, hh⟩ := (ZFSet.mem_sep.mp h').2
  exact ⟨i, hi, U, hu, hxu, fun y hy hyu ↦ hh y (ZFSet.mem_inter.mpr ⟨hyu, hy⟩)⟩

end TopologyByExample.Forcing.Tracked
