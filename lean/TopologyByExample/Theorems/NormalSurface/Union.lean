/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Average

/-!
# Countable unions of compatible planes

The limits at either end of a line and continuity within an old plane
pass to the average by summability of the weights.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

namespace Chart

variable (F : ℕ → Chart)

theorem avg_end (x : ℝ) {l : Filter ℝ} {a : ℝ}
    (h : ∀ i, Tendsto (fun y ↦ (F i).z ⟨x, y⟩) l (𝓝 a)) :
    Tendsto (fun y ↦ avg F ⟨x, y⟩) l (𝓝 a) := by
  have hs : (∑' i, weight i * a) = a := by rw [tsum_mul_right, total_weight, one_mul]
  have ht := tendsto_tsum_of_dominated_convergence
    (f := fun y i ↦ weight i * (F i).z ⟨x, y⟩) (g := fun i ↦ weight i * a)
    summable_weight (fun i ↦ (h i).const_mul _)
    (Eventually.of_forall fun y ↦ majorant F ⟨x, y⟩)
  rw [hs] at ht
  exact ht

theorem avg_onto (x t : ℝ) (ht : t ∈ Band) : ∃ y, avg F ⟨x, y⟩ = t := by
  have hc : Continuous (fun y ↦ avg F ⟨x, y⟩) :=
    continuous_avg F (p := Point.mk x) fun i ↦ (F i).vertical x
  obtain ⟨a, ha⟩ := ((avg_end F x (fun i ↦ (F i).bot x)).eventually
    (gt_mem_nhds ht.1)).exists
  obtain ⟨b, hb⟩ := ((avg_end F x (fun i ↦ (F i).top x)).eventually
    (lt_mem_nhds ht.2)).exists
  have hab : a ≤ b := le_of_not_gt fun h ↦
    (lt_trans ha hb).not_ge (avg_mono F x h.le)
  obtain ⟨y, _, hy⟩ := intermediate_value_Icc hab hc.continuousOn
    (show t ∈ Icc _ _ from ⟨ha.le, hb.le⟩)
  exact ⟨y, hy⟩

/-- The chart of a countable union. -/
def joint : Chart where
  z := avg F
  pos := avg_pos F
  bound := avg_bound F
  strict := avg_strict F
  mono := avg_mono F
  onto := avg_onto F

theorem joint_domain (p : Point) :
    p ∈ (joint F).domain ↔ ∃ i, p ∈ (F i).domain := avg_mem _ _

theorem joint_extends {f : Chart} (hi : ∃ i, F i = f)
    (hc : ∀ j, Continuous ((F j).z ∘ f.read)) :
    (joint F).Extends f := by
  obtain ⟨i, h⟩ := hi
  exact ⟨fun p hp ↦ (joint_domain F p).mpr ⟨i, h.symm ▸ hp⟩, continuous_avg F hc⟩

theorem Extends.trans {f g h : Chart} (h₁ : h.Extends g) (h₂ : g.Extends f) :
    h.Extends f := by
  let e (p : Strip) : Strip := (p.1, ⟨g.z (f.read p), g.pos _, h₂.sub (f.mem p)⟩)
  have he : Continuous e := continuous_fst.prodMk (h₂.cont.subtype_mk _)
  refine ⟨h₂.sub.trans h₁.sub, ?_⟩
  have heq : h.z ∘ f.read = (h.z ∘ g.read) ∘ e := by
    funext p
    exact congrArg h.z (g.read_self _ (h₂.sub (f.mem p))).symm
  rw [heq]
  exact h₁.cont.comp he

end Chart

end TopologyByExample.NormalSurface
