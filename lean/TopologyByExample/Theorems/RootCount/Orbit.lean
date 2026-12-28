/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.RootSystem.Base

/-!
# An endomorphism commuting with every reflection

Sum the maps taking a vector to its coroot evaluation times the corresponding
root over the positive roots. This gives half the sum over all roots. Thus it
commutes with the reflections, and is scalar by irreducibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RootCount

open Finset RootPairing Module

variable {ι K M N : Type*} [Field K] [CharZero K] [AddCommGroup M] [Module K M]
  [AddCommGroup N] [Module K N] {P : RootPairing ι K M N} [Fintype ι]

/-- The rank-one endomorphism associated to a root and coroot. -/
def term (P : RootPairing ι K M N) (i : ι) : End K M :=
  (P.coroot' i).smulRight (P.root i)

open scoped Classical in
/-- Sum of the rank-one endomorphisms over the positive roots. -/
def half (b : P.Base) : End K M := ∑ i ∈ univ.filter b.IsPos, term P i

variable (b : P.Base)

theorem double_half : half b + half b = ∑ i, term P i := by
  classical
  let := P.indexNeg
  have e : half b = ∑ i ∈ univ.filter (¬b.IsPos ·), term P i := by
    refine sum_equiv (Equiv.neg ι) ?_ ?_
    · intro i
      simp only [mem_filter, mem_univ, true_and, Equiv.neg_apply, Base.IsPos.neg_iff_not,
        not_not]
    · intro i _
      ext x
      simp [term, coroot']
  exact (congrArg (half b + ·) e).trans (sum_filter_add_sum_filter_not _ b.IsPos _)

theorem reflection_half (j : ι) (x : M) :
    P.reflection j (half b x) = half b (P.reflection j x) := by
  apply smul_right_injective M (two_ne_zero : (2 : K) ≠ 0)
  dsimp only
  rw [two_smul, two_smul, ← map_add, ← LinearMap.add_apply, ← LinearMap.add_apply,
    double_half]
  simp only [LinearMap.sum_apply, map_sum]
  refine Fintype.sum_equiv (P.reflectionPerm j) _ _ ?_
  intro i
  simp only [term, LinearMap.smulRight_apply, map_smul, root_reflectionPerm,
    coroot'_reflection, reflectionPerm_self]

theorem half_root (i : ι) : ∃ c : K, half b (P.root i) = c • P.root i := by
  let x := half b (P.root i)
  have e : x - (P.coroot' i x) • P.root i = -x := by
    rw [← P.reflection_apply]
    simp only [x, reflection_half, P.reflection_apply_self, map_neg]
  refine ⟨(2 : K)⁻¹ * P.coroot' i x, ?_⟩
  have h : (P.coroot' i x) • P.root i = x - -x := by rw [← e, sub_sub_cancel]
  rw [mul_smul, h, sub_neg_eq_add, ← two_smul K, inv_smul_smul₀ two_ne_zero]

theorem scalar [P.IsIrreducible] (i : ι) : ∃ c : K, half b = c • LinearMap.id := by
  obtain ⟨c, hc⟩ := half_root b i
  let W := LinearMap.ker (half b - c • LinearMap.id)
  have hW (x : M) : x ∈ W ↔ half b x = c • x := by
    simp [W, sub_eq_zero]
  have hne : W ≠ ⊥ := W.ne_bot_iff.mpr ⟨_, (hW _).mpr hc, P.ne_zero i⟩
  have ht : W = ⊤ := by
    refine IsIrreducible.eq_top_of_invtSubmodule_reflection (P := P) W ?_ hne
    intro j
    refine (End.mem_invtSubmodule _).mpr fun x hx ↦ ?_
    apply (hW (P.reflection j x)).mpr
    rw [← reflection_half, (hW x).mp hx, map_smul]
  refine ⟨c, ?_⟩
  ext x
  exact (hW x).mp (by rw [ht]; trivial)

end TopologyByExample.RootCount
