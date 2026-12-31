/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Basic
public import TopologyByExample.Theorems.PL.Realization.Collar
import Mathlib.Algebra.BigOperators.Field

/-!
# Realization of a simplicial cone

The affine path from the apex to a point of the base has apex coordinate
one minus its parameter, provided the base omits the apex. Conversely,
normalizing the remaining coordinates recovers the endpoint. This works
also when the base has no faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set
open scoped unitInterval

variable {V : Type*} [Fintype V] [DecidableEq V] {K : PreAbstractSimplicialComplex V} {v : V}

/-- The apex, with all its mass on the distinguished vertex. -/
def coneApex (K : PreAbstractSimplicialComplex V) (v : V) : Realization (cone K v) :=
  ⟨fun i ↦ if i = v then 1 else 0, by
    refine ⟨fun i ↦ ?_, ?_, {v}, singleton_mem_cone K v, fun i h ↦ ?_⟩
    · dsimp only
      split
      · exact zero_le_one
      · exact le_rfl
    · rw [Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ _)]
    · by_contra hn
      have hne := mt Finset.mem_singleton.mpr hn
      simp only [ite_eq_right hne, lt_self_iff_false] at h⟩

theorem coneApex_val (K : PreAbstractSimplicialComplex V) (v i : V) :
    (coneApex K v).val i = if i = v then 1 else 0 := rfl

/-- Radial interpolation from the apex to a point of the base complex. -/
def coneRay (K : PreAbstractSimplicialComplex V) (v : V)
    (p : I × Realization K) : Realization (cone K v) :=
  ⟨fun i ↦ p.1.val * p.2.val i + if i = v then 1 - p.1.val else 0, by
    refine ⟨fun i ↦ add_nonneg (mul_nonneg p.1.property.1 (p.2.nonneg _)) ?_,
      ?_, _, insert_mem_cone p.2.support_mem, fun i h ↦ ?_⟩
    · split
      · exact sub_nonneg.mpr p.1.property.2
      · exact le_rfl
    · rw [Finset.sum_add_distrib, ← Finset.mul_sum, p.2.sum_eq_one, mul_one,
        Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ _), add_sub_cancel]
    · rw [Finset.mem_insert]
      by_contra! hn
      have he := (p.2.notMem_support_iff _).mp hn.2
      simp only [ite_eq_right hn.1, he, mul_zero, add_zero, lt_self_iff_false] at h⟩

theorem coneRay_val (t : I) (x : Realization K) (v i : V) :
    (coneRay K v (t, x)).val i = t.val * x.val i + if i = v then 1 - t.val else 0 := rfl

theorem coneRay_val_self (hv : {v} ∉ K) (t : I) (x : Realization K) :
    (coneRay K v (t, x)).val v = 1 - t.val := by
  rw [coneRay_val, x.coord_eq_zero hv, mul_zero, zero_add, ite_eq_left rfl]

theorem coneRay_val_of_ne {i : V} (h : i ≠ v) (t : I) (x : Realization K) :
    (coneRay K v (t, x)).val i = t.val * x.val i := by
  rw [coneRay_val, ite_eq_right h, add_zero]

theorem continuous_coneRay (K : PreAbstractSimplicialComplex V) (v : V) :
    Continuous (coneRay K v) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ Continuous.add
    ((continuous_subtypeVal.comp continuous_fst).mul
      ((Realization.continuous_coord K i).comp continuous_snd)) ?_) _
  by_cases h : i = v
  · simp only [ite_eq_left h]
    exact continuous_const.sub (continuous_subtypeVal.comp continuous_fst)
  · simp only [ite_eq_right h]
    exact continuous_const

@[simp] theorem coneRay_zero (v : V) (x : Realization K) :
    coneRay K v (0, x) = coneApex K v := by
  refine Subtype.ext (funext fun i ↦ ?_)
  rw [coneRay_val, coneApex_val]
  change (0 : ℝ) * x.val i + (if i = v then 1 - 0 else 0) = _
  rw [zero_mul, zero_add, sub_zero]

@[simp] theorem coneRay_one (v : V) (x : Realization K) :
    coneRay K v (1, x) = incl (le_cone K v) x := by
  refine Subtype.ext (funext fun i ↦ ?_)
  rw [coneRay_val, incl_val]
  change (1 : ℝ) * x.val i + (if i = v then 1 - 1 else 0) = _
  simp only [one_mul, sub_self, ite_self, add_zero]

theorem coneRay_ne_apex (hv : {v} ∉ K) {t : I} (ht : t ≠ 0) (x : Realization K) :
    coneRay K v (t, x) ≠ coneApex K v := by
  intro he
  have h := congrArg (fun z ↦ z.val v) he
  rw [coneRay_val_self hv, coneApex_val, ite_eq_left rfl] at h
  exact ht (Subtype.ext (sub_eq_self.mp h))

/-- The radial parameter and base point are unique off the apex. -/
theorem coneRay_inj (hv : {v} ∉ K) {t u : I} (ht : t ≠ 0) {x y : Realization K}
    (h : coneRay K v (t, x) = coneRay K v (u, y)) : t = u ∧ x = y := by
  have he := congrArg (fun z ↦ z.val v) h
  rw [coneRay_val_self hv, coneRay_val_self hv] at he
  have htu : t = u := Subtype.ext (sub_right_inj.mp he)
  subst u
  have hne : t.val ≠ 0 := fun h ↦ ht (Subtype.ext h)
  refine ⟨rfl, Subtype.ext (funext fun i ↦ ?_)⟩
  have hi := congrArg (fun z ↦ z.val i) h
  rw [coneRay_val, coneRay_val] at hi
  exact mul_left_cancel₀ hne (add_right_cancel hi)

private def off (x : Realization K) (v i : V) : ℝ :=
  x.val i - if i = v then x.val v else 0

private theorem off_nonneg (x : Realization K) (v i : V) : 0 ≤ off x v i := by
  unfold off
  by_cases h : i = v
  · rw [h, ite_eq_left rfl, sub_self]
  · rw [ite_eq_right h, sub_zero]
    exact x.nonneg _

private theorem sum_off (x : Realization K) (v : V) : ∑ i, off x v i = 1 - x.val v := by
  unfold off
  rw [Finset.sum_sub_distrib, x.sum_eq_one, Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ _)]

theorem eq_coneApex (x : Realization (cone K v)) (h : x.val v = 1) : x = coneApex K v := by
  refine Subtype.ext (funext fun i ↦ ?_)
  have hi : off x v i ≤ ∑ j, off x v j :=
    Finset.single_le_sum (fun j _ ↦ off_nonneg x v j) (Finset.mem_univ i)
  rw [sum_off, h, sub_self] at hi
  have he := sub_eq_zero.mp (hi.antisymm (off_nonneg _ _ _))
  rw [coneApex_val, he, h]

/-- Every point off the apex lies on a radial segment. -/
theorem exists_coneRay (x : Realization (cone K v)) (hx : x.val v < 1) :
    ∃ (t : I) (y : Realization K), t ≠ 0 ∧ coneRay K v (t, y) = x := by
  let t : I := ⟨1 - x.val v, sub_nonneg.mpr hx.le, sub_le_self _ (x.nonneg _)⟩
  have ht : 0 < t.val := sub_pos.mpr hx
  have hs : x.support.erase v ∈ K := by
    refine x.support_mem.2.resolve_left fun h ↦ ?_
    have hsum : (∑ i, off x v i) ≠ 0 := (sum_off x v).symm ▸ ht.ne'
    obtain ⟨i, _, hi⟩ := Finset.exists_ne_zero_of_sum_ne_zero hsum
    have he : i ≠ v := by
      intro he
      rw [off, he, ite_eq_left rfl, sub_self] at hi
      exact hi rfl
    rw [off, ite_eq_right he, sub_zero] at hi
    exact (Finset.ne_empty_iff_nonempty.mpr
      ⟨i, Finset.mem_erase.mpr ⟨he, (x.mem_support _).mpr ((x.nonneg i).lt_of_ne hi.symm)⟩⟩) h
  let y : Realization K :=
    ⟨fun i ↦ off x v i / t.val, fun i ↦ div_nonneg (off_nonneg _ _ _) ht.le,
      by rw [← Finset.sum_div, sum_off]; exact div_self ht.ne',
      x.support.erase v, hs, fun i hi ↦ by
        have hp := (div_pos_iff_of_pos_right ht).mp hi
        have he : i ≠ v := by
          intro he
          rw [off, he, ite_eq_left rfl, sub_self] at hp
          exact lt_irrefl _ hp
        rw [off, ite_eq_right he, sub_zero] at hp
        exact Finset.mem_erase.mpr ⟨he, (x.mem_support i).mpr hp⟩⟩
  refine ⟨t, y, fun he ↦ ht.ne' (congrArg Subtype.val he), Subtype.ext (funext fun i ↦ ?_)⟩
  rw [coneRay_val]
  change t.val * (off x v i / t.val) + _ = _
  have he : 1 - t.val = x.val v := sub_sub_cancel _ _
  rw [mul_div_cancel₀ _ ht.ne', off, he, sub_add_cancel]

/-- The simplicial cone on a complex not using the apex realizes to a
topological cone over its base. -/
theorem isCone_realization (hv : {v} ∉ K) : IsCone (range (incl (le_cone K v))) := by
  refine IsCone.of_parametrization (coneApex K v) _ (coneRay K v) (continuous_coneRay _ _)
    (coneRay_zero _) (coneRay_one _) (fun _ x ht ↦ coneRay_ne_apex hv ht x)
    (fun _ _ _ _ ht _ ↦ coneRay_inj hv ht) (fun x ↦ ?_)
  rcases (x.le_one v).eq_or_lt with h | h
  · exact Or.inl (eq_coneApex x h)
  · obtain ⟨t, y, _, he⟩ := exists_coneRay x h
    exact Or.inr ⟨t, y, he⟩

end TopologyByExample.PL
