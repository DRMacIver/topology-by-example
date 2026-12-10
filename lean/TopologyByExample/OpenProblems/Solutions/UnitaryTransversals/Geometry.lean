/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.IsometryGroups.UnitarySOT
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# Finitely many reflections test every unitary

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open scoped InnerProductSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
/-- The unitary which negates the given line and fixes its orthogonal complement. -/
noncomputable def flip (v : H) : UnitarySOT H := (ℂ ∙ v)ᗮ.reflection
lemma flip_sq (v : H) : flip v * flip v = 1 := Submodule.reflection_mul_reflection _
lemma flip_dist {w : H} (hw : ‖w‖ = 1) (x : H) :
    dist (flip w x) x = 2 * ‖inner ℂ w x‖ := by
  change dist ((ℂ ∙ w)ᗮ.reflection x) x = _
  rw [Submodule.reflection_orthogonal_apply, Submodule.reflection_singleton_apply,hw]
  norm_num only [RCLike.ofReal_one, one_pow, div_one, dist_eq_norm]
  rw [show -(2 • (inner ℂ w x) • w - x) - x = -(2 • (inner ℂ w x) • w) by abel, norm_neg,
    ← Nat.cast_smul_eq_nsmul ℂ, norm_smul,norm_smul,hw]
  norm_num

/-- Reflection commutators are close to the identity when both vector coefficients are small. -/
lemma comm_test {w : H} (hw : ‖w‖ = 1) (g : UnitarySOT H) (v : H) :
    dist ((flip w * g * flip w * g⁻¹) v) v ≤
      2 * ‖inner ℂ w (g⁻¹ v)‖ + 2 * ‖inner ℂ w v‖ := by
  let s := flip w
  change dist (s (g (s (g⁻¹ v)))) v ≤ _
  calc
    _ ≤ dist (s (g (s (g⁻¹ v)))) (s v) + dist (s v) v := dist_triangle _ _ _
    _ = _ := by
      rw [UnitarySOT.dist_apply, ← UnitarySOT.apply_inv_self g v,UnitarySOT.dist_apply,
        UnitarySOT.inv_apply_self, UnitarySOT.apply_inv_self]
      rw [flip_dist hw,flip_dist hw]

/-- Uniformly in g, some member of a fixed finite family of reflections has a commutator
with g moving all the test vectors by less than r. -/
lemma finite_reflection_tests (b : ℕ → H) (hb : Orthonormal ℂ b) (F : Finset H)
    {r : ℝ} (hr : 0 < r) : ∃ N : ℕ, ∀ g : UnitarySOT H, ∃ i : Fin N,
      ∀ v ∈ F, dist ((flip (b i) * g * flip (b i) * g⁻¹) v) v < r := by
  classical
  let c := r / 4
  have hc : 0 < c := by dsimp [c]; positivity
  obtain ⟨N,hN⟩ := exists_nat_gt ((2 * ∑ v ∈ F, ‖v‖^2) / c^2)
  refine ⟨N, fun g => ?_⟩
  let q (i : ℕ) (v : H) := ‖inner ℂ (b i) v‖^2 + ‖inner ℂ (b i) (g⁻¹ v)‖^2
  have hs : ∑ i ∈ Finset.range N, ∑ v ∈ F, q i v ≤ 2 * ∑ v ∈ F, ‖v‖^2 := by
    rw [Finset.sum_comm,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro v _
    rw [show (∑ i ∈ Finset.range N, q i v) =
      (∑ i ∈ Finset.range N, ‖inner ℂ (b i) v‖^2) +
      ∑ i ∈ Finset.range N, ‖inner ℂ (b i) (g⁻¹ v)‖^2 from Finset.sum_add_distrib]
    have ha := hb.sum_inner_products_le (s := Finset.range N) v
    have ha' := hb.sum_inner_products_le (s := Finset.range N) (g⁻¹ v)
    rw [UnitarySOT.norm_apply] at ha'
    linarith
  have hex : ∃ i ∈ Finset.range N, ∑ v ∈ F, q i v < c^2 := by
    by_contra! h
    have h' := Finset.sum_le_sum (s := Finset.range N) h
    simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul] at h'
    linarith [(div_lt_iff₀ (sq_pos_of_pos hc)).mp hN]
  obtain ⟨i,hi,he⟩ := hex
  refine ⟨⟨i,Finset.mem_range.mp hi⟩,fun v hv => (comm_test (hb.1 i) g v).trans_lt ?_⟩
  have hq : q i v < c^2 :=
    (Finset.single_le_sum (f := q i) (fun j _ => by dsimp [q]; positivity) hv).trans_lt he
  dsimp [q] at hq
  have a : ‖inner ℂ (b i) v‖ < c := by nlinarith [sq_nonneg ‖inner ℂ (b i) (g⁻¹ v)‖]
  have a' : ‖inner ℂ (b i) (g⁻¹ v)‖ < c := by nlinarith [sq_nonneg ‖inner ℂ (b i) v‖]
  dsimp [c] at a a'
  linarith

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
