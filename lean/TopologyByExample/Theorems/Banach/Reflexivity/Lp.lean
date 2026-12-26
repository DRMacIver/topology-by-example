/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.LpDual
public import TopologyByExample.Theorems.Banach.Reflexivity.Pairing
public import TopologyByExample.Theorems.Banach.Reflexivity.Smulian

/-!
# Reflexivity of ℓᵖ sums

For 1 < p < ∞ the ℓᵖ sum of any family of reflexive real normed spaces
is reflexive. In particular, this applies to scalar-valued spaces over
arbitrary index sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open NormedSpace
open scoped ENNReal

namespace TopologyByExample.Banach

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
  {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- If the summands are reflexive, the duality pairing also represents every
functional on the ℓᑫ sum of the dual spaces for q finite. -/
theorem lpDualPairing_flip_surjective (p : ℝ≥0∞) [Fact (1 ≤ p)] {q : ℝ≥0∞}
    [Fact (1 ≤ q)] [p.HolderConjugate q] (hq : q ≠ ∞) (h : ∀ i, IsReflexive (E i)) :
    Function.Surjective (lpDualPairing E p q).flip := by
  intro Φ
  obtain ⟨u, rfl⟩ := lpDualPairing_surjective p hq Φ
  choose x hx using fun i ↦ h i (u i)
  have hm : Memℓp x p := (lp.memℓp u).mono' fun i ↦ by
    rw [← hx i]
    exact ((inclusionInDoubleDualLi ℝ).norm_map (x i)).symm.le
  refine ⟨⟨x, hm⟩, ContinuousLinearMap.ext fun y ↦ ?_⟩
  rw [ContinuousLinearMap.flip_apply, lpDualPairing_apply, lpDualPairing_apply]
  exact tsum_congr fun i ↦ DFunLike.congr_fun (hx i) (y i)

/-- An arbitrary ℓᵖ sum of reflexive spaces is reflexive for 1 < p < ∞. -/
theorem isReflexive_lpSum (hp : 1 < p) (hp' : p < ∞) (h : ∀ i, IsReflexive (E i)) :
    IsReflexive (lp E p) := by
  let q := p.conjExponent
  have : Fact (1 ≤ q) := ⟨ENNReal.HolderConjugate.one_le q p⟩
  have hq : q < ∞ := (ENNReal.HolderConjugate.lt_top_iff_one_lt q p).mpr hp
  refine isReflexive_of_pairing (lpDualPairing E p q).flip
    (lpDualPairing_flip_surjective p hq.ne h) ?_
  exact lpDualPairing_surjective q hp'.ne

/-- The real space ℓᵖ over any index set is reflexive for 1 < p < ∞. -/
theorem isReflexive_lp (ι : Type*) (hp : 1 < p) (hp' : p < ∞) :
    IsReflexive (lp (fun _ : ι ↦ ℝ) p) :=
  isReflexive_lpSum hp hp' fun _ ↦ isReflexive_of_properSpace ℝ

end TopologyByExample.Banach
