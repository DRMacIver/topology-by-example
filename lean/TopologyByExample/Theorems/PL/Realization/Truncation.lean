/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Radial
import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic.Linarith

/-!
# A collar in a simplicial cone

Truncate the cone where the apex coordinate reaches the largest of the
other coordinates. Starting at a base point with maximum weight m, add
mass t m at the apex and normalize. The parameter is the ratio of the
apex coordinate to the largest remaining coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set
open scoped unitInterval

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V} {v : V}

namespace Realization

/-- The largest barycentric coordinate. -/
def maxCoord (x : Realization K) : ℝ :=
  Finset.univ.sup' (x.support_nonempty.mono (Finset.subset_univ _)) x.val

theorem le_maxCoord (x : Realization K) (i : V) : x.val i ≤ x.maxCoord :=
  Finset.le_sup' _ (Finset.mem_univ i)

theorem maxCoord_pos (x : Realization K) : 0 < x.maxCoord := by
  obtain ⟨i, hi⟩ := x.support_nonempty
  exact ((x.mem_support i).mp hi).trans_le (x.le_maxCoord i)

theorem exists_maxCoord (x : Realization K) : ∃ i, x.val i = x.maxCoord := by
  obtain ⟨i, _, hi⟩ := Finset.exists_mem_eq_sup'
    (x.support_nonempty.mono (Finset.subset_univ _)) x.val
  exact ⟨i, hi.symm⟩

theorem continuous_maxCoord (K : PreAbstractSimplicialComplex V) :
    Continuous (maxCoord (K := K)) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  exact ContinuousAt.finset_sup'_apply (f := fun i (y : Realization K) ↦ y.val i)
    (x.support_nonempty.mono (Finset.subset_univ _)) fun i _ ↦ (continuous_coord K i).continuousAt

end Realization

theorem collarDenom_pos (t : I) (x : Realization K) :
    0 < 1 + t.val * x.maxCoord :=
  add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg t.property.1 x.maxCoord_pos.le)

/-- The radial coordinate left after adding a proportion of the largest mass. -/
def collarRadius (t : I) (x : Realization K) : I :=
  ⟨1 / (1 + t.val * x.maxCoord), (div_pos zero_lt_one (collarDenom_pos t x)).le,
    (div_le_iff₀ (collarDenom_pos t x)).mpr (by
      rw [one_mul]
      exact le_add_of_nonneg_right (mul_nonneg t.property.1 x.maxCoord_pos.le))⟩

theorem collarRadius_pos (t : I) (x : Realization K) : 0 < (collarRadius t x).val :=
  div_pos zero_lt_one (collarDenom_pos t x)

theorem collarRadius_eq_iff (r t : I) (x : Realization K) :
    r = collarRadius t x ↔ 1 - r.val = t.val * (r.val * x.maxCoord) := by
  rw [Subtype.ext_iff]
  change r.val = 1 / (1 + t.val * x.maxCoord) ↔ _
  rw [eq_div_iff (collarDenom_pos t x).ne']
  constructor <;> intro h <;> linarith only [h]

theorem collarRadius_zero (x : Realization K) : collarRadius 0 x = 1 := by
  refine Subtype.ext ?_
  change (1 : ℝ) / (1 + 0 * x.maxCoord) = 1
  rw [zero_mul, add_zero, div_one]

private theorem continuous_radius (K : PreAbstractSimplicialComplex V) :
    Continuous (fun p : I × Realization K ↦ collarRadius p.1 p.2) :=
  Continuous.subtype_mk (continuous_const.div (continuous_const.add
    ((continuous_subtypeVal.comp continuous_fst).mul
      ((Realization.continuous_maxCoord K).comp continuous_snd)))
      fun p ↦ (collarDenom_pos p.1 p.2).ne') _

variable [DecidableEq V]

/-- The product collar on the base of a cone, up to the first point on each
radial segment where the apex weight is maximal. -/
def coneCollar (K : PreAbstractSimplicialComplex V) (v : V)
    (p : I × Realization K) : Realization (cone K v) :=
  coneRay K v (collarRadius p.1 p.2, p.2)

theorem continuous_coneCollar (K : PreAbstractSimplicialComplex V) (v : V) :
    Continuous (coneCollar K v) :=
  (continuous_coneRay K v).comp ((continuous_radius K).prodMk continuous_snd)

@[simp] theorem coneCollar_zero (v : V) (x : Realization K) :
    coneCollar K v (0, x) = incl (le_cone K v) x := by
  change coneRay K v (collarRadius 0 x, x) = _
  rw [collarRadius_zero, coneRay_one]

theorem coneCollar_val (hv : {v} ∉ K) (t : I) (x : Realization K) :
    (coneCollar K v (t, x)).val v = t.val * ((collarRadius t x).val * x.maxCoord) :=
  (coneRay_val_self hv _ _).trans ((collarRadius_eq_iff _ t x).mp rfl)

theorem coneCollar_val_pos (hv : {v} ∉ K) {t : I} (ht : t ≠ 0) (x : Realization K) :
    0 < (coneCollar K v (t, x)).val v := by
  rw [coneCollar_val hv]
  exact mul_pos (t.property.1.lt_of_ne (fun h ↦ ht (Subtype.ext h.symm)))
    (mul_pos (collarRadius_pos _ _) x.maxCoord_pos)

theorem coneCollar_injective (hv : {v} ∉ K) : Function.Injective (coneCollar K v) := by
  rintro ⟨t, x⟩ ⟨u, y⟩ h
  obtain ⟨hr, rfl⟩ := coneRay_inj hv
    (show collarRadius t x ≠ 0 from fun he ↦ (collarRadius_pos _ _).ne' (congrArg Subtype.val he)) h
  have h' := congrArg (fun z ↦ z.val v) h
  rw [coneCollar_val hv, coneCollar_val hv, hr] at h'
  exact Prod.ext (Subtype.ext (mul_right_cancel₀
    (mul_pos (collarRadius_pos _ _) x.maxCoord_pos).ne' h')) rfl

theorem coneCollar_val_of_ne {i : V} (hi : i ≠ v) (t : I) (x : Realization K) :
    (coneCollar K v (t, x)).val i = (collarRadius t x).val * x.val i :=
  coneRay_val_of_ne hi _ _

omit [DecidableEq V] in
private theorem exists_maxCoord_ne (hv : {v} ∉ K) (x : Realization K) :
    ∃ i ≠ v, x.val i = x.maxCoord := by
  obtain ⟨i, hi⟩ := x.exists_maxCoord
  exact ⟨i, fun he ↦ x.maxCoord_pos.ne ((x.coord_eq_zero hv).symm.trans
    (he ▸ hi)), hi⟩

/-- On the outer edge of the collar, and only there, the apex has maximal weight. -/
theorem coneCollar_max_iff (hv : {v} ∉ K) (t : I) (x : Realization K) :
    (∀ i, (coneCollar K v (t, x)).val i ≤ (coneCollar K v (t, x)).val v) ↔ t = 1 := by
  constructor
  · intro h
    obtain ⟨i, hi, hm⟩ := exists_maxCoord_ne hv x
    specialize h i
    rw [coneCollar_val_of_ne hi, coneCollar_val hv, hm] at h
    have hp := mul_pos (collarRadius_pos t x) x.maxCoord_pos
    have ht : (1 : ℝ) ≤ t.val :=
      le_of_mul_le_mul_right ((one_mul _).le.trans h) hp
    exact Subtype.ext (t.property.2.antisymm ht)
  · rintro rfl i
    by_cases hi : i = v
    · rw [hi]
    rw [coneCollar_val_of_ne hi, coneCollar_val hv, show (1 : I).val = 1 from rfl,
      one_mul]
    exact mul_le_mul_of_nonneg_left (x.le_maxCoord i) (collarRadius_pos _ _).le

/-- The collar fills precisely the part of the cone where another vertex
carries at least as much weight as the apex. -/
theorem mem_range_coneCollar_iff (hv : {v} ∉ K) (z : Realization (cone K v)) :
    z ∈ range (coneCollar K v) ↔ ∃ i ≠ v, z.val v ≤ z.val i := by
  constructor
  · rintro ⟨⟨t, x⟩, rfl⟩
    obtain ⟨i, hi, hm⟩ := exists_maxCoord_ne hv x
    refine ⟨i, hi, ?_⟩
    rw [coneCollar_val_of_ne hi, coneCollar_val hv, hm]
    exact mul_le_of_le_one_left (mul_pos (collarRadius_pos _ _) x.maxCoord_pos).le t.property.2
  · rintro ⟨i, hi, h⟩
    have hz : z.val v < 1 := by
      refine (z.le_one v).lt_of_ne fun he ↦ ?_
      rw [eq_coneApex z he, coneApex_val, coneApex_val, ite_eq_left rfl, ite_eq_right hi] at h
      exact zero_lt_one.not_ge h
    obtain ⟨r, x, hr, rfl⟩ := exists_coneRay z hz
    rw [coneRay_val_self hv, coneRay_val_of_ne hi] at h
    have hp : 0 < r.val := r.property.1.lt_of_ne (fun h ↦ hr (Subtype.ext h.symm))
    have hm := mul_pos hp x.maxCoord_pos
    let t : I := ⟨(1 - r.val) / (r.val * x.maxCoord),
      div_nonneg (sub_nonneg.mpr r.property.2) hm.le,
      (div_le_iff₀ hm).mpr (by
        rw [one_mul]
        exact h.trans (mul_le_mul_of_nonneg_left (x.le_maxCoord i) hp.le))⟩
    have he : r = collarRadius t x :=
      (collarRadius_eq_iff r t x).mpr (div_mul_cancel₀ _ hm.ne').symm
    exact ⟨(t, x), congrArg (fun u ↦ coneRay K v (u, x)) he.symm⟩

/-- Cutting off the open star of the apex in the first subdivision leaves
a product cylinder. -/
def coneCollarHomeomorph (hv : {v} ∉ K) :
    I × Realization K ≃ₜ {z : Realization (cone K v) // ∃ i ≠ v, z.val v ≤ z.val i} :=
  ((continuous_coneCollar K v).isClosedEmbedding
    (coneCollar_injective hv)).isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr (show range (coneCollar K v) =
      {z : Realization (cone K v) | ∃ i ≠ v, z.val v ≤ z.val i} from
        Set.ext (mem_range_coneCollar_iff hv)))

theorem coneCollarHomeomorph_val (hv : {v} ∉ K) (p : I × Realization K) :
    (coneCollarHomeomorph hv p).val = coneCollar K v p := rfl

end TopologyByExample.PL
