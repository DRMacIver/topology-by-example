/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.ContinuousMap.Basic

/-!
# A strong deformation retraction of the symmetric square of the circle

Use the circle parametrised by the unit interval with its two endpoints
identified. Sort the two parameters and slide them apart at equal speeds
until one of them reaches an endpoint. This fixes all pairs containing
the distinguished point and respects both the symmetry of the pair and
the identification of endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.Circle

private noncomputable def gap (u v : I) : ℝ :=
  min (↑(min u v) : ℝ) (1 - ↑(max u v))

private noncomputable def slide (u v t : I) : I × I :=
  (projIcc 0 1 zero_le_one (↑(min u v) - t * gap u v),
   projIcc 0 1 zero_le_one (↑(max u v) + t * gap u v))

private theorem continuous_slide :
    Continuous (fun p : (I × I) × I ↦ slide p.1.1 p.1.2 p.2) := by
  unfold slide gap
  exact (continuous_projIcc.comp (by fun_prop)).prodMk (continuous_projIcc.comp (by fun_prop))

private theorem slide_swap (u v t : I) : slide v u t = slide u v t := by
  simp only [slide, gap, min_comm v u, max_comm v u]

private theorem slide_rest (u v t : I) (h : (t : ℝ) * gap u v = 0) :
    slide u v t = (min u v, max u v) := by
  simp only [slide, h, sub_zero, add_zero, projIcc_val]

private theorem gap_left (u v : I) (h : u = 0 ∨ u = 1) : gap u v = 0 := by
  rcases h with rfl | rfl
  · rw [gap, min_eq_left (show (0 : I) ≤ v from v.property.1), Set.Icc.coe_zero,
      min_eq_left (unitInterval.one_sub_nonneg _)]
  · rw [gap, max_eq_left (show v ≤ (1 : I) from v.property.2), Set.Icc.coe_one, sub_self,
      min_eq_right (unitInterval.nonneg _)]

private theorem slide_one (u v : I) :
    (slide u v 1).1 = 0 ∨ (slide u v 1).2 = 1 := by
  rcases le_total (↑(min u v) : ℝ) (1 - ↑(max u v)) with h | h
  · left
    simp only [slide, gap, min_eq_left h, Set.Icc.coe_one, one_mul, sub_self, projIcc_left]
    rfl
  · right
    simp only [slide, gap, min_eq_right h, Set.Icc.coe_one, one_mul, add_sub_cancel, projIcc_right]
    rfl

variable {X Q : Type*} [TopologicalSpace X] [TopologicalSpace Q] [T2Space Q]

/-- In a Hausdorff symmetric square of a space parametrised once around by a
loop, the pairs containing the loop's basepoint form a strong deformation retract. -/
theorem symmetricSquare_deformation_of_loop (e : I → X) (he : Continuous e) (hs : Surjective e)
    (h₁ : e 1 = e 0) (hi : InjOn e {t | t ≠ 1})
    (q : X × X → Q) (hq : Continuous q) (hsq : Surjective q)
    (hpair : ∀ x y z w, q (x, y) = q (z, w) ↔ ({x, y} : Set X) = {z, w}) :
    ∃ H : Q × I → Q, Continuous H ∧ (∀ z, H (z, 0) = z) ∧
      (∀ z, ∃ x, H (z, 1) = q (e 0, x)) ∧ ∀ x t, H (q (e 0, x), t) = q (e 0, x) := by
  let f (w : I × I) := q (e w.1, e w.2)
  have hf : Continuous f := hq.comp ((he.comp continuous_fst).prodMk (he.comp continuous_snd))
  have hswap (u v : I) : f (v, u) = f (u, v) := (hpair _ _ _ _).mpr (pair_comm _ _)
  have hrest (u v t : I) (h : (t : ℝ) * gap u v = 0) : f (slide u v t) = f (u, v) := by
    rw [slide_rest _ _ _ h]
    rcases le_total u v with huv | hvu
    · rw [min_eq_left huv, max_eq_right huv]
    · rw [min_eq_right hvu, max_eq_left hvu, hswap]
  have hend (u : I) (hu : e u = e 0) : u = 0 ∨ u = 1 := by
    by_cases h : u = 1
    · exact Or.inr h
    exact Or.inl (hi h zero_ne_one hu)
  have hfirst {u u' : I} (h : e u = e u') (v t : I) :
      f (slide u v t) = f (slide u' v t) := by
    by_cases hu : e u = e 0
    · rw [hrest _ _ _ (by rw [gap_left _ _ (hend _ hu), mul_zero]),
        hrest _ _ _ (by rw [gap_left _ _ (hend _ (h.symm.trans hu)), mul_zero])]
      simp only [f, h]
    have huu' : u = u' := hi (fun h' ↦ hu ((congrArg e h').trans h₁))
      (fun h' ↦ hu (h.trans ((congrArg e h').trans h₁))) h
    rw [huu']
  have hboth {u u' v v' : I} (hu : e u = e u') (hv : e v = e v') (t : I) :
      f (slide u v t) = f (slide u' v' t) := by
    rw [hfirst hu, slide_swap v u', hfirst hv, slide_swap u' v']
  have hsf : Surjective f := by
    intro z
    obtain ⟨⟨x, y⟩, rfl⟩ := hsq z
    obtain ⟨u, rfl⟩ := hs x
    obtain ⟨v, rfl⟩ := hs y
    exact ⟨(u, v), rfl⟩
  let r : C((I × I) × I, Q × I) :=
    ⟨fun p ↦ (f p.1, p.2), (hf.comp continuous_fst).prodMk continuous_snd⟩
  have hr : IsQuotientMap r := by
    refine IsQuotientMap.of_surjective_continuous ?_ r.continuous
    rintro ⟨z, t⟩
    obtain ⟨w, rfl⟩ := hsf z
    exact ⟨(w, t), rfl⟩
  let g : C((I × I) × I, Q) :=
    ⟨fun p ↦ f (slide p.1.1 p.1.2 p.2), hf.comp continuous_slide⟩
  have hfac : FactorsThrough g r := by
    rintro ⟨⟨u, v⟩, t⟩ ⟨⟨u', v'⟩, t'⟩ heq
    have ht : t = t' := congrArg Prod.snd heq
    subst t'
    have h : f (u, v) = f (u', v') := congrArg Prod.fst heq
    rcases pair_eq_pair_iff.mp ((hpair _ _ _ _).mp h) with ⟨hu, hv⟩ | ⟨hu, hv⟩
    · exact hboth hu hv t
    · exact (hboth hu hv t).trans (congrArg f (slide_swap u' v' t))
  let H := hr.lift g hfac
  have hH (u v t : I) : H (f (u, v), t) = f (slide u v t) :=
    DFunLike.congr_fun (hr.lift_comp g hfac) ((u, v), t)
  refine ⟨H, H.continuous, fun z ↦ ?_, fun z ↦ ?_, fun x t ↦ ?_⟩
  · obtain ⟨⟨u, v⟩, rfl⟩ := hsf z
    exact (hH u v 0).trans (hrest _ _ _ (zero_mul _))
  · obtain ⟨⟨u, v⟩, rfl⟩ := hsf z
    rw [hH]
    rcases slide_one u v with hu | hv
    · exact ⟨e (slide u v 1).2, by simp only [f, hu]⟩
    · refine ⟨e (slide u v 1).1, ?_⟩
      simp only [f, hv, h₁]
      exact (hpair _ _ _ _).mpr (pair_comm _ _)
  · obtain ⟨v, rfl⟩ := hs x
    exact (hH 0 v t).trans (hrest _ _ _ (by rw [gap_left _ _ (Or.inl rfl), mul_zero]))

/-- In the symmetric square of the circle, the pairs containing the distinguished
point form a strong deformation retract. This holds in every Hausdorff model. -/
theorem symmetricSquare_deformation (q : Circle × Circle → Q) (hq : Continuous q)
    (hsq : Surjective q) (hpair : ∀ x y z w, q (x, y) = q (z, w) ↔
      ({x, y} : Set Circle) = {z, w}) :
    ∃ (p : Circle) (H : Q × I → Q), Continuous H ∧ (∀ z, H (z, 0) = z) ∧
      (∀ z, ∃ x, H (z, 1) = q (p, x)) ∧ ∀ x t, H (q (p, x), t) = q (p, x) := by
  let j : AddCircle (1 : ℝ) ≃ₜ Circle := AddCircle.homeomorphCircle one_ne_zero
  let e (t : I) := j ((t : ℝ) : AddCircle (1 : ℝ))
  refine ⟨e 0, symmetricSquare_deformation_of_loop e
    (j.continuous.comp ((AddCircle.continuous_mk' _).comp continuous_subtypeVal))
      ?_ ?_ ?_ q hq hsq hpair⟩
  · intro z
    obtain ⟨y, rfl⟩ := j.surjective z
    obtain ⟨r, hr, rfl⟩ := AddCircle.eq_coe_Ico y
    exact ⟨⟨r, hr.1, hr.2.le⟩, rfl⟩
  · exact congrArg j (AddCircle.coe_period _)
  · have hm (t : I) (ht : t ≠ 1) : (t : ℝ) ∈ Ico 0 (0 + 1 : ℝ) := by
      rw [zero_add]
      exact ⟨t.property.1, lt_of_le_of_ne t.property.2 (fun h ↦ ht (Subtype.ext h))⟩
    intro u hu v hv huv
    exact Subtype.ext (AddCircle.injOn_coe_Ico (1 : ℝ) 0 (hm u hu) (hm v hv) (j.injective huv))

end TopologyByExample.Circle
