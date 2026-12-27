/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Compactness.Compact
import Mathlib.Tactic.Positivity

/-!
# Separating coordinates and small fibres

A countable family of coordinates separating points of a compact metric
space controls its metric uniformly by finite sets of coordinates. We use
this in three successive constructions of interval charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]

/-- A sequence of interval maps with fibre diameters tending uniformly to zero. -/
def Fine (p : ℕ → C(X, I)) : Prop :=
  ∀ ε > (0 : ℝ), ∃ N, ∀ n ≥ N, ∀ x y, p n x = p n y → dist x y < ε

/-- A convenient decreasing tolerance. -/
def error (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem error_pos (n : ℕ) : 0 < error n := by unfold error; positivity

theorem error_anti : Antitone error :=
  fun _ _ h ↦ one_div_le_one_div_of_le (by positivity) (by gcongr)

/-- Close enough in sufficiently many coordinates implies close in the metric. -/
theorem finite_control [CompactSpace X] (p : ℕ → C(X, Y))
    (h : ∀ x y, (∀ k, p k x = p k y) → x = y) {ε : ℝ} (hε : 0 < ε) :
    ∃ m, ∀ x y, (∀ k ≤ m, dist (p k x) (p k y) ≤ error m) → dist x y < ε := by
  by_contra! hn
  let K (m : ℕ) := {z : X × X | ε ≤ dist z.1 z.2} ∩
    {z | ∀ k ≤ m, dist (p k z.1) (p k z.2) ≤ error m}
  have hc (m : ℕ) : IsClosed (K m) := by
    refine (isClosed_le continuous_const (continuous_fst.dist continuous_snd)).inter ?_
    simp only [ofPred_forall]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      isClosed_le (((p k).continuous.comp continuous_fst).dist
        ((p k).continuous.comp continuous_snd)) continuous_const
  have hm : Antitone K := by
    intro i j hij z hz
    exact ⟨hz.1, fun k hk ↦ (hz.2 k (hk.trans hij)).trans (error_anti hij)⟩
  have hne (m : ℕ) : (K m).Nonempty := by
    obtain ⟨x, y, h₁, h₂⟩ := hn m
    exact ⟨(x, y), h₂, h₁⟩
  obtain ⟨⟨x, y⟩, hxy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    hm.directed_ge hne (fun m ↦ (hc m).isCompact) hc
  have he : x = y := by
    apply h
    intro k
    by_contra h'
    obtain ⟨m, hm'⟩ := exists_nat_one_div_lt (dist_pos.mpr h')
    exact hm'.not_ge (((mem_iInter.mp hxy (max k m)).2 k (le_max_left _ _)).trans
      (error_anti (le_max_right _ _)))
  have hle : ε ≤ dist x y := (mem_iInter.mp hxy 0).1
  rw [he, dist_self] at hle
  exact hε.not_ge hle

end TopologyByExample.Krzempek
