/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Phase
public import TopologyByExample.Spaces.PengWuPowers.Generators
public import TopologyByExample.Spaces.PengWuPowers.Multipliers

/-!
# Recovering columns from oscillation differences

Gather the real parameters of rows and columns, and rewrite their vector-valued sum
in the form required for stable approximation on the torus.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (count pulse)

variable {n l : ℕ}

/-- Coefficients and frequencies at the specified row. -/
def dataRow (v : Fin l → Fin n → coeff) (a : Ω) : Row n l :=
  (freq n a, fun j ↦ sample (v j) a)

/-- Parameters of the chosen columns. -/
def dataBatch (n : ℕ) (b : Fin l → Ω) : Batch l := (phase n ∘ b, height n ∘ b)

theorem offsets_data (v : Fin l → Fin n → coeff) (a : Ω)
    {b : Fin l → Ω} (hb : StrictMono b) (d : Fin l → ℤ) :
    Offsets (shifts d (dataRow v a) (dataBatch n b)) := by
  intro r i j h
  exact phase_distinct a r (hb.injective.ne h) (d i) (d j)

theorem apply_counts (v : Fin (l + 1) → Fin n → coeff) (a : Ω)
    {b : Fin (l + 1) → Ω} (hb : StrictMono b) (ha : a < b 0)
    (d : Fin (l + 1) → ℤ) (he : ∀ j, (count a (b j) : ℤ) = count a (b 0) + d j) :
    (∑ j, column n (b j) a • sample (v j) a) =
      realise d (startPhase n a (b 0)) (dataRow v a) (dataBatch n b) := by
  have hcol (j) : column n (b j) a = height n (b j) + ∑ r, pulse
      (startPhase n a (b 0) r + shifts d (dataRow v a) (dataBatch n b) r j) := by
    have hlt := ha.trans_le (hb.monotone (Fin.zero_le j))
    rw [column, ite_eq_left hlt, waves]
    refine congrArg (_ + ·) (Finset.sum_congr rfl fun r _ ↦ ?_)
    have hr : (count a (b j) : ℝ) = count a (b 0) + (d j : ℝ) := by exact_mod_cast he j
    rw [angle, hr, mul_add, add_assoc]
    rfl
  simp_rw [hcol, add_smul, Finset.sum_smul]
  rw [Finset.sum_add_distrib]
  unfold realise mix
  refine congrArg₂ (· + ·) rfl ?_
  exact Finset.sum_comm

end TopologyByExample.PengWuPowers
