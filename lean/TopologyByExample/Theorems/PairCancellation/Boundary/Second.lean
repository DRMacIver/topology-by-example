/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.First
import TopologyByExample.Theorems.PairCancellation.Boundary.Separate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The next image of the raised edge

After the boundary has moved off the entire disk, keep its
first image unchanged and separate the second image of the
raised edge from the loop. This gives the extra protection
needed for the inverse construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing PanelContact Boundary

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {a b : ℝ} {l : ℝ → ℝ} {O : Set X}

theorem image_axes (T : Tent f e O a b l) (he : IsOpenEmbedding e) :
    Axes (f '' edge e a b l) := by
  unfold edge
  rw [image_image]
  exact axis_edge (f.isOpenEmbedding.comp he) T.cont T.lt.le

private theorem next_tail (T : Tent f e O a b l) (h : Patch f e O)
    (hfast : Fast f e a b) (hd : Disjoint (f '' loop e a b l) (disk e a b l))
    {x} (hx : x ∈ source e ∪ edge e a b l) (hw : x ∈ f '' edge e a b l) :
    f x ∉ loop e a b l := by
  have hn : x ∉ disk e a b l := disjoint_left.mp hd (image_mono subset_union_right hw)
  have hx' : x ∈ source e := hx.resolve_right fun h' ↦ hn (top_sub T.heights h')
  have hfx := (T.tails_forward h hx').resolve_left fun h' ↦ hn (bottom_sub T.heights h')
  obtain ⟨y, hy, he⟩ := hw
  obtain ⟨_, ⟨u, hu, rfl⟩, he'⟩ := hfx
  obtain rfl : y = e (u, 0) := f.injective (he.trans he'.symm)
  have hut : u ∈ Icc a b := disk_parameter h.chart (top_sub T.heights hy)
  obtain ⟨v, hv, hv'⟩ := hfast u ⟨hut.1, hu.2⟩
  obtain ⟨s, hs, rfl⟩ := hx'
  have hvs : v = s := congrArg Prod.fst (h.chart.injective (hv'.symm.trans he))
  have hbs : b < s := hvs ▸ hv
  obtain ⟨t, ht, ht'⟩ := hfast s ⟨(T.lt.trans hbs).le, hs.2⟩
  intro hm
  exact ht.not_ge (loop_parameter h.chart (ht' ▸ hm)).2

/-- Make the second image miss the loop without moving the first
image or changing any values on the original axis. -/
theorem clear_second [CompactSpace X] (T : Tent f e O a b l) (h : Patch f e O)
    (hfast : Fast f e a b) (hd : Disjoint (f '' loop e a b l) (disk e a b l)) :
    ∃ g, Change f g O ∧ EqOn g f (source e ∪ edge e a b l) ∧
      Disjoint (g '' (g '' edge e a b l)) (loop e a b l) := by
  have ha := T.image_axes h.chart
  have hb : Axes (loop e a b l) := (axis_edge h.chart continuous_const T.lt.le).union
    (axis_edge h.chart T.cont T.lt.le)
  have hc := (compact_source h.chart).union
    (compact_edge (a := a) (b := b) h.chart.continuous T.cont.continuousOn)
  obtain ⟨J, hj, hstay, hfree, hgap⟩ := Boundary.separate
    (open_offEnds e h.region) h.free hc ha.compact hb.compact
    (T.loop_offEnds h.chart h.axis) (ha.separablePair hb)
    (fun _ hx ↦ T.next_tail h hfast hd hx.1 hx.2)
  let g := f.trans (J.map 1)
  have heq : EqOn g f (source e ∪ edge e a b l) := fun x hx ↦ hstay x hx
  refine ⟨g, ⟨J, Preserves.of_post hj sdiff_subset h.free hfree, rfl⟩, heq, ?_⟩
  rw [image_congr (heq.mono subset_union_right)]
  exact hgap

assert_standard_axioms clear_second

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
