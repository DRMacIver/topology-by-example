/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# The group of orientation-preserving motions of the plane

We define `PlaneMotion`, the semidirect product `ℂ ⋊ 𝕋` of the additive group of complex numbers
by the circle group acting by multiplication. An element is a pair `(z, r)` with `z : ℂ` and
`r : Circle`, standing for the motion `w ↦ r w + z` of the plane, and the multiplication is
composition of motions:

  `(z, r) * (w, s) = (z + r w, r s)`.

The topology is the product topology of `ℂ × Circle`, under which `PlaneMotion` is a Hausdorff
topological group.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173

/-- The group `ℂ ⋊ 𝕋` of orientation-preserving motions `w ↦ r w + z` of the complex plane. -/
@[ext]
structure PlaneMotion where
  /-- The translation part. -/
  z : ℂ
  /-- The rotation part. -/
  r : Circle

namespace PlaneMotion

instance : One PlaneMotion := ⟨⟨0, 1⟩⟩

instance : Mul PlaneMotion := ⟨fun g h ↦ ⟨g.z + (g.r : ℂ) * h.z, g.r * h.r⟩⟩

instance : Inv PlaneMotion := ⟨fun g ↦ ⟨-((g.r⁻¹ : Circle) : ℂ) * g.z, g.r⁻¹⟩⟩

@[simp] lemma one_z : (1 : PlaneMotion).z = 0 := rfl

@[simp] lemma one_r : (1 : PlaneMotion).r = 1 := rfl

@[simp] lemma mul_z (g h : PlaneMotion) : (g * h).z = g.z + (g.r : ℂ) * h.z := rfl

@[simp] lemma mul_r (g h : PlaneMotion) : (g * h).r = g.r * h.r := rfl

@[simp] lemma inv_z (g : PlaneMotion) : g⁻¹.z = -((g.r : ℂ)⁻¹ * g.z) := by
  change -((g.r⁻¹ : Circle) : ℂ) * g.z = _
  rw [Circle.coe_inv, neg_mul]

lemma inv_z' (g : PlaneMotion) : g⁻¹.z = -((g.r⁻¹ : Circle) : ℂ) * g.z := rfl

@[simp] lemma inv_r (g : PlaneMotion) : g⁻¹.r = g.r⁻¹ := rfl

lemma coe_r_ne_zero (g : PlaneMotion) : (g.r : ℂ) ≠ 0 := by
  intro h
  simpa [h] using g.r.norm_coe

instance : Group PlaneMotion where
  mul_assoc a b c := by
    ext
    · simp; ring
    · simp [mul_assoc]
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  inv_mul_cancel a := by
    ext
    · simp
    · simp

/-- The product topology of `ℂ × Circle`. -/
@[implicit_reducible]
instance : TopologicalSpace PlaneMotion :=
  TopologicalSpace.induced (fun g ↦ (g.z, g.r)) inferInstance

/-- The identification of `PlaneMotion` with `ℂ × Circle`, as sets. -/
def equivProd : PlaneMotion ≃ ℂ × Circle where
  toFun g := (g.z, g.r)
  invFun p := ⟨p.1, p.2⟩

/-- The identification of `PlaneMotion` with `ℂ × Circle` is a homeomorphism. -/
def homeomorphProd : PlaneMotion ≃ₜ ℂ × Circle where
  toEquiv := equivProd
  continuous_toFun := continuous_induced_dom
  continuous_invFun := by
    refine continuous_induced_rng.2 ?_
    exact continuous_id

lemma continuous_toProd : Continuous (fun g : PlaneMotion ↦ (g.z, g.r)) := continuous_induced_dom

@[fun_prop]
lemma continuous_z : Continuous PlaneMotion.z := continuous_toProd.fst

@[fun_prop]
lemma continuous_r : Continuous PlaneMotion.r := continuous_toProd.snd

lemma continuous_iff {X : Type*} [TopologicalSpace X] {f : X → PlaneMotion} :
    Continuous f ↔ Continuous (fun x ↦ (f x).z) ∧ Continuous (fun x ↦ (f x).r) := by
  rw [continuous_induced_rng, continuous_prodMk]
  rfl

@[fun_prop]
lemma continuous_mk {X : Type*} [TopologicalSpace X] {f : X → ℂ} {g : X → Circle}
    (hf : Continuous f) (hg : Continuous g) : Continuous (fun x ↦ PlaneMotion.mk (f x) (g x)) :=
  continuous_iff.2 ⟨hf, hg⟩

instance : IsTopologicalGroup PlaneMotion where
  continuous_mul := continuous_iff.2 ⟨by simp only [mul_z]; fun_prop, by
    simp only [mul_r]; fun_prop⟩
  continuous_inv := continuous_iff.2 ⟨by simp only [inv_z']; fun_prop, by
    simp only [inv_r]; fun_prop⟩

instance : T2Space PlaneMotion := homeomorphProd.isEmbedding.t2Space

/-- The element `(z, 1)`: translation by `z`. -/
def trans (z : ℂ) : PlaneMotion := ⟨z, 1⟩

/-- The element `(0, r)`: rotation by `r`. -/
def rot (r : Circle) : PlaneMotion := ⟨0, r⟩

@[simp] lemma trans_z (z : ℂ) : (trans z).z = z := rfl

@[simp] lemma trans_r (z : ℂ) : (trans z).r = 1 := rfl

@[simp] lemma rot_z (r : Circle) : (rot r).z = 0 := rfl

@[simp] lemma rot_r (r : Circle) : (rot r).r = r := rfl

lemma trans_add (z w : ℂ) : trans (z + w) = trans z * trans w := by ext <;> simp

lemma trans_zero : trans 0 = 1 := rfl

lemma trans_nsmul (n : ℕ) (z : ℂ) : trans (n * z) = trans z ^ n := by
  induction n with
  | zero => simp [trans_zero]
  | succ n ih => rw [pow_succ, ← ih, ← trans_add]; push_cast; ring_nf

lemma rot_mul_trans_mul_rot_inv (r : Circle) (z : ℂ) :
    rot r * trans z * (rot r)⁻¹ = trans (r * z) := by ext <;> simp

lemma eq_trans_mul_rot (g : PlaneMotion) : g = trans g.z * rot g.r := by ext <;> simp

@[fun_prop]
lemma continuous_rot : Continuous rot := by unfold rot; fun_prop

lemma isCompact_closedBall_z (R : ℝ) : IsCompact {g : PlaneMotion | ‖g.z‖ ≤ R} := by
  have : {g : PlaneMotion | ‖g.z‖ ≤ R} =
      homeomorphProd.symm '' (Metric.closedBall (0 : ℂ) R ×ˢ Set.univ) := by
    ext g
    simp only [Set.mem_ofPred_eq, Set.mem_image, Set.mem_prod, Metric.mem_closedBall,
      dist_zero_right, Set.mem_univ, and_true]
    constructor
    · exact fun h ↦ ⟨(g.z, g.r), h, rfl⟩
    · rintro ⟨p, hp, rfl⟩; exact hp
  rw [this]
  exact ((isCompact_closedBall _ _).prod isCompact_univ).image homeomorphProd.symm.continuous

end PlaneMotion

end TopologyByExample.OpenProblems.Solutions.TbeOp1173
