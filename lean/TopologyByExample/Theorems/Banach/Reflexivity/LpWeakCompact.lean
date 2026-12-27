/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.LpCluster
public import TopologyByExample.Theorems.Banach.Reflexivity.Goldstine
public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# Weak compactness in ℓᵖ sums

For 1 < p < ∞, a bounded set in an ℓᵖ sum is relatively weakly compact
if its coordinate images are relatively weakly compact. The summands
themselves need not be reflexive. This gives a useful criterion for
reflexivity of closed subspaces of such sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric NormedSpace
open scoped ENNReal

namespace TopologyByExample.Banach

/-- A closed subspace whose unit ball is relatively weakly compact in
the ambient space is reflexive. -/
theorem isReflexive_submodule_of_isCompact_weak {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] (M : Submodule ℝ E)
    (hm : IsClosed (M : Set E))
    (hc : IsCompact (closure (toWeakSpace ℝ E '' (M.subtype '' closedBall (0 : M) 1)))) :
    IsReflexive M := by
  refine isReflexive_of_unitBall fun Φ hΦ ↦ ?_
  have h : Φ.toWeakDual ∈ closure (inclusionInDoubleDualWeak ℝ M ''
      (toWeakSpace ℝ M '' closedBall (0 : M) 1)) := by
    rw [image_image]
    exact goldstine Φ hΦ
  obtain ⟨y, hy, he⟩ := exists_eval_of_isCompact_weak_image h hc
    (fun ψ ↦ ψ.comp M.subtypeL) (fun _ _ _ ↦ rfl)
  have hy' : y ∈ M := by
    apply (toWeakSpace ℝ E).injective.mem_set_image.mp
    exact (isClosed_weak_image hm M.convex).closure_subset
      (closure_mono (image_mono (image_subset_iff.mpr fun x _ ↦ x.property)) hy)
  let x : M := ⟨y, hy'⟩
  refine ⟨x, ContinuousLinearMap.ext fun f ↦ ?_⟩
  obtain ⟨g, hg, _⟩ := exists_extension_norm_eq M f
  have heq : g.comp M.subtypeL = f := ContinuousLinearMap.ext hg
  exact (hg x).symm.trans ((he g).symm.trans (congrArg Φ heq))

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)] {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- Relative weak compactness in an ℓᵖ sum follows from a common norm
bound and relative weak compactness in each coordinate. -/
theorem isCompact_weak_closure_lp (hp : 1 < p) (hp' : p < ∞)
    {s : Set (lp E p)} (hb : Bornology.IsBounded s)
    (hc : ∀ i, IsCompact (closure (toWeakSpace ℝ (E i) '' ((fun x : lp E p ↦ x i) '' s)))) :
    IsCompact (closure (toWeakSpace ℝ (lp E p) '' s)) := by
  apply NormedSpace.isCompact_closure_of_isBounded
  · rwa [(toWeakSpace ℝ (lp E p)).injective.preimage_image]
  intro Φ hΦ
  let q := p.conjExponent
  have : Fact (1 ≤ q) := ⟨ENNReal.HolderConjugate.one_le q p⟩
  have hq : q < ∞ := (ENNReal.HolderConjugate.lt_top_iff_one_lt q p).mpr hp
  obtain ⟨u, hu⟩ := lpDualPairing_surjective p hq.ne (Φ.toStrongDual.comp (lpDualPairing E p q))
  choose x hx using fun i ↦ exists_eval_lp_coordinate hΦ hu i (hc i)
  have hm : Memℓp x p := (lp.memℓp u).mono' fun i ↦ by
    rw [← hx i]
    exact ((inclusionInDoubleDualLi ℝ).norm_map (x i)).symm.le
  refine ⟨toWeakSpace ℝ (lp E p) ⟨x, hm⟩, ?_⟩
  change inclusionInDoubleDual ℝ (lp E p) ⟨x, hm⟩ = Φ.toStrongDual
  refine ContinuousLinearMap.ext fun f ↦ ?_
  obtain ⟨v, rfl⟩ := lpDualPairing_surjective q hp'.ne f
  change lpDualPairing E p q v ⟨x, hm⟩ = (Φ.toStrongDual.comp (lpDualPairing E p q)) v
  rw [← hu, lpDualPairing_apply, lpDualPairing_apply]
  exact tsum_congr fun i ↦ DFunLike.congr_fun (hx i) (v i)

end TopologyByExample.Banach
