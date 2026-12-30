/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Maps.Basic

/-!
# An open base space with bridges between marked points

Each bridge uses the left half of one real chart and the right
half of another. We specify the centre and the two sides by one
map out of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- One real chart for each marked point. The marks are all different. -/
structure Rows (Y I : Type) [TopologicalSpace Y] where
  /-- The real chart at each place of each row. -/
  chart : I × ℕ → ℝ → Y
  /-- Every chart is an open embedding. -/
  opened : ∀ b, IsOpenEmbedding (chart b)
  /-- The centres of the charts are distinct. -/
  distinct : Injective (fun b ↦ chart b 0)

variable {Y I : Type} [TopologicalSpace Y]

/-- Advance one place in the given row. -/
def step (b : I × ℕ) := (b.1, b.2 + 1)

theorem step_injective : Injective (step (I := I)) := fun _ _ h ↦
  Prod.ext (Prod.mk.inj h).1 (Nat.succ.inj (Prod.mk.inj h).2)

theorem step_ne (b : I × ℕ) : step b ≠ b :=
  fun he ↦ Nat.succ_ne_self b.2 (congrArg Prod.snd he)

namespace Rows

variable (D : Rows Y I)

/-- The underlying set after adding one bridge for each pair of consecutive marks. -/
def Space (_D : Rows Y I) := Y ⊕ (I × ℕ)

/-- The marked point at the centre of a chart. -/
def mark (b : I × ℕ) : Y := D.chart b 0

/-- The inclusion of the old space. -/
def base (x : Y) : D.Space := Sum.inl x

/-- The bridge from a mark to the next mark of its row. -/
def joint (b : I × ℕ) : D.Space := Sum.inr b

/-- A marked point, seen in the enlarged space. -/
def point (b : I × ℕ) := D.base (D.mark b)

theorem apart (x : Y) (b : I × ℕ) : D.base x ≠ D.joint b := by
  intro he
  cases he

theorem base_injective : Injective D.base := Sum.inl_injective

theorem joint_injective : Injective D.joint := Sum.inr_injective

theorem point_injective : Injective D.point := D.base_injective.comp D.distinct

/-- The negative half of the first chart and the positive half of the next. -/
def cross (b : I × ℕ) (t : ℝ) : D.Space :=
  if t < 0 then D.base (D.chart b t)
  else if 0 < t then D.base (D.chart (step b) t)
  else D.joint b

theorem cross_zero (b : I × ℕ) : D.cross b 0 = D.joint b := by
  simp only [cross, lt_self_iff_false, ite_false]

theorem left (b : I × ℕ) {t : ℝ} (h : t < 0) : D.cross b t = D.base (D.chart b t) :=
  by simp only [cross, h, ite_true]

theorem right (b : I × ℕ) {t : ℝ} (h : 0 < t) :
    D.cross b t = D.base (D.chart (step b) t) := by
  simp only [cross, h.not_gt, h, ite_false, ite_true]

/-- Specify the topology by asking the base inclusion and all the
crossings to preserve neighbourhood filters. -/
def prescription : D.Space → Filter D.Space :=
  Sum.elim (fun y ↦ map D.base (𝓝 y)) (fun b ↦ map (D.cross b) (𝓝 0))

theorem prescribe (b : I × ℕ) (t : ℝ) :
    map (D.cross b) (𝓝 t) = D.prescription (D.cross b t) := by
  rcases lt_trichotomy t 0 with h | rfl | h
  · have he : D.cross b =ᶠ[𝓝 t] D.base ∘ D.chart b :=
      (gt_mem_nhds h).mono fun _ ↦ D.left b
    rw [map_congr he, D.left b h, ← map_map, (D.opened b).map_nhds_eq]
    rfl
  · rw [D.cross_zero]
    rfl
  have he : D.cross b =ᶠ[𝓝 t] D.base ∘ D.chart (step b) :=
    (lt_mem_nhds h).mono fun _ ↦ D.right b
  rw [map_congr he, D.right b h, ← map_map, (D.opened (step b)).map_nhds_eq]
  rfl

end Rows

end TopologyByExample.LineBridges
