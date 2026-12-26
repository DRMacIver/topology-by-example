/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTracks
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Disjoint cozero sets on linked tracks

A cozero set contains a link precisely when it contains either one of
its endpoints. The only closure test left is in a single branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.IntervalTracks

open Space

private theorem root_closure (f : C(Space, ℝ)) {x : I}
    (h : root x ∈ closure {z | f z ≠ 0}) : f (root x) ≠ 0 := by
  obtain ⟨z, hz, hf⟩ := mem_closure_iff.mp h _ (isOpen_star x) (Or.inl rfl)
  rcases hz with rfl | ⟨t, b, rfl, rfl⟩
  · exact hf
  · exact fun he ↦ hf (((link_root t b).map f.continuous).eq.trans he)

private theorem link_closure (f : C(Space, ℝ)) {t : Track} {b : Branch}
    (h : link t b ∈ closure {z | f z ≠ 0}) : f (link t b) ≠ 0 := by
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp h _ (isOpen_link t b) rfl
  exact hx

private theorem vertex_closure (f : C(Space, ℝ)) {t : Track} {b : Branch}
    (h : vertex t b ∈ closure {z | f z ≠ 0}) :
    b ∈ closure {y | f (vertex t y) ≠ 0} := by
  refine mem_closure_iff.mpr fun V ho hb ↦ ?_
  obtain ⟨z, hz, hf⟩ := mem_closure_iff.mp h _ (isOpen_patch t ho) (.inl (mem_image_of_mem _ hb))
  rcases hz with ⟨c, hc, rfl⟩ | ⟨c, hc, rfl⟩
  · exact ⟨c, hc, hf⟩
  · exact ⟨c, hc, fun he ↦ hf (((link_vertex t c).map f.continuous).eq.trans he)⟩

/-- The linked space is an F-space. -/
theorem fSpace : FSpace Space := by
  refine ⟨fun f g hd ↦ disjoint_left.mpr fun {z} hf hg ↦ ?_⟩
  cases z with
  | root x => exact disjoint_left.mp hd (root_closure f hf) (root_closure g hg)
  | link t b => exact disjoint_left.mp hd (link_closure f hf) (link_closure g hg)
  | vertex t b =>
    have : ExtremallyDisconnected Branch := SingleUltrafilter.extremallyDisconnected
    have h : FSpace Branch := CompactHausdorff.extremallyDisconnected_fSpace
    let j : C(Branch, Space) := ⟨vertex t, vertex_continuous t⟩
    have h' := h.out (f.comp j) (g.comp j) (hd.preimage j)
    exact disjoint_left.mp h' (vertex_closure f hf) (vertex_closure g hg)

/-- Every nonempty open set contains an isolated link. -/
theorem exists_link {U : Set Space} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ t b, link t b ∈ U := by
  obtain ⟨z, hz⟩ := hne
  cases z with
  | root x =>
    let t : Track := ContinuousMap.const _ x
    let b : Branch := SingleUltrafilter.nat _ 0
    exact ⟨t, b, ho.2 t b (.inr hz)⟩
  | vertex t b => exact ⟨t, b, ho.2 t b (.inl hz)⟩
  | link t b => exact ⟨t, b, hz⟩

/-- A dense set of isolated points gives the Baire property. -/
theorem baire : BaireSpace Space := by
  refine ⟨fun _ _ hd ↦ dense_iff_inter_open.mpr fun _ hV hv ↦ ?_⟩
  obtain ⟨t, b, hb⟩ := exists_link hV hv
  refine ⟨link t b, hb, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨_, rfl, hx⟩ := (dense_iff_inter_open.mp (hd n)) _ (isOpen_link t b)
    (singleton_nonempty _)
  exact hx

end TopologyByExample.IntervalTracks
