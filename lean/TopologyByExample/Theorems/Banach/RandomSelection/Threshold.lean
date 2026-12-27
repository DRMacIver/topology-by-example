/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Nat.Find

/-!
# Choosing from a countable family of open sets with a parameter

Given a countable family of open sets and a list of allowed indices,
use the first allowed index whose score crosses a threshold. Where
the list is locally constant, a tie at that threshold is the only
possible obstruction to local constancy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.RandomSelection

universe u v w z

open TopologicalSpace

variable {X : Type u} {Y : Type v} [TopologicalSpace X]

/-- At each base point all but countably many parameters are points
of joint local constancy. -/
def Step (f : X × unitInterval → Y) : Prop :=
  ∀ x, {t | ¬ ∀ᶠ p in 𝓝 (x, t), f p = f (x, t)}.Countable

/-- The moving threshold is strictly positive and injective. -/
def threshold (t : unitInterval) : ℝ := 1 + (t : ℝ)

theorem continuous_threshold : Continuous threshold :=
  continuous_const.add continuous_subtypeVal

theorem threshold_pos (t : unitInterval) : 0 < threshold t :=
  add_pos_of_pos_of_nonneg zero_lt_one t.property.1

theorem threshold_injective : Injective threshold :=
  fun _ _ h ↦ Subtype.ext (add_left_cancel h)

theorem first_stable {P : X → ℕ → Prop} [∀ x, DecidablePred (P x)]
    (h : ∀ x, ∃ i, P x i) {x : X} (hs : ∀ i, ∀ᶠ y in 𝓝 x, P y i ↔ P x i) :
    ∀ᶠ y in 𝓝 x, Nat.find (h y) = Nat.find (h x) := by
  let m := Nat.find (h x)
  filter_upwards [hs m, (Finset.range m).eventually_all.mpr fun i _ ↦ hs i] with y hy hz
  refine le_antisymm (Nat.find_min' (h y) (hy.mpr (Nat.find_spec (h x)))) ?_
  by_contra! hn
  exact Nat.find_min (h x) hn ((hz _ (Finset.mem_range.mpr hn)).mp (Nat.find_spec (h y)))

/-- Integer multiples of a real score let any positive score cross any threshold. -/
def score (u : ℕ → X → ℝ) (i : ℕ) (x : X) := i.unpair.2 * u i.unpair.1 x

theorem continuous_score {u : ℕ → X → ℝ} (hu : ∀ i, Continuous (u i)) (i : ℕ) :
    Continuous (score u i) :=
  continuous_const.mul (hu _)

omit [TopologicalSpace X] in
theorem score_gt {u : ℕ → X → ℝ} {x : X} {i : ℕ} (hi : 0 < u i x) (t : unitInterval) :
    ∃ j, j.unpair.1 = i ∧ threshold t < score u j x := by
  obtain ⟨k, hk⟩ := exists_nat_gt (threshold t / u i x)
  exact ⟨Nat.pair i k, by simp, by simpa [score] using (div_lt_iff₀ hi).mp hk⟩

omit [TopologicalSpace X] in
theorem score_pos {u : ℕ → X → ℝ} {x : X} {i : ℕ} {t : unitInterval}
    (h : threshold t < score u i x) : 0 < u i.unpair.1 x := by
  exact pos_of_mul_pos_right ((threshold_pos t).trans h) (Nat.cast_nonneg _)

theorem score_stable {u : ℕ → X → ℝ} (hu : ∀ i, Continuous (u i))
    {x : X} {t : unitInterval} (ht : threshold t ∉ range fun i ↦ score u i x) (i : ℕ) :
    ∀ᶠ p in 𝓝 (x, t), threshold p.2 < score u i p.1 ↔ threshold t < score u i x := by
  have ha : Continuous (fun p : X × unitInterval ↦ threshold p.2) :=
    continuous_threshold.comp continuous_snd
  have hb : Continuous (fun p : X × unitInterval ↦ score u i p.1) :=
    (continuous_score hu i).comp continuous_fst
  rcases lt_or_gt_of_ne (show threshold t ≠ score u i x from fun h ↦ ht ⟨i, h.symm⟩) with h | h
  · exact ((isOpen_lt ha hb).eventually_mem h).mono fun _ hy ↦ iff_of_true hy h
  exact ((isOpen_lt hb ha).eventually_mem h).mono fun _ hy ↦
    iff_of_false (not_lt.mpr hy.le) h.not_gt

end TopologyByExample.Banach.RandomSelection
