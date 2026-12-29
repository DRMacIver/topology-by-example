/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Blocks

/-!
# The germ of a block

Comparisons with the faces that do not pass through the point stay
strict nearby. For a face through the point, equality is assigned the
preferred sign.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

private theorem low_germ {u v : ℝ} {p : Bool} (hv : u ≤ v)
    (hp : v = u → p = true) :
    ∀ᶠ w in 𝓝 v, u ≤ w ↔ (v = u → (side v w).getD p = true) := by
  rcases hv.eq_or_lt with h | h
  · subst u
    filter_upwards with w
    simp only [hp rfl, true_implies, eq_self]
    rcases lt_trichotomy v w with he | he | he
    · rw [side_pos.mpr he]; exact iff_of_true he.le rfl
    · rw [side_zero.mpr he]; exact iff_of_true he.le rfl
    rw [side_neg.mpr he]; exact iff_of_false he.not_ge (by decide)
  filter_upwards [lt_mem_nhds h] with w hw
  exact iff_of_true hw.le fun he ↦ (h.ne' he).elim

private theorem high_germ {u v : ℝ} {p : Bool} (hv : v ≤ u)
    (hp : v = u → p = false) :
    ∀ᶠ w in 𝓝 v, w ≤ u ↔ (v = u → (side v w).getD p = false) := by
  rcases hv.eq_or_lt with h | h
  · subst u
    filter_upwards with w
    simp only [hp rfl, true_implies, eq_self]
    rcases lt_trichotomy v w with he | he | he
    · rw [side_pos.mpr he]; exact iff_of_false he.not_ge (by decide)
    · rw [side_zero.mpr he]; exact iff_of_true he.ge rfl
    rw [side_neg.mpr he]; exact iff_of_true he.le rfl
  filter_upwards [gt_mem_nhds h] with w hw
  exact iff_of_true hw.le fun he ↦ (h.ne he).elim

theorem Block.near (ha : a ∈ R.region) (hp : R.mask a p) :
    ∀ᶠ b in 𝓝 a, b ∈ R.region ↔ R.mask a (fill (dir a b) p) := by
  have he (i : Axis) : ∀ᶠ b in 𝓝 a, (R.lo i ≤ b i ∧ b i ≤ R.hi i) ↔
      R.admits a i (fill (dir a b) p i) :=
    (continuous_apply i).continuousAt.eventually
      (((low_germ (ha.1 i) (hp i).1).and (high_germ (ha.2 i) (hp i).2)).mono
        fun _ h ↦ and_congr h.1 h.2)
  filter_upwards [eventually_all.mpr he] with b hb
  exact ⟨fun h i ↦ (hb i).mp ⟨h.1 i, h.2 i⟩, fun h ↦
    ⟨fun i ↦ ((hb i).mpr (h i)).1, fun i ↦ ((hb i).mpr (h i)).2⟩⟩

end TopologyByExample.FixedPointIndex.Cubical
