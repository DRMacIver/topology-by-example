/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcEvaluation
public import TopologyByExample.Theorems.FixedPointRelativeMotion

/-!
# Local density of relative ambient motions on an arc

The space of continuous maps agreeing at the prescribed parameters
allows additional contacts with the protected set. The approximation
argument tolerates these contacts on the target side, so this whole
space serves for the matching argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- Lift a parametrisation into the coordinates of a chart. -/
theorem arc_lift {Y P : Type} [TopologicalSpace Y] [TopologicalSpace P]
    {e : Y → X} (he : IsOpenEmbedding e) {b : P → X}
    (hb : Continuous b) (hs : range b ⊆ range e) :
    ∃ a : P → Y, Continuous a ∧ e ∘ a = b := by
  choose a ha using fun s ↦ hs (mem_range_self s)
  have heq : e ∘ a = b := funext ha
  exact ⟨a, he.isEmbedding.continuous_iff.mpr (heq.symm ▸ hb), heq⟩

variable [CompactSpace X]

/-- With prescribed contacts along an arc, endpoint evaluation on
isotopies protecting a compact part of a line has locally dense images. -/
theorem OnChartLines.relative_dense (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v i = 0)
    {L : Set V} (hl : IsCompact L) (hsub : ∀ y ∈ L, ∃ s : ℝ, y = s • v)
    {e : V → X} (he : IsOpenEmbedding e)
    {b : C(I, X)} (hb : OnChartLines m b) {S : Set I} {p : I → X}
    (hs : MeetsAt (range e) (e '' L) S p b) : DenseNearImages hs.evaluation := by
  intro F r hr
  obtain ⟨ε, hε, hsmall⟩ := F.val.postcompose_small hr
  have hs' := hs.move F.property
  have hb' := hb.move (F.val.map 1)
  obtain ⟨a, ha, heq⟩ := arc_lift he hb'.embedding.continuous hs'.1
  rw [← heq] at hb' hs'
  obtain ⟨ρ, hρ, hmove⟩ := hb'.relative_nearby hm hX hv hl hsub he ha hε
  obtain ⟨δ, hδ, hd⟩ := arc_coordinates he ha hρ
  refine Metric.mem_nhds_iff.mpr ⟨δ, hδ, fun g hg ↦ ?_⟩
  have hg' : dist g.val (hs.evaluation F).val < δ := mem_ball.mp hg
  have hnear : ∀ s, dist (g.val s) ((e ∘ a) s) < δ := by
    rw [heq]
    exact (ContinuousMap.dist_lt_iff hδ).mp hg'
  obtain ⟨c, hc, hc', hc''⟩ := hd _ g.val.continuous hnear
  have hfix (s) (h : a s ∈ L) : c s = a s := by
    have hS : s ∈ S := (hs'.2.1 s).mp (mem_image_of_mem _ h)
    exact he.injective ((hc' _).trans ((g.property hS).trans (hs'.2.2 hS).symm))
  apply Metric.mem_closure_iff.mpr
  intro τ hτ
  obtain ⟨H, hh, hfix', hclose⟩ := hmove c hc hfix (fun s ↦
    (dist_comm _ _).trans_lt (hc'' s)) τ hτ
  let G : Isotopy.supportedIn (range e ∩ (e '' L)ᶜ) :=
    ⟨F.val.trans H, Isotopy.trans_mem_supportedIn F.property hh⟩
  refine ⟨hs.evaluation G, mem_image_of_mem _ (show G ∈ ball F r from hsmall H hfix'), ?_⟩
  rw [dist_comm]
  change dist (hs.evaluation G).val g.val < τ
  refine (ContinuousMap.dist_lt_iff hτ).mpr fun s ↦ ?_
  change dist (H.map 1 ((F.val.map 1 ∘ b) s)) (g.val s) < τ
  rw [← heq, ← hc']
  exact hclose _

end TopologyByExample.FixedPointIndex
