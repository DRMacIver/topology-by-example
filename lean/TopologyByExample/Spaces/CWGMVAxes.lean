/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SparseTwin033
import Mathlib.RingTheory.Noetherian.Orzech

/-!
# The equatorial summand in degree equal to the sphere dimension

In a product of a positive dimensional sphere and a path connected
space, the kernel of projection to the second factor in that degree
is infinite cyclic. Projection to the first factor is split surjective
on this kernel, so is an isomorphism on it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGMV

open CategoryTheory CWComplexes.SphereProd
attribute [local instance high] Prod.instModule

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The integral homology group in degree `n`. -/
abbrev H (X : Type) [TopologicalSpace X] (n : ℕ) := SingularHomology ℤ X n

/-- The integral homology map as a linear map. -/
abbrev push (f : C(X, Y)) (n : ℕ) : H X n →ₗ[ℤ] H Y n := (singularHomologyMap ℤ f n).hom

theorem push_comp (g : C(Y, Z)) (f : C(X, Y)) (n : ℕ) (x : H X n) :
    push g n (push f n x) = push (g.comp f) n x := by
  rw [push, push, push, singularHomologyMap_comp]
  rfl

theorem push_id (n : ℕ) (x : H X n) : push (ContinuousMap.id X) n x = x := by
  rw [push, singularHomologyMap_id]
  rfl

theorem push_const (y : Y) {n : ℕ} (hn : 1 ≤ n) (x : H X n) :
    push (ContinuousMap.const X y) n x = 0 := by
  have : Subsingleton (H Unit n) := totallyDisconnected_singularHomology_subsingleton ℤ hn
  change push ((ContinuousMap.const Unit y).comp (ContinuousMap.const X ())) n x = 0
  rw [← push_comp, Subsingleton.elim (push (ContinuousMap.const X ()) n x) 0, map_zero]

theorem push_bijective (e : ContinuousMap.HomotopyEquiv X Y) (n : ℕ) :
    Function.Bijective (push e.toFun n) :=
  (homotopyEquivSingularHomologyEquiv ℤ e n).bijective

/-- First axis through a chosen point in the other factor. -/
def axis (X : Type) [TopologicalSpace X] (y : Y) : C(X, X × Y) :=
  ⟨fun x ↦ (x, y), continuous_id.prodMk continuous_const⟩

theorem fst_axis (y : Y) (n : ℕ) (x : H X n) :
    push ContinuousMap.fst n (push (axis X y) n x) = x := by
  rw [push_comp]
  exact push_id n x

theorem snd_axis (y : Y) {n : ℕ} (hn : 1 ≤ n) (x : H X n) :
    push ContinuousMap.snd n (push (axis X y) n x) = 0 := by
  rw [push_comp]
  exact push_const y hn x

variable [PathConnectedSpace Y] {k : ℕ}

private theorem product (s : X ≃ₜ EuclSphere k) (n : ℕ) :
    ∃ e : (H Y n × Extra ℤ Y k n) ≃ₗ[ℤ] H (X × Y) n,
      ∀ a b, push ContinuousMap.snd n (e (a, b)) = a := by
  obtain ⟨e, he⟩ := splitting ℤ Y k n
  let t := (s.symm.prodCongr (Homeomorph.refl Y)).toHomotopyEquiv
  refine ⟨e.trans (homotopyEquivSingularHomologyEquiv ℤ t n), fun a b ↦ ?_⟩
  change push ContinuousMap.snd n (push t.toFun n (e (a, b))) = a
  rw [push_comp]
  exact he a b

private def extraEquiv (Y : Type) [TopologicalSpace Y] [PathConnectedSpace Y] (k : ℕ) :
    Extra ℤ Y k k ≃ₗ[ℤ] ℤ := by
  induction k with
  | zero => exact pathConnectedSingularHomologyZeroEquiv ℤ (X := Y)
  | succ k ih => exact ih

/-- Projection to the sphere on its top integral homology. -/
def topEquiv (s : X ≃ₜ EuclSphere k) (hk : 1 ≤ k) : H X k ≃ₗ[ℤ] ℤ :=
  (Homeomorph.singularHomologyEquiv ℤ s k).trans (singularHomologyEuclSphereTopEquiv ℤ k hk)

/-- A class killed by the second projection comes from the first axis. -/
theorem of_snd_zero (s : X ≃ₜ EuclSphere k) (hk : 1 ≤ k) (y : Y)
    (x : H (X × Y) k) (h : push ContinuousMap.snd k x = 0) :
    push (axis X y) k (push ContinuousMap.fst k x) = x := by
  obtain ⟨e, he⟩ := product (Y := Y) s k
  let inc := e.toLinearMap.comp (LinearMap.inr ℤ (H Y k) (Extra ℤ Y k k))
  have him (z : H (X × Y) k) (hz : push ContinuousMap.snd k z = 0) :
      ∃ b, inc b = z := by
    obtain ⟨⟨a, b⟩, rfl⟩ := e.surjective z
    rw [he] at hz
    subst a
    exact ⟨b, rfl⟩
  let φ := (push (ContinuousMap.fst : C(X × Y, X)) k).comp inc
  have hsur : Function.Surjective φ := by
    intro a
    obtain ⟨b, hb⟩ := him _ (snd_axis y hk a)
    exact ⟨b, (congrArg (push ContinuousMap.fst k) hb).trans (fst_axis y k a)⟩
  have : Module.Finite ℤ (H X k) := Module.Finite.equiv (topEquiv s hk).symm
  let i := (extraEquiv Y k).trans (topEquiv s hk).symm
  have hi := IsNoetherian.injective_of_surjective_of_injective i.toLinearMap φ i.injective hsur
  obtain ⟨b, hb⟩ := him x h
  obtain ⟨a, ha⟩ := him _ (snd_axis y hk (push ContinuousMap.fst k x))
  rw [← ha, ← hb]
  apply congrArg inc
  apply hi
  change push ContinuousMap.fst k (inc a) = push ContinuousMap.fst k (inc b)
  rw [ha, fst_axis, hb]

theorem fst_bijective (s : X ≃ₜ EuclSphere k) (hk : 1 ≤ k) (y : Y)
    [Subsingleton (H Y k)] :
    Function.Bijective (push (ContinuousMap.fst : C(X × Y, X)) k) := by
  have h (x : H (X × Y) k) := of_snd_zero s hk y x (Subsingleton.elim _ _)
  exact ⟨Function.LeftInverse.injective h, fun x ↦ ⟨_, fst_axis y k x⟩⟩

theorem snd_injective (s : X ≃ₜ EuclSphere 4) :
    Function.Injective (push (ContinuousMap.snd : C(X × Y, Y)) 3) := by
  obtain ⟨e, he⟩ := product (Y := Y) s 3
  intro x y h
  obtain ⟨⟨a, b⟩, rfl⟩ := e.surjective x
  obtain ⟨⟨c, d⟩, rfl⟩ := e.surjective y
  rw [he, he] at h
  exact congrArg e (Prod.ext h (@Subsingleton.elim PUnit.{1} _ b d))

end TopologyByExample.CWGMV
