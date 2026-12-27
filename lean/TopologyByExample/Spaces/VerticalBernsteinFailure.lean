/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinOffDense
public import TopologyByExample.Spaces.VerticalBernsteinGlobal

/-!
# Failure of countable dense homogeneity

Multiply the first coordinate by a fixed scalar and a repeated coordinate stays repeated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

theorem twins {X : Set V} (hX : Bernstein X) :
    ∃ x y : off X, x ≠ y ∧ x.val.1 = y.val.1 := by
  have hd := fibre_dense hX 1
  obtain ⟨v, hv⟩ := hd.nonempty
  obtain ⟨u, hu⟩ := exists_ne v
  obtain ⟨w, hw, he⟩ := hd.inter_open_nonempty _ (isOpen_compl_singleton (x := v)) ⟨u, hu⟩
  exact ⟨⟨(1, w), he, one_ne_zero⟩, ⟨(1, v), hv, one_ne_zero⟩,
    fun hh ↦ hw (congrArg (fun z : off X ↦ z.val.2) hh), rfl⟩

theorem Complete.not_cdh {p : Position} (hp : Complete p) :
    ¬ CountableDenseHomogeneousSpace (off p.P) := by
  intro hcdh
  obtain ⟨x, y, hne, he⟩ := twins hp.bernstein
  have : Nonempty (off p.P) := ⟨x⟩
  obtain ⟨E, hc, hd, hi⟩ := off_transversal hp.bernstein
  let D := insert x (insert y E)
  have hdc : D.Countable := (hc.insert y).insert x
  have hdd : Dense D := hd.mono ((subset_insert _ _).trans (subset_insert _ _))
  obtain ⟨g, hg⟩ := hcdh.out D E hdc hdd hc hd
  obtain ⟨c, h⟩ := hp.scaled g
  have hx : g x ∈ E := hg ▸ mem_image_of_mem g (show x ∈ D from mem_insert _ _)
  have hy : g y ∈ E := hg ▸ mem_image_of_mem g
    (show y ∈ D from mem_insert_of_mem _ (mem_insert _ _))
  exact hne (g.injective (hi hx hy ((h x).trans ((congrArg _ he).trans (h y).symm))))

end TopologyByExample.VerticalBernstein
