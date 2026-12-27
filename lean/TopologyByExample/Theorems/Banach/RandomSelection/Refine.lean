/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomSelection.Choose
public import Mathlib.Topology.Semicontinuity.Hemicontinuity
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Refining parameterized selections

At each step choose a center in the preceding ball, with a smaller
ball about it meeting the prescribed set. The two requirements are
open and a countable dense set supplies all the needed centers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.RandomSelection

universe u v w z

open TopologicalSpace Metric

variable {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y]
variable [SeparableSpace Y] [Nonempty Y] {F : X → Set Y}

theorem approximate {A : Type*} {f : X × unitInterval → A} (hf : Step f)
    {W : A → Set Y} (hw : ∀ a, IsOpen (W a))
    (hF : LowerHemicontinuous F) (h : ∀ p, (F p.1 ∩ W (f p)).Nonempty)
    {ε : ℝ} (he : 0 < ε) :
    ∃ g : X × unitInterval → Y, Step g ∧
      ∀ p, g p ∈ W (f p) ∧ (F p.1 ∩ ball (g p) ε).Nonempty := by
  let d := denseSeq Y
  let U (i : ℕ) := {x | (F x ∩ ball (d i) ε).Nonempty}
  have hu (i : ℕ) : IsOpen (U i) :=
    lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hF _ isOpen_ball
  have hc (p : X × unitInterval) : ∃ i, d i ∈ W (f p) ∧ p.1 ∈ U i := by
    obtain ⟨y, hy, hw'⟩ := h p
    obtain ⟨i, hi, hb⟩ := (denseRange_denseSeq Y).exists_mem_open
      ((hw (f p)).inter (isOpen_ball (x := y) (ε := ε))) ⟨y, hw', mem_ball_self he⟩
    exact ⟨i, hi, y, hy, mem_ball'.mpr (mem_ball.mp hb)⟩
  obtain ⟨m, hm, ht⟩ := choose_open hf (fun a i ↦ d i ∈ W a) hu hc
  exact ⟨d ∘ m, hm.comp _, ht⟩

/-- A parameterized approximation with radius r. -/
def Approx (F : X → Set Y) (r : ℝ) (g : X × unitInterval → Y) : Prop :=
  Step g ∧ ∀ p, (F p.1 ∩ ball (g p) r).Nonempty

theorem initial (hF : LowerHemicontinuous F) (hn : ∀ x, (F x).Nonempty)
    {r : ℝ} (hr : 0 < r) : ∃ g, Approx F r g := by
  have hs : Step (fun _ : X × unitInterval ↦ ()) := by intro x; simp
  obtain ⟨g, hg, h⟩ := approximate hs (W := fun _ ↦ univ) (fun _ ↦ isOpen_univ) hF
    (fun p ↦ by simpa using hn p.1) hr
  exact ⟨g, hg, fun p ↦ (h p).2⟩

theorem improve (hF : LowerHemicontinuous F) {r ε : ℝ}
    {g : X × unitInterval → Y} (hg : Approx F r g) (he : 0 < ε) :
    ∃ f, Approx F ε f ∧ ∀ p, dist (g p) (f p) ≤ r := by
  obtain ⟨f, hf, h⟩ := approximate hg.1 (W := fun y ↦ ball y r) (fun _ ↦ isOpen_ball)
    hF hg.2 he
  exact ⟨f, ⟨hf, fun p ↦ (h p).2⟩, fun p ↦ (mem_ball'.mp (h p).1).le⟩

theorem sequence (hF : LowerHemicontinuous F) (hn : ∀ x, (F x).Nonempty) :
    ∃ g : ℕ → X × unitInterval → Y, (∀ n, Approx F ((1 / 2) ^ n) (g n)) ∧
      ∀ p n, dist (g n p) (g (n + 1) p) ≤ 1 * (1 / 2) ^ n := by
  let A (n : ℕ) := {g // Approx F ((1 / 2) ^ n) g}
  obtain ⟨g, hg⟩ := initial hF hn (show (0 : ℝ) < (1 / 2) ^ 0 by norm_num)
  have hstep (n : ℕ) (g : A n) : ∃ u : A (n + 1), ∀ p, dist (g.val p) (u.val p) ≤
      1 * (1 / 2) ^ n := by
    obtain ⟨u, hu, hd⟩ := improve hF g.property (show (0 : ℝ) < (1 / 2) ^ (n + 1) by positivity)
    exact ⟨⟨u, hu⟩, by simpa using hd⟩
  choose step hs using hstep
  let u : ∀ n, A n := Nat.rec (motive := A) ⟨g, hg⟩ step
  exact ⟨fun n ↦ (u n).val, fun n ↦ (u n).property, fun p n ↦ hs n (u n) p⟩

end TopologyByExample.Banach.RandomSelection
