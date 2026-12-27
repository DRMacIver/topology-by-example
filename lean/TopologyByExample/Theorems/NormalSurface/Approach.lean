/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Expand
public import Mathlib.Topology.Sequences

/-!
# Approaching a missing ray

A set whose projection accumulates at the upper edge over a missing ray
goes arbitrarily high in the current chart as well. This allows the width
at a nearby position to place an old point in any prescribed open set
meeting the interior of the new ray.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

variable {f : Chart} {a : ℝ} {D : Set Point}

theorem edge_height (hb : f.Extends base) (h : Fresh f a)
    {p : ℕ → Point} (hp : Tendsto (collapse ∘ p) atTop (𝓝 (a, (1 : ℝ)))) :
    Tendsto (fun n ↦ f.z (p n)) atTop (𝓝 1) := by
  have hx : Tendsto (fun n ↦ (p n).x) atTop (𝓝 a) := hp.fst_nhds
  have ht : Tendsto (fun n ↦ base.z (p n)) atTop (𝓝 1) := hp.snd_nhds
  refine tendsto_order.mpr ⟨?_, fun b he ↦
    Eventually.of_forall fun n ↦ (f.bound _).trans_lt he⟩
  intro b he
  rcases lt_or_ge 0 b with h₀ | h₀
  · let t : Band := ⟨b, h₀, he⟩
    have hc : Continuous fun x ↦ base.z (f.read (x, t)) :=
      hb.reverse.comp (continuous_id.prodMk continuous_const)
    have hl : base.z (f.read (a, t)) < 1 := by
      apply base_mem.mpr
      exact lt_of_not_ge fun hn ↦ h _ hn (f.mem (a, t))
    have hg := (hc.continuousAt.tendsto.comp hx).eventually_lt ht hl
    refine hg.mono fun n hn ↦ ?_
    exact (f.at_lt t).mpr (base.order (x := (p n).x) (y := f.atHeight (p n).x t)
      (y' := (p n).y) hn)
  exact Eventually.of_forall fun n ↦ h₀.trans_lt (f.pos _)

/-- A set of old points that approaches the upper edge without
using the new horizontal coordinate itself. -/
structure Approaches (f : Chart) (a : ℝ) (D : Set Point) : Prop where
  old : D ⊆ f.domain
  avoids : ∀ p ∈ D, p.x ≠ a
  edge : (a, 1) ∈ closure (collapse '' D)

theorem Approaches.sequence (hd : Approaches f a D) (hb : f.Extends base)
    (h : Fresh f a) :
    ∃ p : ℕ → Point, (∀ n, p n ∈ D) ∧ Tendsto (fun n ↦ (p n).x) atTop (𝓝 a) ∧
      Tendsto (fun n ↦ f.z (p n)) atTop (𝓝 1) := by
  obtain ⟨y, hy, ht⟩ := mem_closure_iff_seq_limit.mp hd.edge
  choose p hp he using hy
  have heq : collapse ∘ p = y := funext he
  rw [← heq] at ht
  exact ⟨p, hp, ht.fst_nhds, edge_height hb h ht⟩

/-- The prescribed width sends at least one point of D into V. -/
def Lands (f : Chart) (D : Set Point) (V : Set (ℝ × ℝ)) (x u : ℝ) : Prop :=
  ∃ p ∈ D, p.x = x ∧ (x, scale u (f.z p)) ∈ V

theorem Approaches.place (hd : Approaches f a D) (hb : f.Extends base) (h : Fresh f a)
    {V : Set (ℝ × ℝ)} (ho : IsOpen V) {r : ℝ} (hr : 0 < r) (hv : (a, tip r) ∈ V)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ x u, x ≠ a ∧ dist x a < ε ∧ 0 < u ∧ u ≤ ε ∧ Lands f D V x u := by
  obtain ⟨p, hp, hx, ht⟩ := hd.sequence hb h
  have h₁ : Tendsto (fun n ↦ f.z (p n) * tip r) atTop (𝓝 (tip r)) := by
    simpa only [one_mul] using ht.mul_const (tip r)
  have h₂ : Tendsto (fun n ↦ r * (1 - f.z (p n))) atTop (𝓝 0) := by
    simpa only [sub_self, mul_zero] using ((tendsto_const_nhds (x := (1 : ℝ))).sub ht).const_mul r
  obtain ⟨n, h₃, h₄, h₅⟩ := ((hx.eventually (Metric.ball_mem_nhds a hε)).and
    ((h₂.eventually (gt_mem_nhds hε)).and ((hx.prodMk_nhds h₁).eventually
      (ho.mem_nhds hv)))).exists
  have hi : f.z (p n) < 1 := hd.old (hp n)
  refine ⟨_, _, hd.avoids _ (hp n), h₃, mul_pos hr (sub_pos.mpr hi), h₄.le,
    p n, hp n, rfl, ?_⟩
  rw [scale_prescribe r hi]
  exact h₅

end TopologyByExample.NormalSurface
