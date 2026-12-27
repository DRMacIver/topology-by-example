/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Replacement
public import TopologyByExample.Theorems.HyperspaceDimension.Nonvanishing
import Mathlib.Tactic.TypeStar
import Mathlib.Tactic.Linarith

/-!
# The signed product on three sheets

Take the product of the two outer values divided by the middle one.
On either boundary the two coincident sheets cancel out. This gives
a continuous transfer even though the projection of the three-sheet
space need not admit a continuous section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open UniversalHI

namespace Fold

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] [SecondCountableTopology X]

/-- Signed product transfer through the last constraint. -/
def transfer (n : ℕ) (h : Box X → ℂ) (z : Box X) : ℂ :=
  if score n z < -3 then h (put n z 0) else if 3 < score n z then h (put n z 1)
  else h (put n z 0) * h (put n z 1) / h (put n z (middle (score n z)))

variable {n : ℕ} {h : Box X → ℂ}

theorem transfer_middle :
    EqOn (transfer n h)
      (fun z ↦ h (put n z 0) * h (put n z 1) / h (put n z (middle (score n z))))
      (region n (Icc (-3) 3)) := by
  intro z hz
  simp only [transfer, ite_eq_right (not_lt.mpr hz.2.1), ite_eq_right (not_lt.mpr hz.2.2)]

theorem transfer_left (hn : ∀ z ∈ stage (n + 1), h z ≠ 0) :
    EqOn (transfer n h) (fun z ↦ h (put n z 0)) (region n (Iic (-3))) := by
  intro z hz
  rcases (show score n z ≤ -3 from hz.2).lt_or_eq with e | e
  · exact ite_eq_left e
  have he : z ∈ region n (Icc (-3) 3) := ⟨hz.1, e.ge, e.trans_le (by norm_num)⟩
  rw [transfer_middle he]
  dsimp only
  rw [middle_one (e.trans_le (by norm_num))]
  exact mul_div_cancel_right₀ _ (hn _ (region_one n ⟨hz.1, e.ge⟩))

theorem transfer_right (hn : ∀ z ∈ stage (n + 1), h z ≠ 0) :
    EqOn (transfer n h) (fun z ↦ h (put n z 1)) (region n (Ici 3)) := by
  intro z hz
  rcases (show 3 ≤ score n z from hz.2).lt_or_eq with e | e
  · simp only [transfer, ite_eq_right (show ¬score n z < -3 from by linarith), ite_eq_left e]
  have he : z ∈ region n (Icc (-3) 3) := ⟨hz.1, by rw [← e]; norm_num, e.ge⟩
  rw [transfer_middle he]
  dsimp only
  rw [middle_zero (by rw [← e]; norm_num)]
  exact mul_div_cancel_left₀ _ (hn _ (region_zero n ⟨hz.1, e.ge⟩))

theorem continuous_transfer (hc : ContinuousOn h (stage (n + 1)))
    (hn : ∀ z ∈ stage (n + 1), h z ≠ 0) : ContinuousOn (transfer n h) (stage n) := by
  have h₀ := hc.comp (continuous_put n continuous_const).continuousOn (region_zero n)
  have h₁ := hc.comp (continuous_put n continuous_const).continuousOn (region_one n)
  have hm := hc.comp (continuous_put n (continuous_middle.comp (score n).continuous)).continuousOn
    (region_middle n)
  rw [region_cover]
  refine ContinuousOn.union_of_isClosed
    (ContinuousOn.union_of_isClosed ?_ ?_ (closed_region _ isClosed_Iic)
      (closed_region _ isClosed_Icc)) ?_
    ((closed_region _ isClosed_Iic).union (closed_region _ isClosed_Icc))
    (closed_region _ isClosed_Ici)
  · exact (h₀.mono fun _ (hz : _ ∈ region n (Iic (-3))) ↦
       ⟨hz.1, le_trans hz.2 (by norm_num : (-3 : ℝ) ≤ 3)⟩).congr
      (transfer_left hn)
  · exact (((h₀.mono fun _ (hz : _ ∈ region n (Icc (-3) 3)) ↦ ⟨hz.1, hz.2.2⟩).mul
      (h₁.mono fun _ (hz : _ ∈ region n (Icc (-3) 3)) ↦ ⟨hz.1, hz.2.1⟩)).div hm
       (fun _ hz ↦ hn _ (region_middle n hz))).congr
      transfer_middle
  · exact (h₁.mono fun _ (hz : _ ∈ region n (Ici 3)) ↦
       ⟨hz.1, le_trans (by norm_num : (-3 : ℝ) ≤ 3) hz.2⟩).congr
      (transfer_right hn)

end Fold

end TopologyByExample.HyperspaceDimension
