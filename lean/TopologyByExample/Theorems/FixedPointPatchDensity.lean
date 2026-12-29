/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPatchMotion
public import TopologyByExample.Theorems.FixedPointPatchEvaluation
import TopologyByExample.Theorems.FixedPointRelativeDensity

/-!
# Local density of endpoint evaluation within a patch

Every supported isotopy preserves the arc's contact parameters
and values. Thus the same boundary convexity condition applies at
the moved arc, giving a uniform approximation in a neighbourhood
of each endpoint evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Endpoint evaluation on supported isotopies has locally dense
images in the space with prescribed contacts. -/
theorem OnChartLines.patch_dense (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {O : Set X} (ho : IsOpen O) {e : V → X} (he : IsOpenEmbedding e)
    {b : C(I, X)} (hb : OnChartLines m b) {S : Set I} {p : I → X}
    (hs : MeetsAt (range e) Oᶜ S p b)
    (hcv : ∀ s ∈ frontier S, ∃ T : Set V, IsOpen T ∧ p s ∈ e '' T ∧ Convex ℝ (T ∩ e ⁻¹' O)) :
    DenseNearImages hs.patchEvaluation := by
  intro F r hr
  obtain ⟨ε, hε, hsmall⟩ := F.val.postcompose_small hr
  have hs' := hs.move_in_patch F.property
  have hb' := hb.move (F.val.map 1)
  obtain ⟨a, ha, heq⟩ := arc_lift he hb'.embedding.continuous hs'.1
  rw [← heq] at hb' hs'
  obtain ⟨ρ, hρ, hmove⟩ := hb'.patch_nearby hm hX ho he ha hs'.2.1 hs'.2.2 hcv hε
  obtain ⟨δ, hδ, hd⟩ := arc_coordinates he ha hρ
  refine Metric.mem_nhds_iff.mpr ⟨δ, hδ, fun g hg ↦ ?_⟩
  have hg' : dist g.val (hs.patchEvaluation F).val < δ := mem_ball.mp hg
  have hnear : ∀ s, dist (g.val s) ((e ∘ a) s) < δ := by
    rw [heq]
    exact (ContinuousMap.dist_lt_iff hδ).mp hg'
  obtain ⟨c, hc, hc', hc''⟩ := hd _ g.val.continuous hnear
  have hfix : EqOn c a S := fun _ h ↦ he.injective
    ((hc' _).trans ((g.property.2.2 h).trans (hs'.2.2 h).symm))
  have hO (s) (h : s ∉ S) : e (c s) ∈ O := by
    rw [hc']
    exact not_not.mp (mt (g.property.2.1 s).mp h)
  apply Metric.mem_closure_iff.mpr
  intro τ hτ
  obtain ⟨H, hh, hfix', hclose⟩ := hmove c hc hfix hO
    (fun s ↦ (dist_comm _ _).trans_lt (hc'' s)) τ hτ
  let G : Isotopy.supportedIn (range e ∩ O) :=
    ⟨F.val.trans H, Isotopy.trans_mem_supportedIn F.property hh⟩
  refine ⟨hs.patchEvaluation G, mem_image_of_mem _ (show G ∈ ball F r from hsmall H hfix'), ?_⟩
  rw [dist_comm]
  change dist (hs.patchEvaluation G).val g.val < τ
  refine (ContinuousMap.dist_lt_iff hτ).mpr fun s ↦ ?_
  change dist (H.map 1 ((F.val.map 1 ∘ b) s)) (g.val s) < τ
  rw [← heq, ← hc']
  exact hclose _

end TopologyByExample.FixedPointIndex
