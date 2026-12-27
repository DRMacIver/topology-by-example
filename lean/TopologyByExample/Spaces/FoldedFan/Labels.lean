/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Constructions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Labels and widths for a folded Cantor fan

Spokes with eventually constant addresses carry folds. The final digit specifies
the height of the fold. The first place after which the address is constant
controls its radius. Both kinds of fold approximate every address, with radii
tending to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FoldedFan


/-- Addresses in Cantor space. -/
abbrev Address := ℕ → Bool

/-- The two marked heights. -/
def mark (b : Bool) : ℝ := if b then 3 else 1

open Classical in
/-- At which height this address folds, with a default for unfolded spokes. -/
def level (c : Address) : ℝ :=
  mark (decide (∃ n, ∀ i ≥ n, c i = true))

theorem level_cases (c : Address) : level c = 1 ∨ level c = 3 := by
  unfold level mark
  split <;> simp

/-- A constant tail starting at index n. -/
def Stable (c : Address) (n : ℕ) : Prop := ∃ b, ∀ i ≥ n, c i = b

/-- Width scale, decreasing to zero. -/
def size (n : ℕ) : ℝ := (1 / (n + 1 : ℝ)) / 2

theorem size_tendsto : Tendsto size atTop (𝓝 0) := by
  simpa only [size, zero_div, Nat.cast_add, Nat.cast_one] using!
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).div_const 2

open Classical in
/-- Radius of the reflected interval at an address. -/
def radius (c : Address) : ℝ :=
  if h : ∃ n, Stable c n then size (Nat.find h) else 0

theorem bounds (c : Address) : 0 ≤ radius c ∧ radius c ≤ 1 / 2 := by
  unfold radius size
  split
  · refine ⟨by positivity, div_le_div_of_nonneg_right ?_ (by norm_num)⟩
    exact div_le_self (by norm_num) (by simp)
  norm_num

theorem finite_large {ε : ℝ} (he : 0 < ε) : {c | ε ≤ radius c}.Finite := by
  classical
  obtain ⟨N, hn⟩ := eventually_atTop.1 (size_tendsto.eventually (gt_mem_nhds he))
  have hconst (c : Address) (hc : ε ≤ radius c) (i : ℕ) (hi : N ≤ i) : c i = c N := by
    unfold radius at hc
    split at hc
    · next h =>
      have hs : Nat.find h < N := lt_of_not_ge fun hge => (hn _ hge).not_ge hc
      obtain ⟨b, hb⟩ := Nat.find_spec h
      exact (hb i (hs.le.trans hi)).trans (hb N hs.le).symm
    exact (he.not_ge hc).elim
  let f (c : Address) (i : Fin (N + 1)) := c i
  refine Set.Finite.of_injOn (f := f) (fun _ _ => mem_univ _) ?_ Set.finite_univ
  intro c hc d hd h
  funext i
  by_cases hi : i < N
  · exact congrFun h ⟨i, by omega⟩
  exact (hconst _ hc _ (le_of_not_gt hi)).trans
    ((congrFun h ⟨N, Nat.lt_succ_self N⟩).trans (hconst _ hd _ (le_of_not_gt hi)).symm)

/-- Insert a change of digit at position n and keep the subsequent tail constant. -/
def near (c : Address) (b : Bool) (n : ℕ) : Address := fun i =>
  if i < n then c i else if i = n then !b else b

theorem near_tendsto (c : Address) (b : Bool) : Tendsto (near c b) atTop (𝓝 c) := by
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [near, hn]

theorem level_near (c : Address) (b : Bool) (n : ℕ) : level (near c b n) = mark b := by
  have he : (∃ k, ∀ i ≥ k, near c b n i = true) ↔ b = true := by
    constructor
    · rintro ⟨k, hk⟩
      simpa [near, show ¬k + n + 1 < n by omega, show k + n + 1 ≠ n by omega]
        using hk (k + n + 1) (by omega)
    rintro rfl
    exact ⟨n + 1, fun i hi => by simp [near, show ¬i < n by omega, show i ≠ n by omega]⟩
  simp [level, he]

theorem radius_near (c : Address) (b : Bool) (n : ℕ) :
    radius (near c b n) = size (n + 1) := by
  classical
  have h : Stable (near c b n) (n + 1) :=
    ⟨b, fun i hi => by simp [near, show ¬i < n by omega, show i ≠ n by omega]⟩
  have hex : ∃ m, Stable (near c b n) m := ⟨_, h⟩
  have he : Nat.find hex = n + 1 := by
    refine le_antisymm (Nat.find_min' hex h) (le_of_not_gt fun hn => ?_)
    obtain ⟨b', hb⟩ := Nat.find_spec hex
    have ha := (hb n (by omega)).trans (hb (n + 1) (by omega)).symm
    cases b <;> simp [near] at ha
  rw [radius, dite_eq_left hex, he]

end TopologyByExample.FoldedFan
