/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphDemands
public import TopologyByExample.Spaces.MooreGraphStrong

/-!
# From simultaneous cutoffs to strong covers

Increase the right thresholds until the chosen members decrease with
the stage. The left thresholds then control the stars of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Bases

open Set Topology TopologicalSpace

variable {X : Type}

private def depth (g : X × ℕ → ℕ) (x : X) : ℕ → ℕ
  | 0 => g (x, 0)
  | n + 1 => max (depth g x n + 1) (g (x, n + 1))

private theorem depth_mono (g : X × ℕ → ℕ) (x : X) : StrictMono (depth g x) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  rw [depth]
  exact Nat.lt_of_succ_le (le_max_left _ _)

private theorem depth_ge (g : X × ℕ → ℕ) (x : X) (n : ℕ) : g (x, n) ≤ depth g x n := by
  cases n with
  | zero => exact le_rfl
  | succ n =>
    rw [depth]
    exact le_max_right _ _

variable [TopologicalSpace X] (B : Bases X)

/-- Solutions to all the demands yield a strong development. -/
theorem strong_of_cutoffs (f g : X × ℕ → ℕ)
    (h : ∀ d r s k, B.Conflict d r s k → s < f d ∨ k < g r) : Nonempty (Strong X) := by
  refine ⟨⟨fun n x ↦ B.U x (depth g x n), fun n x ↦ (B.at_point _ _).2,
    fun n x ↦ (B.at_point _ _).1,
    fun x _ _ h ↦ B.anti _ ((depth_mono g x).monotone h), ?_⟩⟩
  intro x W hw
  obtain ⟨m, hm⟩ := B.basis x W hw
  let d := (x, m)
  obtain ⟨l, hl⟩ := B.basis x _ (B.inner_nhds d (f d))
  let n := max l (f d)
  have hn : l ≤ depth g x n := (le_max_left _ _).trans ((depth_mono g x).id_le n)
  refine ⟨n, fun y hxy ↦ Subset.trans ?_ hm⟩
  obtain ⟨p, hp, hq⟩ := hxy
  intro z hz
  by_contra he
  have hc : B.Conflict d (y, n) (f d) (depth g y n) :=
    ⟨le_max_right _ _, ⟨p, hl (B.anti _ hn hp), hq⟩, z, hz, he⟩
  exact (h _ _ _ _ hc).elim (lt_irrefl _) (depth_ge _ _ _).not_gt

/-- A solution on the whole matrix gives metrizability. -/
theorem metrizable_of_solution [T1Space X]
    (hs : B.matrix.Solvable Set.univ Set.univ) : MetrizableSpace X := by
  obtain ⟨f, g, h⟩ := hs
  obtain ⟨s⟩ := B.strong_of_cutoffs f g fun x y ↦ h x (mem_univ _) y (mem_univ _)
  exact s.metrizable

end TopologyByExample.MooreGraphs.Bases
