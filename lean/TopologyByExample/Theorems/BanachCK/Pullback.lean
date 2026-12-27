/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin

/-!
# The diagonal principle for bounded lifts

Suppose that `p : X → Z` and `q : Y → W` are linear coordinate maps, and
that an identification of their target spaces admits bounded linear lifts
in both directions. The pullback has two descriptions, as `X × ker q`
and as `Y × ker p`. This gives an isomorphism between `X` and `Y` if they
absorb their respective extra factors.

See Cabello Sánchez, Castillo, Marciszewski, Plebanek and Salguero-Alarcón,
*Sailing over three problems of Koszmider*, Proposition 2.1 and §4.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

section

variable {𝕜 X Y Z W : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup X] [NormedSpace 𝕜 X] [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]
  [AddCommGroup Z] [Module 𝕜 Z] [AddCommGroup W] [Module 𝕜 W]

/-- Identify the kernel of a product map, preserving the maximum norm. -/
def kerProdEquiv (p : X →ₗ[𝕜] Z) (q : Y →ₗ[𝕜] W) :
    LinearMap.ker (p.prodMap q) ≃ₗᵢ[𝕜] (LinearMap.ker p × LinearMap.ker q) := by
  rw [LinearMap.ker_prodMap]
  exact { Submodule.prodEquiv _ _ with norm_map' := fun _ ↦ rfl }

variable (p : X →ₗ[𝕜] Z) (q : Y →ₗ[𝕜] W) (e : Z ≃ₗ[𝕜] W)
  (T : X →L[𝕜] Y) (S : Y →L[𝕜] X)
  (ht : ∀ x, q (T x) = e (p x)) (hs : ∀ y, p (S y) = e.symm (q y))

/-- The forward operator exchanging the two lifts. -/
def swapLift : (X × LinearMap.ker q) →L[𝕜] (Y × LinearMap.ker p) :=
  let y := T.coprod (LinearMap.ker q).subtypeL
  let u := ContinuousLinearMap.fst 𝕜 X (LinearMap.ker q) - S.comp y
  y.prod (u.codRestrict (LinearMap.ker p) fun ⟨x, v⟩ ↦ by
    have hv : q v = 0 := v.property
    change p (x - S (T x + v)) = 0
    rw [map_sub, hs, map_add, hv, add_zero, ht, e.symm_apply_apply, sub_self])

/-- Exchange the two presentations of a pullback. No topology on the space
of coordinates or continuity of the coordinate maps is needed. -/
def diagonalEquiv : (X × LinearMap.ker q) ≃L[𝕜] (Y × LinearMap.ker p) :=
  .ofContinuousLinearMap (swapLift p q e T S ht hs) (swapLift q p e.symm S T hs ht)
    (by
      refine ContinuousLinearMap.ext fun ⟨y, u⟩ ↦ Prod.ext ?_ (Subtype.ext ?_)
      · change T (S y + u) + (y - T (S y + u)) = y
        rw [← add_sub_assoc, add_sub_cancel_left]
      change S y + u - S (T (S y + u) + (y - T (S y + u))) = u.val
      rw [← add_sub_assoc _ y, add_sub_cancel_left, add_sub_cancel_left])
    (by
      refine ContinuousLinearMap.ext fun ⟨x, v⟩ ↦ Prod.ext ?_ (Subtype.ext ?_)
      · change S (T x + v) + (x - S (T x + v)) = x
        rw [← add_sub_assoc, add_sub_cancel_left]
      change T x + v - T (S (T x + v) + (x - S (T x + v))) = v.val
      rw [← add_sub_assoc _ x, add_sub_cancel_left, add_sub_cancel_left])

/-- In the new coordinates the first component adds a kernel vector to the lift. -/
@[simp]
theorem diagonalEquiv_fst (x : X) (v : LinearMap.ker q) :
    (diagonalEquiv p q e T S ht hs (x, v)).1 = T x + v := rfl

/-- The other component records the error of the reverse lift. -/
@[simp]
theorem diagonalEquiv_snd (x : X) (v : LinearMap.ker q) :
    (diagonalEquiv p q e T S ht hs (x, v)).2.val = x - S (T x + v) := rfl

/-- If the two spaces absorb a common model of the kernels, bounded
lifts of the coordinate equivalence yield an isomorphism of the spaces. -/
def equivOfLifts {K : Type*} [NormedAddCommGroup K] [NormedSpace 𝕜 K]
    (kp : LinearMap.ker p ≃L[𝕜] K) (kq : LinearMap.ker q ≃L[𝕜] K)
    (ax : (X × K) ≃L[𝕜] X) (ay : (Y × K) ≃L[𝕜] Y) : X ≃L[𝕜] Y :=
  let ex := ax.symm.trans ((ContinuousLinearEquiv.refl 𝕜 X).prodCongr kq.symm)
  let ey := ((ContinuousLinearEquiv.refl 𝕜 Y).prodCongr kp).trans ay
  (ex.trans (diagonalEquiv p q e T S ht hs)).trans ey

end

section

variable {𝕜 X Y Z : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup X] [NormedSpace 𝕜 X] [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]
  [NormedAddCommGroup Z] [NormedSpace 𝕜 Z]

/-- A space absorbs every factor absorbed by one of its absorbable summands. -/
def absorbTrans (e : (X × Y) ≃L[𝕜] X) (f : (Y × Z) ≃L[𝕜] Y) : (X × Z) ≃L[𝕜] X :=
  (((e.symm.prodCongr (ContinuousLinearEquiv.refl 𝕜 Z)).trans
    (ContinuousLinearEquiv.prodAssoc 𝕜 X Y Z)).trans
      ((ContinuousLinearEquiv.refl 𝕜 X).prodCongr f)).trans e

/-- A complemented copy of a space isomorphic to its square is absorbed
by its ambient space. -/
def absorbOfComplemented (c : ComplementedEmbedding 𝕜 Y X) (f : (Y × Y) ≃L[𝕜] Y) :
    (X × Y) ≃L[𝕜] X :=
  let e := c.splitEquiv.trans (ContinuousLinearEquiv.prodComm 𝕜 _ _)
  (((e.prodCongr (ContinuousLinearEquiv.refl 𝕜 Y)).trans
    (ContinuousLinearEquiv.prodAssoc 𝕜 _ Y Y)).trans
      ((ContinuousLinearEquiv.refl 𝕜 _).prodCongr f)).trans e.symm

/-- A space absorbing `c₀` is isomorphic to its product with the scalar field. -/
def absorbScalar (e : (X × C₀(ℕ, 𝕜)) ≃L[𝕜] X) : (𝕜 × X) ≃L[𝕜] X :=
  (ContinuousLinearEquiv.prodComm 𝕜 𝕜 X).trans (absorbTrans e
    ((ContinuousLinearEquiv.prodComm 𝕜 _ _).trans C0.shiftEquiv))

end

end TopologyByExample.BanachCK
