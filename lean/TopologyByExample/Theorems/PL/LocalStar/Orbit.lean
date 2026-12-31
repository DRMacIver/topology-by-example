/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocalStar.Reweight

/-!
# Moving a point towards a subface

Positive reweighting can move a point arbitrarily close to any point
of its closed simplex. The homeomorphisms used for this purpose preserve
every point's support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Filter Topology Set

namespace Realization

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V}
  {x y : Realization K}

private theorem reweight_to_segment (h : x.support ⊆ y.support) {t : ℝ} (ht : 0 < t) :
    ∃ f : Realization K ≃ₜ Realization K,
      (f y).val = (fun i ↦ (x.val i + t * y.val i) / (1 + t)) ∧
      ∀ z, (f z).support = z.support := by
  let a (i : V) := x.val i / y.val i + t
  have ha (i) : 0 < a i := add_pos_of_nonneg_of_pos
    (div_nonneg (x.nonneg i) (y.nonneg i)) ht
  have hi (i) : a i * y.val i = x.val i + t * y.val i := by
    unfold a
    rw [add_mul]
    by_cases hy : y.val i = 0
    · have hx := (x.notMem_support_iff i).mp (mt (fun hi ↦ h hi) ((y.notMem_support_iff i).mpr hy))
      rw [hy, hx, mul_zero]
    rw [div_mul_cancel₀ _ hy]
  have hs : ∑ i, a i * y.val i = 1 + t := by
    simp_rw [hi]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, x.sum_eq_one, y.sum_eq_one, mul_one]
  refine ⟨reweightHomeomorph K ha, funext fun i ↦ ?_, support_reweight ha⟩
  change (reweight ha y).val i = _
  rw [reweight_val, hi, hs]

/-- A point can be moved arbitrarily near any point of the closed simplex
that it spans, by a homeomorphism preserving every support. -/
theorem exists_homeomorph_of_support_subset (h : x.support ⊆ y.support)
    {U : Set (Realization K)} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ f : Realization K ≃ₜ Realization K, f y ∈ U ∧ ∀ z, (f z).support = z.support := by
  obtain ⟨W, hw, hpre⟩ := isOpen_induced_iff.mp ho
  let F (t : ℝ) (i : V) := (x.val i + t * y.val i) / (1 + t)
  have hzero : F 0 = x.val := by
    funext i
    dsimp only [F]
    rw [zero_mul, add_zero, add_zero, div_one]
  have hcont : ContinuousAt F 0 := by
    refine continuousAt_pi.mpr fun i ↦ ?_
    exact (continuousAt_const.add (continuousAt_id.mul continuousAt_const)).div
      (continuousAt_const.add continuousAt_id) (show (1 : ℝ) + 0 ≠ 0 by simp)
  have h₀ : F 0 ∈ W := by
    rw [hzero]
    exact (show x ∈ Subtype.val ⁻¹' W by rw [hpre]; exact hx)
  have hF : ∀ᶠ t in 𝓝[>] (0 : ℝ), F t ∈ W :=
    (hcont.tendsto.mono_left nhdsWithin_le_nhds).eventually (hw.eventually_mem h₀)
  obtain ⟨t, ht, hW⟩ := (eventually_mem_nhdsWithin.and hF).exists
  obtain ⟨f, hf, hs⟩ := reweight_to_segment h ht
  refine ⟨f, ?_, hs⟩
  rw [← hpre, mem_preimage, hf]
  exact hW

end Realization

end TopologyByExample.PL
