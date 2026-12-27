/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CupPowerComparison
import all TopologyByExample.Theorems.Consolidated.HSpaceObstruction

/-!
# Natural cup powers on the dual of singular homology

For a functional on homology in even degree n, take its scalar cocycle,
lift it to a cap operation, and evaluate the k-fold iterate in degree nk.
The resulting functional on homology is independent of the lift and
commutes with pullback along any continuous map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CupPower

open OpenProblems.Solutions.HSpaceObstruction

variable {K X Y : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  {n : ℕ} (hn : Even n) (a : SingularHomology K Y n →ₗ[K] K)

/-- A homogeneous class in even degree admits an even cap operation. -/
def operator [Nonempty Y] (hn : Even n) (a : SingularHomology K Y n →ₗ[K] K) :
    Cap (a.comp (hc n)) 1 := by
  have hp (x : Total K Y) : hc n (parity x) = (-1 : K) ^ n • hc n x := by
    have he (y : Total K Y) : hc n (part n y) = hc n y := hc_inc_proj n y
    rw [← he (parity x), part_parity', map_smul, he]
  have h := exists_cap (a.comp (hc n)) (fun x ↦ by rw [LinearMap.comp_apply, hc_bd, map_zero])
    n (fun x ↦ by rw [LinearMap.comp_apply, hp, map_smul, smul_eq_mul]; rfl)
    (Classical.arbitrary Y)
  rw [hn.neg_one_pow] at h
  exact h.some

/-- The k-th cup power as a functional on singular homology in degree nk. -/
def power [Nonempty Y] (hn : Even n) (a : SingularHomology K Y n →ₗ[K] K) (k : ℕ) :
    SingularHomology K Y (n * k) →ₗ[K] K :=
  (pair (operator hn a) (ContinuousMap.id Y) k).comp (rep (n * k))

variable [Nonempty Y]

/-- The power can be evaluated with any associated cap operation and
any homogeneous cycle representing the class. -/
theorem power_evaluate (D : Cap (a.comp (hc n)) 1) (k : ℕ) (g : C(X, Y))
    (x : Total K X) (hx : bd x = 0) (hd : part (n * k) x = x) :
    power hn a k (singularHomologyMap K g (n * k) (hc (n * k) x)) =
      pair D (ContinuousMap.id Y) k (push g x) := by
  let i := ContinuousMap.id Y
  have he := pair_compare (operator hn a) D i i 1 (fun _ _ ↦ (one_mul _).symm) k
    (push g x) (by rw [bd_push, hx, map_zero])
  rw [one_pow, one_mul] at he
  obtain ⟨z, hz⟩ := rep_hc (n * k) (push g x) (by rw [bd_push, hx, map_zero])
    (show part (n * k) (push g x) = push g x by rw [part_push, hd])
  have h := congrArg (pair (operator hn a) i k) hz
  rw [map_sub, pair_boundary, sub_eq_zero, hc_push _ _ _ hx] at h
  exact h.symm.trans he

/-- Pullback of a k-th power equals the k-th power of the pullback. -/
theorem power_natural [Nonempty X] (k : ℕ) (f : C(X, Y))
    (x : SingularHomology K X (n * k)) :
    power hn a k (singularHomologyMap K f (n * k) x) =
      power hn (a.comp (singularHomologyMap K f n).hom) k x := by
  let b := a.comp (singularHomologyMap K f n).hom
  have h (c : Total K X) (hc' : bd c = 0) :
      (a.comp (hc n)) (push f c) = 1 * (b.comp (hc n)) (push (ContinuousMap.id X) c) := by
    rw [one_mul, push_id, LinearMap.comp_apply, hc_push _ _ _ hc']
    rfl
  have hp := power_evaluate hn a (operator hn a) k f (rep _ x) (bd_rep _ x) (inc_proj_rep _ x)
  rw [hc_rep, pair_push, ContinuousMap.id_comp] at hp
  rw [hp, pair_compare _ (operator hn b) _ _ _ h _ _ (bd_rep _ x), one_pow, one_mul]
  rfl

end TopologyByExample.CupPower
