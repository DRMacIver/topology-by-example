/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Maximum
public import TopologyByExample.Theorems.MaltsevCompact.Lie.CentralParameters
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Model

/-!
# Integral simple-root coordinates of a central logarithm

Convert the zero-winding logarithm from skew matrices to Hermitian
parameters in turns. It is a real combination of coroots and its
vector of simple-root values is integral.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Model

variable {H : Type} [TopologicalSpace H] [Group H] [CompactSpace H] (R : Model H ι)

theorem turns {c : H} (hw : NoWinding c) :
    ∃ Y ∈ R.group.herm, rotation Y = R.ρ c ∧ ∀ B : Block R.group, B.tr Y = 0 := by
  obtain ⟨X, hx, he, ht⟩ := R.logarithm hw
  let r := 2 * Real.pi
  have hr : r ≠ 0 := mul_ne_zero two_ne_zero Real.pi_ne_zero
  let Y := r⁻¹ • (-Complex.I • X)
  refine ⟨Y, R.group.herm.smul_mem _ (R.group.divide hx),?_,?_⟩
  · have hp : period = (r : ℂ) * Complex.I := by simp [r, period]
    have e : Complex.I • (-Complex.I • X) = X := by
      rw [smul_smul, mul_neg, Complex.I_mul_I, neg_neg, one_smul]
    rw [rotation, hp, mul_smul]
    change exp ((r : ℂ) • Complex.I • r⁻¹ • (-Complex.I • X)) = R.ρ c
    rw [smul_comm Complex.I, e,← real_smul, smul_inv_smul₀ hr, he]
  · intro B
    change B.tr (r⁻¹ • (-Complex.I • X)) = 0
    have h : B.tr (-Complex.I • X) = (-Complex.I) • B.tr X := by
      rw [Block.tr, Block.tr, mul_smul_comm, trace_smul]
    rw [B.tr_smul, h, ht, smul_zero, smul_zero]

theorem parameters [ConnectedSpace H] {c : H}
    (hc : ∀ g, c * g = g * c) (hw : NoWinding c) :
    ∃ (T : Cartan R.group) (I : Type) (_ : Fintype I) (F : Cartan.Family T I) (a : I → ℝ),
      F.Full ∧ (∀ i, IntegerValue ((F.matrix *ᵥ a) i)) ∧ rotation (F.sum a).val = R.ρ c := by
  obtain ⟨Y, hy, he, ht⟩ := R.turns hw
  obtain ⟨T, hY⟩ := Cartan.exists_mem hy
  obtain ⟨I, hI, F, hf⟩ := Cartan.Family.exists_full T
  obtain ⟨a, ha⟩ := F.coordinates hf R.connected ⟨Y, hY⟩ ht
  change F.sum a = _ at ha
  have e : rotation (F.sum a).val = R.ρ c := by rw [ha]; exact he
  refine ⟨T, I, hI, F, a, hf, fun i ↦ ?_, e⟩
  rw [F.mulVec]
  exact F.integral_of_central _ (by rw [e]; exact R.commutes hc) i

end Model

end TopologyByExample.MaltsevCompact.Lie
