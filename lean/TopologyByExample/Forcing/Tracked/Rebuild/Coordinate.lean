/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.OffNode
public import TopologyByExample.Forcing.Tracked.Coordinate
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# An extended coordinate on all the paths

Away from the node there is a unique local value visible on the old
paths. On the fibre itself keep reading the mark of the path.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y s i A B C D : ZFSet.{u}}

/-- A new coordinate on all paths which agrees with the old one on `K`. -/
def ExtendsColour (W : Set ZFSet.{u}) [TransitiveModel W] (K H a B s f : ZFSet.{u}) : Prop :=
  (∀ x ∈ paths W, restrict x a = s → apply f x = apply x a) ∧
  (∀ x ∈ paths W, restrict x a ≠ s →
    ∃ U ∈ B, x ∈ U ∧ ∀ y ∈ U, apply f y = apply f x) ∧
  ∀ x ∈ K, apply f x = read H a s x

theorem Agrees.colour (g : Agrees V W H F a) (h0 : Splits V H (aleph1In V))
    (hr : Labelled V H) (h : Splits W F a) (ha : a ∈ aleph1In W) (hs : s ∈ nodes W a) :
    ∃ f ∈ colours W, ExtendsColour W (paths V) H a (base W F a) s f := by
  have hm := g.sub g.stage
  have ho := isOrdinal_aleph1In.mem ha
  have hH := g.sub g.old
  have hK := g.sub paths_mem
  have hB := base_mem h.mem hm
  have hs' := nodes_path hs
  have hsm := hs'.mem
  obtain ⟨f, hf, hfn, he⟩ := exists_selector_of_definable (paths_mem (V := W)) labels_mem
    (P := fun x i ↦ (restrict x a = s → i = apply x a) ∧ (restrict x a ≠ s →
      ∃ U ∈ base W F a, x ∈ U ∧ ∀ y ∈ paths V, y ∈ U → read H a s y = i))
    (by unfold read; zfdef) fun x hx ↦ by
      by_cases hn : restrict x a = s
      · exact ⟨_, (mem_paths.mp hx).value a, fun _ ↦ rfl, fun e ↦ (e hn).elim⟩
      obtain ⟨i, hi, hi'⟩ := g.constant h0 hr h ha hs hx hn
      exact ⟨i, hi, fun e ↦ (hn e).elim, fun _ ↦ hi'⟩
  refine ⟨_, (mem_funsIn paths_mem labels_mem).mpr ⟨hf, hfn⟩, fun x hx ↦ (he x hx).1, ?_, ?_⟩
  · intro x hx hn
    obtain ⟨U, hu, hxu, hrx⟩ := (he x hx).2 hn
    have hne : restrict x a ≠ restrict s a := by rwa [nodes_full hs]
    obtain ⟨B, hb, hxb, hsb⟩ := h.separate hm ho hx (mem_paths.mpr hs') hne
    refine ⟨_, base_inter h.mem hm hu hb, ZFSet.mem_inter.mpr ⟨hxu, hxb⟩, fun y hy ↦ ?_⟩
    obtain ⟨hyu, hyb⟩ := ZFSet.mem_inter.mp hy
    have hyp := base_sub hu hyu
    have hny : restrict y a ≠ s := fun e ↦ hsb
      (h.agree hm ho hyp (mem_paths.mpr hs') (e.trans (nodes_full hs).symm) hb hyb)
    obtain ⟨C, hc, hyc, hry⟩ := (he y hyp).2 hny
    obtain ⟨z, hz, h'⟩ := dense_paths g.sub g.ord h hm ho (isOrdinal_aleph1In.subset_of_mem ha)
      (base_inter h.mem hm hu hc) (ZFSet.mem_inter.mpr ⟨hyu, hyc⟩)
    obtain ⟨hzu, hzc⟩ := ZFSet.mem_inter.mp h'
    exact (hry z hz hzc).symm.trans (hrx z hz hzu)
  · intro x hx
    by_cases hn : restrict x a = s
    · exact ((he x (g.paths_sub hx)).1 hn).trans
        (h0.on_node a (g.ord ▸ ha) s (nodes_eq g.ord a ▸ hs) x hx hn).symm
    obtain ⟨U, _, hxu, huv⟩ := (he x (g.paths_sub hx)).2 hn
    exact (huv x hx hxu).symm

theorem Agrees.table (g : Agrees V W H F a) (h0 : Splits V H (aleph1In V))
    (hr : Labelled V H) (h : Splits W F a) (ha : a ∈ aleph1In W) :
    ∃ U ∈ tables W, ∀ s ∈ nodes W a,
      ExtendsColour W (paths V) H a (base W F a) s (apply U s) := by
  have hm := g.sub g.stage
  have hH := g.sub g.old
  have hK := g.sub paths_mem
  have hk := paths_mem (V := W)
  have hB := base_mem h.mem hm
  obtain ⟨U, hU, hf, hh⟩ := exists_selector_of_definable (nodes_mem hm) colours_mem
    (P := ExtendsColour W (paths V) H a (base W F a))
    (by unfold ExtendsColour read; zfdef)
    fun _ hs ↦ g.colour h0 hr h ha hs
  refine ⟨U, (mem_powersetIn (prod_mem branches_mem colours_mem)).mpr ⟨hU, ?_⟩, hh⟩
  intro z hz
  obtain ⟨p, hp, f, hf, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨(mem_nodes.mp hp).1, hf⟩

end TopologyByExample.Forcing.Tracked
