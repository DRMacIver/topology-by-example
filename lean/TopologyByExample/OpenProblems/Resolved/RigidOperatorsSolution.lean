/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.OpenProblems.Resolved.BanachSmallFamilies
import TopologyByExample.Theorems.TinyBundle001
import TopologyByExample.OpenProblems.Resolved.RigidOperatorsBranches
import TopologyByExample.OpenProblems.Resolved.RigidOperatorsTests

/-!
# TBE-OP-0290. Complemented copies in both directions without an isomorphism

We adapt P. Koszmider, *A C(K) Banach space which does not have the
Schroeder–Bernstein property*, Studia Math. 212 (2012), 95–117.
The base compactum here comes from the almost disjoint family of Koszmider and
Laustsen (TBE-OP-0752). Three sets of branches test two axes and the diagonal.
The resulting space of continuous functions absorbs a pair of cells by a shift.
Absorbing just one would give an operator of odd index on the scalar columns,
contrary to the three tests.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

open Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Koszmider

open CompactaAndHomogeneity Solutions.SmallAdFamilies

private theorem split {D A E : Type} [TopologicalSpace D] [CompactSpace D]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {m : Marking D A} (p : System m E) :
    ∃ (J : (C(D, ℝ) × E) →L[ℝ] E) (P : E →L[ℝ] (C(D, ℝ) × E)),
      (∀ y, P (J y) = y) ∧ (∀ x, p.row 0 (J (P x)) = (0, (p.row 0 x).2)) ∧
      ∀ x n, p.row (n + 1) (J (P x)) = p.row (n + 1) x := by
  let u (n : ℕ) := (p.row (n + 1)).toLinearMap
  obtain ⟨S, hS⟩ := p.lift u 1 zero_le_one
    (fun x n ↦ by rw [one_mul]; exact p.le _ _) fun x ε hε ↦
      (tendsto_add_atTop_nat 1).eventually (p.null x ε hε)
  let v : ℕ → (C(D, ℝ) × E) →ₗ[ℝ] Row D
    | 0 => LinearMap.inr ℝ _ _ ∘ₗ LinearMap.fst ℝ _ _
    | n + 1 => (p.row n).toLinearMap ∘ₗ LinearMap.snd ℝ _ _
  have hv (y : C(D, ℝ) × E) (n : ℕ) : ‖v n y‖ ≤ 1 * ‖y‖ := by
    rw [one_mul]
    cases n with
    | zero =>
      change ‖((0 : C(D, ℝ)), y.1)‖ ≤ _
      rw [Prod.norm_def, norm_zero, max_eq_right (norm_nonneg _)]
      exact norm_fst_le _
    | succ n => exact (p.le _ y.2).trans (norm_snd_le _)
  obtain ⟨J, hJ⟩ := p.lift v 1 zero_le_one hv fun y ε hε ↦ by
    obtain ⟨N, hN⟩ := eventually_atTop.mp (p.null y.2 ε hε)
    apply eventually_atTop.mpr
    refine ⟨N + 1, fun k hk ↦ ?_⟩
    cases k with
    | zero => omega
    | succ k => exact hN k (by omega)
  let P := (ContinuousLinearMap.snd ℝ _ _ ∘L p.row 0).prod S
  refine ⟨J, P, fun y ↦ Prod.ext ?_ (p.toRows.ext fun n ↦ ?_),
    fun x ↦ hJ (P x) 0, fun x n ↦ ?_⟩
  · change (p.row 0 (J y)).2 = _
    rw [hJ]
    rfl
  · change p.row n (S (J y)) = _
    rw [hS]
    exact hJ y (n + 1)
  · rw [hJ]
    exact hS x n

/-- The Schröder–Bernstein property fails for spaces of real continuous functions
on compact Hausdorff spaces. -/
theorem op0290 : KoszmiderSchroederBernsteinForCk := by
  obtain ⟨D, A, _, _, _, m, hm⟩ := exists_rich
  obtain ⟨H, _, _, _, q, hq⟩ := model m.left m.right
  let p : System m C(H, ℝ) := ⟨q, hq⟩
  obtain ⟨J, P, hP, h0, hs⟩ := split p
  let e : C(D ⊕ H, ℝ) ≃L[ℝ] C(D, ℝ) × C(H, ℝ) := BanachCK.sumEquivProd
  refine ⟨H, D ⊕ H, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, ?_, ?_, ?_⟩
  · intro hi
    obtain ⟨f⟩ := nonempty_equiv_of_isomorphic hi
    let g := f.trans e
    let T := g.symm.toContinuousLinearMap ∘L P
    let R := J ∘L g.toContinuousLinearMap
    apply p.obstruction hm T R
    · intro x
      change g.symm (P (J (g x))) = x
      rw [hP, g.symm_apply_apply]
    · intro x
      change p.row 0 (J (g (g.symm (P x)))) = _
      rw [g.apply_symm_apply, h0]
    · intro x n
      change p.row (n + 1) (J (g (g.symm (P x)))) = _
      rw [g.apply_symm_apply, hs]
  · let i := e.symm.toContinuousLinearMap ∘L ContinuousLinearMap.inr ℝ C(D, ℝ) C(H, ℝ)
    let r := ContinuousLinearMap.snd ℝ C(D, ℝ) C(H, ℝ) ∘L e.toContinuousLinearMap
    refine ⟨i, r, boundedLinearCK i, boundedLinearCK r, fun x ↦ ?_⟩
    exact congrArg Prod.snd (e.apply_symm_apply (0, x))
  · let i := J ∘L e.toContinuousLinearMap
    let r := e.symm.toContinuousLinearMap ∘L P
    refine ⟨i, r, boundedLinearCK i, boundedLinearCK r, fun y ↦ ?_⟩
    change e.symm (P (J (e y))) = y
    rw [hP, e.symm_apply_apply]

end TopologyByExample.OpenProblems.Resolved.Koszmider
