/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin
import Mathlib.Topology.MetricSpace.Lipschitz

/-!
# A Lipschitz envelope of a family of functions

Given continuous functions gᵢ taking values between zero and one, send
a sequence u vanishing at infinity to the supremum of the positive
parts of uᵢgᵢ, including zero among the candidates. The supremum is
continuous even when the family is uncountable. At any positive scale
one needs to control just finitely many coordinates. The map on
coefficients is nonexpansive for the supremum norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.Envelope

variable {I X : Type*} [TopologicalSpace X]

/-- Supremum after including zero, so the empty index type is allowed. -/
def supZero (t : I → ℝ) := sSup (insert 0 (range t))

/-- Bound the supremum and its zero candidate. -/
theorem supZero_le {t : I → ℝ} {r : ℝ} (hr : 0 ≤ r) (ht : ∀ i, t i ≤ r) :
    supZero t ≤ r := by
  refine csSup_le (insert_nonempty _ _) ?_
  rintro _ (rfl | ⟨i, rfl⟩)
  · exact hr
  exact ht i

/-- The supremum is nonnegative. -/
theorem supZero_nonneg {t : I → ℝ} (ht : BddAbove (range t)) : 0 ≤ supZero t :=
  le_csSup (ht.insert 0) (mem_insert _ _)

/-- Each input is bounded by the supremum. -/
theorem le_supZero {t : I → ℝ} (ht : BddAbove (range t)) (i : I) : t i ≤ supZero t :=
  le_csSup (ht.insert 0) (Or.inr (mem_range_self _))

/-- Pointwise errors give the same bound on the two suprema. -/
theorem dist_supZero_le {t s : I → ℝ} (ht : BddAbove (range t)) (hs : BddAbove (range s))
    {r : ℝ} (hr : 0 ≤ r) (h : ∀ i, |t i - s i| ≤ r) : dist (supZero t) (supZero s) ≤ r := by
  rw [Real.dist_eq, abs_sub_le_iff]
  exact ⟨sub_le_iff_le_add'.mpr (supZero_le (add_nonneg (supZero_nonneg hs) hr) (fun i ↦
    (sub_le_iff_le_add'.mp (abs_sub_le_iff.mp (h i)).1).trans
      (add_le_add_left (le_supZero hs i) r))),
    sub_le_iff_le_add'.mpr (supZero_le (add_nonneg (supZero_nonneg ht) hr) (fun i ↦
    (sub_le_iff_le_add'.mp (abs_sub_le_iff.mp (h i)).2).trans
      (add_le_add_left (le_supZero ht i) r)))⟩

variable [TopologicalSpace I] (g : I → C(X, ℝ)) (hg : ∀ i x, g i x ∈ Icc (0 : ℝ) 1)

/-- The weighted positive value at one coordinate. -/
def term (u : C₀(I, ℝ)) (x : X) (i : I) : ℝ := g i x * max (u i) 0

include hg in
/-- Each term lies between zero and the absolute value of its coefficient. -/
theorem term_mem (u : C₀(I, ℝ)) (x : X) (i : I) : term g u x i ∈ Icc 0 ‖u i‖ := by
  refine ⟨mul_nonneg (hg i x).1 (le_max_right _ _),
    (mul_le_of_le_one_left (le_max_right _ _) (hg i x).2).trans ?_⟩
  rw [Real.norm_eq_abs]
  exact max_le (le_abs_self _) (abs_nonneg _)

include hg in
/-- Each family used in the supremum is bounded. -/
theorem bddAbove_term (u : C₀(I, ℝ)) (x : X) : BddAbove (range (term g u x)) := by
  refine ⟨‖u‖, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact (term_mem g hg u x i).2.trans (C0.norm_apply_le _ _)

include hg in
/-- The envelope is a continuous function of the base point. -/
theorem continuous_supZero [DiscreteTopology I] (u : C₀(I, ℝ)) :
    Continuous (fun x ↦ supZero (term g u x)) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have he := half_pos hε
  have ht : ∀ᶠ y in 𝓝 x, ∀ i ∈ {i | ε / 2 ≤ ‖u i‖},
      dist (term g u y i) (term g u x i) < ε / 2 :=
    (eventually_all_finite (C0.finite_norm_ge u he)).mpr fun i _ ↦
      Metric.tendsto_nhds.mp ((g i).continuous.mul continuous_const).continuousAt _ he
  filter_upwards [ht] with y hy
  refine lt_of_le_of_lt (dist_supZero_le (bddAbove_term g hg u y)
    (bddAbove_term g hg u x) he.le ?_) (half_lt_self hε)
  intro i
  by_cases hi : ε / 2 ≤ ‖u i‖
  · rw [← Real.dist_eq]
    exact (hy i hi).le
  have ha := term_mem g hg u x i
  have hb := term_mem g hg u y i
  exact abs_sub_le_iff.mpr ⟨(sub_le_self _ ha.1).trans (hb.2.trans (le_of_not_ge hi)),
    (sub_le_self _ hb.1).trans (ha.2.trans (le_of_not_ge hi))⟩

variable [DiscreteTopology I]

/-- The positive envelope of the weighted family. -/
def positive (hg : ∀ i x, g i x ∈ Icc (0 : ℝ) 1) (u : C₀(I, ℝ)) : C(X, ℝ) :=
  ⟨_, continuous_supZero g hg u⟩

/-- The positive envelope is nonexpansive in its coefficients. -/
theorem lipschitz_positive [CompactSpace X] : LipschitzWith 1 (positive g hg) := by
  refine lipschitzWith_iff_dist_le_mul.mpr fun u v ↦ ?_
  rw [NNReal.coe_one, one_mul, dist_eq_norm, dist_eq_norm]
  refine (ContinuousMap.norm_le _ (norm_nonneg _)).mpr fun x ↦ ?_
  rw [ContinuousMap.sub_apply, ← dist_eq_norm]
  refine dist_supZero_le (bddAbove_term g hg u x) (bddAbove_term g hg v x)
    (norm_nonneg _) fun i ↦ ?_
  rw [term, term, ← mul_sub, abs_mul, abs_of_nonneg (hg i x).1]
  refine (mul_le_of_le_one_left (abs_nonneg _) (hg i x).2).trans
    ((abs_max_sub_max_le_abs _ _ _).trans ?_)
  exact (Real.norm_eq_abs _).ge.trans (C0.norm_apply_le (u - v) i)

end TopologyByExample.BanachCK.Envelope
