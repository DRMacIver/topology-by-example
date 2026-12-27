/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveClosed
public import TopologyByExample.Spaces.JonesAdditiveEncoding
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Compact tests for adjoining a motion

Bound the coordinates and all coefficients in an obstruction for
one schema. The absence of such a bounded obstruction persists
under small perturbations. The tests together imply consistency.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

variable {A : Set Law}

namespace Schema

variable {n k : ℕ} (p : Schema A n k)

/-- No certificate with the prescribed bounds on coordinates and coefficients. -/
def Passes (N : ℕ) (m : Motion) : Prop :=
  ∀ z a, ‖(z, a)‖ ≤ (N : ℝ) → ¬p.obstruction (.move m) z a

theorem stable {N : ℕ} {m : Motion} (h : p.Passes N m) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ e, Step δ m e → p.Passes N e := by
  by_contra! hn
  let r (s : ℕ) := 1 / ((s : ℝ) + 1)
  have hr : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have bad (s : ℕ) : ∃ (e : Motion) (u : Vec n × Vec k), Step (r s) m e ∧
      u ∈ Metric.closedBall 0 (N : ℝ) ∧ p.obstruction (.move e) u.1 u.2 := by
    obtain ⟨e, he, hb⟩ := hn (r s) (by unfold r; positivity)
    unfold Passes at hb
    push Not at hb
    obtain ⟨z, a, h₁, h₂⟩ := hb
    exact ⟨e, (z, a), he, by simpa only [Metric.mem_closedBall, dist_zero_right] using h₁, h₂⟩
  choose e u he hb ho using bad
  obtain ⟨y, hy, φ, hφ, ht⟩ := (isCompact_closedBall _ _).tendsto_subseq hb
  have hs : ∀ s, Step ((r ∘ φ) s) m ((e ∘ φ) s) := fun s ↦ he (φ s)
  apply h y.1 y.2 (by simpa only [Metric.mem_closedBall, dist_zero_right] using hy)
  exact p.obstruction_limit hs (hr.comp hφ.tendsto_atTop) ht.fst_nhds ht.snd_nhds (fun s ↦ ho (φ s))

end Schema

/-- Satisfying every compact test allows a motion to be adjoined. -/
theorem solvable_of_passes {m : Motion}
    (h : ∀ n k (p : Schema A n k) N, p.Passes N m) :
    Solvable (insert (.move m) A) := by
  by_contra hn
  obtain ⟨n, k, p, z, a, _, ho⟩ := Row.failed hn
  obtain ⟨N, hN⟩ := exists_nat_gt ‖(z, a)‖
  exact h n k p N z a hN.le ho

end TopologyByExample.JonesAdditive
