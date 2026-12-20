/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGTwoBase
public import TopologyByExample.Spaces.CWOctTable
public import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Basis.Bilinear
import Mathlib.Tactic.FinCases

/-!
# The unique octonion automorphism determined by a Cayley frame

A Cayley frame extends canonically to an orthonormal basis. Sending one
such basis to another preserves multiplication by the multiplication
table and bilinearity. The formula in coordinates gives continuity in
the three frame vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped InnerProductSpace

namespace TopologyByExample.CWGTwo

open CWOct

variable {i j k : O}

/-- The orthonormal basis associated to a Cayley frame. -/
def basis (h : Frame i j k) : OrthonormalBasis (Fin 8) ℝ O :=
  OrthonormalBasis.mk (orthonormal h)
    ((orthonormal h).linearIndependent.span_eq_top_of_card_eq_finrank
      (by rw [CWOct.finrank, Fintype.card_fin])).ge

theorem basis_apply (h : Frame i j k) (n : Fin 8) : basis h n = basisVec i j k n := by
  rw [basis, OrthonormalBasis.coe_mk]

/-- The linear isometry carrying the reference basis to the given one. -/
def toFrame (h : Frame i j k) : O ≃ₗᵢ[ℝ] O :=
  (basis refFrame).equiv (basis h) (Equiv.refl _)

theorem toFrame_apply (h : Frame i j k) (n : Fin 8) :
    toFrame h (basisVec e1 e2 e3 n) = basisVec i j k n := by
  change toFrame h (basisVec refI refJ refK n) = _
  rw [← basis_apply refFrame, toFrame, OrthonormalBasis.equiv_apply_basis,
    Equiv.refl_apply, basis_apply]

theorem toFrame_mul (h : Frame i j k) (x y : O) :
    toFrame h (mul x y) = mul (toFrame h x) (toFrame h y) := by
  let f := (toFrame h).toLinearEquiv.toLinearMap
  have hmap (n : Fin 8) : f (basisVec refI refJ refK n) = basisVec i j k n :=
    toFrame_apply h n
  have hbil : mulB.compr₂ f = mulB.compl₁₂ f f := by
    apply LinearMap.ext_basis (basis refFrame).toBasis (basis refFrame).toBasis
    intro a b
    rw [OrthonormalBasis.coe_toBasis, basis_apply, basis_apply]
    change f (mul (basisVec refI refJ refK a) (basisVec refI refJ refK b)) =
      mul (f (basisVec refI refJ refK a)) (f (basisVec refI refJ refK b))
    rw [hmap a, hmap b, map_mul_basis refFrame h f hmap]
  exact DFunLike.congr_fun (DFunLike.congr_fun hbil x) y

/-- The octonion automorphism taking the reference triple to a Cayley frame. -/
def g (i j k : O) (h : Frame i j k) : G :=
  ⟨toFrame h, toFrame_apply h 0, toFrame_mul h⟩

theorem g_e1 (i j k : O) (h : Frame i j k) : (g i j k h).val e1 = i := toFrame_apply h 1

theorem g_e2 (i j k : O) (h : Frame i j k) : (g i j k h).val e2 = j := toFrame_apply h 2

theorem g_e3 (i j k : O) (h : Frame i j k) : (g i j k h).val e3 = k := toFrame_apply h 4

theorem continuous_g {X : Type*} [TopologicalSpace X] {i j k : X → O}
    (hi : Continuous i) (hj : Continuous j) (hk : Continuous k)
    (h : ∀ x, Frame (i x) (j x) (k x)) :
    Continuous (fun x ↦ g (i x) (j x) (k x) (h x)) := by
  refine continuous_G_iff.mpr fun z ↦ ?_
  change Continuous (fun x ↦ (basis refFrame).equiv (basis (h x)) (Equiv.refl _) z)
  simp only [OrthonormalBasis.equiv_apply, Equiv.refl_apply, basis_apply]
  refine continuous_finsetSum _ fun n _ ↦ ?_
  exact (continuous_const (y := (basis refFrame).repr z n)).smul
    ((continuous_basisVec n).comp (hi.prodMk (hj.prodMk hk)))

theorem frame (u : G) : Frame (u.val e1) (u.val e2) (u.val e3) := by
  have h (x : O) : ⟪e, u.val x⟫_ℝ = ⟪e, x⟫_ℝ := by
    simpa only [map_e] using u.val.inner_map_map e x
  refine ⟨(h e1).trans refFrame.ei, (h e2).trans refFrame.ej, (h e3).trans refFrame.ek,
    (u.val.inner_map_map e1 e2).trans refFrame.ij,
    (u.val.inner_map_map e1 e3).trans refFrame.ik,
    (u.val.inner_map_map e2 e3).trans refFrame.jk, ?_,
    (u.val.norm_map e1).trans refFrame.ni, (u.val.norm_map e2).trans refFrame.nj,
    (u.val.norm_map e3).trans refFrame.nk⟩
  rw [← map_mul, u.val.inner_map_map]
  exact refFrame.ijk

theorem map_basisVec (u : G) (n : Fin 8) :
    u.val (basisVec e1 e2 e3 n) = basisVec (u.val e1) (u.val e2) (u.val e3) n := by
  fin_cases n <;> simp only [basisVec, map_e, map_mul]

theorem ext {u v : G} (hi : u.val e1 = v.val e1) (hj : u.val e2 = v.val e2)
    (hk : u.val e3 = v.val e3) : u = v := by
  apply Subtype.ext
  apply (basis refFrame).toBasis.ext_linearIsometryEquiv
  intro n
  rw [OrthonormalBasis.coe_toBasis, basis_apply]
  change u.val (basisVec e1 e2 e3 n) = v.val (basisVec e1 e2 e3 n)
  rw [map_basisVec, map_basisVec, hi, hj, hk]

theorem g_frame (u : G) : g (u.val e1) (u.val e2) (u.val e3) (frame u) = u :=
  ext (g_e1 _ _ _ _) (g_e2 _ _ _ _) (g_e3 _ _ _ _)

end TopologyByExample.CWGTwo
