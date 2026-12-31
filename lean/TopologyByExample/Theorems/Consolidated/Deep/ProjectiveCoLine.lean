/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-!
# Real Projective Plane with the Co-Line Topology

Constructs the real projective plane `RealProjectiveCoLine.RP2` equipped with the co-line
topology (proper closed sets are finite unions of projective lines and finite sets of points)
and proves:

* `RealProjectiveCoLine.instT1Space`: `RP2` is `T1` (hence `T0`).
* `RealProjectiveCoLine.bihomogeneous`: `RP2` is bihomogeneous via `PGL₃(ℝ)`.
* `RealProjectiveCoLine.isLine_iff_topological`: projective lines are precisely the infinite,
  proper, irreducible closed subsets of `RP2`.
* `RealProjectiveCoLine.homeo_eq_projHomeo`: Fundamental Theorem of Projective Geometry for
  `RP2` — every autohomeomorphism of `RP2` is induced by an invertible `3 × 3` real matrix.
* `RealProjectiveCoLine.hfpp`: every autohomeomorphism of `RP2` has a fixed point (every
  invertible `3 × 3` real matrix has a real eigenvalue).

This shared module supports the solutions to `TBE-OP-5050` and `TBE-OP-5116`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).

This module was split out by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.RealProjectiveCoLine

open Set Function Filter Topology Matrix

/-- 3-dimensional real coordinate vectors. -/
abbrev Vec3 : Type := Fin 3 → ℝ

/-- Nonzero 3-dimensional real vectors. -/
abbrev NonzeroVec3 : Type := {v : Vec3 // v ≠ 0}

/-- Explicit dot product on `Vec3`. -/
def dot3 (a v : Vec3) : ℝ :=
  a 0 * v 0 + a 1 * v 1 + a 2 * v 2

/-- Explicit cross product on `Vec3`. -/
def cross3 (u v : Vec3) : Vec3 :=
  ![u 1 * v 2 - u 2 * v 1, u 2 * v 0 - u 0 * v 2, u 0 * v 1 - u 1 * v 0]

/-- Explicit `3 × 3` matrix with columns `u, v, w`. -/
def colMat (u v w : Vec3) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of fun i j ↦ match j with
    | 0 => u i
    | 1 => v i
    | 2 => w i

private theorem vec3_ext {u v : Vec3} (h0 : u 0 = v 0) (h1 : u 1 = v 1) (h2 : u 2 = v 2) :
    u = v := by
  funext i
  fin_cases i <;> assumption

private theorem dot3_smul_right (a : Vec3) (c : ℝ) (v : Vec3) :
    dot3 a (c • v) = c * dot3 a v := by
  simp only [dot3, Pi.smul_apply, smul_eq_mul]
  ring

private theorem dot3_smul_left (c : ℝ) (a v : Vec3) :
    dot3 (c • a) v = c * dot3 a v := by
  simp only [dot3, Pi.smul_apply, smul_eq_mul]
  ring

private theorem dot3_self_pos {v : Vec3} (hv : v ≠ 0) : 0 < dot3 v v := by
  have hne : v 0 ≠ 0 ∨ v 1 ≠ 0 ∨ v 2 ≠ 0 := by
    by_contra h
    push Not at h
    exact hv (vec3_ext h.1 h.2.1 h.2.2)
  rcases hne with h0 | h1 | h2
  · have : 0 < v 0 * v 0 := mul_self_pos.2 h0
    have : 0 ≤ v 1 * v 1 := mul_self_nonneg _
    have : 0 ≤ v 2 * v 2 := mul_self_nonneg _
    unfold dot3; linarith
  · have : 0 ≤ v 0 * v 0 := mul_self_nonneg _
    have : 0 < v 1 * v 1 := mul_self_pos.2 h1
    have : 0 ≤ v 2 * v 2 := mul_self_nonneg _
    unfold dot3; linarith
  · have : 0 ≤ v 0 * v 0 := mul_self_nonneg _
    have : 0 ≤ v 1 * v 1 := mul_self_nonneg _
    have : 0 < v 2 * v 2 := mul_self_pos.2 h2
    unfold dot3; linarith

private theorem dot3_cross3_left (u v : Vec3) : dot3 (cross3 u v) u = 0 := by
  simp only [dot3, cross3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private theorem dot3_cross3_right (u v : Vec3) : dot3 (cross3 u v) v = 0 := by
  simp only [dot3, cross3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private theorem cross3_eq_zero_iff {u v : Vec3} (hu : u ≠ 0) :
    cross3 u v = 0 ↔ ∃ c : ℝ, v = c • u := by
  constructor
  · intro h
    have h0 : u 1 * v 2 - u 2 * v 1 = 0 := congrFun h 0
    have h1 : u 2 * v 0 - u 0 * v 2 = 0 := congrFun h 1
    have h2 : u 0 * v 1 - u 1 * v 0 = 0 := congrFun h 2
    have hne : u 0 ≠ 0 ∨ u 1 ≠ 0 ∨ u 2 ≠ 0 := by
      by_contra h'
      push Not at h'
      exact hu (vec3_ext h'.1 h'.2.1 h'.2.2)
    rcases hne with hu0 | hu1 | hu2
    · refine ⟨v 0 / u 0, vec3_ext ?_ ?_ ?_⟩
      · simp only [Fin.isValue, Pi.smul_apply, smul_eq_mul, div_mul_cancel₀ _ hu0]
      · simp only [Pi.smul_apply, smul_eq_mul]
        field_simp [hu0]; linarith
      · simp only [Pi.smul_apply, smul_eq_mul]
        field_simp [hu0]; linarith
    · refine ⟨v 1 / u 1, vec3_ext ?_ ?_ ?_⟩
      · simp only [Pi.smul_apply, smul_eq_mul]
        field_simp [hu1]; linarith
      · simp only [Fin.isValue, Pi.smul_apply, smul_eq_mul, div_mul_cancel₀ _ hu1]
      · simp only [Pi.smul_apply, smul_eq_mul]
        field_simp [hu1]; linarith
    · refine ⟨v 2 / u 2, vec3_ext ?_ ?_ ?_⟩
      · simp only [Pi.smul_apply, smul_eq_mul]
        field_simp [hu2]; linarith
      · simp only [Pi.smul_apply, smul_eq_mul]
        field_simp [hu2]; linarith
      · simp only [Fin.isValue, Pi.smul_apply, smul_eq_mul, div_mul_cancel₀ _ hu2]
  · rintro ⟨c, rfl⟩
    refine vec3_ext ?_ ?_ ?_ <;>
      simp only [cross3, Pi.zero_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] <;> ring

private theorem dot3_eq_zero_of_cross3_eq {a b v : Vec3} (hab : cross3 a b ≠ 0)
    (ha : dot3 a v = 0) (hb : dot3 b v = 0) : ∃ c : ℝ, v = c • cross3 a b := by
  have hcr : cross3 (cross3 a b) v = 0 := by
    refine vec3_ext ?_ ?_ ?_
    · change (a 2 * b 0 - a 0 * b 2) * v 2 - (a 0 * b 1 - a 1 * b 0) * v 1 = 0
      unfold dot3 at ha hb
      linear_combination b 0 * ha - a 0 * hb
    · change (a 0 * b 1 - a 1 * b 0) * v 0 - (a 1 * b 2 - a 2 * b 1) * v 2 = 0
      unfold dot3 at ha hb
      linear_combination b 1 * ha - a 1 * hb
    · change (a 1 * b 2 - a 2 * b 1) * v 1 - (a 2 * b 0 - a 0 * b 2) * v 0 = 0
      unfold dot3 at ha hb
      linear_combination b 2 * ha - a 2 * hb
  exact (cross3_eq_zero_iff hab).1 hcr

private theorem colMat_det (u v w : Vec3) :
    (colMat u v w).det = dot3 w (cross3 u v) := by
  rw [Matrix.det_fin_three]
  simp only [colMat, Matrix.of_apply, dot3, cross3,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private theorem colMat_mulVec_e0 (u v w : Vec3) :
    (colMat u v w) *ᵥ ![1, 0, 0] = u := by
  refine vec3_ext ?_ ?_ ?_ <;>
    simp [colMat, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

private theorem colMat_mulVec_e1 (u v w : Vec3) :
    (colMat u v w) *ᵥ ![0, 1, 0] = v := by
  refine vec3_ext ?_ ?_ ?_ <;>
    simp [colMat, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

private theorem colMat_mulVec_e2 (u v w : Vec3) :
    (colMat u v w) *ᵥ ![0, 0, 1] = w := by
  refine vec3_ext ?_ ?_ ?_ <;>
    simp [colMat, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

private theorem colMat_mulVec_e3 (u v w : Vec3) :
    (colMat u v w) *ᵥ ![1, 1, 1] = u + v + w := by
  refine vec3_ext ?_ ?_ ?_ <;>
    simp [colMat, Matrix.mulVec, dotProduct, Fin.sum_univ_three]

private theorem dot3_mulVec (a : Vec3) (M : Matrix (Fin 3) (Fin 3) ℝ) (v : Vec3) :
    dot3 a (M *ᵥ v) = dot3 (Mᵀ *ᵥ a) v := by
  simp only [dot3, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.transpose_apply]
  ring

/-- Proportionality equivalence relation on nonzero vectors in `ℝ³`. -/
def propRel (u v : NonzeroVec3) : Prop :=
  ∃ c : ℝ, c ≠ 0 ∧ u.val = c • v.val

/-- Setoid defining the real projective plane `RP2`. -/
def rp2Setoid : Setoid NonzeroVec3 where
  r := propRel
  iseqv :=
    { refl := fun u ↦ ⟨1, one_ne_zero, by simp only [ne_eq, one_smul]⟩
      symm := fun ⟨c, hc, h⟩ ↦
        ⟨c⁻¹, inv_ne_zero hc, by rw [h, smul_smul, inv_mul_cancel₀ hc, one_smul]⟩
      trans := fun ⟨c₁, hc₁, h₁⟩ ⟨c₂, hc₂, h₂⟩ ↦
        ⟨c₁ * c₂, mul_ne_zero hc₁ hc₂, by rw [h₁, h₂, smul_smul]⟩ }

/-- The real projective plane `ℝP²`. -/
def RP2 : Type := Quotient rp2Setoid

/-- Quotient projection from a nonzero vector to `RP2`. -/
def mkPt (v : Vec3) (hv : v ≠ 0) : RP2 :=
  Quotient.mk rp2Setoid ⟨v, hv⟩

/-- Equality criterion in `RP2`. -/
theorem mkPt_eq_iff {u v : Vec3} {hu : u ≠ 0} {hv : v ≠ 0} :
    mkPt u hu = mkPt v hv ↔ ∃ c : ℝ, c ≠ 0 ∧ u = c • v :=
  Quotient.eq

/-- Every point of `RP2` has a nonzero vector representative. -/
theorem exists_rep (p : RP2) : ∃ v : Vec3, ∃ hv : v ≠ 0, p = mkPt v hv := by
  refine Quotient.inductionOn p fun ⟨v, hv⟩ ↦ ⟨v, hv, rfl⟩

/-- The projective line defined by `dot3 a v = 0`. -/
def lineSet (a : Vec3) : Set RP2 :=
  {p | Quotient.liftOn p (fun v ↦ dot3 a v.val = 0) fun u v ⟨c, hc, huv⟩ ↦ by
    show (dot3 a u.val = 0) = (dot3 a v.val = 0)
    rw [huv, dot3_smul_right]
    exact propext (mul_eq_zero.trans (or_iff_right hc))}

/-- Membership in `lineSet a` for a representative `v`. -/
theorem mem_lineSet_iff {a v : Vec3} {hv : v ≠ 0} :
    mkPt v hv ∈ lineSet a ↔ dot3 a v = 0 :=
  Iff.rfl

/-- Predicate characterizing projective lines in `RP2`. -/
def IsLine (L : Set RP2) : Prop :=
  ∃ a : Vec3, a ≠ 0 ∧ L = lineSet a

/-- A projective line is not the whole plane. -/
theorem lineSet_ne_univ {a : Vec3} (ha : a ≠ 0) : lineSet a ≠ univ := by
  intro h
  have hmem : mkPt a ha ∈ lineSet a := by rw [h]; trivial
  have hzero : dot3 a a = 0 := hmem
  linarith [dot3_self_pos ha]

/-- Every projective line is infinite. -/
theorem lineSet_infinite {a : Vec3} (ha : a ≠ 0) : (lineSet a).Infinite := by
  have hne : a 0 ≠ 0 ∨ a 1 ≠ 0 ∨ a 2 ≠ 0 := by
    by_contra h
    push Not at h
    exact ha (vec3_ext h.1 h.2.1 h.2.2)
  have hex : ∃ u v : Vec3, dot3 a u = 0 ∧ dot3 a v = 0 ∧ cross3 u v ≠ 0 := by
    rcases hne with h0 | h1 | h2
    · refine ⟨![-a 1, a 0, 0], ![-a 2, 0, a 0], ?_, ?_, ?_⟩
      · simp [dot3]; ring
      · simp [dot3]; ring
      · intro hcr
        have h2' : (cross3 ![-a 1, a 0, 0] ![-a 2, 0, a 0]) 0 = 0 := congrFun hcr 0
        simp only [cross3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h2'
        nlinarith [mul_self_pos.2 h0]
    · refine ⟨![a 1, -a 0, 0], ![0, -a 2, a 1], ?_, ?_, ?_⟩
      · simp [dot3]; ring
      · simp [dot3]; ring
      · intro hcr
        have h2' : (cross3 ![a 1, -a 0, 0] ![0, -a 2, a 1]) 1 = 0 := congrFun hcr 1
        simp only [cross3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h2'
        nlinarith [mul_self_pos.2 h1]
    · refine ⟨![a 2, 0, -a 0], ![0, a 2, -a 1], ?_, ?_, ?_⟩
      · simp [dot3]; ring
      · simp [dot3]; ring
      · intro hcr
        have h2' : (cross3 ![a 2, 0, -a 0] ![0, a 2, -a 1]) 2 = 0 := congrFun hcr 2
        simp only [cross3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h2'
        nlinarith [mul_self_pos.2 h2]
  obtain ⟨u, v, hau, hav, hcr⟩ := hex
  have hu : u ≠ 0 := fun h ↦ by
    rw [h] at hcr
    exact hcr (vec3_ext (by simp [cross3]) (by simp [cross3]) (by simp [cross3]))
  have huv : ∀ t : ℝ, u + t • v ≠ 0 := fun t h0 ↦ by
    have : v = (-t⁻¹) • u := by
      by_cases ht : t = 0
      · subst ht; simp only [zero_smul, add_zero] at h0; exact (hu h0).elim
      · have h1 : t • v = -u := eq_neg_of_add_eq_zero_right h0
        have h2 := congrArg (fun w : Vec3 ↦ t⁻¹ • w) h1
        simp only [smul_smul, inv_mul_cancel₀ ht, one_smul, smul_neg] at h2
        simpa only [neg_smul] using h2
    exact hcr ((cross3_eq_zero_iff hu).2 ⟨-t⁻¹, this⟩)
  let f : ℝ → RP2 := fun t ↦ mkPt (u + t • v) (huv t)
  have hf_mem : range f ⊆ lineSet a := by
    rintro _ ⟨t, rfl⟩
    change dot3 a (u + t • v) = 0
    have : dot3 a (u + t • v) = dot3 a u + t * dot3 a v := by
      simp only [dot3, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this, hau, hav]; ring
  have hf_inj : Injective f := fun s t hst ↦ by
    obtain ⟨c, hc, hce⟩ := mkPt_eq_iff.1 hst
    by_contra hne_st
    have hcomb : (1 - c) • u + (s - c * t) • v = 0 := by
      funext i
      have hi := congrFun hce i
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hi ⊢
      linarith
    by_cases hc1 : c = 1
    · subst hc1
      have hst0 : (s - t) • v = 0 := by simpa only [smul_eq_zero, sub_self, zero_smul, one_mul,
          zero_add] using hcomb
      have hv0 : v = 0 := by
        have hne0 : s - t ≠ 0 := sub_ne_zero.2 hne_st
        exact (smul_eq_zero.1 hst0).resolve_left hne0
      rw [hv0] at hcr
      exact hcr (vec3_ext (by simp [cross3]) (by simp [cross3]) (by simp [cross3]))
    · have hne1 : 1 - c ≠ 0 := sub_ne_zero.2 (Ne.symm hc1)
      have hv_eq : u = (-(s - c * t) / (1 - c)) • v := by
        funext i
        have hi := congrFun hcomb i
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hi ⊢
        field_simp [hne1]; linarith
      have hv0 : v ≠ 0 := fun h ↦ by
        rw [h, smul_zero] at hv_eq; exact hu hv_eq
      have : cross3 u v = 0 := by
        rw [hv_eq]
        refine vec3_ext ?_ ?_ ?_ <;>
          simp only [cross3, Pi.smul_apply, smul_eq_mul, Pi.zero_apply,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] <;> ring
      exact hcr this
  exact (infinite_range_of_injective hf_inj).mono hf_mem

/-- Two projective lines coincide iff their defining covectors are proportional. -/
theorem lineSet_eq_iff {a b : Vec3} (ha : a ≠ 0) (hb : b ≠ 0) :
    lineSet a = lineSet b ↔ ∃ c : ℝ, c ≠ 0 ∧ b = c • a := by
  constructor
  · intro heq
    by_contra hnot
    have hcr : cross3 a b ≠ 0 := fun h ↦ by
      obtain ⟨c, rfl⟩ := (cross3_eq_zero_iff ha).1 h
      have hc : c ≠ 0 := fun hc0 ↦ hb (by simp only [hc0, zero_smul])
      exact hnot ⟨c, hc, rfl⟩
    have hsub : (lineSet a).Subsingleton := by
      intro p hp q hq
      obtain ⟨u, hu, rfl⟩ := exists_rep p
      obtain ⟨v, hv, rfl⟩ := exists_rep q
      have hau : dot3 a u = 0 := hp
      have hav : dot3 a v = 0 := hq
      have hbu : dot3 b u = 0 := (heq ▸ hp : mkPt u hu ∈ lineSet b)
      have hbv : dot3 b v = 0 := (heq ▸ hq : mkPt v hv ∈ lineSet b)
      obtain ⟨cu, hcu⟩ := dot3_eq_zero_of_cross3_eq hcr hau hbu
      obtain ⟨cv, hcv⟩ := dot3_eq_zero_of_cross3_eq hcr hav hbv
      have hcu0 : cu ≠ 0 := fun h ↦ hu (by rw [hcu, h, zero_smul])
      have hcv0 : cv ≠ 0 := fun h ↦ hv (by rw [hcv, h, zero_smul])
      exact mkPt_eq_iff.2 ⟨cu / cv, div_ne_zero hcu0 hcv0, by
        rw [hcu, hcv, smul_smul, div_mul_cancel₀ _ hcv0]⟩
    exact (lineSet_infinite ha) hsub.finite
  · rintro ⟨c, hc, rfl⟩
    ext p
    obtain ⟨v, hv, rfl⟩ := exists_rep p
    change dot3 a v = 0 ↔ dot3 (c • a) v = 0
    rw [dot3_smul_left, mul_eq_zero]
    exact (or_iff_right hc).symm

/-- Two distinct projective lines intersect in a unique point. -/
theorem lineSet_inter_eq_singleton {a b : Vec3} (ha : a ≠ 0) (hb : b ≠ 0)
    (hne : lineSet a ≠ lineSet b) :
    ∃ p : RP2, lineSet a ∩ lineSet b = {p} := by
  have hcr : cross3 a b ≠ 0 := fun h ↦ by
    obtain ⟨c, rfl⟩ := (cross3_eq_zero_iff ha).1 h
    have hc : c ≠ 0 := fun hc0 ↦ hb (by simp only [hc0, zero_smul])
    exact hne ((lineSet_eq_iff ha hb).2 ⟨c, hc, rfl⟩)
  refine ⟨mkPt (cross3 a b) hcr, ?_⟩
  ext q
  obtain ⟨v, hv, rfl⟩ := exists_rep q
  constructor
  · rintro ⟨hqa, hqb⟩
    have hqa' : dot3 a v = 0 := hqa
    have hqb' : dot3 b v = 0 := hqb
    obtain ⟨c, hcv⟩ := dot3_eq_zero_of_cross3_eq hcr hqa' hqb'
    have hc0 : c ≠ 0 := fun h ↦ hv (by rw [hcv, h, zero_smul])
    exact mkPt_eq_iff.2 ⟨c, hc0, hcv⟩
  · rintro hq
    obtain ⟨c, _, rfl⟩ := mkPt_eq_iff.1 hq
    refine ⟨?_, ?_⟩
    · change dot3 a (c • cross3 a b) = 0
      rw [dot3_smul_right]
      simp only [dot3, cross3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      ring
    · change dot3 b (c • cross3 a b) = 0
      rw [dot3_smul_right]
      simp only [dot3, cross3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      ring

/-- Through any two distinct points of `RP2` there is a unique projective line. -/
theorem exists_unique_line_of_ne {p q : RP2} (hpq : p ≠ q) :
    ∃! L : Set RP2, IsLine L ∧ p ∈ L ∧ q ∈ L := by
  obtain ⟨u, hu, rfl⟩ := exists_rep p
  obtain ⟨v, hv, rfl⟩ := exists_rep q
  have hcr : cross3 u v ≠ 0 := fun h ↦ by
    obtain ⟨c, rfl⟩ := (cross3_eq_zero_iff hu).1 h
    have hc : c ≠ 0 := fun hc0 ↦ hv (by simp only [hc0, zero_smul])
    exact hpq (mkPt_eq_iff.2 ⟨c⁻¹, inv_ne_zero hc, by rw [smul_smul, inv_mul_cancel₀ hc, one_smul]⟩)
  refine ⟨lineSet (cross3 u v), ⟨⟨cross3 u v, hcr, rfl⟩, dot3_cross3_left u v,
    dot3_cross3_right u v⟩, ?_⟩
  rintro L ⟨⟨a, ha, rfl⟩, hpa, hqa⟩
  have ha_eq : ∃ c : ℝ, a = c • cross3 u v := by
    have hpa' : dot3 a u = 0 := hpa
    have hqa' : dot3 a v = 0 := hqa
    have hau : dot3 u a = 0 := by unfold dot3 at hpa' ⊢; linarith
    have hav : dot3 v a = 0 := by unfold dot3 at hqa' ⊢; linarith
    exact dot3_eq_zero_of_cross3_eq hcr hau hav
  obtain ⟨c, hca⟩ := ha_eq
  have hc0 : c ≠ 0 := fun h ↦ ha (by simp only [hca, h, zero_smul])
  exact ((lineSet_eq_iff hcr ha).2 ⟨c, hc0, hca⟩).symm

/-- Closed sets of the co-line topology on `RP2`: either `univ` or a finite union of projective
lines and a finite set of points. -/
def IsCoLineClosed (F : Set RP2) : Prop :=
  F = univ ∨ ∃ (Ls : Set (Set RP2)) (S : Set RP2),
    Ls.Finite ∧ (∀ L ∈ Ls, IsLine L) ∧ S.Finite ∧ F = (⋃ L ∈ Ls, L) ∪ S

/-- The empty set is closed in the co-line topology. -/
theorem isCoLineClosed_empty : IsCoLineClosed ∅ :=
  Or.inr ⟨∅, ∅, finite_empty, fun _ h ↦ h.elim, finite_empty, by simp⟩

/-- The union of two co-line closed sets is co-line closed. -/
theorem isCoLineClosed_union {F₁ F₂ : Set RP2}
    (h₁ : IsCoLineClosed F₁) (h₂ : IsCoLineClosed F₂) : IsCoLineClosed (F₁ ∪ F₂) := by
  rcases h₁ with rfl | ⟨Ls₁, S₁, hLs₁, hL₁, hS₁, rfl⟩
  · exact Or.inl (univ_union _)
  rcases h₂ with rfl | ⟨Ls₂, S₂, hLs₂, hL₂, hS₂, rfl⟩
  · exact Or.inl (union_univ _)
  refine Or.inr ⟨Ls₁ ∪ Ls₂, S₁ ∪ S₂, hLs₁.union hLs₂, fun L hL ↦ hL.elim (hL₁ L) (hL₂ L),
    hS₁.union hS₂, ?_⟩
  ext x
  simp only [mem_union, mem_iUnion, exists_prop]
  constructor
  · rintro ((⟨L, hL, hxL⟩ | hxS) | (⟨L, hL, hxL⟩ | hxS))
    · exact Or.inl ⟨L, Or.inl hL, hxL⟩
    · exact Or.inr (Or.inl hxS)
    · exact Or.inl ⟨L, Or.inr hL, hxL⟩
    · exact Or.inr (Or.inr hxS)
  · rintro (⟨L, hL | hL, hxL⟩ | (hxS | hxS))
    · exact Or.inl (Or.inl ⟨L, hL, hxL⟩)
    · exact Or.inr (Or.inl ⟨L, hL, hxL⟩)
    · exact Or.inl (Or.inr hxS)
    · exact Or.inr (Or.inr hxS)

/-- An arbitrary intersection of co-line closed sets is co-line closed. -/
theorem isCoLineClosed_sInter {ℱ : Set (Set RP2)}
    (hℱ : ∀ F ∈ ℱ, IsCoLineClosed F) : IsCoLineClosed (⋂₀ ℱ) := by
  by_cases hall : ∀ F ∈ ℱ, F = univ
  · left
    ext x
    simp only [mem_sInter, mem_univ, iff_true]
    intro F hF
    rw [hall F hF]
    trivial
  push Not at hall
  obtain ⟨F₀, hF₀mem, hF₀ne⟩ := hall
  have hF₀ := (hℱ F₀ hF₀mem).resolve_left hF₀ne
  obtain ⟨Ls₀, S₀, hLs₀, hL₀, hS₀, hF₀eq⟩ := hF₀
  let LsGood : Set (Set RP2) := {L ∈ Ls₀ | ∀ F ∈ ℱ, L ⊆ F}
  let LsBad : Set (Set RP2) := {L ∈ Ls₀ | ¬∀ F ∈ ℱ, L ⊆ F}
  have hGood_fin : LsGood.Finite := hLs₀.subset fun _ h ↦ h.1
  have hBad_fin : LsBad.Finite := hLs₀.subset fun _ h ↦ h.1
  have hBad_inter_fin : ∀ L ∈ LsBad, (L ∩ ⋂₀ ℱ).Finite := fun L ⟨hLLs₀, hnot⟩ ↦ by
    push Not at hnot
    obtain ⟨F, hFmem, hnotSub⟩ := hnot
    have hFne : F ≠ univ := fun h ↦ hnotSub (h ▸ subset_univ _)
    obtain ⟨LsF, SF, hLsF, hLF, hSF, hFeq⟩ := (hℱ F hFmem).resolve_left hFne
    have hLF_fin : (L ∩ F).Finite := by
      rw [hFeq, inter_union_distrib_left, inter_iUnion₂]
      refine (hLsF.biUnion fun M hM ↦ ?_).union (hSF.subset inter_subset_right)
      have hLM_ne : L ≠ M := fun h ↦ hnotSub fun x hx ↦ by
        rw [hFeq]
        exact Or.inl (mem_iUnion₂.2 ⟨M, hM, h ▸ hx⟩)
      obtain ⟨a, ha, rfl⟩ := hL₀ L hLLs₀
      obtain ⟨b, hb, rfl⟩ := hLF M hM
      obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton ha hb hLM_ne
      rw [hp]
      exact finite_singleton p
    exact hLF_fin.subset (inter_subset_inter_right L (sInter_subset_of_mem hFmem))
  let S' : Set RP2 := (S₀ ∩ ⋂₀ ℱ) ∪ ⋃ L ∈ LsBad, (L ∩ ⋂₀ ℱ)
  have hS'_fin : S'.Finite :=
    (hS₀.subset inter_subset_left).union (hBad_fin.biUnion hBad_inter_fin)
  refine Or.inr ⟨LsGood, S', hGood_fin, fun L hL ↦ hL₀ L hL.1, hS'_fin, ?_⟩
  ext x
  constructor
  · intro hx
    have hx0 : x ∈ F₀ := hx F₀ hF₀mem
    rw [hF₀eq] at hx0
    rcases hx0 with hxL | hxS
    · obtain ⟨L, hLLs₀, hxL⟩ := mem_iUnion₂.1 hxL
      by_cases hgood : ∀ F ∈ ℱ, L ⊆ F
      · exact Or.inl (mem_iUnion₂.2 ⟨L, ⟨hLLs₀, hgood⟩, hxL⟩)
      · exact Or.inr (Or.inr (mem_iUnion₂.2 ⟨L, ⟨hLLs₀, hgood⟩, ⟨hxL, hx⟩⟩))
    · exact Or.inr (Or.inl ⟨hxS, hx⟩)
  · rintro (hxG | ⟨_, hx⟩ | hxB)
    · obtain ⟨L, ⟨_, hgood⟩, hxL⟩ := mem_iUnion₂.1 hxG
      intro F hF
      exact hgood F hF hxL
    · exact hx
    · obtain ⟨L, _, _, hx⟩ := mem_iUnion₂.1 hxB
      exact hx

/-- The co-line topological space instance on `RP2`. -/
instance instTopologicalSpace : TopologicalSpace RP2 :=
  TopologicalSpace.ofClosed {F | IsCoLineClosed F}
    isCoLineClosed_empty
    (fun _ h ↦ isCoLineClosed_sInter h)
    (fun _ h₁ _ h₂ ↦ isCoLineClosed_union h₁ h₂)

/-- Characterization of closed sets in `RP2`. -/
theorem isClosed_iff_isCoLineClosed {F : Set RP2} : IsClosed F ↔ IsCoLineClosed F := by
  rw [← isOpen_compl_iff]
  change IsCoLineClosed Fᶜᶜ ↔ IsCoLineClosed F
  rw [compl_compl]

/-- Every projective line is closed in `RP2`. -/
theorem isClosed_of_isLine {L : Set RP2} (hL : IsLine L) : IsClosed L :=
  isClosed_iff_isCoLineClosed.2 <| Or.inr ⟨{L}, ∅, finite_singleton L,
    fun _ h ↦ by rwa [mem_singleton_iff.1 h], finite_empty, by simp⟩

/-- `RP2` with the co-line topology is `T1` (hence `T0`). -/
instance instT1Space : T1Space RP2 :=
  ⟨fun p ↦ isClosed_iff_isCoLineClosed.2 <| Or.inr ⟨∅, {p}, finite_empty,
    fun _ h ↦ h.elim, finite_singleton p, by simp⟩⟩

/-- Projective lines are precisely the infinite, proper, irreducible closed subsets of `RP2`. -/
theorem isLine_iff_topological {C : Set RP2} :
    IsLine C ↔ IsClosed C ∧ C ≠ univ ∧ C.Infinite ∧ IsIrreducible C := by
  constructor
  · rintro ⟨a, ha, rfl⟩
    refine ⟨isClosed_of_isLine ⟨a, ha, rfl⟩, lineSet_ne_univ ha, lineSet_infinite ha,
      (lineSet_infinite ha).nonempty, ?_⟩
    rw [isPreirreducible_iff_isClosed_union_isClosed]
    intro F₁ F₂ hF₁ hF₂ hsub
    by_contra hnot
    push Not at hnot
    rcases hnot with ⟨h1, h2⟩
    have hF₁ne : F₁ ≠ univ := fun h ↦ h1 (h ▸ subset_univ _)
    have hF₂ne : F₂ ≠ univ := fun h ↦ h2 (h ▸ subset_univ _)
    have hfin : ∀ F, IsClosed F → F ≠ univ → ¬lineSet a ⊆ F → (lineSet a ∩ F).Finite := by
      intro F hFc hFne hnotSub
      obtain ⟨Ls, S, hLs, hL, hS, rfl⟩ :=
        (isClosed_iff_isCoLineClosed.1 hFc).resolve_left hFne
      rw [inter_union_distrib_left, inter_iUnion₂]
      refine (hLs.biUnion fun M hM ↦ ?_).union (hS.subset inter_subset_right)
      have hne : lineSet a ≠ M := fun h ↦ hnotSub fun x hx ↦
        Or.inl (mem_iUnion₂.2 ⟨M, hM, h ▸ hx⟩)
      obtain ⟨b, hb, rfl⟩ := hL M hM
      obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton ha hb hne
      rw [hp]
      exact finite_singleton p
    have h1fin := hfin F₁ hF₁ hF₁ne h1
    have h2fin := hfin F₂ hF₂ hF₂ne h2
    have hcov : lineSet a ⊆ (lineSet a ∩ F₁) ∪ (lineSet a ∩ F₂) := fun x hx ↦ by
      rcases hsub hx with hx1 | hx2
      · exact Or.inl ⟨hx, hx1⟩
      · exact Or.inr ⟨hx, hx2⟩
    exact (lineSet_infinite ha) ((h1fin.union h2fin).subset hcov)
  · rintro ⟨hCc, hCne, hCinf, hCirr⟩
    obtain ⟨Ls, S, hLs, hL, hS, hCeq⟩ :=
      (isClosed_iff_isCoLineClosed.1 hCc).resolve_left hCne
    have hCpre := hCirr.isPreirreducible
    have hsub_one : (∃ L ∈ Ls, C ⊆ L) ∨ (∃ p ∈ S, C ⊆ {p}) := by
      have hcov : C ⊆ (⋃ L ∈ Ls, L) ∪ S := hCeq.subset
      have h1 : IsClosed (⋃ L ∈ Ls, L) := hLs.isClosed_biUnion fun L hL' ↦
        isClosed_of_isLine (hL L hL')
      have h2 : IsClosed S := hS.isClosed
      rcases isPreirreducible_iff_isClosed_union_isClosed.1 hCpre _ _ h1 h2 hcov with hCL | hCS
      · left
        have hstep : ∀ (T : Finset (Set RP2)), (∀ L ∈ T, IsClosed L) →
            C ⊆ ⋃ L ∈ T, L → ∃ L ∈ T, C ⊆ L := by
          intro T
          induction T using Finset.induction_on with
          | empty =>
            intro _ hsub
            exfalso
            obtain ⟨x, hx⟩ := hCirr.nonempty
            have := hsub hx
            simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
                mem_empty_iff_false] at this
          | @insert M T' hMnot ih =>
            intro hTc hsub
            have hsub' : C ⊆ M ∪ ⋃ L ∈ T', L := by
              intro x hx
              have := hsub hx
              simp only [Finset.mem_insert, mem_iUnion, exists_prop] at this
              rcases this with ⟨L, rfl | hLT, hxL⟩
              · exact Or.inl hxL
              · exact Or.inr (mem_iUnion₂.2 ⟨L, hLT, hxL⟩)
            have hT'c : IsClosed (⋃ L ∈ T', L) :=
              T'.finite_toSet.isClosed_biUnion fun L hL' ↦ hTc L (Finset.mem_insert_of_mem hL')
            rcases isPreirreducible_iff_isClosed_union_isClosed.1 hCpre M _
                (hTc M (Finset.mem_insert_self M T')) hT'c hsub' with hCM | hCT'
            · exact ⟨M, Finset.mem_insert_self M T', hCM⟩
            · obtain ⟨L, hLT', hCL'⟩ := ih (fun L hL' ↦ hTc L (Finset.mem_insert_of_mem hL')) hCT'
              exact ⟨L, Finset.mem_insert_of_mem hLT', hCL'⟩
        obtain ⟨L, hLT, hCL'⟩ := hstep hLs.toFinset
          (fun L hL' ↦ isClosed_of_isLine (hL L (hLs.mem_toFinset.1 hL')))
          (by simpa only [hLs.mem_toFinset] using hCL)
        exact ⟨L, hLs.mem_toFinset.1 hLT, hCL'⟩
      · right
        exfalso
        exact hCinf (hS.subset hCS)
    rcases hsub_one with ⟨L, hLLs, hCL⟩ | ⟨p, _, hCp⟩
    · have hLC : L ⊆ C := fun x hx ↦ by
        rw [hCeq]
        exact Or.inl (mem_iUnion₂.2 ⟨L, hLLs, hx⟩)
      rw [Subset.antisymm hCL hLC]
      exact hL L hLLs
    · exact (hCinf ((finite_singleton p).subset hCp)).elim

/-- Every autohomeomorphism of `RP2` preserves projective lines. -/
theorem isLine_image_homeo (h : RP2 ≃ₜ RP2) {L : Set RP2} (hL : IsLine L) :
    IsLine (h '' L) := by
  obtain ⟨hLc, hLne, hLinf, hLirr⟩ := isLine_iff_topological.1 hL
  refine isLine_iff_topological.2 ⟨h.isClosed_image.2 hLc, ?_, hLinf.image h.injective.injOn,
    hLirr.image h h.continuous.continuousOn⟩
  intro huniv
  apply hLne
  ext x
  simp only [mem_univ, iff_true]
  have hx : h x ∈ h '' L := by rw [huniv]; trivial
  obtain ⟨y, hyL, hyx⟩ := hx
  rwa [h.injective hyx] at hyL

/-- Action of an invertible `3 × 3` real matrix on `RP2`. -/
noncomputable def projMap (M : Matrix (Fin 3) (Fin 3) ℝ) (hM : M.det ≠ 0) : RP2 → RP2 :=
  Quotient.lift (fun v : NonzeroVec3 ↦ mkPt (M *ᵥ v.val) (fun h0 ↦ by
    have : (M⁻¹ * M) *ᵥ v.val = 0 := by rw [← Matrix.mulVec_mulVec, h0, Matrix.mulVec_zero]
    rw [Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.2 hM), Matrix.one_mulVec] at this
    exact v.property this))
    (fun u v ⟨c, hc, huv⟩ ↦ mkPt_eq_iff.2 ⟨c, hc, by rw [huv, Matrix.mulVec_smul]⟩)

/-- Evaluation of `projMap` on `mkPt`. -/
theorem projMap_mkPt (M : Matrix (Fin 3) (Fin 3) ℝ) (hM : M.det ≠ 0)
    (v : Vec3) (hv : v ≠ 0) (hMv : M *ᵥ v ≠ 0) :
    projMap M hM (mkPt v hv) = mkPt (M *ᵥ v) hMv :=
  rfl

private theorem projMap_preimage_lineSet (M : Matrix (Fin 3) (Fin 3) ℝ) (hM : M.det ≠ 0)
    (a : Vec3) :
    projMap M hM ⁻¹' lineSet a = lineSet (Mᵀ *ᵥ a) := by
  ext p
  obtain ⟨v, hv, rfl⟩ := exists_rep p
  change dot3 a (M *ᵥ v) = 0 ↔ dot3 (Mᵀ *ᵥ a) v = 0
  rw [dot3_mulVec]

/-- Continuity of the projective transformation induced by an invertible `3 × 3` matrix. -/
theorem projMap_continuous (M : Matrix (Fin 3) (Fin 3) ℝ) (hM : M.det ≠ 0) :
    Continuous (projMap M hM) := by
  rw [continuous_iff_isClosed]
  intro F hFc
  rcases (isClosed_iff_isCoLineClosed.1 hFc) with rfl | ⟨Ls, S, hLs, hL, hS, rfl⟩
  · exact isClosed_univ
  have hinj : Injective (projMap M hM) := fun p q hpq ↦ by
    obtain ⟨u, hu, rfl⟩ := exists_rep p
    obtain ⟨v, hv, rfl⟩ := exists_rep q
    obtain ⟨c, hc, hce⟩ := mkPt_eq_iff.1 hpq
    refine mkPt_eq_iff.2 ⟨c, hc, ?_⟩
    have h1 := congrArg (M⁻¹ *ᵥ ·) hce
    rw [Matrix.mulVec_mulVec, Matrix.mulVec_smul, Matrix.mulVec_mulVec,
      Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.2 hM), Matrix.one_mulVec,
      Matrix.one_mulVec] at h1
    exact h1
  rw [preimage_union, preimage_iUnion₂]
  refine (hLs.isClosed_biUnion fun L hLLs ↦ ?_).union (hS.preimage hinj.injOn).isClosed
  obtain ⟨a, ha, rfl⟩ := hL L hLLs
  rw [projMap_preimage_lineSet M hM a]
  have hMa : Mᵀ *ᵥ a ≠ 0 := fun h0 ↦ by
    have hdetT : Mᵀ.det ≠ 0 := by rwa [Matrix.det_transpose]
    have : (Mᵀ⁻¹ * Mᵀ) *ᵥ a = 0 := by rw [← Matrix.mulVec_mulVec, h0, Matrix.mulVec_zero]
    rw [Matrix.nonsing_inv_mul Mᵀ (isUnit_iff_ne_zero.2 hdetT), Matrix.one_mulVec] at this
    exact ha this
  exact isClosed_of_isLine ⟨Mᵀ *ᵥ a, hMa, rfl⟩

/-- Autohomeomorphism of `RP2` induced by an invertible `3 × 3` real matrix. -/
noncomputable def projHomeo (M : Matrix (Fin 3) (Fin 3) ℝ) (hM : M.det ≠ 0) : RP2 ≃ₜ RP2 :=
  have hMinv : M⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
    exact inv_ne_zero hM
  { toFun := projMap M hM
    invFun := projMap M⁻¹ hMinv
    left_inv := fun p ↦ by
      obtain ⟨v, hv, rfl⟩ := exists_rep p
      refine mkPt_eq_iff.2 ⟨1, one_ne_zero, ?_⟩
      rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.2 hM),
        Matrix.one_mulVec, one_smul]
    right_inv := fun p ↦ by
      obtain ⟨v, hv, rfl⟩ := exists_rep p
      refine mkPt_eq_iff.2 ⟨1, one_ne_zero, ?_⟩
      rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.2 hM),
        Matrix.one_mulVec, one_smul]
    continuous_toFun := projMap_continuous M hM
    continuous_invFun := projMap_continuous M⁻¹ hMinv }

/-- `RP2` with the co-line topology is bihomogeneous. -/
theorem bihomogeneous : BihomogeneousSpace RP2 := by
  refine ⟨fun p q ↦ ?_⟩
  by_cases hpq : p = q
  · subst hpq
    exact ⟨Homeomorph.refl RP2, rfl, rfl⟩
  obtain ⟨u, hu, rfl⟩ := exists_rep p
  obtain ⟨v, hv, rfl⟩ := exists_rep q
  have hcr : cross3 u v ≠ 0 := fun h ↦ by
    obtain ⟨c, rfl⟩ := (cross3_eq_zero_iff hu).1 h
    have hc : c ≠ 0 := fun hc0 ↦ hv (by simp only [hc0, zero_smul])
    exact hpq (mkPt_eq_iff.2 ⟨c⁻¹, inv_ne_zero hc, by rw [smul_smul, inv_mul_cancel₀ hc, one_smul]⟩)
  let B := colMat u v (cross3 u v)
  let S := colMat v u (cross3 u v)
  have hBdet : B.det ≠ 0 := by
    rw [colMat_det]
    exact ne_of_gt (dot3_self_pos hcr)
  have hSdet : S.det ≠ 0 := by
    rw [colMat_det]
    have hanti : cross3 v u = -(cross3 u v) := by
      refine vec3_ext ?_ ?_ ?_ <;>
        simp only [cross3, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val] <;> ring
    rw [hanti]
    have : dot3 (cross3 u v) (-cross3 u v) = -dot3 (cross3 u v) (cross3 u v) := by
      simp only [dot3, Pi.neg_apply]; ring
    rw [this]
    linarith [dot3_self_pos hcr]
  let M := S * B⁻¹
  have hMdet : M.det ≠ 0 := by
    rw [Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
    exact mul_ne_zero hSdet (inv_ne_zero hBdet)
  refine ⟨projHomeo M hMdet, ?_, ?_⟩
  · refine mkPt_eq_iff.2 ⟨1, one_ne_zero, ?_⟩
    rw [one_smul, show M *ᵥ u = v by
      have h1 : B⁻¹ *ᵥ u = ![1, 0, 0] := by
        rw [← colMat_mulVec_e0 u v (cross3 u v), Matrix.mulVec_mulVec,
          Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.2 hBdet), Matrix.one_mulVec]
      rw [← Matrix.mulVec_mulVec, h1, colMat_mulVec_e0]]
  · refine mkPt_eq_iff.2 ⟨1, one_ne_zero, ?_⟩
    rw [one_smul, show M *ᵥ v = u by
      have h1 : B⁻¹ *ᵥ v = ![0, 1, 0] := by
        rw [← colMat_mulVec_e1 u v (cross3 u v), Matrix.mulVec_mulVec,
          Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.2 hBdet), Matrix.one_mulVec]
      rw [← Matrix.mulVec_mulVec, h1, colMat_mulVec_e1]]

/-- Every invertible `3 × 3` real matrix has a fixed point on `RP2`. -/
theorem projHomeo_exists_fixedPoint (M : Matrix (Fin 3) (Fin 3) ℝ) (hM : M.det ≠ 0) :
    ∃ p : RP2, projHomeo M hM p = p := by
  let f : ℝ → ℝ := fun t ↦ (M - t • (1 : Matrix (Fin 3) (Fin 3) ℝ)).det
  let c₂ : ℝ := M 0 0 + M 1 1 + M 2 2
  let c₁ : ℝ := -(M 0 0 * M 1 1 + M 0 0 * M 2 2 + M 1 1 * M 2 2 -
    M 0 1 * M 1 0 - M 0 2 * M 2 0 - M 1 2 * M 2 1)
  let c₀ : ℝ := M.det
  have hf_eq : ∀ t : ℝ, f t = -t ^ 3 + c₂ * t ^ 2 + c₁ * t + c₀ := fun t ↦ by
    simp only [f, c₂, c₁, c₀, Matrix.det_fin_three, Matrix.sub_apply, Matrix.smul_apply,
      Matrix.one_apply, smul_eq_mul]
    norm_num
    ring
  let R : ℝ := |c₂| + |c₁| + |c₀| + 1
  have hR_ge1 : 1 ≤ R := by
    have := abs_nonneg c₂; have := abs_nonneg c₁; have := abs_nonneg c₀
    dsimp only [R]; linarith
  have hR_pos : 0 < R := by linarith
  have hneg : 0 ≤ f (-R) := by
    rw [hf_eq]
    have h2 : c₂ * (-R) ^ 2 ≥ -(|c₂| * R ^ 2) := by
      have := neg_abs_le c₂
      nlinarith [sq_nonneg R]
    have h1 : c₁ * (-R) ≥ -(|c₁| * R) := by
      have := le_abs_self c₁
      nlinarith
    have h0 : c₀ ≥ -|c₀| := neg_abs_le c₀
    have hR2 : R ≤ R ^ 2 := by nlinarith
    have h12 : |c₁| * R ≤ |c₁| * R ^ 2 := mul_le_mul_of_nonneg_left hR2 (abs_nonneg c₁)
    have h02 : |c₀| ≤ |c₀| * R ^ 2 := by nlinarith [abs_nonneg c₀]
    nlinarith [show (-R) ^ 3 = -(R ^ 3) by ring]
  have hpos : f R ≤ 0 := by
    rw [hf_eq]
    have h2 : c₂ * R ^ 2 ≤ |c₂| * R ^ 2 :=
      mul_le_mul_of_nonneg_right (le_abs_self c₂) (sq_nonneg R)
    have h1 : c₁ * R ≤ |c₁| * R :=
      mul_le_mul_of_nonneg_right (le_abs_self c₁) hR_pos.le
    have h0 : c₀ ≤ |c₀| := le_abs_self c₀
    have hR2 : R ≤ R ^ 2 := by nlinarith
    have h12 : |c₁| * R ≤ |c₁| * R ^ 2 := mul_le_mul_of_nonneg_left hR2 (abs_nonneg c₁)
    have h02 : |c₀| ≤ |c₀| * R ^ 2 := by nlinarith [abs_nonneg c₀]
    nlinarith
  have hf_cont : Continuous f := by
    have : f = fun t ↦ -t ^ 3 + c₂ * t ^ 2 + c₁ * t + c₀ := funext hf_eq
    rw [this]
    fun_prop
  have hmem0 : (0 : ℝ) ∈ Icc (f R) (f (-R)) := ⟨hpos, hneg⟩
  obtain ⟨t, _, ht⟩ := intermediate_value_Icc' (by linarith : -R ≤ R) hf_cont.continuousOn hmem0
  obtain ⟨v, hv, hMv0⟩ := Matrix.exists_mulVec_eq_zero_iff.2 ht
  have hMv : M *ᵥ v = t • v := by
    have hsub : M *ᵥ v - (t • (1 : Matrix (Fin 3) (Fin 3) ℝ)) *ᵥ v = 0 := by
      simpa only [sub_mulVec] using hMv0
    have h1 : M *ᵥ v = (t • (1 : Matrix (Fin 3) (Fin 3) ℝ)) *ᵥ v := sub_eq_zero.1 hsub
    simpa only [smul_mulVec, one_mulVec] using h1
  have ht0 : t ≠ 0 := by
    intro h0
    rw [h0, zero_smul] at hMv
    have : (M⁻¹ * M) *ᵥ v = 0 := by rw [← Matrix.mulVec_mulVec, hMv, Matrix.mulVec_zero]
    rw [Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.2 hM), Matrix.one_mulVec] at this
    exact hv this
  refine ⟨mkPt v hv, ?_⟩
  change mkPt (M *ᵥ v) _ = mkPt v hv
  exact mkPt_eq_iff.2 ⟨t, ht0, hMv⟩

private theorem vec_ne_zero_0 : (![1, 0, 0] : Vec3) ≠ 0 := fun h ↦ by
  have := congrFun h 0; norm_num at this

private theorem vec_ne_zero_1 : (![0, 1, 0] : Vec3) ≠ 0 := fun h ↦ by
  have := congrFun h 1; norm_num at this

private theorem vec_ne_zero_2 : (![0, 0, 1] : Vec3) ≠ 0 := fun h ↦ by
  have := congrFun h 2; norm_num at this

private theorem vec_ne_zero_3 : (![1, 1, 1] : Vec3) ≠ 0 := fun h ↦ by
  have := congrFun h 0; norm_num at this

/-- The affine vector `![x, y, 1]` is nonzero. -/
theorem vec_ne_zero_aff (x y : ℝ) : (![x, y, 1] : Vec3) ≠ 0 := fun h ↦ by
  have := congrFun h 2; norm_num at this

private theorem vec_ne_zero_inf (a : ℝ) : (![1, a, 0] : Vec3) ≠ 0 := fun h ↦ by
  have := congrFun h 0; norm_num at this

/-- Affine chart point `[x : y : 1]` in `RP2`. -/
def aff (x y : ℝ) : RP2 :=
  mkPt ![x, y, 1] (vec_ne_zero_aff x y)

private theorem aff_inj {x₁ y₁ x₂ y₂ : ℝ} (h : aff x₁ y₁ = aff x₂ y₂) :
    x₁ = x₂ ∧ y₁ = y₂ := by
  obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
  have h2 : (1 : ℝ) = c * 1 := by simpa [Pi.smul_apply] using congrFun hc 2
  have hc1 : c = 1 := by linarith
  subst hc1
  have h0 : x₁ = 1 * x₂ := by simpa only [one_mul, Fin.isValue, cons_val_zero, Pi.smul_apply,
      smul_eq_mul] using congrFun hc 0
  have h1 : y₁ = 1 * y₂ := by simpa only [one_mul, Fin.isValue, cons_val_one, cons_val_zero,
      Pi.smul_apply, smul_eq_mul] using congrFun hc 1
  exact ⟨by linarith, by linarith⟩

private theorem ringHom_real_eq_id (σ : ℝ →+* ℝ) : ∀ x : ℝ, σ x = x := by
  have hmono : Monotone σ := fun x y hxy ↦ by
    have hnn : 0 ≤ y - x := sub_nonneg.2 hxy
    have hsq : y - x = (Real.sqrt (y - x)) ^ 2 := (Real.sq_sqrt hnn).symm
    have hσ : σ y - σ x = (σ (Real.sqrt (y - x))) ^ 2 :=
      calc σ y - σ x = σ (y - x) := (map_sub σ y x).symm
        _ = σ (Real.sqrt (y - x) ^ 2) := congrArg σ hsq
        _ = σ (Real.sqrt (y - x)) ^ 2 := map_pow σ _ 2
    have : 0 ≤ σ y - σ x := by rw [hσ]; exact sq_nonneg _
    linarith
  intro x
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
    have hle : σ (q : ℝ) ≤ σ x := hmono hq2.le
    rw [map_ratCast] at hle
    linarith
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hgt
    have hle : σ x ≤ σ (q : ℝ) := hmono hq1.le
    rw [map_ratCast] at hle
    linarith

private theorem homeo_fix_Linf_of_fix_aff (g : RP2 ≃ₜ RP2)
    (he1 : g (mkPt ![0, 1, 0] vec_ne_zero_1) = mkPt ![0, 1, 0] vec_ne_zero_1)
    (hLinf_fix : g '' lineSet ![0, 0, 1] = lineSet ![0, 0, 1])
    (hg_aff_id : ∀ x y : ℝ, g (aff x y) = aff x y)
    {p : RP2} (hpL : p ∈ lineSet ![0, 0, 1]) : g p = p := by
  let Linf : Set RP2 := lineSet ![0, 0, 1]
  have haff_not_Linf : ∀ x y : ℝ, aff x y ∉ Linf := fun x y h ↦ by
    have : dot3 ![0, 0, 1] ![x, y, 1] = 0 := h
    simp only [dot3, Fin.isValue, cons_val_zero, zero_mul, cons_val_one, add_zero, cons_val,
        mul_one, zero_add, one_ne_zero] at this
  obtain ⟨v, hv, rfl⟩ := exists_rep p
  have hv2 : v 2 = 0 := by
    have : dot3 ![0, 0, 1] v = 0 := hpL
    simpa only [Fin.isValue, dot3, cons_val_zero, zero_mul, cons_val_one, add_zero, cons_val,
        one_mul, zero_add] using this
  by_cases hv0 : v 0 = 0
  · have hv1 : v 1 ≠ 0 := fun h1 ↦ hv (vec3_ext hv0 h1 hv2)
    have heq : mkPt v hv = mkPt ![0, 1, 0] vec_ne_zero_1 :=
      mkPt_eq_iff.2 ⟨v 1, hv1, vec3_ext (by simp [hv0]) (by simp) (by simp [hv2])⟩
    rw [heq, he1]
  · let a : ℝ := v 1 / v 0
    have heq : mkPt v hv = mkPt ![1, a, 0] (vec_ne_zero_inf a) :=
      mkPt_eq_iff.2 ⟨v 0, hv0, vec3_ext (by simp) (by simp [a, mul_div_cancel₀ _ hv0])
        (by simp only [Fin.isValue, hv2, Pi.smul_apply, cons_val, smul_eq_mul, mul_zero])⟩
    rw [heq]
    let Ma : Set RP2 := lineSet ![a, -1, 0]
    have hMa : IsLine Ma := ⟨![a, -1, 0], fun h ↦ by
      have := congrFun h 1; norm_num at this, rfl⟩
    have hne01 : aff 0 0 ≠ aff 1 a := fun h ↦ by
      have := (aff_inj h).1; norm_num at this
    have hMa_fix : g '' Ma = Ma := (exists_unique_line_of_ne hne01).unique
      ⟨isLine_image_homeo g hMa,
        ⟨aff 0 0, by change dot3 ![a, -1, 0] ![0, 0, 1] = 0; simp [dot3], hg_aff_id 0 0⟩,
        ⟨aff 1 a, by change dot3 ![a, -1, 0] ![1, a, 1] = 0; simp [dot3], hg_aff_id 1 a⟩⟩
      ⟨hMa, by change dot3 ![a, -1, 0] ![0, 0, 1] = 0; simp [dot3],
        by change dot3 ![a, -1, 0] ![1, a, 1] = 0; simp [dot3]⟩
    have hne_lines : Ma ≠ Linf := fun h ↦ haff_not_Linf 0 0 (h ▸ by
      change dot3 ![a, -1, 0] ![0, 0, 1] = 0; simp [dot3])
    obtain ⟨q, hq⟩ := lineSet_inter_eq_singleton
      (fun h ↦ by have := congrFun h 1; norm_num at this) vec_ne_zero_2 hne_lines
    have hm1 : mkPt ![1, a, 0] (vec_ne_zero_inf a) ∈ Ma := by
      change dot3 ![a, -1, 0] ![1, a, 0] = 0; simp only [dot3, Fin.isValue, cons_val_zero, mul_one,
          cons_val_one, neg_mul, one_mul, add_neg_cancel, cons_val, mul_zero, add_zero]
    have hm2 : mkPt ![1, a, 0] (vec_ne_zero_inf a) ∈ Linf := by
      change dot3 ![0, 0, 1] ![1, a, 0] = 0; simp only [dot3, Fin.isValue, cons_val_zero, mul_one,
          cons_val_one, zero_mul, add_zero, cons_val, mul_zero]
    have h1 : mkPt ![1, a, 0] (vec_ne_zero_inf a) ∈ ({q} : Set RP2) := hq ▸ ⟨hm1, hm2⟩
    have h2M : g (mkPt ![1, a, 0] (vec_ne_zero_inf a)) ∈ Ma := hMa_fix ▸ ⟨_, hm1, rfl⟩
    have h2I : g (mkPt ![1, a, 0] (vec_ne_zero_inf a)) ∈ lineSet ![0, 0, 1] :=
      hLinf_fix ▸ ⟨_, hm2, rfl⟩
    have h2 : g (mkPt ![1, a, 0] (vec_ne_zero_inf a)) ∈ ({q} : Set RP2) := hq ▸ ⟨h2M, h2I⟩
    rw [mem_singleton_iff.1 h2, mem_singleton_iff.1 h1]

private theorem homeo_eq_refl_of_fix_frame (g : RP2 ≃ₜ RP2)
    (he0 : g (mkPt ![1, 0, 0] vec_ne_zero_0) = mkPt ![1, 0, 0] vec_ne_zero_0)
    (he1 : g (mkPt ![0, 1, 0] vec_ne_zero_1) = mkPt ![0, 1, 0] vec_ne_zero_1)
    (he2 : g (aff 0 0) = aff 0 0)
    (he3 : g (aff 1 1) = aff 1 1) :
    g = Homeomorph.refl RP2 := by
  let e0 : RP2 := mkPt ![1, 0, 0] vec_ne_zero_0
  let e1 : RP2 := mkPt ![0, 1, 0] vec_ne_zero_1
  let Linf : Set RP2 := lineSet ![0, 0, 1]
  have he0_ne_e1 : e0 ≠ e1 := fun h ↦ by
    obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
    have := congrFun hc 0; simp only [Fin.isValue, cons_val_zero, Pi.smul_apply, smul_eq_mul,
        mul_zero, one_ne_zero] at this
  have hLinf_line : IsLine Linf := ⟨![0, 0, 1], vec_ne_zero_2, rfl⟩
  have hLinf_fix : g '' Linf = Linf :=
    (exists_unique_line_of_ne he0_ne_e1).unique
      ⟨isLine_image_homeo g hLinf_line,
        ⟨e0, by change dot3 ![0, 0, 1] ![1, 0, 0] = 0; simp [dot3], he0⟩,
        ⟨e1, by change dot3 ![0, 0, 1] ![0, 1, 0] = 0; simp [dot3], he1⟩⟩
      ⟨hLinf_line, by change dot3 ![0, 0, 1] ![1, 0, 0] = 0; simp [dot3],
        by change dot3 ![0, 0, 1] ![0, 1, 0] = 0; simp [dot3]⟩
  have haff_of_not_Linf : ∀ p, p ∉ Linf → ∃ x y : ℝ, p = aff x y := fun p hp ↦ by
    obtain ⟨v, hv, rfl⟩ := exists_rep p
    have hv2 : v 2 ≠ 0 := by
      intro h0; apply hp; change dot3 ![0, 0, 1] v = 0; simp only [dot3, Fin.isValue,
          cons_val_zero, zero_mul, cons_val_one, add_zero, cons_val, h0, mul_zero]
    refine ⟨v 0 / v 2, v 1 / v 2, mkPt_eq_iff.2 ⟨v 2, hv2, vec3_ext ?_ ?_ ?_⟩⟩
    · simp only [Fin.isValue, Pi.smul_apply, cons_val_zero, smul_eq_mul, mul_div_cancel₀ _ hv2]
    · simp only [Fin.isValue, Pi.smul_apply, cons_val_one, cons_val_zero, smul_eq_mul,
        mul_div_cancel₀ _ hv2]
    · simp only [Fin.isValue, Pi.smul_apply, cons_val, smul_eq_mul, mul_one]
  have haff_not_Linf : ∀ x y : ℝ, aff x y ∉ Linf := fun x y h ↦ by
    have : dot3 ![0, 0, 1] ![x, y, 1] = 0 := h
    simp only [dot3, Fin.isValue, cons_val_zero, zero_mul, cons_val_one, add_zero, cons_val,
        mul_one, zero_add, one_ne_zero] at this
  have hg_aff : ∀ x y : ℝ, ∃ x' y' : ℝ, g (aff x y) = aff x' y' := fun x y ↦ by
    refine haff_of_not_Linf (g (aff x y)) fun hmem ↦ ?_
    rw [← hLinf_fix] at hmem
    obtain ⟨q, hqL, hqg⟩ := hmem
    rw [g.injective hqg] at hqL
    exact haff_not_Linf x y hqL
  -- Vertical and horizontal lines
  let Vx : ℝ → Set RP2 := fun x ↦ lineSet ![1, 0, -x]
  let Hy : ℝ → Set RP2 := fun y ↦ lineSet ![0, 1, -y]
  have hVx_line : ∀ x, IsLine (Vx x) := fun x ↦ ⟨![1, 0, -x], fun h ↦ by
    have := congrFun h 0; norm_num at this, rfl⟩
  have hHy_line : ∀ y, IsLine (Hy y) := fun y ↦ ⟨![0, 1, -y], fun h ↦ by
    have := congrFun h 1; norm_num at this, rfl⟩
  have hmem_Vx : ∀ x u v : ℝ, aff u v ∈ Vx x ↔ u = x := fun x u v ↦ by
    change dot3 ![1, 0, -x] ![u, v, 1] = 0 ↔ u = x
    simp only [dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    constructor <;> intro h <;> linarith
  have hmem_Hy : ∀ y u v : ℝ, aff u v ∈ Hy y ↔ v = y := fun y u v ↦ by
    change dot3 ![0, 1, -y] ![u, v, 1] = 0 ↔ v = y
    simp only [dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    constructor <;> intro h <;> linarith
  have hVx_image : ∀ x : ℝ, ∃ x' : ℝ, g '' Vx x = Vx x' := fun x ↦ by
    obtain ⟨x', y', hxy⟩ := hg_aff x 0
    refine ⟨x', ?_⟩
    have hne : e1 ≠ aff x' y' := fun h ↦ haff_not_Linf x' y' (h ▸ by
      change dot3 ![0, 0, 1] ![0, 1, 0] = 0; simp [dot3])
    refine (exists_unique_line_of_ne hne).unique
      ⟨isLine_image_homeo g (hVx_line x),
        ⟨e1, by change dot3 ![1, 0, -x] ![0, 1, 0] = 0; simp [dot3], he1⟩,
        ⟨aff x 0, (hmem_Vx x x 0).2 rfl, hxy⟩⟩
      ⟨hVx_line x', by change dot3 ![1, 0, -x'] ![0, 1, 0] = 0; simp [dot3],
        (hmem_Vx x' x' y').2 rfl⟩
  have hHy_image : ∀ y : ℝ, ∃ y' : ℝ, g '' Hy y = Hy y' := fun y ↦ by
    obtain ⟨x', y', hxy⟩ := hg_aff 0 y
    refine ⟨y', ?_⟩
    have hne : e0 ≠ aff x' y' := fun h ↦ haff_not_Linf x' y' (h ▸ by
      change dot3 ![0, 0, 1] ![1, 0, 0] = 0; simp [dot3])
    refine (exists_unique_line_of_ne hne).unique
      ⟨isLine_image_homeo g (hHy_line y),
        ⟨e0, by change dot3 ![0, 1, -y] ![1, 0, 0] = 0; simp [dot3], he0⟩,
        ⟨aff 0 y, (hmem_Hy y 0 y).2 rfl, hxy⟩⟩
      ⟨hHy_line y', by change dot3 ![0, 1, -y'] ![1, 0, 0] = 0; simp [dot3],
        (hmem_Hy y' x' y').2 rfl⟩
  choose σ hσ using hVx_image
  choose τ hτ using hHy_image
  have hg_coord : ∀ x y : ℝ, g (aff x y) = aff (σ x) (τ y) := fun x y ↦ by
    obtain ⟨x', y', hxy⟩ := hg_aff x y
    have h1 : aff x' y' ∈ Vx (σ x) := by
      rw [← hxy, ← hσ x]; exact ⟨aff x y, (hmem_Vx x x y).2 rfl, rfl⟩
    have h2 : aff x' y' ∈ Hy (τ y) := by
      rw [← hxy, ← hτ y]; exact ⟨aff x y, (hmem_Hy y x y).2 rfl, rfl⟩
    rw [hxy, (hmem_Vx _ _ _).1 h1, (hmem_Hy _ _ _).1 h2]
  have hσ0 : σ 0 = 0 := (aff_inj (hg_coord 0 0 ▸ he2)).1
  have hσ1 : σ 1 = 1 := (aff_inj (hg_coord 1 1 ▸ he3)).1
  -- Diagonal y = x is fixed
  let Diag : Set RP2 := lineSet ![1, -1, 0]
  have hDiag_line : IsLine Diag := ⟨![1, -1, 0], fun h ↦ by
    have := congrFun h 0; norm_num at this, rfl⟩
  have h00_ne_11 : aff 0 0 ≠ aff 1 1 := fun h ↦ by
    have := (aff_inj h).1; norm_num at this
  have hDiag_fix : g '' Diag = Diag := by
    refine (exists_unique_line_of_ne h00_ne_11).unique
      ⟨isLine_image_homeo g hDiag_line,
        ⟨aff 0 0, by change dot3 ![1, -1, 0] ![0, 0, 1] = 0; simp [dot3], he2⟩,
        ⟨aff 1 1, by change dot3 ![1, -1, 0] ![1, 1, 1] = 0; simp [dot3], he3⟩⟩
      ⟨hDiag_line, by change dot3 ![1, -1, 0] ![0, 0, 1] = 0; simp [dot3],
        by change dot3 ![1, -1, 0] ![1, 1, 1] = 0; simp [dot3]⟩
  have hτ_eq_σ : ∀ x : ℝ, τ x = σ x := fun x ↦ by
    have hmem : g (aff x x) ∈ Diag := by
      rw [← hDiag_fix]
      exact ⟨aff x x, by change dot3 ![1, -1, 0] ![x, x, 1] = 0; simp [dot3], rfl⟩
    rw [hg_coord x x] at hmem
    have : dot3 ![1, -1, 0] ![σ x, τ x, 1] = 0 := hmem
    simp only [dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at this
    linarith
  have hg_aff_σ : ∀ x y : ℝ, g (aff x y) = aff (σ x) (σ y) := fun x y ↦ by
    rw [hg_coord x y, hτ_eq_σ y]
  -- Point at infinity on the diagonal `dInf = [1 : 1 : 0]` is fixed
  let dInf : RP2 := mkPt ![1, 1, 0] (vec_ne_zero_inf 1)
  have hdInf_fix : g dInf = dInf := by
    have hmemD : dInf ∈ Diag := by change dot3 ![1, -1, 0] ![1, 1, 0] = 0; simp only [dot3,
        Fin.isValue, cons_val_zero, mul_one, cons_val_one, add_neg_cancel, cons_val, mul_zero,
        add_zero]
    have hmemI : dInf ∈ Linf := by change dot3 ![0, 0, 1] ![1, 1, 0] = 0; simp only [dot3,
        Fin.isValue, cons_val_zero, mul_one, cons_val_one, add_zero, cons_val, mul_zero]
    have hne : Diag ≠ Linf := fun h ↦ by
      have : aff 0 0 ∈ Linf := h ▸ (by change dot3 ![1, -1, 0] ![0, 0, 1] = 0; simp [dot3])
      exact haff_not_Linf 0 0 this
    obtain ⟨p, hp⟩ := lineSet_inter_eq_singleton
      (fun h ↦ by have := congrFun h 0; norm_num at this) vec_ne_zero_2 hne
    have h1 : dInf ∈ ({p} : Set RP2) := hp ▸ ⟨hmemD, hmemI⟩
    have h2D : g dInf ∈ Diag := hDiag_fix ▸ ⟨dInf, hmemD, rfl⟩
    have h2I : g dInf ∈ Linf := hLinf_fix ▸ ⟨dInf, hmemI, rfl⟩
    have h2 : g dInf ∈ ({p} : Set RP2) := hp ▸ ⟨h2D, h2I⟩
    rw [mem_singleton_iff.1 h2, mem_singleton_iff.1 h1]
  -- Additivity of σ using lines y = x + b through dInf and (0, b)
  have hσ_add : ∀ x b : ℝ, σ (x + b) = σ x + σ b := fun x b ↦ by
    let Lb : Set RP2 := lineSet ![1, -1, b]
    let Lsb : Set RP2 := lineSet ![1, -1, σ b]
    have hLb : IsLine Lb := ⟨![1, -1, b], fun h ↦ by
      have := congrFun h 0; norm_num at this, rfl⟩
    have hLsb : IsLine Lsb := ⟨![1, -1, σ b], fun h ↦ by
      have := congrFun h 0; norm_num at this, rfl⟩
    have hne : dInf ≠ aff 0 (σ b) := fun h ↦ haff_not_Linf 0 (σ b) (h ▸ by
      change dot3 ![0, 0, 1] ![1, 1, 0] = 0; simp [dot3])
    have himg : g '' Lb = Lsb := (exists_unique_line_of_ne hne).unique
      ⟨isLine_image_homeo g hLb,
        ⟨dInf, by change dot3 ![1, -1, b] ![1, 1, 0] = 0; simp [dot3], hdInf_fix⟩,
        ⟨aff 0 b, by change dot3 ![1, -1, b] ![0, b, 1] = 0; simp [dot3],
          by rw [hg_aff_σ, hσ0]⟩⟩
      ⟨hLsb, by change dot3 ![1, -1, σ b] ![1, 1, 0] = 0; simp [dot3],
        by change dot3 ![1, -1, σ b] ![0, σ b, 1] = 0; simp [dot3]⟩
    have hmem : g (aff x (x + b)) ∈ Lsb := by
      rw [← himg]
      exact ⟨aff x (x + b), by
        change dot3 ![1, -1, b] ![x, x + b, 1] = 0; simp [dot3], rfl⟩
    rw [hg_aff_σ] at hmem
    have : dot3 ![1, -1, σ b] ![σ x, σ (x + b), 1] = 0 := hmem
    simp only [dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at this
    linarith
  -- Multiplicativity of σ using lines y = a * x through (0, 0) and (1, a)
  have hσ_mul : ∀ a x : ℝ, σ (a * x) = σ a * σ x := fun a x ↦ by
    let Ma : Set RP2 := lineSet ![a, -1, 0]
    let Msa : Set RP2 := lineSet ![σ a, -1, 0]
    have hMa : IsLine Ma := ⟨![a, -1, 0], fun h ↦ by
      have := congrFun h 1; norm_num at this, rfl⟩
    have hMsa : IsLine Msa := ⟨![σ a, -1, 0], fun h ↦ by
      have := congrFun h 1; norm_num at this, rfl⟩
    have hne : aff 0 0 ≠ aff 1 (σ a) := fun h ↦ by
      have := (aff_inj h).1; norm_num at this
    have himg : g '' Ma = Msa := (exists_unique_line_of_ne hne).unique
      ⟨isLine_image_homeo g hMa,
        ⟨aff 0 0, by change dot3 ![a, -1, 0] ![0, 0, 1] = 0; simp [dot3], he2⟩,
        ⟨aff 1 a, by change dot3 ![a, -1, 0] ![1, a, 1] = 0; simp [dot3],
          by rw [hg_aff_σ, hσ1]⟩⟩
      ⟨hMsa, by change dot3 ![σ a, -1, 0] ![0, 0, 1] = 0; simp [dot3],
        by change dot3 ![σ a, -1, 0] ![1, σ a, 1] = 0; simp [dot3]⟩
    have hmem : g (aff x (a * x)) ∈ Msa := by
      rw [← himg]
      exact ⟨aff x (a * x), by
        change dot3 ![a, -1, 0] ![x, a * x, 1] = 0; simp [dot3], rfl⟩
    rw [hg_aff_σ] at hmem
    have : dot3 ![σ a, -1, 0] ![σ x, σ (a * x), 1] = 0 := hmem
    simp only [dot3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at this
    linarith
  let σHom : ℝ →+* ℝ :=
    { toFun := σ
      map_one' := hσ1
      map_mul' := hσ_mul
      map_zero' := hσ0
      map_add' := hσ_add }
  have hσ_id : ∀ x : ℝ, σ x = x := ringHom_real_eq_id σHom
  have hg_aff_id : ∀ x y : ℝ, g (aff x y) = aff x y := fun x y ↦ by
    rw [hg_aff_σ, hσ_id, hσ_id]
  ext p
  by_cases hpL : p ∈ Linf
  · exact homeo_fix_Linf_of_fix_aff g he1 hLinf_fix hg_aff_id hpL
  · obtain ⟨x, y, rfl⟩ := haff_of_not_Linf p hpL
    exact hg_aff_id x y

/-- Fundamental Theorem of Projective Geometry for `RP2`: every autohomeomorphism of `RP2` with
the co-line topology is induced by an invertible `3 × 3` real matrix. -/
theorem homeo_eq_projHomeo (h : RP2 ≃ₜ RP2) :
    ∃ (M : Matrix (Fin 3) (Fin 3) ℝ) (hM : M.det ≠ 0), h = projHomeo M hM := by
  classical
  let e0 : RP2 := mkPt ![1, 0, 0] vec_ne_zero_0
  let e1 : RP2 := mkPt ![0, 1, 0] vec_ne_zero_1
  let e2 : RP2 := mkPt ![0, 0, 1] vec_ne_zero_2
  let e3 : RP2 := mkPt ![1, 1, 1] vec_ne_zero_3
  obtain ⟨u0, hu0, h0⟩ := exists_rep (h e0)
  obtain ⟨u1, hu1, h1⟩ := exists_rep (h e1)
  obtain ⟨u2, hu2, h2⟩ := exists_rep (h e2)
  obtain ⟨u3, hu3, h3⟩ := exists_rep (h e3)
  have hnot_col : ∀ p q r : RP2,
      (∀ L, IsLine L → p ∈ L → q ∈ L → r ∉ L) →
      ∀ L, IsLine L → h p ∈ L → h q ∈ L → h r ∉ L := fun p q r hnc L hL hp hq hr ↦ by
    have hL' : IsLine (h.symm '' L) := isLine_image_homeo h.symm hL
    have hp' : p ∈ h.symm '' L := ⟨h p, hp, h.symm_apply_apply p⟩
    have hq' : q ∈ h.symm '' L := ⟨h q, hq, h.symm_apply_apply q⟩
    have hr' : r ∈ h.symm '' L := ⟨h r, hr, h.symm_apply_apply r⟩
    exact hnc (h.symm '' L) hL' hp' hq' hr'
  have hdet_ne : ∀ (a b c : Vec3) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0),
      (∀ L, IsLine L → mkPt a ha ∈ L → mkPt b hb ∈ L → mkPt c hc ∉ L) →
      (colMat a b c).det ≠ 0 := fun a b c ha hb hc hnc hdet0 ↦ by
    have hab : mkPt a ha ≠ mkPt b hb := fun heq ↦ by
      have hcr : cross3 a c ≠ 0 ∨ cross3 a c = 0 := (em (cross3 a c = 0)).symm
      rcases hcr with hne | h0
      · exact hnc (lineSet (cross3 a c)) ⟨cross3 a c, hne, rfl⟩
          (dot3_cross3_left a c) (heq ▸ dot3_cross3_left a c) (dot3_cross3_right a c)
      · obtain ⟨t, rfl⟩ := (cross3_eq_zero_iff ha).1 h0
        have ht : t ≠ 0 := fun ht0 ↦ hc (by simp only [ht0, zero_smul])
        have hac : mkPt a ha = mkPt (t • a) hc :=
          mkPt_eq_iff.2 ⟨t⁻¹, inv_ne_zero ht, by rw [smul_smul, inv_mul_cancel₀ ht, one_smul]⟩
        obtain ⟨L, ⟨hL, haL, _⟩, _⟩ := exists_unique_line_of_ne (p := mkPt a ha)
          (q := if mkPt a ha = e0 then e1 else e0) (by
            split_ifs with h'
            · rw [h']; intro he; obtain ⟨t', _, ht'⟩ := mkPt_eq_iff.1 he
              have := congrFun ht' 0; simp only [Fin.isValue, cons_val_zero, Pi.smul_apply,
                  smul_eq_mul, mul_zero, one_ne_zero] at this
            · exact h')
        exact hnc L hL haL (heq ▸ haL) (hac ▸ haL)
    have hcr : cross3 a b ≠ 0 := fun h0 ↦ by
      obtain ⟨t, rfl⟩ := (cross3_eq_zero_iff ha).1 h0
      have ht : t ≠ 0 := fun ht0 ↦ hb (by simp only [ht0, zero_smul])
      exact hab (mkPt_eq_iff.2 ⟨t⁻¹, inv_ne_zero ht,
        by rw [smul_smul, inv_mul_cancel₀ ht, one_smul]⟩)
    rw [colMat_det] at hdet0
    have hc_in : mkPt c hc ∈ lineSet (cross3 a b) := by
      change dot3 (cross3 a b) c = 0
      unfold dot3 at hdet0 ⊢; linarith
    exact hnc (lineSet (cross3 a b)) ⟨cross3 a b, hcr, rfl⟩
      (dot3_cross3_left a b) (dot3_cross3_right a b) hc_in
  have hnc_std : ∀ (i j k : Vec3) (hi : i ≠ 0) (hj : j ≠ 0) (hk : k ≠ 0),
      (colMat i j k).det ≠ 0 →
      ∀ L, IsLine L → mkPt i hi ∈ L → mkPt j hj ∈ L → mkPt k hk ∉ L := by
    rintro i j k hi hj hk hdet L ⟨a, ha, rfl⟩ hiL hjL hkL
    have hcr : cross3 i j ≠ 0 := fun h0 ↦ by
      rw [colMat_det, h0] at hdet
      exact hdet (by simp only [dot3, Fin.isValue, Pi.zero_apply, mul_zero, add_zero])
    have hiL' : dot3 a i = 0 := hiL
    have hjL' : dot3 a j = 0 := hjL
    have hai : dot3 i a = 0 := by unfold dot3 at hiL' ⊢; linarith
    have haj : dot3 j a = 0 := by unfold dot3 at hjL' ⊢; linarith
    obtain ⟨c, hca⟩ := dot3_eq_zero_of_cross3_eq hcr hai haj
    have hc0 : c ≠ 0 := fun h ↦ ha (by simp only [hca, h, zero_smul])
    have hka : dot3 a k = 0 := hkL
    rw [hca, dot3_smul_left] at hka
    have hkcr : dot3 (cross3 i j) k = 0 := (mul_eq_zero.1 hka).resolve_left hc0
    rw [colMat_det] at hdet
    exact hdet (by unfold dot3 at hkcr ⊢; linarith)
  have hBdet : (colMat u0 u1 u2).det ≠ 0 := by
    refine hdet_ne u0 u1 u2 hu0 hu1 hu2 ?_
    rw [← h0, ← h1, ← h2]
    exact hnot_col e0 e1 e2 (hnc_std ![1, 0, 0] ![0, 1, 0] ![0, 0, 1]
      vec_ne_zero_0 vec_ne_zero_1 vec_ne_zero_2 (by
        rw [colMat_det]; simp [dot3, cross3]))
  let B := colMat u0 u1 u2
  let a : Vec3 := B⁻¹ *ᵥ u3
  have hBa : B *ᵥ a = u3 := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv B (isUnit_iff_ne_zero.2 hBdet),
      Matrix.one_mulVec]
  have hu3_eq : u3 = a 0 • u0 + a 1 • u1 + a 2 • u2 := by
    rw [← hBa]
    refine vec3_ext ?_ ?_ ?_ <;>
      simp [B, colMat, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring
  have ha0 : a 0 ≠ 0 := fun h0a ↦ by
    have hdet0 : (colMat u1 u2 u3).det = 0 := by
      rw [hu3_eq, h0a, zero_smul, zero_add, colMat_det]
      simp only [dot3, cross3, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      ring
    refine hdet_ne u1 u2 u3 hu1 hu2 hu3 ?_ hdet0
    rw [← h1, ← h2, ← h3]
    exact hnot_col e1 e2 e3 (hnc_std ![0, 1, 0] ![0, 0, 1] ![1, 1, 1]
      vec_ne_zero_1 vec_ne_zero_2 vec_ne_zero_3 (by
        rw [colMat_det]; simp [dot3, cross3]))
  have ha1 : a 1 ≠ 0 := fun h1a ↦ by
    have hdet0 : (colMat u0 u2 u3).det = 0 := by
      rw [hu3_eq, h1a, zero_smul, add_zero, colMat_det]
      simp only [dot3, cross3, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      ring
    refine hdet_ne u0 u2 u3 hu0 hu2 hu3 ?_ hdet0
    rw [← h0, ← h2, ← h3]
    exact hnot_col e0 e2 e3 (hnc_std ![1, 0, 0] ![0, 0, 1] ![1, 1, 1]
      vec_ne_zero_0 vec_ne_zero_2 vec_ne_zero_3 (by
        rw [colMat_det]; simp [dot3, cross3]))
  have ha2 : a 2 ≠ 0 := fun h2a ↦ by
    have hdet0 : (colMat u0 u1 u3).det = 0 := by
      rw [hu3_eq, h2a, zero_smul, add_zero, colMat_det]
      simp only [dot3, cross3, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      ring
    refine hdet_ne u0 u1 u3 hu0 hu1 hu3 ?_ hdet0
    rw [← h0, ← h1, ← h3]
    exact hnot_col e0 e1 e3 (hnc_std ![1, 0, 0] ![0, 1, 0] ![1, 1, 1]
      vec_ne_zero_0 vec_ne_zero_1 vec_ne_zero_3 (by
        rw [colMat_det]; simp [dot3, cross3]))
  let M := colMat (a 0 • u0) (a 1 • u1) (a 2 • u2)
  have hMdet : M.det ≠ 0 := by
    have hdetM : M.det = a 0 * a 1 * a 2 * B.det := by
      rw [colMat_det, colMat_det]
      simp only [dot3, cross3, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      ring
    rw [hdetM]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero ha0 ha1) ha2) hBdet
  let φ := projHomeo M hMdet
  have hφ0 : φ e0 = h e0 := by
    rw [h0]
    change mkPt (M *ᵥ ![1, 0, 0]) _ = mkPt u0 hu0
    exact mkPt_eq_iff.2 ⟨a 0, ha0, colMat_mulVec_e0 _ _ _⟩
  have hφ1 : φ e1 = h e1 := by
    rw [h1]
    change mkPt (M *ᵥ ![0, 1, 0]) _ = mkPt u1 hu1
    exact mkPt_eq_iff.2 ⟨a 1, ha1, colMat_mulVec_e1 _ _ _⟩
  have hφ2 : φ e2 = h e2 := by
    rw [h2]
    change mkPt (M *ᵥ ![0, 0, 1]) _ = mkPt u2 hu2
    exact mkPt_eq_iff.2 ⟨a 2, ha2, colMat_mulVec_e2 _ _ _⟩
  have hφ3 : φ e3 = h e3 := by
    rw [h3]
    change mkPt (M *ᵥ ![1, 1, 1]) _ = mkPt u3 hu3
    refine mkPt_eq_iff.2 ⟨1, one_ne_zero, ?_⟩
    rw [one_smul, colMat_mulVec_e3, ← hu3_eq]
  let g := h.trans φ.symm
  have hg_refl : g = Homeomorph.refl RP2 := by
    refine homeo_eq_refl_of_fix_frame g ?_ ?_ ?_ ?_
    · change φ.symm (h e0) = e0; rw [← hφ0]; exact φ.symm_apply_apply e0
    · change φ.symm (h e1) = e1; rw [← hφ1]; exact φ.symm_apply_apply e1
    · change φ.symm (h e2) = e2; rw [← hφ2]; exact φ.symm_apply_apply e2
    · change φ.symm (h e3) = e3; rw [← hφ3]; exact φ.symm_apply_apply e3
  refine ⟨M, hMdet, ?_⟩
  ext p
  have hp : φ.symm (h p) = p := congrArg (fun f : RP2 ≃ₜ RP2 ↦ f p) hg_refl
  have := congrArg φ hp
  simpa only [Homeomorph.apply_symm_apply] using this

/-- Every autohomeomorphism of `RP2` with the co-line topology has a fixed point. -/
theorem hfpp : HomeomorphismFixedPointProperty RP2 := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨M, hM, rfl⟩ := homeo_eq_projHomeo h
  exact projHomeo_exists_fixedPoint M hM

end TopologyByExample.OpenProblems.Solutions.RealProjectiveCoLine

end
