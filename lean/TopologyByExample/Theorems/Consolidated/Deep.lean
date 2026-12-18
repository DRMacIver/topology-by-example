/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Spaces.RSWPol
import all TopologyByExample.Theorems.PolishSpacesDimDecomp
import Aesop.Main
import Mathlib.Tactic.Linter.Style

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Deep`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Deep1HomeoProjectiveCoLine.lean
section _Consolidated_001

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
end _Consolidated_001

-- Source: Deep1OtherPropsIteratedPseudoArc.lean
section _Consolidated_002

/-!
# Iterated Pseudo-Arc Colimit (`TBE-OP-5178`, `5194`, `5220`, `5264`, `5304`)

This module constructs `IteratedPseudoArc`, a countable isometric direct limit of compact metric
spaces built by iteratively attaching scaled isometric copies of the pseudo-arc
`PseudoArcConstruction.Space` between all distinct pairs in nested finite `1 / 2 ^ n`-nets.

## Key properties

* `metricSpace` (`MetrizableSpace`, hence `RegularSpace`, `NormalSpace`, `CompletelyNormalSpace`)
* `sigmaCompactSpace`: countable union of the compact metric stages `K_n`
* `separableSpace` (and hence `SecondCountableTopology`): countable union of the finite nets
* `preconnectedSpace`: increasing union of connected stages `K_n`
* `locallyConnectedSpace`: any two points within `1 / 2 ^ m₀` are joined inside an `ε`-ball by two
  geometric chains of attached pseudo-arcs plus a connecting pseudo-arc at level `N ≥ m₀`
* `totallyPathDisconnectedSpace`: `IteratedPseudoArc` is a countable union of compact
  totally-path-disconnected pieces (scaled copies of the pseudo-arc), so every continuous path into
  it is constant by the Baire Category Theorem applied to the set of non-locally-constant times
* `not_pathPreconnectedSpace` and `not_locallyPathConnectedSpace` (as the space is nontrivial and
  totally path disconnected)

This solves five frontier targets (`113` monograph rows):
* `TBE-OP-5178`, `TBE-OP-5194`, `TBE-OP-5220`, `TBE-OP-5264`, `TBE-OP-5304`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

/-! ## 1. Baire Arc-Free Lemma -/

/-- If `γ : C(I, X)` is locally constant off a closed set `B ⊆ I` and maps `B ∩ J` into `S` on an
open ball `J = {|s - t₀| < δ}` centred at `t₀ ∈ B`, then `γ` maps all of `J` into `S`. -/
private theorem mem_of_locally_constant_off_closed {X : Type*} [TopologicalSpace X] [T2Space X]
    (γ : C(I, X)) {B : Set I} (hBclosed : IsClosed B)
    (hloc : ∀ t ∉ B, ∃ V : Set I, IsOpen V ∧ t ∈ V ∧ ∀ s ∈ V, γ s = γ t)
    {S : Set X} {t₀ : I} (ht₀B : t₀ ∈ B) {δ : ℝ}
    (hJB : ∀ s : I, |(s : ℝ) - (t₀ : ℝ)| < δ → s ∈ B → γ s ∈ S)
    {s : I} (hsJ : |(s : ℝ) - (t₀ : ℝ)| < δ) : γ s ∈ S := by
  by_cases hsB : s ∈ B
  · exact hJB s hsJ hsB
  · have hloc_on : ∀ {T : Set I}, (∀ t ∈ T, t ∉ B) → IsPreconnected T →
        ∀ u ∈ T, ∀ v ∈ T, γ u = γ v := fun {T} hTU hTconn u hu v hv ↦ by
      let g : T → X := fun z ↦ γ z.val
      have hg : IsLocallyConstant g := by
        rw [IsLocallyConstant.iff_eventually_eq]
        intro ⟨z, hzT⟩
        obtain ⟨V, hVo, hzV, hVconst⟩ := hloc z (hTU z hzT)
        filter_upwards [(hVo.preimage continuous_subtypeVal).mem_nhds hzV] with w hw
        exact hVconst w.val hw
      have _ : PreconnectedSpace T := isPreconnected_iff_preconnectedSpace.1 hTconn
      exact hg.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ ⟨u, hu⟩)
        (mem_univ ⟨v, hv⟩)
    rcases lt_trichotomy (s : ℝ) (t₀ : ℝ) with hlt | heq | hgt
    · let E : Set ℝ := {x : ℝ | ∃ b : I, (b : ℝ) = x ∧ b ∈ B ∧ (s : ℝ) ≤ (b : ℝ)}
      have hEne : E.Nonempty := ⟨(t₀ : ℝ), t₀, rfl, ht₀B, hlt.le⟩
      have hEbdd : BddBelow E := ⟨(s : ℝ), by rintro x ⟨_, rfl, _, hle⟩; exact hle⟩
      let rVal : ℝ := sInf E
      have hsr : (s : ℝ) ≤ rVal := le_csInf hEne (by rintro x ⟨_, rfl, _, hle⟩; exact hle)
      have hrt₀ : rVal ≤ (t₀ : ℝ) := csInf_le hEbdd ⟨t₀, rfl, ht₀B, hlt.le⟩
      have hrI : rVal ∈ I := ⟨s.property.1.trans hsr, hrt₀.trans t₀.property.2⟩
      let r : I := ⟨rVal, hrI⟩
      have hrB : r ∈ B := by
        rw [← hBclosed.closure_eq, Metric.mem_closure_iff]
        intro ε hε
        obtain ⟨x, ⟨b, rfl, hbB, hsb⟩, hxr⟩ := Real.lt_sInf_add_pos hEne hε
        refine ⟨b, hbB, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        have hrb : rVal ≤ (b : ℝ) := csInf_le hEbdd ⟨b, rfl, hbB, hsb⟩
        exact ⟨by linarith, by linarith⟩
      have hrJ : |(r : ℝ) - (t₀ : ℝ)| < δ := by
        rw [abs_lt] at hsJ ⊢
        exact ⟨by linarith, by linarith⟩
      have hsrlt : (s : ℝ) < rVal := lt_of_le_of_ne hsr fun h ↦ hsB (by
        have : s = r := Subtype.ext h
        rwa [this])
      let T : Set I := {u : I | (s : ℝ) ≤ (u : ℝ) ∧ (u : ℝ) < rVal}
      have hTU : ∀ u ∈ T, u ∉ B := fun u ⟨hsu, hur⟩ huB ↦ by
        have hle : rVal ≤ (u : ℝ) := csInf_le hEbdd ⟨u, rfl, huB, hsu⟩
        linarith
      have hTconn : IsPreconnected T := by
        have heq : T = Ico s r := by ext u; rfl
        rw [heq]; exact isPreconnected_Ico
      have hconstT : ∀ u ∈ T, γ u = γ s := fun u hu ↦
        hloc_on hTU hTconn u hu s ⟨le_rfl, hsrlt⟩
      have hcl : r ∈ closure T := by
        rw [Metric.mem_closure_iff]
        intro ε hε
        let uVal : ℝ := max (s : ℝ) (rVal - ε / 2)
        have huI : uVal ∈ I :=
          ⟨s.property.1.trans (le_max_left _ _),
            (max_le hsrlt.le (by linarith)).trans hrI.2⟩
        refine ⟨⟨uVal, huI⟩, ⟨le_max_left _ _, max_lt hsrlt (by linarith)⟩, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        change -ε < rVal - uVal ∧ rVal - uVal < ε
        dsimp only [uVal]
        exact ⟨by linarith [max_le hsrlt.le (show rVal - ε / 2 ≤ rVal by linarith)],
          by linarith [le_max_right (s : ℝ) (rVal - ε / 2)]⟩
      have hsub : T ⊆ γ ⁻¹' {γ s} := fun u hu ↦ hconstT u hu
      have hγr : γ r = γ s :=
        closure_minimal hsub (isClosed_singleton.preimage γ.continuous) hcl
      exact hγr ▸ hJB r hrJ hrB
    · exact (hsB (Subtype.ext heq ▸ ht₀B)).elim
    · let E : Set ℝ := {x : ℝ | ∃ b : I, (b : ℝ) = x ∧ b ∈ B ∧ (b : ℝ) ≤ (s : ℝ)}
      have hEne : E.Nonempty := ⟨(t₀ : ℝ), t₀, rfl, ht₀B, hgt.le⟩
      have hEbdd : BddAbove E := ⟨(s : ℝ), by rintro x ⟨_, rfl, _, hle⟩; exact hle⟩
      let rVal : ℝ := sSup E
      have ht₀r : (t₀ : ℝ) ≤ rVal := le_csSup hEbdd ⟨t₀, rfl, ht₀B, hgt.le⟩
      have hrs : rVal ≤ (s : ℝ) := csSup_le hEne (by rintro x ⟨_, rfl, _, hle⟩; exact hle)
      have hrI : rVal ∈ I := ⟨t₀.property.1.trans ht₀r, hrs.trans s.property.2⟩
      let r : I := ⟨rVal, hrI⟩
      have hrB : r ∈ B := by
        rw [← hBclosed.closure_eq, Metric.mem_closure_iff]
        intro ε hε
        obtain ⟨x, ⟨b, rfl, hbB, hbs⟩, hxr⟩ := Real.add_neg_lt_sSup hEne (neg_lt_zero.2 hε)
        refine ⟨b, hbB, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        have hbr : (b : ℝ) ≤ rVal := le_csSup hEbdd ⟨b, rfl, hbB, hbs⟩
        exact ⟨by linarith, by linarith⟩
      have hrJ : |(r : ℝ) - (t₀ : ℝ)| < δ := by
        rw [abs_lt] at hsJ ⊢
        exact ⟨by linarith, by linarith⟩
      have hrs_lt : rVal < (s : ℝ) := lt_of_le_of_ne hrs fun h ↦ hsB (by
        have : s = r := Subtype.ext h.symm
        rwa [this])
      let T : Set I := {u : I | rVal < (u : ℝ) ∧ (u : ℝ) ≤ (s : ℝ)}
      have hTU : ∀ u ∈ T, u ∉ B := fun u ⟨hru, hus⟩ huB ↦ by
        have hle : (u : ℝ) ≤ rVal := le_csSup hEbdd ⟨u, rfl, huB, hus⟩
        linarith
      have hTconn : IsPreconnected T := by
        have heq : T = Ioc r s := by ext u; rfl
        rw [heq]; exact isPreconnected_Ioc
      have hconstT : ∀ u ∈ T, γ u = γ s := fun u hu ↦
        hloc_on hTU hTconn u hu s ⟨hrs_lt, le_rfl⟩
      have hcl : r ∈ closure T := by
        rw [Metric.mem_closure_iff]
        intro ε hε
        let uVal : ℝ := min (s : ℝ) (rVal + ε / 2)
        have huI : uVal ∈ I :=
          ⟨hrI.1.trans (le_min hrs_lt.le (by linarith)),
            (min_le_left _ _).trans s.property.2⟩
        refine ⟨⟨uVal, huI⟩, ⟨lt_min hrs_lt (by linarith), min_le_left _ _⟩, ?_⟩
        rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        change -ε < rVal - uVal ∧ rVal - uVal < ε
        dsimp only [uVal]
        exact ⟨by linarith [min_le_right (s : ℝ) (rVal + ε / 2)],
          by linarith [le_min hrs_lt.le (show rVal ≤ rVal + ε / 2 by linarith)]⟩
      have hsub : T ⊆ γ ⁻¹' {γ s} := fun u hu ↦ hconstT u hu
      have hγr : γ r = γ s :=
        closure_minimal hsub (isClosed_singleton.preimage γ.continuous) hcl
      exact hγr ▸ hJB r hrJ hrB

/-- A Hausdorff space that is a countable union of compact totally-path-disconnected subsets is
itself totally path disconnected (every continuous path into it is constant). -/
theorem totallyPathDisconnectedSpace_of_iUnion_compact {X : Type*} [TopologicalSpace X]
    [T2Space X] {ι : Type*} [Countable ι] (C : ι → Set X)
    (hCcomp : ∀ i, IsCompact (C i))
    (hCtpd : ∀ i, TotallyPathDisconnectedSpace (C i))
    (hCcov : ⋃ i, C i = univ) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ⟩ := hxy
  suffices hconst : ∀ s t : I, γ s = γ t by
    simpa only [γ.source, γ.target] using hconst 0 1
  -- `B` is the closed set of times where `γ` is not locally constant.
  let Uloc : Set I :=
    {t : I | ∃ V : Set I, IsOpen V ∧ t ∈ V ∧ ∀ s ∈ V, γ s = γ t}
  have hUloc_open : IsOpen Uloc := by
    rw [isOpen_iff_mem_nhds]
    rintro t ⟨V, hVo, htV, hVconst⟩
    refine mem_of_superset (hVo.mem_nhds htV) fun s hsV ↦
      ⟨V, hVo, hsV, fun u huV ↦ (hVconst u huV).trans (hVconst s hsV).symm⟩
  let B : Set I := Ulocᶜ
  have hBclosed : IsClosed B := hUloc_open.isClosed_compl
  have hBempty : B = ∅ := by
    by_contra hBne
    obtain ⟨t_init, ht_init⟩ := ne_empty_iff_nonempty.1 hBne
    have _ : Nonempty B := ⟨⟨t_init, ht_init⟩⟩
    have _ : CompleteSpace B := hBclosed.completeSpace_coe
    have _ : BaireSpace B := inferInstance
    let F : ι → Set B := fun i ↦ (Subtype.val : B → I) ⁻¹' (γ ⁻¹' C i)
    have hFclosed : ∀ i, IsClosed (F i) := fun i ↦
      ((hCcomp i).isClosed.preimage γ.continuous).preimage continuous_subtypeVal
    have hFcov : ⋃ i, F i = univ := by
      ext ⟨t, _⟩
      simp only [F, mem_iUnion, mem_preimage, mem_univ, iff_true]
      have hmem : γ t ∈ ⋃ i, C i := hCcov.symm ▸ mem_univ (γ t)
      exact mem_iUnion.1 hmem
    obtain ⟨k, ⟨⟨t₀, ht₀B⟩, ht₀int⟩⟩ := nonempty_interior_of_iUnion_of_closed hFclosed hFcov
    obtain ⟨W, hWo, hWsub⟩ := isOpen_induced_iff.1 (isOpen_interior (s := F k))
    have ht₀W : t₀ ∈ W := by
      change (⟨t₀, ht₀B⟩ : B) ∈ Subtype.val ⁻¹' W
      rw [hWsub]
      exact ht₀int
    obtain ⟨δ, hδpos, hδball⟩ := Metric.isOpen_iff.1 hWo t₀ ht₀W
    let J : Set I := {s : I | |(s : ℝ) - (t₀ : ℝ)| < δ}
    have hJopen : IsOpen J := by
      have heq : J = Metric.ball t₀ δ := by
        ext s; simp only [mem_ofPred_eq, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, J]
      rw [heq]; exact Metric.isOpen_ball
    have hJB : ∀ s : I, |(s : ℝ) - (t₀ : ℝ)| < δ → s ∈ B → γ s ∈ C k := fun s hsJ hsB ↦ by
      have hsW : s ∈ W := hδball (by simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        using hsJ)
      have hsint : (⟨s, hsB⟩ : B) ∈ interior (F k) := by
        rw [← hWsub]
        exact hsW
      have hsFk : (⟨s, hsB⟩ : B) ∈ F k := interior_subset hsint
      exact hsFk
    have hJall : ∀ s ∈ J, γ s ∈ C k := fun s hsJ ↦
      mem_of_locally_constant_off_closed ⟨γ, γ.continuous⟩ hBclosed
        (fun t ht ↦ not_not.1 ht) ht₀B hJB hsJ
    -- Now `γ` maps the open neighbourhood `J` of `t₀` into `C k`, so `γ` is constant on `J`!
    have hconstJ : ∀ s ∈ J, γ s = γ t₀ := fun s hsJ ↦ by
      let seg : I → C k := fun u ↦
        ⟨γ ⟨(1 - (u : ℝ)) * (t₀ : ℝ) + (u : ℝ) * (s : ℝ), by
          have h1 : 0 ≤ 1 - (u : ℝ) := sub_nonneg.2 u.property.2
          have h2 : 0 ≤ (u : ℝ) := u.property.1
          exact ⟨by nlinarith [t₀.property.1, s.property.1],
            by nlinarith [t₀.property.2, s.property.2]⟩⟩,
          hJall _ (by
            change |((1 - (u : ℝ)) * (t₀ : ℝ) + (u : ℝ) * (s : ℝ)) - (t₀ : ℝ)| < δ
            have hcomb : ((1 - (u : ℝ)) * (t₀ : ℝ) + (u : ℝ) * (s : ℝ)) - (t₀ : ℝ) =
                (u : ℝ) * ((s : ℝ) - (t₀ : ℝ)) := by ring
            rw [hcomb, abs_mul, abs_of_nonneg u.property.1]
            have hsJ' : |(s : ℝ) - (t₀ : ℝ)| < δ := hsJ
            calc (u : ℝ) * |(s : ℝ) - (t₀ : ℝ)| ≤ 1 * |(s : ℝ) - (t₀ : ℝ)| :=
                  mul_le_mul_of_nonneg_right u.property.2 (abs_nonneg _)
              _ = |(s : ℝ) - (t₀ : ℝ)| := one_mul _
              _ < δ := hsJ')⟩
      have hseg_cont : Continuous seg :=
        (γ.continuous.comp (Continuous.subtype_mk (by continuity) _)).subtype_mk _
      let p : Path (⟨γ t₀, hJall t₀ (by simp [J, hδpos])⟩ : C k) (⟨γ s, hJall s hsJ⟩ : C k) :=
        { toFun := seg
          continuous_toFun := hseg_cont
          source' := by apply Subtype.ext; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul,
              add_zero, Subtype.coe_eta, seg]
          target' := by apply Subtype.ext; simp [seg] }
      have heq := (hCtpd k).eq_of_joined _ _ ⟨p⟩
      exact (congrArg Subtype.val heq).symm
    exact ht₀B ⟨J, hJopen, by simp only [mem_ofPred_eq, sub_self, abs_zero, hδpos, J], hconstJ⟩
  -- Since `B = ∅`, `γ` is locally constant on the connected space `I`, hence constant.
  have hloc : IsLocallyConstant γ := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro t
    have htU : t ∈ Uloc := by
      by_contra h
      have : t ∈ B := h
      rw [hBempty] at this
      exact this
    obtain ⟨V, hVo, htV, hVconst⟩ := htU
    filter_upwards [hVo.mem_nhds htV] with s hs
    exact hVconst s hs
  exact fun s t ↦ hloc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ s) (mem_univ t)

/-! ## 2. Base Pseudo-Arc Constants -/

/-- Shorthand for the pseudo-arc `PseudoArcConstruction.Space`. -/
abbrev PArc : Type := PseudoArcConstruction.Space

/-- Two fixed distinct endpoints of `PArc`. -/
def pArcEnd0 : PArc := (exists_pair_ne PArc).choose

/-- The second fixed endpoint of `PArc`, distinct from `pArcEnd0`. -/
def pArcEnd1 : PArc := (exists_pair_ne PArc).choose_spec.choose

/-- `pArcEnd0 ≠ pArcEnd1`. -/
theorem pArcEnd0_ne_pArcEnd1 : pArcEnd0 ≠ pArcEnd1 :=
  (exists_pair_ne PArc).choose_spec.choose_spec

/-- The distance between the two fixed endpoints of `PArc`. -/
def pArcBaseDist : ℝ := dist pArcEnd0 pArcEnd1

/-- `pArcBaseDist > 0`. -/
theorem pArcBaseDist_pos : 0 < pArcBaseDist :=
  dist_pos.2 pArcEnd0_ne_pArcEnd1

/-- Existence of a scaling bound `C ≥ 1` such that every distance in `PArc` is at most
`C * pArcBaseDist`. -/
theorem exists_pArcScaleBound :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ u v : PArc, dist u v ≤ C * pArcBaseDist := by
  obtain ⟨R, hR⟩ := (isCompact_univ (X := PArc)).isBounded.subset_closedBall pArcEnd0
  let C : ℝ := max 1 (2 * max R 0 / pArcBaseDist)
  refine ⟨C, le_max_left _ _, fun u v ↦ ?_⟩
  have hu : dist u pArcEnd0 ≤ R := hR (mem_univ u)
  have hv : dist v pArcEnd0 ≤ R := hR (mem_univ v)
  have h1 : dist u v ≤ 2 * max R 0 := by
    have htri := dist_triangle_right u v pArcEnd0
    linarith [le_max_left R 0]
  have h2 : 2 * max R 0 / pArcBaseDist ≤ C := le_max_right _ _
  have h3 : 2 * max R 0 ≤ C * pArcBaseDist := (div_le_iff₀ pArcBaseDist_pos).1 h2
  linarith

/-- Fixed constant `C ≥ 1` bounding `diam(PArc) / pArcBaseDist`. -/
def pArcScaleBound : ℝ := Classical.choose exists_pArcScaleBound

/-- `1 ≤ pArcScaleBound`. -/
theorem one_le_pArcScaleBound : 1 ≤ pArcScaleBound :=
  (Classical.choose_spec exists_pArcScaleBound).1

/-- Every pair of points in `PArc` has distance at most `pArcScaleBound * pArcBaseDist`. -/
theorem dist_le_pArcScaleBound (u v : PArc) : dist u v ≤ pArcScaleBound * pArcBaseDist :=
  (Classical.choose_spec exists_pArcScaleBound).2 u v

/-- The interior points of `PArc` distinct from the two endpoints `pArcEnd0` and `pArcEnd1`. -/
abbrev PArcInt : Type := {z : PArc // z ≠ pArcEnd0 ∧ z ≠ pArcEnd1}

/-! ## 3. Two-Point Isometric Metric Gluing of a Scaled Pseudo-Arc -/

/-- The underlying type obtained by gluing a copy of `PArc` onto a metric space `A` along two
points `x, y : A`. -/
inductive Glue (A : Type) : Type where
  /-- A point of the base space `A`. -/
  | base (a : A)
  /-- An interior point of the newly attached copy of `PArc`. -/
  | arc (z : PArcInt)

namespace Glue

variable {A : Type} [MetricSpace A]

/-- Rescaled distance on `PArc` matching `dist x y` on `(pArcEnd0, pArcEnd1)`. -/
def scaledDist (x y : A) (u v : PArc) : ℝ :=
  (dist x y / pArcBaseDist) * dist u v

theorem scaledDist_self (x y : A) (u : PArc) : scaledDist x y u u = 0 := by
  simp only [scaledDist, dist_self, mul_zero]

theorem scaledDist_comm (x y : A) (u v : PArc) : scaledDist x y u v = scaledDist x y v u := by
  simp only [scaledDist, dist_comm]

theorem scaledDist_nonneg (x y : A) (u v : PArc) : 0 ≤ scaledDist x y u v :=
  mul_nonneg (div_nonneg dist_nonneg pArcBaseDist_pos.le) dist_nonneg

theorem scaledDist_triangle (x y : A) (u v w : PArc) :
    scaledDist x y u w ≤ scaledDist x y u v + scaledDist x y v w := by
  unfold scaledDist
  rw [← mul_add]
  exact mul_le_mul_of_nonneg_left (dist_triangle u v w)
    (div_nonneg dist_nonneg pArcBaseDist_pos.le)

theorem scaledDist_ends (x y : A) : scaledDist x y pArcEnd0 pArcEnd1 = dist x y := by
  unfold scaledDist pArcBaseDist
  exact div_mul_cancel₀ _ pArcBaseDist_pos.ne'

/-- The metric on `Glue A` glued at `x ≠ y`. -/
def glueDist (x y : A) : Glue A → Glue A → ℝ
  | base a, base b => dist a b
  | base a, arc z =>
      min (dist a x + scaledDist x y pArcEnd0 z.val) (dist a y + scaledDist x y pArcEnd1 z.val)
  | arc z, base a =>
      min (dist a x + scaledDist x y pArcEnd0 z.val) (dist a y + scaledDist x y pArcEnd1 z.val)
  | arc z, arc w => scaledDist x y z.val w.val

theorem glueDist_self (x y : A) : ∀ u : Glue A, glueDist x y u u = 0
  | base a => dist_self a
  | arc z => scaledDist_self x y z.val

theorem glueDist_comm (x y : A) : ∀ u v : Glue A, glueDist x y u v = glueDist x y v u
  | base a, base b => dist_comm a b
  | base _, arc _ => rfl
  | arc _, base _ => rfl
  | arc z, arc w => scaledDist_comm x y z.val w.val

theorem glueDist_triangle (x y : A) :
    ∀ u v w : Glue A, glueDist x y u w ≤ glueDist x y u v + glueDist x y v w
  | base a, base b, base c => dist_triangle a b c
  | base a, base b, arc z => by
      simp only [glueDist]
      rw [add_min]
      exact min_le_min (by linarith [dist_triangle a b x]) (by linarith [dist_triangle a b y])
  | arc z, base b, base a => by
      simp only [glueDist]
      rw [min_add]
      exact min_le_min (by linarith [dist_triangle a b x, dist_comm b a])
        (by linarith [dist_triangle a b y, dist_comm b a])
  | base a, arc z, base b => by
      simp only [glueDist]
      rcases min_cases (dist a x + scaledDist x y pArcEnd0 z.val)
          (dist a y + scaledDist x y pArcEnd1 z.val) with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
        rcases min_cases (dist b x + scaledDist x y pArcEnd0 z.val)
          (dist b y + scaledDist x y pArcEnd1 z.val) with ⟨h2, _⟩ | ⟨h2, _⟩
      · rw [h1, h2]
        linarith [dist_triangle a x b, dist_comm x b, scaledDist_nonneg x y pArcEnd0 z.val]
      · rw [h1, h2]
        have htri := scaledDist_triangle x y pArcEnd0 z.val pArcEnd1
        rw [scaledDist_ends, scaledDist_comm x y z.val pArcEnd1] at htri
        linarith [dist_triangle a x y, dist_triangle a y b, dist_comm y b]
      · rw [h1, h2]
        have htri := scaledDist_triangle x y pArcEnd0 z.val pArcEnd1
        rw [scaledDist_ends, scaledDist_comm x y z.val pArcEnd1] at htri
        linarith [dist_triangle a y x, dist_triangle a x b, dist_comm x y, dist_comm x b]
      · rw [h1, h2]
        linarith [dist_triangle a y b, dist_comm y b, scaledDist_nonneg x y pArcEnd1 z.val]
  | base a, arc z, arc w => by
      simp only [glueDist]
      rw [min_add]
      exact min_le_min (by linarith [scaledDist_triangle x y pArcEnd0 z.val w.val])
        (by linarith [scaledDist_triangle x y pArcEnd1 z.val w.val])
  | arc w, arc z, base a => by
      simp only [glueDist]
      rw [add_min]
      exact min_le_min
        (by linarith [scaledDist_triangle x y pArcEnd0 z.val w.val,
          scaledDist_comm x y w.val z.val])
        (by linarith [scaledDist_triangle x y pArcEnd1 z.val w.val,
          scaledDist_comm x y w.val z.val])
  | arc z, base a, arc w => by
      simp only [glueDist]
      rcases min_cases (dist a x + scaledDist x y pArcEnd0 z.val)
          (dist a y + scaledDist x y pArcEnd1 z.val) with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
        rcases min_cases (dist a x + scaledDist x y pArcEnd0 w.val)
          (dist a y + scaledDist x y pArcEnd1 w.val) with ⟨h2, _⟩ | ⟨h2, _⟩
      · rw [h1, h2]
        have htri := scaledDist_triangle x y z.val pArcEnd0 w.val
        rw [scaledDist_comm x y z.val pArcEnd0] at htri
        linarith [dist_nonneg (x := a) (y := x)]
      · rw [h1, h2]
        have h1' := scaledDist_triangle x y z.val pArcEnd0 pArcEnd1
        have h2' := scaledDist_triangle x y z.val pArcEnd1 w.val
        rw [scaledDist_ends, scaledDist_comm x y z.val pArcEnd0] at h1'
        linarith [dist_triangle x a y, dist_comm x a]
      · rw [h1, h2]
        have h1' := scaledDist_triangle x y z.val pArcEnd1 pArcEnd0
        have h2' := scaledDist_triangle x y z.val pArcEnd0 w.val
        rw [scaledDist_comm x y pArcEnd1 pArcEnd0, scaledDist_ends,
          scaledDist_comm x y z.val pArcEnd1] at h1'
        linarith [dist_triangle x a y, dist_comm x a]
      · rw [h1, h2]
        have htri := scaledDist_triangle x y z.val pArcEnd1 w.val
        rw [scaledDist_comm x y z.val pArcEnd1] at htri
        linarith [dist_nonneg (x := a) (y := y)]
  | arc z, arc w, arc u => scaledDist_triangle x y z.val w.val u.val

theorem eq_of_glueDist_eq_zero {x y : A} (hxy : x ≠ y) :
    ∀ {u v : Glue A}, glueDist x y u v = 0 → u = v
  | base a, base b, h => congrArg base (eq_of_dist_eq_zero h)
  | base a, arc z, h => by
      have hpos : 0 < dist x y / pArcBaseDist := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
      have h1 : 0 < dist a x + scaledDist x y pArcEnd0 z.val :=
        add_pos_of_nonneg_of_pos dist_nonneg
          (mul_pos hpos (dist_pos.2 z.property.1.symm))
      have h2 : 0 < dist a y + scaledDist x y pArcEnd1 z.val :=
        add_pos_of_nonneg_of_pos dist_nonneg
          (mul_pos hpos (dist_pos.2 z.property.2.symm))
      exact absurd h (ne_of_gt (lt_min h1 h2))
  | arc z, base a, h => by
      have hpos : 0 < dist x y / pArcBaseDist := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
      have h1 : 0 < dist a x + scaledDist x y pArcEnd0 z.val :=
        add_pos_of_nonneg_of_pos dist_nonneg
          (mul_pos hpos (dist_pos.2 z.property.1.symm))
      have h2 : 0 < dist a y + scaledDist x y pArcEnd1 z.val :=
        add_pos_of_nonneg_of_pos dist_nonneg
          (mul_pos hpos (dist_pos.2 z.property.2.symm))
      exact absurd h (ne_of_gt (lt_min h1 h2))
  | arc z, arc w, h => by
      have hpos : 0 < dist x y / pArcBaseDist := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
      have h0 : dist z.val w.val = 0 := (mul_eq_zero.1 h).resolve_left hpos.ne'
      exact congrArg arc (Subtype.ext (eq_of_dist_eq_zero h0))

/-- The `MetricSpace` structure on `Glue A` for `x ≠ y`. -/
@[reducible]
def metricSpace {x y : A} (hxy : x ≠ y) : MetricSpace (Glue A) where
  dist := glueDist x y
  dist_self := glueDist_self x y
  dist_comm := glueDist_comm x y
  dist_triangle := glueDist_triangle x y
  eq_of_dist_eq_zero := eq_of_glueDist_eq_zero hxy

/-- The canonical map from `PArc` into `Glue A` sending `pArcEnd0 ↦ base x` and
`pArcEnd1 ↦ base y`. -/
def embedArc (x y : A) (u : PArc) : Glue A :=
  if h0 : u = pArcEnd0 then base x
  else if h1 : u = pArcEnd1 then base y
  else arc ⟨u, h0, h1⟩

/-- `embedArc` is an exact similitude with scale factor `dist x y / pArcBaseDist`. -/
theorem dist_embedArc {x y : A} (hxy : x ≠ y) (u v : PArc) :
    @dist (Glue A) (metricSpace hxy).toDist (embedArc x y u) (embedArc x y v) =
      scaledDist x y u v := by
  change glueDist x y (embedArc x y u) (embedArc x y v) = scaledDist x y u v
  unfold embedArc
  by_cases hu0 : u = pArcEnd0
  · subst hu0
    simp only [↓reduceDIte]
    by_cases hv0 : v = pArcEnd0
    · subst hv0; simp only [glueDist, ↓reduceDIte, dist_self, scaledDist_self]
    · by_cases hv1 : v = pArcEnd1
      · subst hv1
        have hne : pArcEnd1 ≠ pArcEnd0 := pArcEnd0_ne_pArcEnd1.symm
        simp only [hne, ↓reduceDIte, glueDist]
        exact (scaledDist_ends x y).symm
      · simp only [hv0, hv1, ↓reduceDIte, glueDist, dist_self, zero_add]
        apply min_eq_left
        have htri := scaledDist_triangle x y pArcEnd0 pArcEnd1 v
        rwa [scaledDist_ends] at htri
  · by_cases hu1 : u = pArcEnd1
    · subst hu1
      simp only [hu0, ↓reduceDIte]
      by_cases hv0 : v = pArcEnd0
      · subst hv0
        simp only [↓reduceDIte, glueDist, dist_comm y x]
        rw [scaledDist_comm, scaledDist_ends]
      · by_cases hv1 : v = pArcEnd1
        · subst hv1; simp only [glueDist, hu0, ↓reduceDIte, dist_self, scaledDist_self]
        · simp only [hv0, hv1, ↓reduceDIte, glueDist, dist_self, zero_add]
          apply min_eq_right
          have htri := scaledDist_triangle x y pArcEnd1 pArcEnd0 v
          rw [scaledDist_comm x y pArcEnd1 pArcEnd0, scaledDist_ends] at htri
          rwa [dist_comm y x]
    · simp only [hu0, hu1, ↓reduceDIte]
      by_cases hv0 : v = pArcEnd0
      · subst hv0
        simp only [↓reduceDIte, glueDist, dist_self, zero_add]
        rw [scaledDist_comm]
        apply min_eq_left
        have htri := scaledDist_triangle x y pArcEnd0 pArcEnd1 u
        rwa [scaledDist_ends, scaledDist_comm x y pArcEnd0 u] at htri
      · by_cases hv1 : v = pArcEnd1
        · subst hv1
          simp only [hv0, ↓reduceDIte, glueDist, dist_self, zero_add]
          rw [scaledDist_comm x y u pArcEnd1]
          apply min_eq_right
          have htri := scaledDist_triangle x y pArcEnd1 pArcEnd0 u
          rw [scaledDist_comm x y pArcEnd1 pArcEnd0, scaledDist_ends] at htri
          rwa [dist_comm y x]
        · simp only [hv0, hv1, ↓reduceDIte, glueDist]

/-- `embedArc` is continuous (in fact Lipschitz) with respect to `metricSpace hxy`. -/
theorem continuous_embedArc {x y : A} (hxy : x ≠ y) :
    @Continuous PArc (Glue A) _ (metricSpace hxy).toUniformSpace.toTopologicalSpace
      (embedArc x y) := by
  let _ : MetricSpace (Glue A) := metricSpace hxy
  rw [Metric.continuous_iff]
  intro u ε hε
  let lam : ℝ := dist x y / pArcBaseDist
  have hlam : 0 < lam := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
  refine ⟨ε / lam, div_pos hε hlam, fun v hv ↦ ?_⟩
  rw [dist_embedArc hxy v u]
  exact (lt_div_iff₀' hlam).1 hv

/-- `embedArc` is a topological embedding into `Glue A`. -/
theorem isEmbedding_embedArc {x y : A} (hxy : x ≠ y) :
    @IsEmbedding PArc (Glue A) _ (metricSpace hxy).toUniformSpace.toTopologicalSpace
      (embedArc x y) := by
  let _ : MetricSpace (Glue A) := metricSpace hxy
  have hinj : Injective (embedArc x y) := fun u v huv ↦ by
    have h0 : dist (embedArc x y u) (embedArc x y v) = 0 := huv ▸ dist_self _
    rw [dist_embedArc hxy u v] at h0
    have hlam : 0 < dist x y / pArcBaseDist := div_pos (dist_pos.2 hxy) pArcBaseDist_pos
    exact eq_of_dist_eq_zero ((mul_eq_zero.1 h0).resolve_left hlam.ne')
  exact (continuous_embedArc hxy).isClosedEmbedding hinj |>.isEmbedding

/-- `base : A → Glue A` is an isometry. -/
theorem isometry_base {x y : A} (hxy : x ≠ y) :
    @Isometry A (Glue A) _ (metricSpace hxy).toPseudoEMetricSpace base := by
  let _ : MetricSpace (Glue A) := metricSpace hxy
  exact Isometry.of_dist_eq fun _ _ ↦ rfl

end Glue

/-! ## 4. Compact Connected Metric Spaces Covered by Finitely Many Arc-Free Compact Pieces -/

/-- A compact connected metric space together with a finite cover by compact
totally-path-disconnected subsets. -/
structure CompactArcFree where
  /-- Underlying type. -/
  Carrier : Type
  /-- Metric structure. -/
  metric : MetricSpace Carrier
  /-- Compactness. -/
  compact : @CompactSpace Carrier metric.toUniformSpace.toTopologicalSpace
  /-- Connectedness. -/
  connected : @ConnectedSpace Carrier metric.toUniformSpace.toTopologicalSpace
  /-- Finite list of compact totally-path-disconnected pieces covering `Carrier`. -/
  pieces : List (Set Carrier)
  /-- Each piece is compact. -/
  pieces_compact : ∀ s ∈ pieces, @IsCompact Carrier metric.toUniformSpace.toTopologicalSpace s
  /-- Each piece is totally path disconnected. -/
  pieces_tpd : ∀ s ∈ pieces,
    @TotallyPathDisconnectedSpace s
      (@instTopologicalSpaceSubtype Carrier (· ∈ s) metric.toUniformSpace.toTopologicalSpace)
  /-- The pieces cover `Carrier`. -/
  pieces_cover : ∀ x : Carrier, ∃ s ∈ pieces, x ∈ s

/-- An embedding preserves `TotallyPathDisconnectedSpace` on its image. -/
private theorem totallyPathDisconnectedSpace_image_of_isEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    {s : Set X} (hs : TotallyPathDisconnectedSpace s) :
    TotallyPathDisconnectedSpace (f '' s : Set Y) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨γ⟩ := hab
  obtain ⟨x₀, hx₀s, hx₀⟩ := a.property
  obtain ⟨x₁, hx₁s, hx₁⟩ := b.property
  have hlift : ∀ t : I, ∃ x ∈ s, f x = (γ t).val := fun t ↦ (γ t).property
  choose g hgs hgf using hlift
  have hgcont : Continuous (fun t ↦ (⟨g t, hgs t⟩ : s)) := by
    refine Continuous.subtype_mk ?_ _
    rw [hf.continuous_iff]
    have heq : f ∘ g = fun t ↦ (γ t).val := funext hgf
    rw [heq]
    exact continuous_subtypeVal.comp γ.continuous
  let p : Path (⟨g 0, hgs 0⟩ : s) (⟨g 1, hgs 1⟩ : s) :=
    { toFun := fun t ↦ ⟨g t, hgs t⟩
      continuous_toFun := hgcont
      source' := rfl
      target' := rfl }
  have heq := hs.eq_of_joined _ _ ⟨p⟩
  have hval : g 0 = g 1 := congrArg Subtype.val heq
  apply Subtype.ext
  have h0 : f (g 0) = a.val := (hgf 0).trans (congrArg Subtype.val γ.source)
  have h1 : f (g 1) = b.val := (hgf 1).trans (congrArg Subtype.val γ.target)
  rw [← h0, ← h1, hval]

/-- Attach a single scaled copy of `PArc` between `x ≠ y` in a `CompactArcFree` space. -/
def attachOne (S : CompactArcFree) (x y : S.Carrier) (hxy : x ≠ y) : CompactArcFree :=
  let _ : MetricSpace S.Carrier := S.metric
  let _ : CompactSpace S.Carrier := S.compact
  let _ : ConnectedSpace S.Carrier := S.connected
  let m' : MetricSpace (Glue S.Carrier) := Glue.metricSpace hxy
  let _ : MetricSpace (Glue S.Carrier) := m'
  have hbase_iso : Isometry (Glue.base : S.Carrier → Glue S.Carrier) := Glue.isometry_base hxy
  have harc_emb : IsEmbedding (Glue.embedArc x y) := Glue.isEmbedding_embedArc hxy
  have hbase_comp : IsCompact (range (Glue.base : S.Carrier → Glue S.Carrier)) :=
    isCompact_range hbase_iso.continuous
  have harc_comp : IsCompact (range (Glue.embedArc x y)) :=
    isCompact_range harc_emb.continuous
  have huniv : (univ : Set (Glue S.Carrier)) =
      range Glue.base ∪ range (Glue.embedArc x y) := by
    ext z
    simp only [mem_univ, mem_union, mem_range, true_iff]
    cases z with
    | base a => exact Or.inl ⟨a, rfl⟩
    | arc w => exact Or.inr ⟨w.val, by simp [Glue.embedArc, w.property.1, w.property.2]⟩
  have hcomp' : CompactSpace (Glue S.Carrier) :=
    ⟨huniv.symm ▸ hbase_comp.union harc_comp⟩
  have hconn' : ConnectedSpace (Glue S.Carrier) := by
    have h1 : IsConnected (range (Glue.base : S.Carrier → Glue S.Carrier)) :=
      isConnected_range hbase_iso.continuous
    have h2 : IsConnected (range (Glue.embedArc x y)) :=
      isConnected_range harc_emb.continuous
    have hinter : (range (Glue.base : S.Carrier → Glue S.Carrier) ∩
        range (Glue.embedArc x y)).Nonempty :=
      ⟨Glue.base x, ⟨x, rfl⟩, ⟨pArcEnd0, by simp only [Glue.embedArc, ↓reduceDIte]⟩⟩
    have hun : IsConnected (univ : Set (Glue S.Carrier)) :=
      huniv.symm ▸ ⟨h1.nonempty.mono subset_union_left,
        h1.isPreconnected.union' hinter h2.isPreconnected⟩
    exact connectedSpace_iff_univ.2 hun
  { Carrier := Glue S.Carrier
    metric := m'
    compact := hcomp'
    connected := hconn'
    pieces := range (Glue.embedArc x y) :: S.pieces.map (fun s ↦ Glue.base '' s)
    pieces_compact := by
      intro t ht
      rcases List.mem_cons.1 ht with rfl | ht'
      · exact harc_comp
      · obtain ⟨s, hs, rfl⟩ := List.mem_map.1 ht'
        exact (S.pieces_compact s hs).image hbase_iso.continuous
    pieces_tpd := by
      intro t ht
      rcases List.mem_cons.1 ht with rfl | ht'
      · have hrange : range (Glue.embedArc x y) = Glue.embedArc x y '' univ := image_univ.symm
        rw [hrange]
        have htpd_univ : TotallyPathDisconnectedSpace (univ : Set PArc) := by
          refine ⟨fun a b hab ↦ ?_⟩
          obtain ⟨γ⟩ := hab
          let p : Path a.val b.val :=
            { toFun := fun t ↦ (γ t).val
              continuous_toFun := continuous_subtypeVal.comp γ.continuous
              source' := congrArg Subtype.val γ.source
              target' := congrArg Subtype.val γ.target }
          exact Subtype.ext (PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined _ _
            ⟨p⟩)
        exact totallyPathDisconnectedSpace_image_of_isEmbedding harc_emb htpd_univ
      · obtain ⟨s, hs, rfl⟩ := List.mem_map.1 ht'
        exact totallyPathDisconnectedSpace_image_of_isEmbedding hbase_iso.isEmbedding
          (S.pieces_tpd s hs)
    pieces_cover := fun z ↦ by
      cases z with
      | base a =>
        obtain ⟨s, hs, has⟩ := S.pieces_cover a
        exact ⟨Glue.base '' s, List.mem_cons_of_mem _ (List.mem_map.2 ⟨s, hs, rfl⟩),
          mem_image_of_mem _ has⟩
      | arc w =>
        exact ⟨range (Glue.embedArc x y), List.mem_cons_self,
          ⟨w.val, by simp [Glue.embedArc, w.property.1, w.property.2]⟩⟩ }

/-- Bundled result of attaching scaled copies of `PArc` along a finite list of pairs. -/
structure AttachResult (S : CompactArcFree) (pairs : List (S.Carrier × S.Carrier)) where
  /-- The enlarged compact connected space. -/
  target : CompactArcFree
  /-- The isometric inclusion from `S` into `target`. -/
  emb : S.Carrier → target.Carrier
  /-- `emb` is an isometry. -/
  isometry_emb :
    @Isometry S.Carrier target.Carrier S.metric.toPseudoEMetricSpace
      target.metric.toPseudoEMetricSpace emb
  /-- Every listed pair `(x, y)` is joined in `target` by a connected subset within
  `pArcScaleBound * dist x y` of `emb x`. -/
  joined_pairs : ∀ p ∈ pairs,
    ∃ M : Set target.Carrier,
      @IsConnected target.Carrier target.metric.toUniformSpace.toTopologicalSpace M ∧
      emb p.1 ∈ M ∧ emb p.2 ∈ M ∧
      ∀ w ∈ M,
        @dist target.Carrier target.metric.toDist w (emb p.1) ≤
          pArcScaleBound * @dist S.Carrier S.metric.toDist p.1 p.2

/-- Iteratively attach scaled copies of `PArc` along every pair in `pairs`. -/
def attachList (S : CompactArcFree) :
    (pairs : List (S.Carrier × S.Carrier)) → AttachResult S pairs
  | [] =>
    let _ : MetricSpace S.Carrier := S.metric
    { target := S
      emb := id
      isometry_emb := isometry_id
      joined_pairs := fun _ hp ↦ (List.not_mem_nil hp).elim }
  | (x, y) :: rest =>
    let prev := attachList S rest
    let _ : MetricSpace S.Carrier := S.metric
    let _ : MetricSpace prev.target.Carrier := prev.target.metric
    let _ : CompactSpace prev.target.Carrier := prev.target.compact
    let _ : ConnectedSpace prev.target.Carrier := prev.target.connected
    let _ : Decidable (x = y) := Classical.propDecidable _
    if hxy : x = y then
      { target := prev.target
        emb := prev.emb
        isometry_emb := prev.isometry_emb
        joined_pairs := fun p hp ↦ by
          rcases List.mem_cons.1 hp with rfl | hrest
          · subst hxy
            exact ⟨{prev.emb x}, isConnected_singleton, rfl, rfl, fun w hw ↦ by
              rw [mem_singleton_iff.1 hw, dist_self, dist_self, mul_zero]⟩
          · exact prev.joined_pairs p hrest }
    else
      have hne : prev.emb x ≠ prev.emb y := fun h ↦ hxy (prev.isometry_emb.injective h)
      let _ : MetricSpace (Glue prev.target.Carrier) := Glue.metricSpace hne
      let T : CompactArcFree := attachOne prev.target (prev.emb x) (prev.emb y) hne
      have hbase_iso : Isometry (Glue.base : prev.target.Carrier → Glue prev.target.Carrier) :=
        Glue.isometry_base hne
      { target := T
        emb := Glue.base ∘ prev.emb
        isometry_emb := hbase_iso.comp prev.isometry_emb
        joined_pairs := fun p hp ↦ by
          rcases List.mem_cons.1 hp with rfl | hrest
          · let M : Set (Glue prev.target.Carrier) :=
              range (Glue.embedArc (prev.emb x) (prev.emb y))
            have harc_cont : Continuous (Glue.embedArc (prev.emb x) (prev.emb y)) :=
              Glue.continuous_embedArc hne
            have hMconn : IsConnected M := isConnected_range harc_cont
            refine ⟨M, hMconn, ⟨pArcEnd0, by simp only [Glue.embedArc, ↓reduceDIte]; rfl⟩,
              ⟨pArcEnd1, by simp [Glue.embedArc, pArcEnd0_ne_pArcEnd1.symm]; rfl⟩, ?_⟩
            rintro _ ⟨u, rfl⟩
            change dist (Glue.embedArc (prev.emb x) (prev.emb y) u) (Glue.base (prev.emb x)) ≤
              pArcScaleBound * dist x y
            have hx0 : Glue.base (prev.emb x) = Glue.embedArc (prev.emb x) (prev.emb y) pArcEnd0 :=
              by simp only [Glue.embedArc, ↓reduceDIte]
            rw [hx0, Glue.dist_embedArc hne u pArcEnd0]
            unfold Glue.scaledDist
            have hdist : dist (prev.emb x) (prev.emb y) = dist x y :=
              prev.isometry_emb.dist_eq x y
            rw [hdist]
            have hle := dist_le_pArcScaleBound u pArcEnd0
            have hmul : (dist x y / pArcBaseDist) * dist u pArcEnd0 ≤
                (dist x y / pArcBaseDist) * (pArcScaleBound * pArcBaseDist) :=
              mul_le_mul_of_nonneg_left hle (div_nonneg dist_nonneg pArcBaseDist_pos.le)
            have hsimp : (dist x y / pArcBaseDist) * (pArcScaleBound * pArcBaseDist) =
                pArcScaleBound * dist x y := by
              field_simp [pArcBaseDist_pos.ne']
            linarith
          · obtain ⟨M, hMconn, hxM, hyM, hMdist⟩ := prev.joined_pairs p hrest
            have hMimg : IsConnected
                ((Glue.base : prev.target.Carrier → Glue prev.target.Carrier) '' M) :=
              hMconn.image _ hbase_iso.continuous.continuousOn
            refine ⟨(Glue.base : prev.target.Carrier → Glue prev.target.Carrier) '' M, hMimg,
              mem_image_of_mem _ hxM, mem_image_of_mem _ hyM, ?_⟩
            rintro _ ⟨w, hwM, rfl⟩
            change dist (Glue.base w) (Glue.base (prev.emb p.1)) ≤ pArcScaleBound * dist p.1 p.2
            have hdeq : dist (Glue.base w) (Glue.base (prev.emb p.1)) = dist w (prev.emb p.1) :=
              hbase_iso.dist_eq w (prev.emb p.1)
            rw [hdeq]
            exact hMdist w hwM }

/-! ## 5. Inductive Sequence of Compact Metric Stages and Finite Nets -/

/-- Every compact metric space admits a finite `ε`-net for any `ε > 0`. -/
theorem exists_finite_net {X : Type*} [MetricSpace X] [CompactSpace X] {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Finset X, ∀ x : X, ∃ y ∈ F, dist x y < ε := by
  classical
  have hcov : (univ : Set X) ⊆ ⋃ y : X, Metric.ball y ε := fun x _ ↦
    mem_iUnion.2 ⟨x, Metric.mem_ball_self hε⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun y : X ↦ Metric.ball y ε)
    (fun _ ↦ Metric.isOpen_ball) hcov
  refine ⟨F, fun x ↦ ?_⟩
  obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.1 (hF (mem_univ x))
  exact ⟨y, hyF, Metric.mem_ball.1 hxy⟩

/-- State at stage `n` of the iterated pseudo-arc construction: a `CompactArcFree` space together
with a finite `1 / 2 ^ n`-net. -/
structure StageState (n : ℕ) where
  /-- The stage space `K_n`. -/
  space : CompactArcFree
  /-- A finite `1 / 2 ^ n`-net in `K_n`. -/
  net : Finset space.Carrier
  /-- Every point of `K_n` is within `1 / 2 ^ n` of `net`. -/
  net_dense : ∀ x : space.Carrier,
    ∃ y ∈ net, @dist space.Carrier space.metric.toDist x y < 1 / (2 : ℝ) ^ n

/-- Stage 0: the base pseudo-arc `PArc`. -/
def stage0 : StageState 0 :=
  let S₀ : CompactArcFree :=
    { Carrier := PArc
      metric := inferInstance
      compact := inferInstance
      connected := inferInstance
      pieces := [univ]
      pieces_compact := fun _ h ↦ by
        rw [List.mem_singleton.1 h]; exact isCompact_univ
      pieces_tpd := fun s h ↦ by
        obtain rfl : s = univ := List.mem_singleton.1 h
        refine ⟨fun a b hab ↦ ?_⟩
        obtain ⟨γ⟩ := hab
        let p : Path a.val b.val :=
          { toFun := fun t ↦ (γ t).val
            continuous_toFun := continuous_subtypeVal.comp γ.continuous
            source' := congrArg Subtype.val γ.source
            target' := congrArg Subtype.val γ.target }
        exact Subtype.ext (PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined _ _
          ⟨p⟩)
      pieces_cover := fun _ ↦ ⟨univ, List.mem_singleton_self _, mem_univ _⟩ }
  let hnet := exists_finite_net (X := PArc) (ε := 1 / (2 : ℝ) ^ (0 : ℕ)) (by norm_num)
  { space := S₀
    net := Classical.choose hnet
    net_dense := Classical.choose_spec hnet }

/-- The list of all pairs `(u, v)` from a finite net. -/
def allPairs {α : Type} (F : Finset α) : List (α × α) :=
  F.toList.flatMap fun u ↦ F.toList.map fun v ↦ (u, v)

theorem mem_allPairs {α : Type} {F : Finset α} {u v : α} (hu : u ∈ F) (hv : v ∈ F) :
    (u, v) ∈ allPairs F :=
  List.mem_flatMap.2 ⟨u, Finset.mem_toList.2 hu,
    List.mem_map.2 ⟨v, Finset.mem_toList.2 hv, rfl⟩⟩

/-- Inductive transition from stage `n` to stage `n + 1`. -/
def nextStage {n : ℕ} (st : StageState n) :
    Σ' (st' : StageState (n + 1))
       (emb : st.space.Carrier → st'.space.Carrier),
      @Isometry st.space.Carrier st'.space.Carrier
        st.space.metric.toPseudoEMetricSpace st'.space.metric.toPseudoEMetricSpace emb ∧
      (∀ u ∈ st.net, emb u ∈ st'.net) ∧
      (∀ u ∈ st.net, ∀ v ∈ st.net,
        ∃ M : Set st'.space.Carrier,
          @IsConnected st'.space.Carrier st'.space.metric.toUniformSpace.toTopologicalSpace M ∧
          emb u ∈ M ∧ emb v ∈ M ∧
          ∀ w ∈ M,
            @dist st'.space.Carrier st'.space.metric.toDist w (emb u) ≤
              pArcScaleBound * @dist st.space.Carrier st.space.metric.toDist u v) := by
  classical
  let res := attachList st.space (allPairs st.net)
  let _ : MetricSpace res.target.Carrier := res.target.metric
  let _ : CompactSpace res.target.Carrier := res.target.compact
  let hnet := exists_finite_net (X := res.target.Carrier)
    (ε := 1 / (2 : ℝ) ^ (n + 1)) (by positivity)
  let rawNet : Finset res.target.Carrier := Classical.choose hnet
  have hraw := Classical.choose_spec hnet
  let newNet : Finset res.target.Carrier := rawNet ∪ st.net.image res.emb
  refine ⟨{ space := res.target
            net := newNet
            net_dense := fun x ↦ by
              obtain ⟨y, hy, hxy⟩ := hraw x
              exact ⟨y, Finset.mem_union_left _ hy, hxy⟩ },
    res.emb, res.isometry_emb,
    fun u hu ↦ Finset.mem_union_right _ (Finset.mem_image_of_mem res.emb hu),
    fun u hu v hv ↦ res.joined_pairs (u, v) (mem_allPairs hu hv)⟩

/-- The sequence of stages `stage n`. -/
def stage : ∀ n : ℕ, StageState n
  | 0 => stage0
  | n + 1 => (nextStage (stage n)).1

/-- The one-step isometric embedding `K_n → K_{n+1}`. -/
def stepEmb (n : ℕ) : (stage n).space.Carrier → (stage (n + 1)).space.Carrier :=
  (nextStage (stage n)).2.1

/-- Metric instance on each stage carrier. -/
instance instStageMetric (n : ℕ) : MetricSpace (stage n).space.Carrier :=
  (stage n).space.metric

/-- `stepEmb n` is an isometry. -/
theorem isometry_stepEmb (n : ℕ) : Isometry (stepEmb n) :=
  (nextStage (stage n)).2.2.1

/-- `stepEmb n` maps `(stage n).net` into `(stage (n + 1)).net`. -/
theorem stepEmb_mem_net (n : ℕ) {u : (stage n).space.Carrier} (hu : u ∈ (stage n).net) :
    stepEmb n u ∈ (stage (n + 1)).net :=
  (nextStage (stage n)).2.2.2.1 u hu

/-- Any two points of `(stage n).net` are joined in `stage (n + 1)` by a connected set of bounded
radius. -/
theorem exists_connected_step (n : ℕ) {u v : (stage n).space.Carrier}
    (hu : u ∈ (stage n).net) (hv : v ∈ (stage n).net) :
    ∃ M : Set (stage (n + 1)).space.Carrier,
      @IsConnected (stage (n + 1)).space.Carrier
        (stage (n + 1)).space.metric.toUniformSpace.toTopologicalSpace M ∧
      stepEmb n u ∈ M ∧ stepEmb n v ∈ M ∧
      ∀ w ∈ M,
        @dist (stage (n + 1)).space.Carrier (stage (n + 1)).space.metric.toDist w (stepEmb n u) ≤
          pArcScaleBound *
            @dist (stage n).space.Carrier (stage n).space.metric.toDist u v :=
  (nextStage (stage n)).2.2.2.2 u hu v hv

/-- Multi-step transition map `K_m → K_n` for `m ≤ n`. -/
def trans {m n : ℕ} (h : m ≤ n) : (stage m).space.Carrier → (stage n).space.Carrier :=
  Nat.leRec id (fun k _ f x ↦ stepEmb k (f x)) h

theorem trans_refl (m : ℕ) (x : (stage m).space.Carrier) : trans (le_refl m) x = x := by
  simp only [trans, Nat.leRec_self, id_eq]

theorem trans_succ {m n : ℕ} (h : m ≤ n) (x : (stage m).space.Carrier) :
    trans (Nat.le_succ_of_le h) x = stepEmb n (trans h x) := by
  unfold trans
  rw [Nat.leRec_succ]

theorem trans_trans {m n k : ℕ} (h1 : m ≤ n) (h2 : n ≤ k) (x : (stage m).space.Carrier) :
    trans h2 (trans h1 x) = trans (h1.trans h2) x := by
  induction h2 with
  | refl => exact trans_refl n (trans h1 x)
  | @step l hl ih =>
    rw [trans_succ hl, ih, trans_succ (h1.trans hl)]

theorem isometry_trans {m n : ℕ} (h : m ≤ n) : Isometry (trans h) := by
  induction h with
  | refl =>
    have heq : trans (le_refl m) = id := funext (trans_refl m)
    rw [heq]
    exact isometry_id
  | @step l hl ih =>
    have heq : trans (Nat.le_succ_of_le hl) = stepEmb l ∘ trans hl :=
      funext (trans_succ hl)
    rw [heq]
    exact (isometry_stepEmb l).comp ih

theorem trans_mem_net {m n : ℕ} (h : m ≤ n) {u : (stage m).space.Carrier}
    (hu : u ∈ (stage m).net) : trans h u ∈ (stage n).net := by
  induction h with
  | refl => rwa [trans_refl]
  | @step l hl ih =>
    rw [trans_succ hl]
    exact stepEmb_mem_net l ih

/-! ## 6. Isometric Direct Limit `IteratedPseudoArc` -/

/-- Raw disjoint union of all stages `K_n`. -/
abbrev PreColimit : Type := Σ n : ℕ, (stage n).space.Carrier

/-- Equivalence relation identifying points along the isometric inclusions `trans`. -/
def colimitRel (a b : PreColimit) : Prop :=
  trans (le_max_left a.1 b.1) a.2 = trans (le_max_right a.1 b.1) b.2

theorem colimitRel_iff_exists {a b : PreColimit} :
    colimitRel a b ↔ ∃ N, ∃ h1 : a.1 ≤ N, ∃ h2 : b.1 ≤ N, trans h1 a.2 = trans h2 b.2 := by
  constructor
  · intro h
    exact ⟨max a.1 b.1, le_max_left _ _, le_max_right _ _, h⟩
  · rintro ⟨N, h1, h2, heq⟩
    have hle : max a.1 b.1 ≤ N := max_le h1 h2
    apply (isometry_trans hle).injective
    rw [trans_trans, trans_trans]
    exact heq

/-- The `Setoid` on `PreColimit`. -/
def colimitSetoid : Setoid PreColimit where
  r := colimitRel
  iseqv :=
    { refl := fun a ↦ colimitRel_iff_exists.2 ⟨a.1, le_rfl, le_rfl, rfl⟩
      symm := fun h ↦ by
        obtain ⟨N, h1, h2, heq⟩ := colimitRel_iff_exists.1 h
        exact colimitRel_iff_exists.2 ⟨N, h2, h1, heq.symm⟩
      trans := fun h1 h2 ↦ by
        obtain ⟨N₁, ha₁, hb₁, heq₁⟩ := colimitRel_iff_exists.1 h1
        obtain ⟨N₂, hb₂, hc₂, heq₂⟩ := colimitRel_iff_exists.1 h2
        let N := max N₁ N₂
        refine colimitRel_iff_exists.2 ⟨N, ha₁.trans (le_max_left _ _),
          hc₂.trans (le_max_right _ _), ?_⟩
        rw [← trans_trans ha₁ (le_max_left N₁ N₂), heq₁,
          trans_trans hb₁ (le_max_left N₁ N₂), ← trans_trans hb₂ (le_max_right N₁ N₂),
          heq₂, trans_trans hc₂ (le_max_right N₁ N₂)] }

/-- The iterated pseudo-arc direct limit `X = ⋃_n K_n`. -/
def IteratedPseudoArc : Type := Quotient colimitSetoid

namespace IteratedPseudoArc

/-- Canonical inclusion of stage `n` into `IteratedPseudoArc`. -/
def incl (n : ℕ) (x : (stage n).space.Carrier) : IteratedPseudoArc :=
  Quotient.mk colimitSetoid ⟨n, x⟩

theorem incl_trans {m n : ℕ} (h : m ≤ n) (x : (stage m).space.Carrier) :
    incl n (trans h x) = incl m x :=
  Quotient.sound (colimitRel_iff_exists.2 ⟨n, le_rfl, h, trans_refl n _⟩)

/-- Raw distance on `PreColimit`. -/
def preDist (a b : PreColimit) : ℝ :=
  @dist (stage (max a.1 b.1)).space.Carrier (stage (max a.1 b.1)).space.metric.toDist
    (trans (le_max_left a.1 b.1) a.2) (trans (le_max_right a.1 b.1) b.2)

theorem preDist_eq_at {a b : PreColimit} {N : ℕ} (h1 : a.1 ≤ N) (h2 : b.1 ≤ N) :
    preDist a b =
      @dist (stage N).space.Carrier (stage N).space.metric.toDist
        (trans h1 a.2) (trans h2 b.2) := by
  have hle : max a.1 b.1 ≤ N := max_le h1 h2
  have hiso := (isometry_trans hle).dist_eq
    (trans (le_max_left a.1 b.1) a.2) (trans (le_max_right a.1 b.1) b.2)
  rw [trans_trans, trans_trans] at hiso
  exact hiso.symm

/-- Distance on `IteratedPseudoArc`. -/
def colimitDist : IteratedPseudoArc → IteratedPseudoArc → ℝ :=
  Quotient.lift₂ preDist fun a₁ b₁ a₂ b₂ ha hb ↦ by
    obtain ⟨N₁, ha1, ha2, heqa⟩ := colimitRel_iff_exists.1 ha
    obtain ⟨N₂, hb1, hb2, heqb⟩ := colimitRel_iff_exists.1 hb
    let N := max N₁ N₂
    rw [preDist_eq_at (N := N) (ha1.trans (le_max_left _ _)) (hb1.trans (le_max_right _ _)),
      preDist_eq_at (N := N) (ha2.trans (le_max_left _ _)) (hb2.trans (le_max_right _ _)),
      ← trans_trans ha1 (le_max_left N₁ N₂), heqa, trans_trans ha2 (le_max_left N₁ N₂),
      ← trans_trans hb1 (le_max_right N₁ N₂), heqb, trans_trans hb2 (le_max_right N₁ N₂)]

/-- `IteratedPseudoArc` is a `MetricSpace`. -/
instance instMetricSpace : MetricSpace IteratedPseudoArc where
  dist := colimitDist
  dist_self := Quotient.ind fun a ↦ by
    change preDist a a = 0
    rw [preDist_eq_at (N := a.1) le_rfl le_rfl]
    let _ : MetricSpace (stage a.1).space.Carrier := (stage a.1).space.metric
    exact dist_self _
  dist_comm := Quotient.ind₂ fun a b ↦ by
    change preDist a b = preDist b a
    let N := max a.1 b.1
    rw [preDist_eq_at (N := N) (le_max_left _ _) (le_max_right _ _),
      preDist_eq_at (N := N) (le_max_right _ _) (le_max_left _ _)]
    let _ : MetricSpace (stage N).space.Carrier := (stage N).space.metric
    exact dist_comm _ _
  dist_triangle := Quotient.ind fun a ↦ Quotient.ind₂ fun b c ↦ by
    change preDist a c ≤ preDist a b + preDist b c
    let N := max a.1 (max b.1 c.1)
    have ha : a.1 ≤ N := le_max_left _ _
    have hb : b.1 ≤ N := (le_max_left _ _).trans (le_max_right _ _)
    have hc : c.1 ≤ N := (le_max_right _ _).trans (le_max_right _ _)
    rw [preDist_eq_at (N := N) ha hc, preDist_eq_at (N := N) ha hb,
      preDist_eq_at (N := N) hb hc]
    let _ : MetricSpace (stage N).space.Carrier := (stage N).space.metric
    exact dist_triangle _ _ _
  eq_of_dist_eq_zero := fun {x y} ↦ Quotient.ind₂ (fun a b h ↦ by
    change preDist a b = 0 at h
    exact Quotient.sound (eq_of_dist_eq_zero h)) x y

/-- Each stage inclusion `incl n` is an isometry. -/
theorem isometry_incl (n : ℕ) : Isometry (incl n) :=
  Isometry.of_dist_eq fun x y ↦ by
    change preDist ⟨n, x⟩ ⟨n, y⟩ = dist x y
    rw [preDist_eq_at (N := n) le_rfl le_rfl, trans_refl, trans_refl]

/-- `IteratedPseudoArc` is `σ`-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace IteratedPseudoArc := by
  refine ⟨⟨fun n ↦ range (incl n), fun n ↦ ?_, ?_⟩⟩
  · let _ : CompactSpace (stage n).space.Carrier := (stage n).space.compact
    exact isCompact_range (isometry_incl n).continuous
  · ext z
    simp only [mem_iUnion, mem_range, mem_univ, iff_true]
    refine Quotient.inductionOn z fun ⟨n, x⟩ ↦ ⟨n, x, rfl⟩

/-- `IteratedPseudoArc` is separable (hence second countable). -/
theorem separableSpace : TopologicalSpace.SeparableSpace IteratedPseudoArc := by
  let D : Set IteratedPseudoArc := ⋃ n : ℕ, incl n '' ((stage n).net : Set (stage n).space.Carrier)
  have hDcnt : D.Countable :=
    countable_iUnion fun n ↦ ((stage n).net.finite_toSet.countable).image _
  refine ⟨⟨D, hDcnt, Metric.dense_iff.2 fun z ε hε ↦ ?_⟩⟩
  refine Quotient.inductionOn z fun ⟨m, x⟩ ↦ ?_
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
  let N := max m k
  let xN := trans (le_max_left m k) x
  obtain ⟨y, hyNet, hxy⟩ := (stage N).net_dense xN
  refine ⟨incl N y, ?_, mem_iUnion.2 ⟨N, mem_image_of_mem _ hyNet⟩⟩
  change dist (incl N y) (Quotient.mk colimitSetoid ⟨m, x⟩) < ε
  have hzx : (Quotient.mk colimitSetoid ⟨m, x⟩ : IteratedPseudoArc) = incl N xN :=
    (incl_trans (le_max_left m k) x).symm
  rw [hzx, dist_comm, (isometry_incl N).dist_eq xN y]
  have hpow : (1 : ℝ) / (2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ k := by
    rw [← one_div_pow]
    exact pow_le_pow_of_le_one (a := (1 / 2 : ℝ)) (by norm_num) (by norm_num) (le_max_right m k)
  linarith

/-- `IteratedPseudoArc` is second countable. -/
theorem secondCountableTopology : SecondCountableTopology IteratedPseudoArc := by
  have _ : TopologicalSpace.SeparableSpace IteratedPseudoArc := separableSpace
  infer_instance

/-- `IteratedPseudoArc` is preconnected (increasing union of connected compact stages). -/
theorem preconnectedSpace : PreconnectedSpace IteratedPseudoArc := by
  let z₀ : IteratedPseudoArc := incl 0 pArcEnd0
  have hconn : ∀ n : ℕ, IsConnected (range (incl n)) := fun n ↦ by
    let _ : ConnectedSpace (stage n).space.Carrier := (stage n).space.connected
    exact isConnected_range (isometry_incl n).continuous
  have hz₀ : ∀ n : ℕ, z₀ ∈ range (incl n) := fun n ↦
    ⟨trans (Nat.zero_le n) pArcEnd0, incl_trans (Nat.zero_le n) pArcEnd0⟩
  have huniv : (univ : Set IteratedPseudoArc) = ⋃ n : ℕ, range (incl n) := by
    ext z
    simp only [mem_univ, mem_iUnion, mem_range, true_iff]
    refine Quotient.inductionOn z fun ⟨n, x⟩ ↦ ⟨n, x, rfl⟩
  exact ⟨huniv.symm ▸
    isPreconnected_iUnion ⟨z₀, mem_iInter.2 hz₀⟩ (fun n ↦ (hconn n).isPreconnected)⟩

/-- Helper: given a point `x = incl N a` and `m₀ ≤ N`, build a connected subset containing
`incl N a` and `incl N a_N` (the nearest point in `(stage N).net`) inside
`ball (incl N a) (3 * pArcScaleBound / 2 ^ m₀)`. -/
private theorem exists_connected_tail {m₀ N : ℕ} (hmN : m₀ ≤ N)
    (a : (stage N).space.Carrier) :
    ∃ (aN : (stage N).space.Carrier) (T : Set IteratedPseudoArc),
      aN ∈ (stage N).net ∧
      @dist (stage N).space.Carrier (stage N).space.metric.toDist a aN < 1 / (2 : ℝ) ^ N ∧
      IsConnected T ∧
      incl N a ∈ T ∧ incl N aN ∈ T ∧
      ∀ w ∈ T, dist w (incl N a) < 3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
  have hpick : ∀ k : ℕ, ∃ y ∈ (stage (N + k)).net,
      @dist (stage (N + k)).space.Carrier (stage (N + k)).space.metric.toDist
        (trans (Nat.le_add_right N k) a) y < 1 / (2 : ℝ) ^ (N + k) := fun k ↦
    (stage (N + k)).net_dense _
  choose y hyNet hydist using hpick
  have hlink : ∀ k : ℕ, ∃ M : Set IteratedPseudoArc,
      IsConnected M ∧
      incl (N + k) (y k) ∈ M ∧ incl (N + (k + 1)) (y (k + 1)) ∈ M ∧
      ∀ w ∈ M, dist w (incl N a) < 3 * pArcScaleBound / (2 : ℝ) ^ m₀ := fun k ↦ by
    let u : (stage (N + k + 1)).space.Carrier := stepEmb (N + k) (y k)
    let v : (stage (N + k + 1)).space.Carrier := y (k + 1)
    have huNet : u ∈ (stage (N + k + 1)).net := stepEmb_mem_net (N + k) (hyNet k)
    have hvNet : v ∈ (stage (N + k + 1)).net := hyNet (k + 1)
    obtain ⟨M₀, hM₀conn, huM, hvM, hM₀dist⟩ := exists_connected_step (N + k + 1) huNet hvNet
    let _ : MetricSpace (stage (N + k + 1)).space.Carrier := (stage (N + k + 1)).space.metric
    let _ : MetricSpace (stage (N + k + 2)).space.Carrier := (stage (N + k + 2)).space.metric
    have hMconn : IsConnected (incl (N + k + 2) '' M₀) :=
      hM₀conn.image _ (isometry_incl (N + k + 2)).continuous.continuousOn
    have hu_eq : incl (N + k + 2) (stepEmb (N + k + 1) u) = incl (N + k) (y k) := by
      have h1 : incl (N + k + 2) (stepEmb (N + k + 1) u) = incl (N + k + 1) u := by
        simpa only [trans_succ (le_refl _), trans_refl] using
          incl_trans (Nat.le_succ (N + k + 1)) u
      have h2 : incl (N + k + 1) u = incl (N + k) (y k) := by
        simpa only [u, trans_succ (le_refl _), trans_refl] using
          incl_trans (Nat.le_succ (N + k)) (y k)
      exact h1.trans h2
    have hv_eq : incl (N + k + 2) (stepEmb (N + k + 1) v) = incl (N + (k + 1)) (y (k + 1)) := by
      have h := incl_trans (Nat.le_succ (N + k + 1)) v
      rw [trans_succ (le_refl _), trans_refl] at h
      exact h
    refine ⟨incl (N + k + 2) '' M₀, hMconn,
      hu_eq ▸ mem_image_of_mem _ huM, hv_eq ▸ mem_image_of_mem _ hvM, ?_⟩
    rintro _ ⟨w, hwM, rfl⟩
    have h1 : dist (incl (N + k + 2) w) (incl (N + k) (y k)) ≤
        pArcScaleBound * dist u v := by
      rw [← hu_eq, (isometry_incl (N + k + 2)).dist_eq]
      exact hM₀dist w hwM
    have ha_yk : dist (incl (N + k) (y k)) (incl N a) < 1 / (2 : ℝ) ^ (N + k) := by
      have h1' : incl N a = incl (N + k) (trans (Nat.le_add_right N k) a) :=
        (incl_trans (Nat.le_add_right N k) a).symm
      rw [h1', dist_comm, (isometry_incl (N + k)).dist_eq]
      exact hydist k
    have ha_yk1 : dist (incl (N + (k + 1)) (y (k + 1))) (incl N a) <
        1 / (2 : ℝ) ^ (N + (k + 1)) := by
      have h1' : incl N a = incl (N + (k + 1)) (trans (Nat.le_add_right N (k + 1)) a) :=
        (incl_trans (Nat.le_add_right N (k + 1)) a).symm
      rw [h1', dist_comm, (isometry_incl (N + (k + 1))).dist_eq]
      exact hydist (k + 1)
    have huv : dist u v < 2 / (2 : ℝ) ^ (N + k) := by
      have hdeq : dist u v = dist (incl (N + k) (y k)) (incl (N + (k + 1)) (y (k + 1))) := by
        have h2 : incl (N + k + 1) u = incl (N + k) (y k) := by
          simpa only [u, trans_succ (le_refl _), trans_refl] using
            incl_trans (Nat.le_succ (N + k)) (y k)
        rw [← h2]
        exact ((isometry_incl (N + k + 1)).dist_eq u v).symm
      rw [hdeq]
      have htri := dist_triangle_right (incl (N + k) (y k)) (incl (N + (k + 1)) (y (k + 1)))
        (incl N a)
      have hpow : (1 : ℝ) / (2 : ℝ) ^ (N + (k + 1)) ≤ 1 / (2 : ℝ) ^ (N + k) := by
        apply one_div_le_one_div_of_le (by positivity)
        exact pow_le_pow_right₀ (by norm_num) (by omega)
      have hsum : (1 : ℝ) / (2 : ℝ) ^ (N + k) + 1 / (2 : ℝ) ^ (N + k) =
          2 / (2 : ℝ) ^ (N + k) := by ring
      linarith
    have htri := dist_triangle (incl (N + k + 2) w) (incl (N + k) (y k)) (incl N a)
    have hCpos : 0 < pArcScaleBound := lt_of_lt_of_le zero_lt_one one_le_pArcScaleBound
    have hC1 : 1 ≤ pArcScaleBound := one_le_pArcScaleBound
    have hpow2 : (1 : ℝ) / (2 : ℝ) ^ (N + k) ≤ 1 / (2 : ℝ) ^ m₀ := by
      apply one_div_le_one_div_of_le (by positivity)
      exact pow_le_pow_right₀ (by norm_num) (by omega)
    have hmul1 : pArcScaleBound * dist u v < pArcScaleBound * (2 / (2 : ℝ) ^ (N + k)) :=
      mul_lt_mul_of_pos_left huv hCpos
    have hmul2 : pArcScaleBound * (2 / (2 : ℝ) ^ (N + k)) + 1 / (2 : ℝ) ^ (N + k) ≤
        3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
      have hstep : pArcScaleBound * (2 / (2 : ℝ) ^ (N + k)) + 1 / (2 : ℝ) ^ (N + k) =
          (2 * pArcScaleBound + 1) * (1 / (2 : ℝ) ^ (N + k)) := by ring
      have hstep2 : (3 * pArcScaleBound) * (1 / (2 : ℝ) ^ m₀) =
          3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by ring
      rw [hstep, ← hstep2]
      exact mul_le_mul (by linarith) hpow2 (by positivity) (by linarith)
    linarith
  choose M hMconn hMy0 hMy1 hMrad using hlink
  let chain : Set IteratedPseudoArc := ⋃ k : ℕ, M k
  have hprefix : ∀ n : ℕ, IsConnected (⋃ k ≤ n, M k) := by
    intro n
    induction n with
    | zero =>
      have heq : (⋃ k ≤ 0, M k) = M 0 := by ext z; simp only [nonpos_iff_eq_zero,
          iUnion_iUnion_eq_left]
      rw [heq]; exact hMconn 0
    | succ n ih =>
      have heq : (⋃ k ≤ n + 1, M k) = (⋃ k ≤ n, M k) ∪ M (n + 1) := by
        ext z
        simp only [mem_iUnion, mem_union]
        constructor
        · rintro ⟨k, hk, hzk⟩
          rcases Nat.le_succ_iff.1 hk with h | rfl
          · exact Or.inl ⟨k, h, hzk⟩
          · exact Or.inr hzk
        · rintro (⟨k, h, hzk⟩ | hz)
          · exact ⟨k, Nat.le_succ_of_le h, hzk⟩
          · exact ⟨n + 1, le_rfl, hz⟩
      rw [heq]
      refine ⟨ih.nonempty.mono subset_union_left,
        ih.isPreconnected.union' ?_ (hMconn (n + 1)).isPreconnected⟩
      exact ⟨incl (N + (n + 1)) (y (n + 1)),
        mem_iUnion₂.2 ⟨n, le_rfl, hMy1 n⟩, hMy0 (n + 1)⟩
  have hchain_conn : IsConnected chain := by
    have heq : chain = ⋃ n : ℕ, (⋃ k ≤ n, M k) := by
      ext z
      simp only [chain, mem_iUnion]
      exact ⟨fun ⟨k, hk⟩ ↦ ⟨k, k, le_rfl, hk⟩, fun ⟨_, k, _, hk⟩ ↦ ⟨k, hk⟩⟩
    rw [heq]
    have hz0 : ∀ n : ℕ, incl N (y 0) ∈ ⋃ k ≤ n, M k := fun n ↦
      mem_iUnion₂.2 ⟨0, Nat.zero_le n, by simpa only [Nat.add_zero] using hMy0 0⟩
    exact ⟨⟨incl N (y 0), mem_iUnion.2 ⟨0, hz0 0⟩⟩,
      isPreconnected_iUnion ⟨incl N (y 0), mem_iInter.2 hz0⟩
        (fun n ↦ (hprefix n).isPreconnected)⟩
  have hcl : incl N a ∈ closure chain := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
    refine ⟨incl (N + k) (y k), mem_iUnion.2 ⟨k, hMy0 k⟩, ?_⟩
    have h1' : incl N a = incl (N + k) (trans (Nat.le_add_right N k) a) :=
      (incl_trans (Nat.le_add_right N k) a).symm
    rw [h1', (isometry_incl (N + k)).dist_eq]
    have hpow : (1 : ℝ) / (2 : ℝ) ^ (N + k) ≤ (1 / 2 : ℝ) ^ k := by
      rw [← one_div_pow]
      exact pow_le_pow_of_le_one (a := (1 / 2 : ℝ)) (by norm_num) (by norm_num) (by omega)
    exact (hydist k).trans_le (hpow.trans hk.le) |>.trans_le le_rfl |> fun _ ↦
      (hydist k).trans_le hpow |>.trans hk
  let T : Set IteratedPseudoArc := insert (incl N a) chain
  have hTconn : IsConnected T :=
    ⟨⟨incl N a, mem_insert _ _⟩,
      hchain_conn.isPreconnected.subset_closure (subset_insert _ _)
        (insert_subset hcl subset_closure)⟩
  refine ⟨y 0, T, by simpa using hyNet 0, by simpa [trans_refl] using hydist 0, hTconn,
    mem_insert _ _, mem_insert_of_mem _ (mem_iUnion.2 ⟨0, by simpa using hMy0 0⟩), ?_⟩
  rintro w (rfl | hw)
  · rw [dist_self]
    have hCpos : 0 < pArcScaleBound := lt_of_lt_of_le zero_lt_one one_le_pArcScaleBound
    positivity
  · obtain ⟨k, hwk⟩ := mem_iUnion.1 hw
    exact hMrad k w hwk

/-- `IteratedPseudoArc` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace IteratedPseudoArc := by
  have hjoin : ∀ (x : IteratedPseudoArc) (ε : ℝ), 0 < ε →
      ∃ δ > 0, ∀ z ∈ Metric.ball x δ,
        ∃ S : Set IteratedPseudoArc, IsConnected S ∧ x ∈ S ∧ z ∈ S ∧ S ⊆ Metric.ball x ε := by
    intro x ε hε
    have hCpos : 0 < pArcScaleBound := lt_of_lt_of_le zero_lt_one one_le_pArcScaleBound
    obtain ⟨m₀, hm₀⟩ := exists_pow_lt_of_lt_one
      (show 0 < ε / (8 * pArcScaleBound) by positivity) (show (1 / 2 : ℝ) < 1 by norm_num)
    have hbound : 8 * pArcScaleBound / (2 : ℝ) ^ m₀ < ε := by
      have h1 : (1 : ℝ) / (2 : ℝ) ^ m₀ < ε / (8 * pArcScaleBound) := by
        simpa only [one_div, inv_pow] using hm₀
      have h2 := (lt_div_iff₀' (show 0 < 8 * pArcScaleBound by positivity)).1 h1
      have h3 : 8 * pArcScaleBound * (1 / (2 : ℝ) ^ m₀) = 8 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
        ring
      linarith
    refine ⟨1 / (2 : ℝ) ^ m₀, by positivity, fun z hz ↦ ?_⟩
    rw [Metric.mem_ball] at hz
    refine Quotient.inductionOn₂ x z (fun ⟨m₁, a₁⟩ ⟨m₂, a₂⟩ hz ↦ ?_) hz
    let N := max m₀ (max m₁ m₂)
    have hmN : m₀ ≤ N := le_max_left _ _
    have h1N : m₁ ≤ N := (le_max_left _ _).trans (le_max_right _ _)
    have h2N : m₂ ≤ N := (le_max_right _ _).trans (le_max_right _ _)
    let a : (stage N).space.Carrier := trans h1N a₁
    let b : (stage N).space.Carrier := trans h2N a₂
    have ha_eq : incl N a = Quotient.mk colimitSetoid ⟨m₁, a₁⟩ := incl_trans h1N a₁
    have hb_eq : incl N b = Quotient.mk colimitSetoid ⟨m₂, a₂⟩ := incl_trans h2N a₂
    rw [← ha_eq, ← hb_eq] at hz ⊢
    obtain ⟨aN, Tx, haN_net, ha_aN, hTx_conn, ha_Tx, haN_Tx, hTx_rad⟩ :=
      exists_connected_tail hmN a
    obtain ⟨bN, Ty, hbN_net, hb_bN, hTy_conn, hb_Ty, hbN_Ty, hTy_rad⟩ :=
      exists_connected_tail hmN b
    obtain ⟨M₀, hM₀conn, haM, hbM, hM₀dist⟩ := exists_connected_step N haN_net hbN_net
    let _ : MetricSpace (stage N).space.Carrier := (stage N).space.metric
    let _ : MetricSpace (stage (N + 1)).space.Carrier := (stage (N + 1)).space.metric
    let M : Set IteratedPseudoArc := incl (N + 1) '' M₀
    have hMconn : IsConnected M := hM₀conn.image _ (isometry_incl (N + 1)).continuous.continuousOn
    have haM' : incl N aN ∈ M := by
      have heq : incl (N + 1) (stepEmb N aN) = incl N aN := by
        simpa only [trans_succ (le_refl _), trans_refl] using incl_trans (Nat.le_succ N) aN
      exact heq ▸ mem_image_of_mem _ haM
    have hbM' : incl N bN ∈ M := by
      have heq : incl (N + 1) (stepEmb N bN) = incl N bN := by
        simpa only [trans_succ (le_refl _), trans_refl] using incl_trans (Nat.le_succ N) bN
      exact heq ▸ mem_image_of_mem _ hbM
    let S : Set IteratedPseudoArc := (Tx ∪ M) ∪ Ty
    have hTxM : IsConnected (Tx ∪ M) :=
      ⟨hTx_conn.nonempty.mono subset_union_left,
        hTx_conn.isPreconnected.union' ⟨incl N aN, haN_Tx, haM'⟩ hMconn.isPreconnected⟩
    have hSconn : IsConnected S :=
      ⟨hTxM.nonempty.mono subset_union_left,
        hTxM.isPreconnected.union' ⟨incl N bN, Or.inr hbM', hbN_Ty⟩ hTy_conn.isPreconnected⟩
    refine ⟨S, hSconn, Or.inl (Or.inl ha_Tx), Or.inr hb_Ty, fun w hw ↦ ?_⟩
    rw [Metric.mem_ball]
    have hpow : (1 : ℝ) / (2 : ℝ) ^ N ≤ 1 / (2 : ℝ) ^ m₀ := by
      apply one_div_le_one_div_of_le (by positivity)
      exact pow_le_pow_right₀ (by norm_num) hmN
    have hC1 : 1 ≤ pArcScaleBound := one_le_pArcScaleBound
    rcases hw with (hwTx | ⟨w₀, hw₀M, rfl⟩) | hwTy
    · have h1 := hTx_rad w hwTx
      have hpos : (0 : ℝ) < (2 : ℝ) ^ m₀ := by positivity
      have h2 : 3 * pArcScaleBound / (2 : ℝ) ^ m₀ ≤ 8 * pArcScaleBound / (2 : ℝ) ^ m₀ :=
        div_le_div_of_nonneg_right (by linarith) hpos.le
      linarith
    · have heq : incl (N + 1) (stepEmb N aN) = incl N aN := by
        simpa only [trans_succ (le_refl _), trans_refl] using incl_trans (Nat.le_succ N) aN
      have h1 : dist (incl (N + 1) w₀) (incl N aN) ≤ pArcScaleBound * dist aN bN := by
        rw [← heq, (isometry_incl (N + 1)).dist_eq]
        exact hM₀dist w₀ hw₀M
      have hab : dist a b < 1 / (2 : ℝ) ^ m₀ := by
        rwa [(isometry_incl N).dist_eq, dist_comm] at hz
      have haNbN : dist aN bN < 3 / (2 : ℝ) ^ m₀ := by
        have t1 := dist_triangle aN a b
        have t2 := dist_triangle aN b bN
        rw [dist_comm aN a] at t1
        have h3 : (1 : ℝ) / (2 : ℝ) ^ m₀ + 1 / (2 : ℝ) ^ m₀ + 1 / (2 : ℝ) ^ m₀ =
            3 / (2 : ℝ) ^ m₀ := by ring
        linarith
      have hmul : pArcScaleBound * dist aN bN < 3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
        have hlt := mul_lt_mul_of_pos_left haNbN hCpos
        have h3 : pArcScaleBound * (3 / (2 : ℝ) ^ m₀) = 3 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
          ring
        linarith
      have hda_aN : dist (incl N aN) (incl N a) < 1 / (2 : ℝ) ^ m₀ := by
        rw [dist_comm, (isometry_incl N).dist_eq]
        exact ha_aN.trans_le hpow
      have htri := dist_triangle (incl (N + 1) w₀) (incl N aN) (incl N a)
      have hpos : (0 : ℝ) < (2 : ℝ) ^ m₀ := by positivity
      have hstep : 3 * pArcScaleBound / (2 : ℝ) ^ m₀ + 1 / (2 : ℝ) ^ m₀ ≤
          8 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
        rw [← add_div]
        exact div_le_div_of_nonneg_right (by linarith) hpos.le
      linarith
    · have h1 := hTy_rad w hwTy
      have htri := dist_triangle w (incl N b) (incl N a)
      have hpos : (0 : ℝ) < (2 : ℝ) ^ m₀ := by positivity
      have hstep : 3 * pArcScaleBound / (2 : ℝ) ^ m₀ + 1 / (2 : ℝ) ^ m₀ ≤
          8 * pArcScaleBound / (2 : ℝ) ^ m₀ := by
        rw [← add_div]
        exact div_le_div_of_nonneg_right (by linarith) hpos.le
      linarith
  refine ⟨fun x ↦ ⟨fun U ↦ ?_⟩⟩
  constructor
  · intro hU
    obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.1 hU
    let C : Set IteratedPseudoArc := connectedComponentIn U₀ x
    have hCo : IsOpen C := by
      rw [isOpen_iff_mem_nhds]
      intro y hyC
      have hyU₀ : y ∈ U₀ := connectedComponentIn_subset U₀ x hyC
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU₀o y hyU₀
      obtain ⟨δ, hδ, hS⟩ := hjoin y ε hε
      refine mem_of_superset (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hδ)) fun z hz ↦ ?_
      obtain ⟨S, hSconn, hyS, hzS, hSball⟩ := hS z hz
      have hSsub : S ⊆ connectedComponentIn U₀ y :=
        hSconn.isPreconnected.subset_connectedComponentIn hyS (hSball.trans hball)
      change z ∈ connectedComponentIn U₀ x
      rw [connectedComponentIn_eq hyC]
      exact hSsub hzS
    exact ⟨C, ⟨hCo, mem_connectedComponentIn hxU₀, isConnected_connectedComponentIn_iff.2 hxU₀⟩,
      (connectedComponentIn_subset U₀ x).trans hU₀U⟩
  · rintro ⟨V, ⟨hVo, hxV, -⟩, hVU⟩
    exact mem_of_superset (hVo.mem_nhds hxV) hVU

/-- `IteratedPseudoArc` is totally path disconnected (every continuous path into it is constant). -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace IteratedPseudoArc := by
  let ι : Type := Σ n : ℕ, Fin (stage n).space.pieces.length
  let C : ι → Set IteratedPseudoArc := fun ⟨n, i⟩ ↦
    incl n '' (stage n).space.pieces[i.val]
  have hCcomp : ∀ idx : ι, IsCompact (C idx) := fun ⟨n, i⟩ ↦ by
    let _ : MetricSpace (stage n).space.Carrier := (stage n).space.metric
    exact ((stage n).space.pieces_compact _ (List.getElem_mem i.isLt)).image
      (isometry_incl n).continuous
  have hCtpd : ∀ idx : ι, TotallyPathDisconnectedSpace (C idx) := fun ⟨n, i⟩ ↦ by
    let _ : MetricSpace (stage n).space.Carrier := (stage n).space.metric
    exact totallyPathDisconnectedSpace_image_of_isEmbedding (isometry_incl n).isEmbedding
      ((stage n).space.pieces_tpd _ (List.getElem_mem i.isLt))
  have hCcov : ⋃ idx : ι, C idx = univ := by
    ext z
    simp only [mem_iUnion, mem_univ, iff_true]
    refine Quotient.inductionOn z fun ⟨n, x⟩ ↦ ?_
    obtain ⟨s, hs, hxs⟩ := (stage n).space.pieces_cover x
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hs
    exact ⟨⟨n, ⟨i, hi⟩⟩, mem_image_of_mem _ hxs⟩
  exact totallyPathDisconnectedSpace_of_iUnion_compact C hCcomp hCtpd hCcov

/-- `IteratedPseudoArc` is nontrivial (contains `incl 0 pArcEnd0 ≠ incl 0 pArcEnd1`). -/
theorem nontrivial : Nontrivial IteratedPseudoArc :=
  ⟨⟨incl 0 pArcEnd0, incl 0 pArcEnd1,
    fun h ↦ pArcEnd0_ne_pArcEnd1 ((isometry_incl 0).injective h)⟩⟩

/-- `IteratedPseudoArc` is not path preconnected. -/
theorem not_pathPreconnectedSpace : ¬TopologyByExample.PathPreconnectedSpace IteratedPseudoArc := by
  intro h
  have _ : Nontrivial IteratedPseudoArc := nontrivial
  obtain ⟨a, b, hab⟩ := exists_pair_ne IteratedPseudoArc
  exact hab (totallyPathDisconnectedSpace.eq_of_joined a b (h.joined a b))

/-- `IteratedPseudoArc` is not locally path connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace IteratedPseudoArc := by
  intro hLPC
  have _ : PreconnectedSpace IteratedPseudoArc := preconnectedSpace
  let x₀ : IteratedPseudoArc := incl 0 pArcEnd0
  let P : Set IteratedPseudoArc := pathComponent x₀
  have hPo : IsOpen P := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    obtain ⟨V, ⟨hVy, hVpc⟩, _⟩ := (hLPC.path_connected_basis y).mem_iff.1 univ_mem
    refine mem_of_superset hVy fun z hz ↦ ?_
    exact hy.trans (hVpc.joinedIn y (mem_of_mem_nhds hVy) z hz).joined
  have hPc : IsClosed P := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    obtain ⟨V, ⟨hVy, hVpc⟩, _⟩ := (hLPC.path_connected_basis y).mem_iff.1 univ_mem
    refine mem_of_superset hVy fun z hz hzP ↦ hy ?_
    exact hzP.trans (hVpc.joinedIn z hz y (mem_of_mem_nhds hVy)).joined
  have heq : P = univ := IsClopen.eq_univ ⟨hPc, hPo⟩ ⟨x₀, mem_pathComponent_self x₀⟩
  have hpc : TopologyByExample.PathPreconnectedSpace IteratedPseudoArc :=
    ⟨fun a b ↦ by
      have ha : a ∈ P := heq.symm ▸ mem_univ a
      have hb : b ∈ P := heq.symm ▸ mem_univ b
      exact ha.symm.trans hb⟩
  exact not_pathPreconnectedSpace hpc

end IteratedPseudoArc

end TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsIteratedPseudoArc

end
end _Consolidated_002

-- Source: Deep1PolishHighDimTD.lean
section _Consolidated_003


/-!
# Finite-dimensional totally disconnected Polish spaces of arbitrarily high dimension

This shared module constructs, for every `d : ℕ`, a totally separated, countable-dimensional Polish
space `FinRSW d` whose covering dimension is at least `d` (for `d = n + 1`,
`¬CoveringDimLe (FinRSW (n + 1)) n`), by carrying out the Rubin–Schori–Walsh lexicographic-minimum
`G_δ` selection on the finite cube `Fin d → unitInterval`.

Taking the countable disjoint sum `HighDimTDSum := Σ n : ℕ, FinRSW (n + 1)` yields a single Polish
space that is:

* totally disconnected (hence `HasCountableDispersionSet`),
* `CountableDimensionalSpace` (hence `WeaklyInfiniteDimensionalSpace`), and
* `¬FiniteDimensionalSpace` (hence `¬DimAtMostOneSpace`).

This unlocks TBE-OP-5394, TBE-OP-5425, and TBE-OP-5508 simultaneously.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.Deep1PolishHighDimTD

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample TopologyByExample.PolishSpaces TopologyByExample.RSWPol

/-! ### Part 1: Eilenberg–Otto partition theorem from `CoveringDimLe` -/

/-- In a normal space with `CoveringDimLe X n`, any `n + 1` pairs of disjoint closed sets have
closed partitions with empty total intersection. -/
theorem exists_empty_iInter_partitions_of_coveringDimLe {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {n : ℕ} (hdim : CoveringDimLe X n) (A B : Fin (n + 1) → Set X)
    (hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ L : Fin (n + 1) → Set X,
      (∀ i, IsPartitionBetween (L i) (A i) (B i)) ∧ (⋂ i, L i) = ∅ := by
  let A' : ℕ → Set X := fun m ↦ if h : m < n + 1 then A ⟨m, h⟩ else ∅
  let B' : ℕ → Set X := fun m ↦ if h : m < n + 1 then B ⟨m, h⟩ else ∅
  have hAC : ∀ m, IsClosed (A' m) ∧ IsClosed (B' m) ∧ Disjoint (A' m) (B' m) := fun m ↦ by
    by_cases hm : m < n + 1
    · simp only [A', B', hm, ↓reduceDIte]
      exact hAB ⟨m, hm⟩
    · simp only [A', B', hm, ↓reduceDIte]
      exact ⟨isClosed_empty, isClosed_empty, disjoint_empty _⟩
  have hne : Nonempty (SepSeq A' B') := (nonempty_sepSeq A' B' hAC).to_subtype
  have hdense : Dense (AvoidCenter A' B' (Finset.range (n + 1))) :=
    dense_avoidCenter hdim A' B' (Finset.range (n + 1)) (Finset.card_range (n + 1))
  obtain ⟨g, δ, hδpos, hg⟩ := hdense.nonempty
  refine ⟨fun i ↦ {x : X | g.val i.val x = 1 / 2}, fun i ↦ ?_, ?_⟩
  · have hcont : Continuous (g.val i.val) := (g.val i.val).continuous
    refine ⟨isClosed_eq hcont continuous_const,
      {x : X | g.val i.val x < 1 / 2}, {x : X | 1 / 2 < g.val i.val x},
      isOpen_lt hcont continuous_const, isOpen_lt continuous_const hcont,
      Set.disjoint_left.2 fun _ h1 h2 ↦ lt_asymm (show g.val i.val _ < 1 / 2 from h1) h2,
      ?_, ?_, ?_⟩
    · intro x hxA
      have h0 : g.val i.val x = 0 := (g.property i.val).2.1 x (by
        simp only [A', i.isLt, ↓reduceDIte]; exact hxA)
      change g.val i.val x < 1 / 2
      linarith
    · intro x hxB
      have h1 : g.val i.val x = 1 := (g.property i.val).2.2 x (by
        simp only [B', i.isLt, ↓reduceDIte]; exact hxB)
      change 1 / 2 < g.val i.val x
      linarith
    · ext x
      simp only [mem_union, mem_ofPred_eq, mem_compl_iff]
      exact ne_iff_lt_or_gt.symm
  · refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨m, hmI, hmd⟩ := hg x
    have hm : m < n + 1 := Finset.mem_range.1 hmI
    have heq : g.val m x = 1 / 2 := mem_iInter.1 hx ⟨m, hm⟩
    rw [heq, sub_self, abs_zero] at hmd
    linarith

/-! ### Part 2: Finite-cube Rubin–Schori–Walsh space `FinRSW d` -/

section FinCubeRSW

variable (d : ℕ)

/-- The `d`-dimensional unit cube `[0, 1]^d`. -/
private abbrev Cube := Fin d → unitInterval

/-- Cantor code indexing pairs of basic open sets for the `d` coordinate pairs. -/
private abbrev Code := (Fin d × ℕ × Bool) → Bool

/-- Compact metrizable ambient space `Cube d × Code d × ConvSeq`. -/
private abbrev Amb := Cube d × Code d × ConvSeq

private lemma exists_nat_basis_amb :
    ∃ W : ℕ → Set (Amb d), (∀ k, IsOpen (W k)) ∧
      ∀ U : Set (Amb d), IsOpen U → ∀ y ∈ U, ∃ k, y ∈ W k ∧ W k ⊆ U := by
  obtain ⟨B, hBc, -, hBbas⟩ := TopologicalSpace.exists_countable_basis (Amb d)
  have _ : Countable B := hBc.to_subtype
  have hBne : B.Nonempty := by
    obtain ⟨V, hVB, _, _⟩ :=
      hBbas.exists_subset_of_mem_open (mem_univ ((fun _ ↦ 0 : Cube d), (fun _ ↦ false), s₀))
        isOpen_univ
    exact ⟨V, hVB⟩
  have _ : Nonempty B := hBne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat B
  refine ⟨fun k ↦ (e k).val, fun k ↦ hBbas.isOpen (e k).property, fun U hUo y hy ↦ ?_⟩
  obtain ⟨V, hVB, hyV, hVU⟩ := hBbas.exists_subset_of_mem_open hy hUo
  obtain ⟨k, hk⟩ := he ⟨V, hVB⟩
  exact ⟨k, by simpa only [hk] using hyV, by simpa only [hk] using hVU⟩

private def fBasisW : ℕ → Set (Amb d) := (exists_nat_basis_amb d).choose

private lemma isOpen_fBasisW (k : ℕ) : IsOpen (fBasisW d k) :=
  (exists_nat_basis_amb d).choose_spec.1 k

private lemma exists_fBasisW_subset {U : Set (Amb d)} (hUo : IsOpen U) {y : Amb d} (hy : y ∈ U) :
    ∃ k, y ∈ fBasisW d k ∧ fBasisW d k ⊆ U :=
  (exists_nat_basis_amb d).choose_spec.2 U hUo y hy

private def fSliceU (c : Code d) (i : Fin d) : Set (Cube d) :=
  {x | ∃ k, c (i, k, false) = true ∧ (x, c, s₀) ∈ fBasisW d k}

private def fSliceV (c : Code d) (i : Fin d) : Set (Cube d) :=
  {x | ∃ k, c (i, k, true) = true ∧ (x, c, s₀) ∈ fBasisW d k}

private def fSliceL (c : Code d) (i : Fin d) : Set (Cube d) :=
  (fSliceU d c i ∪ fSliceV d c i)ᶜ

private def fFaceA (i : Fin d) : Set (Cube d) := {x | x i = 0}

private def fFaceB (i : Fin d) : Set (Cube d) := {x | x i = 1}

private def fCGood : Set (Code d) :=
  {c | ∀ i : Fin d, Disjoint (fSliceU d c i) (fSliceV d c i) ∧
            Disjoint (fSliceU d c i) (fFaceB d i) ∧
            Disjoint (fSliceV d c i) (fFaceA d i)}

private lemma isOpen_fSliceU (c : Code d) (i : Fin d) : IsOpen (fSliceU d c i) := by
  have heq : fSliceU d c i =
      ⋃ (k : ℕ) (_ : c (i, k, false) = true), (fun x : Cube d ↦ (x, c, s₀)) ⁻¹' fBasisW d k := by
    ext x; simp only [fSliceU, mem_ofPred_eq, mem_iUnion, mem_preimage, exists_prop]
  rw [heq]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (isOpen_fBasisW d k).preimage (continuous_id.prodMk (continuous_const.prodMk continuous_const))

private lemma isOpen_fSliceV (c : Code d) (i : Fin d) : IsOpen (fSliceV d c i) := by
  have heq : fSliceV d c i =
      ⋃ (k : ℕ) (_ : c (i, k, true) = true), (fun x : Cube d ↦ (x, c, s₀)) ⁻¹' fBasisW d k := by
    ext x; simp only [fSliceV, mem_ofPred_eq, mem_iUnion, mem_preimage, exists_prop]
  rw [heq]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (isOpen_fBasisW d k).preimage (continuous_id.prodMk (continuous_const.prodMk continuous_const))

private lemma isClosed_fSliceL (c : Code d) (i : Fin d) : IsClosed (fSliceL d c i) :=
  ((isOpen_fSliceU d c i).union (isOpen_fSliceV d c i)).isClosed_compl

private lemma isClosed_fCGood : IsClosed (fCGood d) := by
  rw [← isOpen_compl_iff]
  have heq : (fCGood d)ᶜ =
      (⋃ i : Fin d, ⋃ k : ℕ, ⋃ j : ℕ, ⋃ x : Cube d,
        {c : Code d | c (i, k, false) = true} ∩
        {c : Code d | c (i, j, true) = true} ∩
        {c : Code d | (x, c, s₀) ∈ fBasisW d k ∩ fBasisW d j}) ∪
      (⋃ i : Fin d, ⋃ k : ℕ, ⋃ x : Cube d, ⋃ (_ : x ∈ fFaceB d i),
        {c : Code d | c (i, k, false) = true} ∩
        {c : Code d | (x, c, s₀) ∈ fBasisW d k}) ∪
      (⋃ i : Fin d, ⋃ k : ℕ, ⋃ x : Cube d, ⋃ (_ : x ∈ fFaceA d i),
        {c : Code d | c (i, k, true) = true} ∩
        {c : Code d | (x, c, s₀) ∈ fBasisW d k}) := by
    ext c
    simp only [fCGood, mem_compl_iff, mem_ofPred_eq, not_forall, not_and_or,
      Set.not_disjoint_iff, fSliceU, fSliceV, mem_union, mem_iUnion, mem_inter_iff]
    constructor
    · rintro ⟨i, (⟨x, ⟨k, hk1, hk2⟩, ⟨j, hj1, hj2⟩⟩ | ⟨x, ⟨k, hk1, hk2⟩, hxB⟩ |
        ⟨x, ⟨k, hk1, hk2⟩, hxA⟩)⟩
      · exact Or.inl (Or.inl ⟨i, k, j, x, ⟨hk1, hj1⟩, hk2, hj2⟩)
      · exact Or.inl (Or.inr ⟨i, k, x, hxB, hk1, hk2⟩)
      · exact Or.inr ⟨i, k, x, hxA, hk1, hk2⟩
    · rintro ((⟨i, k, j, x, ⟨hk1, hj1⟩, hk2, hj2⟩ | ⟨i, k, x, hxB, hk1, hk2⟩) |
        ⟨i, k, x, hxA, hk1, hk2⟩)
      · exact ⟨i, Or.inl ⟨x, ⟨k, hk1, hk2⟩, ⟨j, hj1, hj2⟩⟩⟩
      · exact ⟨i, Or.inr (Or.inl ⟨x, ⟨k, hk1, hk2⟩, hxB⟩)⟩
      · exact ⟨i, Or.inr (Or.inr ⟨x, ⟨k, hk1, hk2⟩, hxA⟩)⟩
  rw [heq]
  have hbit : ∀ a, IsOpen {c : Code d | c a = true} := fun a ↦ by
    change IsOpen ((fun c : Code d ↦ c a) ⁻¹' {true})
    exact (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply a)
  have hpt : ∀ (x : Cube d) {U : Set (Amb d)}, IsOpen U →
      IsOpen {c : Code d | (x, c, s₀) ∈ U} := fun x _ hUo ↦
    hUo.preimage (continuous_const.prodMk (continuous_id.prodMk continuous_const))
  refine ((isOpen_iUnion fun _ ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun j ↦
      isOpen_iUnion fun x ↦ ((hbit _).inter (hbit _)).inter
        (hpt x ((isOpen_fBasisW d k).inter (isOpen_fBasisW d j)))).union
    (isOpen_iUnion fun _ ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun x ↦
      isOpen_iUnion fun _ ↦ (hbit _).inter (hpt x (isOpen_fBasisW d k)))).union
    (isOpen_iUnion fun _ ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun x ↦
      isOpen_iUnion fun _ ↦ (hbit _).inter (hpt x (isOpen_fBasisW d k)))

private def fXSet : Set (Cube d × Code d) :=
  {p | p.2 ∈ fCGood d ∧ p.1 ∈ ⋂ i : Fin d, fSliceL d p.2 i}

private lemma isClosed_fXSet : IsClosed (fXSet d) := by
  have heq : fXSet d = (Prod.snd ⁻¹' fCGood d) ∩
      ⋂ i : Fin d, ({p : Cube d × Code d | p.1 ∈ fSliceU d p.2 i} ∪
        {p : Cube d × Code d | p.1 ∈ fSliceV d p.2 i})ᶜ := by
    ext ⟨x, c⟩
    simp only [fXSet, fSliceL, compl_sup, mem_iInter, mem_inter_iff, mem_compl_iff, mem_ofPred_eq,
        mem_preimage]
  rw [heq]
  have hbit : ∀ a, IsOpen {p : Cube d × Code d | p.2 a = true} := fun a ↦ by
    change IsOpen ((fun p : Cube d × Code d ↦ p.2 a) ⁻¹' {true})
    exact (isOpen_discrete ({true} : Set Bool)).preimage ((continuous_apply a).comp continuous_snd)
  have hbasis : ∀ k : ℕ, IsOpen {p : Cube d × Code d | (p.1, p.2, s₀) ∈ fBasisW d k} := fun k ↦
    (isOpen_fBasisW d k).preimage (continuous_fst.prodMk (continuous_snd.prodMk continuous_const))
  refine ((isClosed_fCGood d).preimage continuous_snd).inter (isClosed_iInter fun i ↦ ?_)
  refine IsOpen.isClosed_compl (IsOpen.union ?_ ?_)
  · have hU : {p : Cube d × Code d | p.1 ∈ fSliceU d p.2 i} =
        ⋃ k : ℕ, ({p : Cube d × Code d | p.2 (i, k, false) = true} ∩
          {p : Cube d × Code d | (p.1, p.2, s₀) ∈ fBasisW d k}) := by
      ext p; simp only [fSliceU, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    rw [hU]
    exact isOpen_iUnion fun k ↦ (hbit (i, k, false)).inter (hbasis k)
  · have hV : {p : Cube d × Code d | p.1 ∈ fSliceV d p.2 i} =
        ⋃ k : ℕ, ({p : Cube d × Code d | p.2 (i, k, true) = true} ∩
          {p : Cube d × Code d | (p.1, p.2, s₀) ∈ fBasisW d k}) := by
      ext p; simp only [fSliceV, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    rw [hV]
    exact isOpen_iUnion fun k ↦ (hbit (i, k, true)).inter (hbasis k)

private lemma fNonempty_fiber {c : Code d} (hc : c ∈ fCGood d) :
    (⋂ i : Fin d, fSliceL d c i).Nonempty := by
  obtain ⟨x, hx⟩ := fin_cube_avoid_opposite_faces d (fSliceU d c) (fSliceV d c)
    (isOpen_fSliceU d c) (isOpen_fSliceV d c)
    (fun i ↦ (hc i).1) (fun i ↦ (hc i).2.1) (fun i ↦ (hc i).2.2)
  exact ⟨x, mem_iInter.2 fun i h ↦ h.elim (hx i).1 (hx i).2⟩

private def fIsLexMin (K : Set (Cube d)) (x : Cube d) : Prop :=
  x ∈ K ∧ ∀ y ∈ K, ∀ i : Fin d, (∀ j : Fin d, j < i → y j = x j) → (x i : ℝ) ≤ (y i : ℝ)

private lemma fIsLexMin_unique {K : Set (Cube d)} {x y : Cube d}
    (hx : fIsLexMin d K x) (hy : fIsLexMin d K y) : x = y := by
  funext i
  have hrec : ∀ k (hk : k < d), x ⟨k, hk⟩ = y ⟨k, hk⟩ := by
    intro k
    induction k using Nat.strong_induction_on with
    | ind k ih =>
      intro hk
      have h1 : (x ⟨k, hk⟩ : ℝ) ≤ (y ⟨k, hk⟩ : ℝ) :=
        hx.2 y hy.1 ⟨k, hk⟩ fun j hj ↦ (ih j.val hj j.isLt).symm
      have h2 : (y ⟨k, hk⟩ : ℝ) ≤ (x ⟨k, hk⟩ : ℝ) :=
        hy.2 x hx.1 ⟨k, hk⟩ fun j hj ↦ ih j.val hj j.isLt
      exact Subtype.ext (le_antisymm h1 h2)
  exact hrec i.val i.isLt

private def fLexStage (K : Set (Cube d)) : ℕ → Set (Cube d)
  | 0 => K
  | n + 1 =>
    if h : n < d then
      {x ∈ fLexStage K n | ∀ y ∈ fLexStage K n, (x ⟨n, h⟩ : ℝ) ≤ (y ⟨n, h⟩ : ℝ)}
    else
      fLexStage K n

private lemma fLexStage_closed_nonempty {K : Set (Cube d)} (hKc : IsClosed K) (hKne : K.Nonempty) :
    ∀ n, IsClosed (fLexStage d K n) ∧ (fLexStage d K n).Nonempty
  | 0 => ⟨hKc, hKne⟩
  | n + 1 => by
    obtain ⟨hnc, hnne⟩ := fLexStage_closed_nonempty hKc hKne n
    dsimp only [fLexStage]
    split_ifs with h
    · have hcont : Continuous (fun x : Cube d ↦ (x ⟨n, h⟩ : ℝ)) :=
        continuous_subtypeVal.comp (continuous_apply (⟨n, h⟩ : Fin d))
      obtain ⟨x₀, hx₀, hmin⟩ := hnc.isCompact.exists_isMinOn hnne hcont.continuousOn
      have heq : {x ∈ fLexStage d K n | ∀ y ∈ fLexStage d K n, (x ⟨n, h⟩ : ℝ) ≤ (y ⟨n, h⟩ : ℝ)} =
          fLexStage d K n ∩ {x : Cube d | (x ⟨n, h⟩ : ℝ) ≤ (x₀ ⟨n, h⟩ : ℝ)} := by
        ext x; simp only [mem_ofPred_eq, mem_inter_iff]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, h2 x₀ hx₀⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, fun y hy ↦ h2.trans (hmin hy)⟩⟩
      constructor
      · rw [heq]
        exact hnc.inter (isClosed_le hcont continuous_const)
      · exact ⟨x₀, hx₀, fun y hy ↦ hmin hy⟩
    · exact ⟨hnc, hnne⟩

private lemma fExists_isLexMin {K : Set (Cube d)} (hKc : IsClosed K) (hKne : K.Nonempty) :
    ∃ x : Cube d, fIsLexMin d K x := by
  obtain ⟨x, hx⟩ := (fLexStage_closed_nonempty d hKc hKne d).2
  have hmono : ∀ {a b}, a ≤ b → fLexStage d K b ⊆ fLexStage d K a := by
    intro a b hab
    induction b, hab using Nat.le_induction with
    | base => exact Subset.rfl
    | succ k _ ih =>
      refine Subset.trans ?_ ih
      dsimp only [fLexStage]
      split_ifs
      · exact fun _ hz ↦ hz.1
      · exact Subset.rfl
  have hx_stage : ∀ k ≤ d, x ∈ fLexStage d K k := fun k hk ↦ hmono hk hx
  have hy_stage : ∀ y ∈ K, ∀ k ≤ d, (∀ j : Fin d, j.val < k → y j = x j) →
      y ∈ fLexStage d K k := by
    intro y hyK k
    induction k with
    | zero => intro _ _; exact hyK
    | succ k ih =>
      intro hk hlt
      have hkd : k < d := by omega
      have hyk : y ∈ fLexStage d K k := ih (by omega) fun j hj ↦ hlt j (Nat.lt_succ_of_lt hj)
      have hyeq : y ⟨k, hkd⟩ = x ⟨k, hkd⟩ := hlt ⟨k, hkd⟩ (Nat.lt_succ_self k)
      dsimp only [fLexStage]
      simp only [hkd, ↓reduceDIte]
      refine ⟨hyk, fun z hz ↦ ?_⟩
      rw [hyeq]
      have hx1 := hx_stage (k + 1) hk
      dsimp only [fLexStage] at hx1
      simp only [hkd, ↓reduceDIte] at hx1
      exact hx1.2 z hz
  refine ⟨x, hx_stage 0 (Nat.zero_le d), fun y hyK i hlt ↦ ?_⟩
  have hx1 := hx_stage (i.val + 1) i.isLt
  dsimp only [fLexStage] at hx1
  simp only [i.isLt, ↓reduceDIte] at hx1
  exact hx1.2 y (hy_stage y hyK i.val i.isLt.le fun j hj ↦ hlt j hj)

private def fM₀ : Set (Amb d) :=
  {z | z.2.2 = s₀ ∧ z.2.1 ∈ fCGood d ∧ fIsLexMin d (⋂ i, fSliceL d z.2.1 i) z.1}

private def fXYSet : Set (Amb d) :=
  {z | z.2.2 = s₀ ∧ (z.1, z.2.1) ∈ fXSet d}

private lemma isClosed_fXYSet : IsClosed (fXYSet d) := by
  have heq : fXYSet d = {z : Amb d | z.2.2 = s₀} ∩ (fun z : Amb d ↦ (z.1, z.2.1)) ⁻¹' fXSet d := by
    ext z; simp only [fXYSet, mem_ofPred_eq, mem_inter_iff, mem_preimage]
  rw [heq]
  exact (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).inter
    ((isClosed_fXSet d).preimage (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))

private def fBadLexSet (i : Fin d) (m : ℕ) : Set (Amb d) :=
  {z | z.2.2 = s₀ ∧ ∃ y : Cube d, (y, z.2.1) ∈ fXSet d ∧
    (∀ j : Fin d, j < i → y j = z.1 j) ∧ (y i : ℝ) + 1 / (m + 1 : ℝ) ≤ (z.1 i : ℝ)}

private lemma isClosed_fBadLexSet (i : Fin d) (m : ℕ) : IsClosed (fBadLexSet d i m) := by
  let B : Set (Cube d × Amb d) :=
    {p | p.2.2.2 = s₀} ∩
    {p | (p.1, p.2.2.1) ∈ fXSet d} ∩
    {p | ∀ j : {j : Fin d // j < i}, p.1 j.val = p.2.1 j.val} ∩
    {p | (p.1 i : ℝ) + 1 / (m + 1 : ℝ) ≤ (p.2.1 i : ℝ)}
  have hBc : IsClosed B := by
    have h1 : IsClosed {p : Cube d × Amb d | p.2.2.2 = s₀} :=
      isClosed_eq ((continuous_snd.comp continuous_snd).comp continuous_snd) continuous_const
    have h2 : IsClosed {p : Cube d × Amb d | (p.1, p.2.2.1) ∈ fXSet d} :=
      (isClosed_fXSet d).preimage
        (continuous_fst.prodMk ((continuous_fst.comp continuous_snd).comp continuous_snd))
    have h3 : IsClosed {p : Cube d × Amb d |
        ∀ j : {j : Fin d // j < i}, p.1 j.val = p.2.1 j.val} := by
      have heq : {p : Cube d × Amb d | ∀ j : {j : Fin d // j < i}, p.1 j.val = p.2.1 j.val} =
          ⋂ j : {j : Fin d // j < i}, {p : Cube d × Amb d | p.1 j.val = p.2.1 j.val} := by
        ext p; simp only [Subtype.forall, mem_ofPred_eq, mem_iInter]
      rw [heq]
      exact isClosed_iInter fun j ↦ isClosed_eq
        ((continuous_apply j.val).comp continuous_fst)
        ((continuous_apply j.val).comp (continuous_fst.comp continuous_snd))
    have h4 : IsClosed {p : Cube d × Amb d |
        (p.1 i : ℝ) + 1 / (m + 1 : ℝ) ≤ (p.2.1 i : ℝ)} :=
      isClosed_le
        ((continuous_subtypeVal.comp ((continuous_apply i).comp continuous_fst)).add
          continuous_const)
        (continuous_subtypeVal.comp
          ((continuous_apply i).comp (continuous_fst.comp continuous_snd)))
    exact ((h1.inter h2).inter h3).inter h4
  have himg : Prod.snd '' B = fBadLexSet d i m := by
    ext z
    simp only [mem_image, B, fBadLexSet, mem_inter_iff, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨y, z'⟩, ⟨⟨⟨hs, hX⟩, hlt⟩, hle⟩, rfl⟩
      exact ⟨hs, y, hX, fun j hj ↦ hlt ⟨j, hj⟩, hle⟩
    · rintro ⟨hs, y, hX, hlt, hle⟩
      exact ⟨(y, z), ⟨⟨⟨hs, hX⟩, fun j ↦ hlt j.val j.property⟩, hle⟩, rfl⟩
  rw [← himg]
  exact (hBc.isCompact.image continuous_snd).isClosed

private lemma fM₀_eq_inter :
    fM₀ d = fXYSet d ∩ ⋂ p : Fin d × ℕ, (fBadLexSet d p.1 p.2)ᶜ := by
  ext ⟨x, c, s⟩
  simp only [fM₀, fXYSet, fXSet, fIsLexMin, fBadLexSet, mem_ofPred_eq, mem_inter_iff, mem_iInter,
    mem_compl_iff, not_and, not_exists, Prod.forall]
  constructor
  · rintro ⟨rfl, hc, hxL, hmin⟩
    refine ⟨⟨rfl, hc, hxL⟩, fun i m _ y hyX hlt hle ↦ ?_⟩
    have hxy : (x i : ℝ) ≤ (y i : ℝ) := hmin y hyX.2 i hlt
    have hpos : (0 : ℝ) < 1 / (m + 1 : ℝ) := by positivity
    linarith
  · rintro ⟨⟨rfl, hc, hxL⟩, hnotbad⟩
    refine ⟨rfl, hc, hxL, fun y hyL i hlt ↦ ?_⟩
    by_contra hgt
    push Not at hgt
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.2 hgt)
    have hle : (y i : ℝ) + 1 / (m + 1 : ℝ) ≤ (x i : ℝ) := by linarith
    exact hnotbad i m rfl y ⟨hc, hyL⟩ hlt hle

private lemma exists_dense_seq_cube_code :
    ∃ f : ℕ → Cube d × Code d, DenseRange f :=
  TopologicalSpace.exists_dense_seq (Cube d × Code d)

private def fDenseAll : ℕ → Cube d × Code d := (exists_dense_seq_cube_code d).choose

private lemma denseRange_fDenseAll : DenseRange (fDenseAll d) :=
  (exists_dense_seq_cube_code d).choose_spec

private def fClampCoord (i : Fin d) (b : Bool) (p : Cube d × Code d) : Cube d × Code d :=
  (Function.update p.1 i (if b then 1 else 0), p.2)

private lemma continuous_fClampCoord (i : Fin d) (b : Bool) :
    Continuous (fClampCoord d i b) := by
  refine Continuous.prodMk ?_ continuous_snd
  refine continuous_pi fun k ↦ ?_
  by_cases h : k = i
  · subst h
    have : (fun p : Cube d × Code d ↦ Function.update p.1 k (if b then 1 else 0) k) =
        fun _ ↦ (if b then 1 else 0) := funext fun _ ↦ Function.update_self _ _ _
    rw [this]; exact continuous_const
  · have : (fun p : Cube d × Code d ↦ Function.update p.1 i (if b then 1 else 0) k) =
        fun p ↦ p.1 k := funext fun _ ↦ Function.update_of_ne h _ _
    rw [this]; exact (continuous_apply k).comp continuous_fst

private def fSeed (j : ℕ) : Cube d × Code d :=
  let a := (Nat.unpair j).1
  let tag := (Nat.unpair a).1
  let k := (Nat.unpair a).2
  if h : tag / 2 < d then
    fClampCoord d ⟨tag / 2, h⟩ (tag % 2 == 0) (fDenseAll d k)
  else
    fDenseAll d k

private lemma fSeed_hits_open_face {i : Fin d} {b : Bool} {p : Cube d × Code d}
    (hp : p.1 i = if b then 1 else 0) {U : Set (Amb d)} (hUo : IsOpen U)
    (hpU : (p.1, p.2, s₀) ∈ U) :
    ∃ j : ℕ, ((fSeed d j).1, (fSeed d j).2, sIso j) ∈ U ∧
      (fSeed d j).1 i = if b then 1 else 0 := by
  let g : (Cube d × Code d) × ConvSeq → Amb d := fun q ↦ (q.1.1, q.1.2, q.2)
  have hg : Continuous g :=
    (continuous_fst.comp continuous_fst).prodMk
      ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hpW₁, hsW₂, hWsub⟩ :=
    isOpen_prod_iff.1 (hUo.preimage hg) p s₀ hpU
  have hp_clamp : fClampCoord d i b p = p := by
    refine Prod.ext (funext fun k ↦ ?_) rfl
    by_cases h : k = i
    · subst h; simp only [fClampCoord, update_self, hp]
    · simp only [fClampCoord, ne_eq, h, not_false_eq_true, update_of_ne]
  have hpre_o : IsOpen (fClampCoord d i b ⁻¹' W₁) := hW₁o.preimage (continuous_fClampCoord d i b)
  obtain ⟨k, hk⟩ := (denseRange_fDenseAll d).exists_mem_open hpre_o
    ⟨p, by simpa only [mem_preimage, hp_clamp] using hpW₁⟩
  obtain ⟨R, hR⟩ := eventually_atTop.1 (tendsto_sIso.eventually (hW₂o.mem_nhds hsW₂))
  let tag : ℕ := if b then 2 * i.val else 2 * i.val + 1
  let a := Nat.pair tag k
  let j := Nat.pair a R
  have hjR : R ≤ j := Nat.right_le_pair a R
  have hseed : fSeed d j = fClampCoord d i b (fDenseAll d k) := by
    have hdiv : tag / 2 = i.val := by
      cases b
      · change (2 * i.val + 1) / 2 = i.val; omega
      · change (2 * i.val) / 2 = i.val; omega
    have hlt : tag / 2 < d := hdiv ▸ i.isLt
    have hmod : (tag % 2 == 0) = b := by
      cases b
      · change ((2 * i.val + 1) % 2 == 0) = false; simp only [Nat.mul_add_mod_self_left,
          Nat.mod_succ, Nat.reduceBEq]
      · change ((2 * i.val) % 2 == 0) = true; simp only [Nat.mul_mod_right, BEq.rfl]
    simp only [fSeed, j, a, Nat.unpair_pair, hlt, ↓reduceDIte, hmod]
    have hfin : (⟨tag / 2, hlt⟩ : Fin d) = i := Fin.ext hdiv
    rw [hfin]
  refine ⟨j, ?_, ?_⟩
  · rw [hseed]; exact hWsub (Set.mk_mem_prod hk (hR j hjR))
  · rw [hseed]; simp only [fClampCoord, update_self]

private def fDIso : Set (Amb d) :=
  range fun j : ℕ ↦ ((fSeed d j).1, (fSeed d j).2, sIso j)

private def fKYSet : Set (Amb d) :=
  {z : Amb d | z.2.2 = s₀} ∪ fDIso d

/-- Underlying set of the `d`-dimensional totally separated Rubin–Schori–Walsh space. -/
private def FinRSWSet : Set (Amb d) := fM₀ d ∪ fDIso d

private lemma isClosed_fKYSet : IsClosed (fKYSet d) := by
  rw [← isOpen_compl_iff]
  have heq : (fKYSet d)ᶜ = ⋃ j : ℕ,
      ((fun z : Amb d ↦ z.2.2) ⁻¹' ({sIso j} : Set ConvSeq)) ∩
      ((fun z : Amb d ↦ (z.1, z.2.1)) ⁻¹' ({fSeed d j} : Set (Cube d × Code d))ᶜ) := by
    ext ⟨x, c, s⟩
    simp only [fKYSet, fDIso, mem_compl_iff, mem_union, mem_ofPred_eq, mem_range, mem_iUnion,
      mem_inter_iff, mem_preimage, mem_singleton_iff, not_or, not_exists]
    constructor
    · rintro ⟨hs0, hnotD⟩
      rcases convSeq_eq_s₀_or_sIso s with rfl | ⟨j, rfl⟩
      · exact (hs0 rfl).elim
      · refine ⟨j, rfl, fun heq ↦ hnotD j ?_⟩
        have hx : (fSeed d j).1 = x := congrArg Prod.fst heq.symm
        have hc : (fSeed d j).2 = c := congrArg Prod.snd heq.symm
        exact Prod.ext hx (Prod.ext hc rfl)
    · rintro ⟨j, rfl, hne⟩
      refine ⟨sIso_ne_s₀ j, fun k hk ↦ ?_⟩
      have hkj : k = j := sIso_injective (congrArg (fun z : Amb d ↦ z.2.2) hk)
      subst hkj
      exact hne (Prod.ext (congrArg Prod.fst hk).symm (congrArg (fun z : Amb d ↦ z.2.1) hk).symm)
  rw [heq]
  exact isOpen_iUnion fun j ↦
    ((isOpen_singleton_sIso j).preimage (continuous_snd.comp continuous_snd)).inter
      (isClosed_singleton.isOpen_compl.preimage
        (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))

private lemma isGδ_finRSWSet : IsGδ (FinRSWSet d) := by
  have hEq : FinRSWSet d = fKYSet d ∩ (fXYSet d ∪ {z : Amb d | z.2.2 ≠ s₀}) ∩
      ⋂ p : Fin d × ℕ, (fBadLexSet d p.1 p.2)ᶜ := by
    ext z
    simp only [FinRSWSet, fKYSet, fM₀_eq_inter, mem_union, mem_inter_iff, mem_ofPred_eq,
      mem_iInter, mem_compl_iff]
    constructor
    · rintro (⟨hXY, hnotbad⟩ | ⟨j, rfl⟩)
      · exact ⟨⟨Or.inl hXY.1, Or.inl hXY⟩, hnotbad⟩
      · exact ⟨⟨Or.inr ⟨j, rfl⟩, Or.inr (sIso_ne_s₀ j)⟩, fun p hbad ↦ sIso_ne_s₀ j hbad.1⟩
    · rintro ⟨⟨hzKY, hXY_or⟩, hnotbad⟩
      by_cases hs : z.2.2 = s₀
      · rcases hXY_or with hXY | hne
        · exact Or.inl ⟨hXY, hnotbad⟩
        · exact (hne hs).elim
      · rcases hzKY with hs0 | hD
        · exact (hs hs0).elim
        · exact Or.inr hD
  rw [hEq]
  have h1 : IsGδ (fKYSet d) := (isClosed_fKYSet d).isGδ
  have h2 : IsGδ (fXYSet d ∪ {z : Amb d | z.2.2 ≠ s₀}) := by
    obtain ⟨S, hSo, hSc, hSeq⟩ := (isClosed_fXYSet d).isGδ
    refine ⟨(fun U ↦ U ∪ {z : Amb d | z.2.2 ≠ s₀}) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨U, hUS, rfl⟩
      exact (hSo U hUS).union
        (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).isOpen_compl
    · ext z
      simp only [mem_sInter, mem_image, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂,
        mem_union, mem_ofPred_eq, hSeq]
      by_cases hs : z.2.2 = s₀ <;> simp [hs]
  have h3 : IsGδ (⋂ p : Fin d × ℕ, (fBadLexSet d p.1 p.2)ᶜ) :=
    IsGδ.iInter_of_isOpen fun p ↦ (isClosed_fBadLexSet d p.1 p.2).isOpen_compl
  exact (h1.inter h2).inter h3

/-- The `d`-dimensional totally separated Rubin–Schori–Walsh Polish space. -/
private abbrev FinRSW : Type := {z : Amb d // z ∈ FinRSWSet d}

private theorem finRSW_polish : PolishSpace (FinRSW d) := by
  have _ : IsCompletelyMetrizableSpace (FinRSW d) := (isGδ_finRSWSet d).isCompletelyMetrizableSpace
  infer_instance

private theorem finRSW_totallySeparated : TotallySeparatedSpace (FinRSW d) := by
  have _ : TotallySeparatedSpace ConvSeq := totallySeparatedSpace_convSeq
  have _ : TotallySeparatedSpace (Code d × ConvSeq) := inferInstance
  let proj : FinRSW d → Code d × ConvSeq := fun y ↦ (y.val.2.1, y.val.2.2)
  have hproj_cont : Continuous proj :=
    ((continuous_fst.comp continuous_snd).comp continuous_subtypeVal).prodMk
      ((continuous_snd.comp continuous_snd).comp continuous_subtypeVal)
  have hproj_inj : Injective proj := by
    rintro ⟨⟨x₁, c₁, s₁⟩, h₁⟩ ⟨⟨x₂, c₂, s₂⟩, h₂⟩ hEq
    have hc : c₁ = c₂ := congrArg Prod.fst hEq
    have hs : s₁ = s₂ := congrArg Prod.snd hEq
    subst hc; subst hs
    apply Subtype.ext
    rcases h₁ with ⟨hs₀, _, hmin₁⟩ | ⟨j₁, hj₁⟩ <;> rcases h₂ with ⟨hs₀', _, hmin₂⟩ | ⟨j₂, hj₂⟩
    · exact Prod.ext (fIsLexMin_unique d hmin₁ hmin₂) rfl
    · exact (sIso_ne_s₀ j₂ ((congrArg (fun z : Amb d ↦ z.2.2) hj₂).trans hs₀)).elim
    · exact (sIso_ne_s₀ j₁ ((congrArg (fun z : Amb d ↦ z.2.2) hj₁).trans hs₀')).elim
    · have hj : j₁ = j₂ := sIso_injective
        ((congrArg (fun z : Amb d ↦ z.2.2) hj₁).trans (congrArg (fun z : Amb d ↦ z.2.2) hj₂).symm)
      subst hj
      exact hj₁.symm.trans hj₂
  refine ⟨fun y₁ _ y₂ _ hyne ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, h1, h2, hcov, hUV⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (mem_univ (proj y₁)) (mem_univ (proj y₂))
      (fun heq ↦ hyne (hproj_inj heq))
  exact ⟨proj ⁻¹' U, proj ⁻¹' V, hUo.preimage hproj_cont, hVo.preimage hproj_cont, h1, h2,
    fun z _ ↦ hcov (mem_univ (proj z)), hUV.preimage proj⟩

private theorem finRSW_countableDimensional : CountableDimensionalSpace (FinRSW d) := by
  have _ : CountableDimensionalSpace (Cube d) := countableDimensional_fin_unitInterval d
  have _ : ZeroDimensionalSpace (Code d) := inferInstance
  have _ : CountableDimensionalSpace (Code d) := zeroDimensional_countableDimensional
  have _ : Countable ConvSeq := by
    have hsub : ConvSeq ⊆ insert (0 : unitInterval) (range sIsoVal) := Subset.rfl
    exact ((countable_range sIsoVal).insert 0).to_subtype
  have _ : Nonempty ConvSeq := ⟨s₀⟩
  have _ : CountableDimensionalSpace ConvSeq := by
    obtain ⟨e, he⟩ := exists_surjective_nat ConvSeq
    refine ⟨fun n ↦ {e n}, eq_univ_of_forall fun x ↦ ?_, fun _ ↦ inferInstance⟩
    obtain ⟨n, rfl⟩ := he x
    exact mem_iUnion.2 ⟨n, rfl⟩
  have _ : CountableDimensionalSpace (Code d × ConvSeq) := prod_countableDimensional
  have _ : CountableDimensionalSpace (Amb d) := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding Topology.IsEmbedding.subtypeVal

private theorem finRSW_not_coveringDimLe (n : ℕ) : ¬CoveringDimLe (FinRSW (n + 1)) n := by
  classical
  intro hdim
  let d := n + 1
  let A : Fin d → Set (FinRSW d) := fun i ↦ {y | y.val.1 i = 0}
  let B : Fin d → Set (FinRSW d) := fun i ↦ {y | y.val.1 i = 1}
  have hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i) := fun i ↦ by
    have hcont : Continuous (fun y : FinRSW d ↦ y.val.1 i) :=
      (continuous_apply i).comp (continuous_fst.comp continuous_subtypeVal)
    refine ⟨isClosed_eq hcont continuous_const, isClosed_eq hcont continuous_const,
      Set.disjoint_left.2 fun y hyA hyB ↦ ?_⟩
    have h01 : (0 : unitInterval) = 1 := hyA.symm.trans hyB
    have := congrArg Subtype.val h01
    norm_num at this
  obtain ⟨L, hLpart, hLempty⟩ := exists_empty_iInter_partitions_of_coveringDimLe hdim A B hAB
  have hext : ∀ i : Fin d, ∃ UV : Set (Amb d) × Set (Amb d),
      IsOpen UV.1 ∧ IsOpen UV.2 ∧ Disjoint UV.1 UV.2 ∧
      (∀ y ∈ A i, y.val ∈ UV.1) ∧ (∀ y ∈ B i, y.val ∈ UV.2) ∧
      Subtype.val ⁻¹' (UV.1 ∪ UV.2) = (L i)ᶜ := fun i ↦ by
    obtain ⟨_, U, V, hUo, hVo, hUV, hAU, hBV, hUVL⟩ := hLpart i
    let _ : MetricSpace (Amb d) := TopologicalSpace.metrizableSpaceMetric (Amb d)
    obtain ⟨U', V', hU'o, hV'o, hU'V', hpreU, hpreV⟩ := extend_disjoint_open hUo hVo hUV
    refine ⟨(U', V'), hU'o, hV'o, hU'V',
      fun y hy ↦ by rw [← mem_preimage, hpreU]; exact hAU hy,
      fun y hy ↦ by rw [← mem_preimage, hpreV]; exact hBV hy, ?_⟩
    rw [preimage_union, hpreU, hpreV, hUVL]
  choose UV hUo hVo hUV hAU hBV hUVL using hext
  let Utilde : Fin d → Set (Amb d) := fun i ↦ (UV i).1
  let Vtilde : Fin d → Set (Amb d) := fun i ↦ (UV i).2
  let cstar : Code d := fun a ↦
    if a.2.2 then decide (fBasisW d a.2.1 ⊆ Vtilde a.1)
    else decide (fBasisW d a.2.1 ⊆ Utilde a.1)
  have hsliceU : ∀ i x, x ∈ fSliceU d cstar i ↔ (x, cstar, s₀) ∈ Utilde i := by
    intro i x
    simp only [fSliceU, cstar, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_fBasisW_subset d (hUo i) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hsliceV : ∀ i x, x ∈ fSliceV d cstar i ↔ (x, cstar, s₀) ∈ Vtilde i := by
    intro i x
    simp only [fSliceV, cstar, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_fBasisW_subset d (hVo i) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hcstar : cstar ∈ fCGood d := by
    intro i
    refine ⟨Set.disjoint_left.2 fun x hxU hxV ↦
      Set.disjoint_left.1 (hUV i) ((hsliceU i x).1 hxU) ((hsliceV i x).1 hxV), ?_, ?_⟩
    · refine Set.disjoint_left.2 fun x hxU hxB ↦ ?_
      obtain ⟨j, hjU, hj1⟩ := fSeed_hits_open_face d (i := i) (b := true) (p := (x, cstar))
        (by simpa only [↓reduceIte, fFaceB, mem_ofPred_eq] using hxB) (hUo i) ((hsliceU i x).1 hxU)
      let yj : FinRSW d := ⟨((fSeed d j).1, (fSeed d j).2, sIso j), Or.inr ⟨j, rfl⟩⟩
      exact Set.disjoint_left.1 (hUV i) hjU (hBV i yj hj1)
    · refine Set.disjoint_left.2 fun x hxV hxA ↦ ?_
      obtain ⟨j, hjV, hj0⟩ := fSeed_hits_open_face d (i := i) (b := false) (p := (x, cstar))
        (by simpa [fFaceA] using hxA) (hVo i) ((hsliceV i x).1 hxV)
      let yj : FinRSW d := ⟨((fSeed d j).1, (fSeed d j).2, sIso j), Or.inr ⟨j, rfl⟩⟩
      exact Set.disjoint_left.1 (hUV i) (hAU i yj hj0) hjV
  obtain ⟨xstar, hxstar⟩ := fExists_isLexMin d (isClosed_iInter (isClosed_fSliceL d cstar))
    (fNonempty_fiber d hcstar)
  let zstar : FinRSW d := ⟨(xstar, cstar, s₀), Or.inl ⟨rfl, hcstar, hxstar⟩⟩
  have hzL : zstar ∈ ⋂ i, L i := by
    refine mem_iInter.2 fun i ↦ ?_
    have hnot : zstar ∉ (L i)ᶜ := by
      rw [← hUVL i]
      rintro (hU | hV)
      · exact mem_iInter.1 hxstar.1 i (Or.inl ((hsliceU i xstar).2 hU))
      · exact mem_iInter.1 hxstar.1 i (Or.inr ((hsliceV i xstar).2 hV))
    exact not_not.1 hnot
  rw [hLempty] at hzL
  exact hzL

end FinCubeRSW

/-! ### Part 3: Countable disjoint sum `HighDimTDSum` -/

/-- The countable disjoint sum `Σ n : ℕ, FinRSW (n + 1)`. -/
private abbrev HighDimTDSum : Type := Σ n : ℕ, FinRSW (n + 1)

/-- `HighDimTDSum` is completely metrizable (countable disjoint sum of Polish spaces). -/
private theorem highDimTDSum_completelyMetrizable : IsCompletelyMetrizableSpace HighDimTDSum := by
  have _ : ∀ n : ℕ, PolishSpace (FinRSW (n + 1)) := fun n ↦ finRSW_polish (n + 1)
  infer_instance

/-- `HighDimTDSum` is separable. -/
private theorem highDimTDSum_separable : SeparableSpace HighDimTDSum := inferInstance

/-- `HighDimTDSum` is totally disconnected. -/
private theorem highDimTDSum_totallyDisconnected : TotallyDisconnectedSpace HighDimTDSum := by
  have _ : ∀ n : ℕ, TotallyDisconnectedSpace (FinRSW (n + 1)) := fun n ↦
    have _ : TotallySeparatedSpace (FinRSW (n + 1)) := finRSW_totallySeparated (n + 1)
    inferInstance
  rw [totallyDisconnectedSpace_iff]
  intro s _ hs x hx y hy
  have hfst : Continuous (Sigma.fst : HighDimTDSum → ℕ) :=
    continuous_sigma_iff.2 fun _ ↦ continuous_const
  have hxeq : x.1 = y.1 :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hs.image _ hfst.continuousOn) (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  obtain ⟨n, x'⟩ := x
  obtain ⟨m, y'⟩ := y
  dsimp only at hxeq
  subst hxeq
  let mkN : FinRSW (n + 1) → HighDimTDSum := Sigma.mk (β := fun k : ℕ ↦ FinRSW (k + 1)) n
  have hsub : s ⊆ range mkN := fun z hz ↦ by
    have hz1 : z.1 = n :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        (hs.image _ hfst.continuousOn) (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
    obtain ⟨k, z'⟩ := z
    dsimp only at hz1
    subst hz1
    exact ⟨z', rfl⟩
  have hpre : IsPreconnected (mkN ⁻¹' s) := by
    have himg : mkN '' (mkN ⁻¹' s) = s := by
      rw [image_preimage_eq_inter_range, inter_eq_left.2 hsub]
    have hopen : Topology.IsOpenEmbedding mkN := Topology.IsOpenEmbedding.sigmaMk
    exact hopen.isInducing.isPreconnected_image.1 (himg.symm ▸ hs)
  have hxy' : x' = y' :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy
  subst hxy'
  rfl

/-- `HighDimTDSum` has a countable dispersion set (the empty set). -/
private theorem highDimTDSum_hasCountableDispersionSet :
    HasCountableDispersionSet HighDimTDSum := by
  have _ : TotallyDisconnectedSpace HighDimTDSum := highDimTDSum_totallyDisconnected
  exact totallyDisconnected_hasCountableDispersionSet

/-- `HighDimTDSum` is countable-dimensional. -/
private theorem highDimTDSum_countableDimensional : CountableDimensionalSpace HighDimTDSum := by
  choose A hAcov hAzd using fun n : ℕ ↦ (finRSW_countableDimensional (n + 1)).out
  let mkF : ∀ n : ℕ, FinRSW (n + 1) → HighDimTDSum :=
    fun n ↦ Sigma.mk (β := fun k : ℕ ↦ FinRSW (k + 1)) n
  let B : ℕ → Set HighDimTDSum := fun m ↦
    mkF (Nat.unpair m).1 '' A (Nat.unpair m).1 (Nat.unpair m).2
  refine ⟨B, eq_univ_of_forall fun ⟨n, x⟩ ↦ ?_, fun m ↦ ?_⟩
  · have hx : x ∈ ⋃ k, A n k := (hAcov n) ▸ mem_univ x
    obtain ⟨k, hk⟩ := mem_iUnion.1 hx
    refine mem_iUnion.2 ⟨Nat.pair n k, ?_⟩
    dsimp only [B, mkF]
    rw [Nat.unpair_pair]
    exact ⟨x, hk, rfl⟩
  · have _ : ZeroDimensionalSpace (A (Nat.unpair m).1 (Nat.unpair m).2) :=
      hAzd (Nat.unpair m).1 (Nat.unpair m).2
    let k := (Nat.unpair m).1
    let j := (Nat.unpair m).2
    let eOpen : Topology.IsOpenEmbedding (mkF k) := Topology.IsOpenEmbedding.sigmaMk
    let toB : A k j → B m := fun x ↦ ⟨mkF k x.val, ⟨x.val, x.property, rfl⟩⟩
    have htoB_ind : Topology.IsInducing toB := by
      rw [← Topology.IsInducing.subtypeVal.of_comp_iff]
      exact eOpen.isInducing.comp Topology.IsInducing.subtypeVal
    have htoB_bij : Bijective toB := by
      refine ⟨fun x₁ x₂ h ↦ Subtype.ext (eOpen.injective (congrArg Subtype.val h)), ?_⟩
      rintro ⟨y, x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
    let emb : A k j ≃ₜ B m :=
      (Equiv.ofBijective toB htoB_bij).toHomeomorphOfIsInducing htoB_ind
    exact (Homeomorph.zeroDimensionalSpace_iff emb).1 inferInstance

/-- `HighDimTDSum` is weakly infinite-dimensional. -/
private theorem highDimTDSum_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace HighDimTDSum := by
  have _ : IsCompletelyMetrizableSpace HighDimTDSum := highDimTDSum_completelyMetrizable
  let _ : MetricSpace HighDimTDSum := metrizableSpaceMetric HighDimTDSum
  have _ : CountableDimensionalSpace HighDimTDSum := highDimTDSum_countableDimensional
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `HighDimTDSum` is not finite-dimensional. -/
private theorem highDimTDSum_not_finiteDimensional : ¬FiniteDimensionalSpace HighDimTDSum := by
  rintro ⟨n, hn⟩
  have hcl : Topology.IsClosedEmbedding
      (Sigma.mk (β := fun k : ℕ ↦ FinRSW (k + 1)) n) :=
    Topology.IsClosedEmbedding.sigmaMk
  exact finRSW_not_coveringDimLe n (coveringDimLe_of_isClosedEmbedding hcl hn)

/-- `HighDimTDSum` does not have covering dimension at most `1`. -/
private theorem highDimTDSum_not_dimAtMostOne : ¬DimAtMostOneSpace HighDimTDSum := fun _ ↦
  highDimTDSum_not_finiteDimensional dimAtMostOne_finiteDimensional

/-- Existence of a countable-dimensional, weakly infinite-dimensional, non-finite-dimensional
Polish space with a countable dispersion set. -/
theorem exists_space :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsCompletelyMetrizableSpace X ∧
      SeparableSpace X ∧
      HasCountableDispersionSet X ∧
      CountableDimensionalSpace X ∧
      WeaklyInfiniteDimensionalSpace X ∧
      ¬FiniteDimensionalSpace X ∧
      ¬DimAtMostOneSpace X :=
  ⟨HighDimTDSum, inferInstance, highDimTDSum_completelyMetrizable, highDimTDSum_separable,
    highDimTDSum_hasCountableDispersionSet, highDimTDSum_countableDimensional,
    highDimTDSum_weaklyInfiniteDimensional, highDimTDSum_not_finiteDimensional,
    highDimTDSum_not_dimAtMostOne⟩

end TopologyByExample.OpenProblems.Solutions.Deep1PolishHighDimTD

end
end _Consolidated_003
