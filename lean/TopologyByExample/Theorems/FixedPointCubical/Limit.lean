/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.MoveOpen

/-!
# Passing to a sufficiently small displacement

Use the product of the fine-mesh filter with a neighbourhood
filter. On compact sets a condition valid locally for small steps
holds uniformly for all sufficiently fine steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}

theorem eventually_on (hs : IsCompact S) (P : ℝ → X → Prop)
    (hl : ∀ x ∈ S, ∀ᶠ p in fine ×ˢ 𝓝[S] x, P p.1 p.2) :
    ∀ᶠ t in fine, ∀ x ∈ S, P t x := by
  refine hs.induction_on (p := fun A ↦ ∀ᶠ t in fine, ∀ x ∈ A, P t x)
    (Eventually.of_forall (by simp)) ?_ ?_ ?_
  · intro A B hab hb
    exact hb.mono fun _ h x hx ↦ h x (hab hx)
  · intro A B ha hb
    exact (ha.and hb).mono fun _ h x hx ↦ hx.elim (h.1 x) (h.2 x)
  intro x hx
  obtain ⟨Q, hq, R, hr, he⟩ := eventually_prod_iff.mp (hl _ hx)
  exact ⟨{y | R y}, hr, hq.mono fun _ ht _ hy ↦ he ht hy⟩

theorem eventually_pair (hs : IsCompact S) (ht : IsCompact T) (P : ℝ → X → X → Prop)
    (hl : ∀ x ∈ S, ∀ y ∈ T, ∀ᶠ p in fine ×ˢ 𝓝[S ×ˢ T] (x, y), P p.1 p.2.1 p.2.2) :
    ∀ᶠ t in fine, ∀ x ∈ S, ∀ y ∈ T, P t x y := by
  have h := eventually_on (hs.prod ht) (fun t z ↦ P t z.1 z.2)
    (fun z hz ↦ hl _ hz.1 _ hz.2)
  exact h.mono fun _ hp x hx y hy ↦ hp (x, y) ⟨hx, hy⟩

theorem nearby : Tendsto Prod.snd (fine ×ˢ 𝓝[S] x) (𝓝 x) :=
  tendsto_snd.mono_right nhdsWithin_le_nhds

theorem stays : ∀ᶠ p in fine ×ˢ 𝓝[S] x, p.2 ∈ S :=
  tendsto_snd.eventually (show ∀ᶠ y in 𝓝[S] x, y ∈ S from self_mem_nhdsWithin)

theorem small_step : ∀ᶠ p in fine ×ˢ 𝓝[S] x, 0 < p.1 :=
  tendsto_fst.eventually eventually_pos

theorem VectorField.limit (hw : VectorField w) (hp : Sheet π) {ι : Type*} {l : Filter ι}
    {t : ι → ℝ} {y : ι → X} (ht : Tendsto t l fine) (hy : Tendsto y l (𝓝 x)) :
    Tendsto (fun i ↦ move π w (t i) (y i)) l (𝓝 x) := by
  obtain ⟨r, hr⟩ := hp x
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hd := half_pos (lt_min hr.pos hε)
  filter_upwards [ht.eventually (eventually_small hd), hy.eventually (ball_mem_nhds x hd)]
    with i hi he
  have h₁ := min_le_left r ε
  have h₂ := min_le_right r ε
  have hc := hr.within hd (show dist (y i) x + min r ε / 2 ≤ r by linarith)
  have hu := (hw.at_chart hc hi.2.1 hi.2.2).2
  linarith [dist_triangle (move π w (t i) (y i)) (y i) x, hi.2.2]

end TopologyByExample.FixedPointIndex.Cubical
