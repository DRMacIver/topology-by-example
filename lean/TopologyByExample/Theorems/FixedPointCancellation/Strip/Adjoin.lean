/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Exit
import Mathlib.Tactic.Linarith

/-!
# Straightening the image arc with protected ends

The two arcs have an interval of agreement on each side of the
matching region. A supported match fixes the horizontal axis pointwise,
the other fixed points and full neighbourhoods of the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

variable {r d : ℝ}

theorem Room.active (a : Room f e F r d) (h : Ready f e F) :
    ∃ s t : I, s < t ∧ EqOn (f ∘ bottom e) (upper e tent) (Iic s ∪ Ici t) ∧
      ∀ u ∈ Icc s t, f (bottom e u) ∈ e '' boxPatch F r ∧
        upper e tent u ∈ e '' boxPatch F r := by
  have hd := a.pos.trans a.lt
  have hs := a.small
  let s : I := ⟨d, hd.le, by linarith⟩
  let t : I := ⟨1 - d, by linarith, by linarith⟩
  refine ⟨s, t, show d < 1 - d by linarith, ?_, ?_⟩
  · intro u hu
    apply a.collar
    rw [mem_collars u.property]
    exact hu
  intro u hu
  have h' : (u : ℝ) ∈ Icc d (1 - d) := hu
  exact ⟨a.middle _ h', (h.top_allowed a.pos u.property).mpr
    ⟨a.lt.trans_le h'.1, h'.2.trans_lt (sub_lt_sub_left a.lt _)⟩⟩

private theorem fixed_boxes (he : IsOpenEmbedding e) (hr : 0 < r)
    (hs : ∀ x ∉ e '' boxPatch F r, g x = x)
    (s : ℝ) (h : s = 0 ∨ s = 1) : g =ᶠ[𝓝 (e (s, 0, 0))] id := by
  have hu := he.isOpenMap (ball (s, 0, 0) r) isOpen_ball
  filter_upwards [hu.mem_nhds (mem_image_of_mem e (mem_ball_self hr))] with x hx
  obtain ⟨p, hp, rfl⟩ := hx
  apply hs
  intro hp'
  have h' := mem_boxPatch.mp (he.injective.mem_set_image.mp hp')
  rw [mem_ball] at hp
  rcases h with rfl | rfl
  · exact (not_lt.mpr hp.le) h'.2.2.1
  exact (not_lt.mpr hp.le) h'.2.2.2

theorem Room.after_limit [CompactSpace X] (hn : 2 ≤ n)
    (hX : ∀ x : X, ∃ j : (Fin (2 + n) → ℝ) → X, IsOpenEmbedding j ∧ j 0 = x)
    (a : Room f e F r d) (h : Ready f e F)
    (hl : AmbientLimit (e '' boxPatch F r) (f ∘ bottom e) (upper e tent))
    (k : ∀ u : X ≃ₜ X, Ready u e F → Matched u e →
      Removable u (range e) (e (0, 0, 0)) (e (1, 0, 0))) :
    Removable f (range e) (e (0, 0, 0)) (e (1, 0, 0)) := by
  obtain ⟨H, hH, he⟩ := a.match_limit hn hX h hl
  apply h.after_matching (g := H.map 1)
    (fun x hx ↦ hH 1 x (fun h ↦ hx (image_subset_range _ _ h))) ?_
    (fixed_boxes h.chart a.pos (hH 1)) ?_ (fun s hs ↦ he ⟨s, hs⟩) k
  · intro p hp
    exact hH 1 _ fun h' ↦ (mem_boxPatch.mp (h.chart.injective.mem_set_image.mp h')).2.1 hp
  intro s hs
  have hs' : (s, 0, 0) ∈ axisSegment n := ⟨s, hs, rfl⟩
  exact hH 1 _ fun h' ↦ (mem_boxPatch.mp (h.chart.injective.mem_set_image.mp h')).1 hs'

end TopologyByExample.FixedPointIndex.Cancellation
