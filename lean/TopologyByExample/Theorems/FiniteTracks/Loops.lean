/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteTracks.Lift
import TopologyByExample.Theorems.FiniteTracks.Separate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Simultaneous loops inside three-dimensional charts

Contract each loop linearly in its own chart. The squares agree with
the intended paths on their boundaries. Separating the squares relative
to those boundaries permits the simultaneous lift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Function
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

local notation "V" => Fin 3 → ℝ
local notation "D" => I × I

private def edges : Set (D) := {p | p.1 = 0 ∨ p.1 = 1 ∨ p.2 = 0 ∨ p.2 = 1}

private theorem edges_closed : IsClosed edges :=
  (isClosed_eq continuous_fst continuous_const).union
    ((isClosed_eq continuous_fst continuous_const).union
      ((isClosed_eq continuous_snd continuous_const).union
        (isClosed_eq continuous_snd continuous_const)))

/-- A finite system of loops in three-dimensional charts, distinct at equal
times, is realized by an ambient isotopy from and to the identity. -/
theorem match_loops {ι X : Type} [Finite ι] [MetricSpace X]
    {e : ι → V → X} (he : ∀ i, IsOpenEmbedding (e i))
    (u : ι → C(I, V)) (hu : ∀ i, u i 1 = u i 0)
    (hi : ∀ t, Injective (fun i ↦ e i (u i t))) :
    Matches (fun i _ ↦ e i (u i 0)) (fun i t ↦ e i (u i t)) := by
  let F (i : ι) : C(D, V) :=
    ⟨fun p ↦ u i 0 + p.1.val • (u i p.2 - u i 0), by fun_prop⟩
  have h₀ (i : ι) (t : I) : F i (0, t) = u i 0 := by simp [F]
  have h₁ (i : ι) (t : I) : F i (1, t) = u i t := by simp [F]
  have h₂ (i : ι) (a : I) : F i (a, 0) = u i 0 := by simp [F]
  have h₃ (i : ι) (a : I) : F i (a, 1) = u i 0 := by simp [F, hu]
  have hb (i j : ι) (hne : i ≠ j) (p : D) (hp : p ∈ edges) :
      e i (F i p) ≠ e j (F j p) := by
    obtain ⟨a, t⟩ := p
    rcases hp with (ha | ha | ht | ht)
    · change a = 0 at ha
      rw [ha, h₀, h₀]
      exact (hi 0).ne hne
    · change a = 1 at ha
      rw [ha, h₁, h₁]
      exact (hi t).ne hne
    · change t = 0 at ht
      rw [ht, h₂, h₂]
      exact (hi 0).ne hne
    · change t = 1 at ht
      rw [ht, h₃, h₃]
      exact (hi 0).ne hne
  obtain ⟨G, hg, hd⟩ := separate he edges_closed F hb
  have hg₀ (i : ι) (t : I) : G i (0, t) = u i 0 :=
    (hg i (show ((0 : I), t) ∈ edges from Or.inl rfl)).trans (h₀ i t)
  have hg₁ (i : ι) (t : I) : G i (1, t) = u i t :=
    (hg i (show ((1 : I), t) ∈ edges from Or.inr (Or.inl rfl))).trans (h₁ i t)
  have hg₂ (i : ι) (a : I) : G i (a, 0) = u i 0 :=
    (hg i (show (a, (0 : I)) ∈ edges from Or.inr (Or.inr (Or.inl rfl)))).trans (h₂ i a)
  have hg₃ (i : ι) (a : I) : G i (a, 1) = u i 0 :=
    (hg i (show (a, (1 : I)) ∈ edges from Or.inr (Or.inr (Or.inr rfl)))).trans (h₃ i a)
  have h := match_square he G (fun i a b ↦ (hg₂ i a).trans (hg₂ i b).symm)
    (fun i a b ↦ (hg₃ i a).trans (hg₃ i b).symm) hd
  simpa only [hg₀, hg₁] using h

assert_standard_axioms match_loops

end TopologyByExample.FixedPointIndex.Tracks
