/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Weights
public import Mathlib.Topology.LocallyFinite
import Mathlib.Tactic.Linarith

/-!
# Pasting along finite-prefix thresholds

The least successful stage need not be continuous. It is locally bounded and
the two candidate stages on a boundary give the same point of the path.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

noncomputable section

namespace TopologyByExample.Banach.Frechet.Control

variable {A : Type*} [MetricSpace A]
variable {E : Type*} [MetricSpace E]

variable {U : Set ((A × (ℕ → E)) × A × (ℕ → E))} (c : Control U)

theorem exists_le (x : A × (ℕ → E)) : ∃ n, 1 ≤ c.w n x := by
  obtain ⟨n, hn⟩ := c.large x
  exact ⟨n, hn.le⟩

/-- The first stage where the score reaches the threshold. -/
def stage (x : A × (ℕ → E)) : ℕ := Nat.find (c.exists_le x)

theorem stage_le (x : A × (ℕ → E)) : 1 ≤ c.w (c.stage x) x :=
  Nat.find_spec (c.exists_le x)

theorem before_stage {x : A × (ℕ → E)} {i : ℕ} (h : i < c.stage x) : c.w i x < 1 :=
  lt_of_not_ge (Nat.find_min (c.exists_le x) h)

/-- The closed set where stage n can be used. -/
def piece (n : ℕ) : Set (A × (ℕ → E)) :=
  {x | 1 ≤ c.w n x} ∩ ⋂ i : Fin n, {x | c.w i x ≤ 1}

theorem isClosed_piece (n : ℕ) : IsClosed (c.piece n) :=
  (isClosed_le continuous_const (c.cont n)).inter <| isClosed_iInter fun i ↦
    isClosed_le (c.cont i) continuous_const

theorem piece_bound {x : A × (ℕ → E)} {n : ℕ} (h : x ∈ c.piece n) {i : ℕ} (hi : i < n) :
    c.w i x ≤ 1 :=
  mem_iInter.mp h.2 ⟨i, hi⟩

theorem mem_piece (x : A × (ℕ → E)) : x ∈ c.piece (c.stage x) :=
  ⟨c.stage_le x, mem_iInter.mpr fun i ↦ (c.before_stage i.isLt).le⟩

theorem pieces_cover : ⋃ n, c.piece n = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨c.stage x, c.mem_piece x⟩

theorem locallyFinite_piece : LocallyFinite c.piece := by
  intro x
  obtain ⟨n, hn⟩ := c.large x
  refine ⟨{y | 1 < c.w n y}, (isOpen_lt continuous_const (c.cont n)).mem_nhds hn,
    (finite_Iic n).subset ?_⟩
  rintro m ⟨y, hy, h⟩
  exact le_of_not_gt fun hm ↦ (not_lt_of_ge (c.piece_bound hy hm)) h

/-- Position on the stage path. At the upper boundary of a piece it is zero. -/
def param (n : ℕ) (x : A × (ℕ → E)) : ℝ := max 0 (2 - c.w n x)

theorem continuous_param (n : ℕ) : Continuous (c.param n) :=
  continuous_const.max (continuous_const.sub (c.cont n))

theorem glue {Y : Type*} (g : ℕ → ℝ → Y) (hend : ∀ n, g n 1 = g (n + 1) 0)
    {m : ℕ} {x : A × (ℕ → E)} (h : x ∈ c.piece m) :
    g (c.stage x) (c.param (c.stage x) x) = g m (c.param m x) := by
  have hle : c.stage x ≤ m := Nat.find_min' (c.exists_le x) h.1
  rcases hle.eq_or_lt with he | hlt
  · rw [he]
  have hw := le_antisymm (c.piece_bound h hlt) (c.stage_le x)
  have hn : 2 ≤ c.w (c.stage x + 1) x := by linarith [c.double (c.stage x) x]
  have hm : c.stage x + 1 = m := le_antisymm hlt (le_of_not_gt fun h' ↦ by
    linarith [c.piece_bound h h'])
  rw [← hm, param, param, hw, max_eq_left (sub_nonpos.mpr hn)]
  norm_num
  exact hend _

theorem stage_of_prefix_eq {x y : A × (ℕ → E)}
    (h : prefixOf (c.stage x) y = prefixOf (c.stage x) x) :
    c.stage y = c.stage x ∧ c.param (c.stage x) y = c.param (c.stage x) x := by
  have hw := c.agree _ x y h
  have hle : c.stage y ≤ c.stage x :=
    Nat.find_min' (c.exists_le y) (show 1 ≤ c.w (c.stage x) y by rw [hw]; exact c.stage_le x)
  refine ⟨le_antisymm hle (le_of_not_gt fun hlt ↦ ?_), by rw [param, param, hw]⟩
  have hy := c.stage_le y
  rw [c.agree _ x y (prefixOf_eq_of_le hle h)] at hy
  exact (c.before_stage hlt).not_ge hy

end TopologyByExample.Banach.Frechet.Control
