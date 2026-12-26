/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle032

/-!
# Controlling the nonsingular terms of a vector-valued wave

One column is designated at each frequency. Remove its oscillating term before taking the
limit at a pole. The remaining sum is continuous there when the offsets are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (pulse wave)

variable {n l : ℕ}

/-- Sum of the shifted columns against vector coefficients. -/
def mix (v : Fin l → Fin n → ℝ) (z : Fin l → ℝ) (s : Fin n → Fin l → ℝ) (x : Fin n → ℝ) :
    Fin n → ℝ :=
  (∑ j, z j • v j) + ∑ r, ∑ j, pulse (x r + s r j) • v j

/-- The part left after removing each designated term. -/
def regular (v : Fin l → Fin n → ℝ) (z : Fin l → ℝ) (s : Fin n → Fin l → ℝ)
    (p : Fin n → Fin l) (x : Fin n → ℝ) : Fin n → ℝ :=
  (∑ j, z j • v j) + ∑ r, ∑ j ∈ Finset.univ.erase (p r), pulse (x r + s r j) • v j

theorem regular_mem (v : Fin l → Fin n → ℝ) (z : Fin l → ℝ) (s : Fin n → Fin l → ℝ)
    (p : Fin n → Fin l) (x : Fin n → ℝ) : regular v z s p x ∈ Submodule.span ℝ (range v) := by
  let M := Submodule.span ℝ (range v)
  have hm (j) : v j ∈ M := Submodule.subset_span (mem_range_self j)
  exact M.add_mem (Submodule.sum_mem _ fun j _ ↦ M.smul_mem _ (hm j))
    (Submodule.sum_mem _ fun _ _ ↦ Submodule.sum_mem _ fun j _ ↦ M.smul_mem _ (hm j))

theorem mix_split (v : Fin l → Fin n → ℝ) (z : Fin l → ℝ) (s : Fin n → Fin l → ℝ)
    (p : Fin n → Fin l) (x : Fin n → ℝ) :
    mix v z s x = regular v z s p x + ∑ r, pulse (x r + s r (p r)) • v (p r) := by
  unfold mix regular
  rw [add_assoc, ← Finset.sum_add_distrib]
  exact congrArg (_ + ·) (Finset.sum_congr rfl fun r _ ↦
    (Finset.sum_erase_add _ _ (Finset.mem_univ (p r))).symm)

theorem fract_continuous {x : ℝ} (h : Int.fract x ≠ 0) : ContinuousAt Int.fract x :=
  continuousAt_fract fun e ↦ h (Int.fract_eq_zero_iff.mpr ⟨_, e.symm⟩)

theorem pulse_continuous {x : ℝ} (h : Int.fract x ≠ 0) : ContinuousAt pulse x := by
  have hi := (fract_continuous h).inv₀ h
  exact hi.mul (Real.continuous_sin.continuousAt.comp hi)

/-- Pairwise distinct offsets modulo one at each frequency. -/
def Offsets (s : Fin n → Fin l → ℝ) : Prop :=
  ∀ r i j, i ≠ j → Int.fract (-s r i + s r j) ≠ 0

/-- The joint pole of the designated terms. -/
def poles (s : Fin n → Fin l → ℝ) (p : Fin n → Fin l) : Fin n → ℝ :=
  fun r ↦ -s r (p r)

theorem regular_continuous (v : Fin l → Fin n → ℝ) (z : Fin l → ℝ) {s : Fin n → Fin l → ℝ}
    (hs : Offsets s) (p : Fin n → Fin l) : ContinuousAt (regular v z s p) (poles s p) := by
  unfold regular
  refine tendsto_const_nhds.add (tendsto_finsetSum _ fun r _ ↦
    tendsto_finsetSum _ fun j hj ↦ Tendsto.smul ?_ tendsto_const_nhds)
  exact (pulse_continuous (hs r (p r) j (Finset.mem_erase.mp hj).1.symm)).tendsto.comp
    (((continuous_apply r).add continuous_const).tendsto _)

end TopologyByExample.PengWuPowers
