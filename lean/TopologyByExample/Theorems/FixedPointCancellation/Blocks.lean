/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Regular
public import Mathlib.LinearAlgebra.Prod

/-!
# Regular segments in different coordinates

Conjugation by a linear isomorphism and adjoining a fixed regular
block both preserve straight segments and polygonal paths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E F : Type} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

variable {A B : E →ₗ[ℝ] E} {C D : F →ₗ[ℝ] F}

/-- Read an endomorphism in new linear coordinates. -/
def recoordinate (e : E ≃ₗ[ℝ] F) (A : E →ₗ[ℝ] E) : F →ₗ[ℝ] F :=
  e.toLinearMap.comp (A.comp e.symm.toLinearMap)

theorem recoordinate_apply (e : E ≃ₗ[ℝ] F) (A : E →ₗ[ℝ] E) (x : F) :
    recoordinate e A x = e (A (e.symm x)) := rfl

theorem recoordinate_back (e : E ≃ₗ[ℝ] F) (A : E →ₗ[ℝ] E) :
    recoordinate e.symm (recoordinate e A) = A := by
  ext x
  simp [recoordinate_apply]

theorem Regular.change (h : Regular A) (e : E ≃ₗ[ℝ] F) :
    Regular (Cancellation.recoordinate e A) := by
  constructor
  · intro x hx
    rw [recoordinate_apply, map_eq_zero_iff _ e.injective] at hx
    exact (map_eq_zero_iff _ e.symm.injective).mp (h.ker _ hx)
  · intro x hx
    rw [recoordinate_apply, ← e.eq_symm_apply] at hx
    exact (map_eq_zero_iff _ e.symm.injective).mp (h.fixed _ hx)

theorem Connects.change (h : Connects A B) (e : E ≃ₗ[ℝ] F) :
    Connects (Cancellation.recoordinate e A) (Cancellation.recoordinate e B) := by
  refine h.map _ (fun P Q hPQ t ht ↦ ?_)
  have he : blend (recoordinate e P) (recoordinate e Q) t = recoordinate e (blend P Q t) := by
    ext x
    simp only [blend_apply, recoordinate_apply, map_add, map_smul]
  rw [he]
  exact (hPQ t ht).change e

theorem Regular.prod (h : Regular A) (h' : Regular C) : Regular (A.prodMap C) where
  ker _ hx := Prod.ext (h.ker _ (congrArg Prod.fst hx)) (h'.ker _ (congrArg Prod.snd hx))
  fixed _ hx := Prod.ext (h.fixed _ (congrArg Prod.fst hx)) (h'.fixed _ (congrArg Prod.snd hx))

theorem Leg.prod (h : Leg A B) (h' : Leg C D) : Leg (A.prodMap C) (B.prodMap D) := by
  intro t ht
  have he : blend (A.prodMap C) (B.prodMap D) t =
      (blend A B t).prodMap (blend C D t) := by
    apply LinearMap.ext
    intro x
    rfl
  rw [he]
  exact (h t ht).prod (h' t ht)

theorem Connects.prod_left (h : Connects A B) (h' : Regular C) :
    Connects (A.prodMap C) (B.prodMap C) :=
  h.map (fun P ↦ P.prodMap C) (fun _ _ hp ↦ hp.prod fun t _ ↦ by rwa [blend_same])

theorem Connects.prod_right (h : Regular A) (h' : Connects C D) :
    Connects (A.prodMap C) (A.prodMap D) :=
  h'.map (fun P ↦ A.prodMap P) (fun _ _ hp ↦
    Leg.prod (fun t _ ↦ by rwa [blend_same]) hp)

end TopologyByExample.FixedPointIndex.Cancellation
