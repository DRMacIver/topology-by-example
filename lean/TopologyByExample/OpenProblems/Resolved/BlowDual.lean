/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CWTubeCarrier
public import TopologyByExample.Spaces.CWTubeDual
import all TopologyByExample.Spaces.CWTubeDual
import Mathlib.Algebra.Module.Injective

/-!
# Duality for complexes whose cycles bound up to a multiple

We say that a complex is torsional if every cycle in the augmented integral chains has a
nonzero multiple which is a boundary. This passes to the Alexander dual and to the
barycentric subdivision. The proof for the dual follows the one for acyclic complexes in the
library: a functional which vanishes on cycles extends from the boundaries to all chains
after multiplication by an integer.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

open TopologyByExample.CWTube TopologyByExample.CWTube.Dual

variable {V : Type}

/-- Every cycle has a nonzero multiple which bounds. -/
@[expose] def Torsional [LinearOrder V] (P : Finset V → Prop) : Prop :=
  ∀ x : C V, x ∈ supported P → d x = 0 →
    ∃ n : ℕ, n ≠ 0 ∧ ∃ y, y ∈ supported P ∧ d y = n • x

theorem torsional_of_model {I J : Type} {K : CWTube.Complex V} [LinearOrder I] [LinearOrder J]
    (M : Carrier.Model K I) (N : Carrier.Model K J) [Finite I] [Finite J]
    (h : Torsional N.valid) : Torsional M.valid := by
  obtain ⟨F, hF, he, hf⟩ := Carrier.chain_map M N
  intro x hx hd
  obtain ⟨n, hn, y, hy, dy⟩ := h (F x) (hF.maps hx) (by rw [hf _ hx, hd, map_zero])
  refine ⟨n, hn, Carrier.fill_of_map M N F hF he hf
    (Submodule.smul_of_tower_mem _ n hx) ?_ ⟨y, hy, ?_⟩⟩
  · rw [map_nsmul, hd, smul_zero]
  · rw [dy, map_nsmul]

/-- The property is invariant under subdivision. -/
theorem torsional_iff_flags (K : CWTube.Complex V) [LinearOrder V] [Finite V] :
    Torsional (simplices K) ↔ Torsional (flags (Faces K)) := by
  have : Finite (LinearExtension (Faces K)) := inferInstanceAs (Finite (Faces K))
  exact ⟨torsional_of_model (Carrier.subdivision K) (Carrier.original K),
    torsional_of_model (Carrier.original K) (Carrier.subdivision K)⟩

/-- Finitely many rational numbers have a common denominator. -/
theorem exists_common_multiple {ι : Type} [Finite ι] (q : ι → ℚ) :
    ∃ n : ℕ, n ≠ 0 ∧ ∀ i, ∃ k : ℤ, (k : ℚ) = n * q i := by
  classical
  have := Fintype.ofFinite ι
  refine ⟨∏ i, (q i).den, Finset.prod_ne_zero_iff.mpr fun i _ ↦ (q i).den_ne_zero, fun i ↦ ?_⟩
  refine ⟨(∏ j ∈ Finset.univ.erase i, (q j).den : ℕ) * (q i).num, ?_⟩
  rw [← Finset.mul_prod_erase Finset.univ (fun j ↦ (q j).den) (Finset.mem_univ i)]
  have h := Rat.den_mul_eq_num (q i)
  push_cast
  rw [← h]
  ring

/-- A functional vanishing on the cycles of a complex has a primitive up to a multiple. -/
theorem exists_primitive [LinearOrder V] [Finite V] (P : Finset V → Prop) (u : C V →ₗ[ℤ] ℤ)
    (hu : ∀ z, z ∈ supported P → d z = 0 → u z = 0) :
    ∃ n : ℕ, n ≠ 0 ∧ ∃ l : C V →ₗ[ℤ] ℤ, ∀ x ∈ supported P, l (d x) = n * u x := by
  let S := supported P
  let g : S →ₗ[ℤ] C V := d.comp S.subtype
  let f := (LinearMap.ker g).liftQ g le_rfl
  have hf : Function.Injective f := by
    rw [← LinearMap.ker_eq_bot]
    exact Submodule.ker_liftQ_eq_bot _ _ _ le_rfl
  let c : ℤ →ₗ[ℤ] ℚ := (Int.castAddHom ℚ).toIntLinearMap
  let r := (LinearMap.ker g).liftQ (c.comp (u.comp S.subtype)) (fun z hz ↦ by
    change ((u z.val : ℤ) : ℚ) = 0
    rw [hu z.val z.property hz, Int.cast_zero])
  obtain ⟨h, hh⟩ := (Module.Baer.of_divisible ℚ).extension_property f hf r
  have key (x : C V) (hx : x ∈ S) : h (d x) = u x :=
    DFunLike.congr_fun hh ((LinearMap.ker g).mkQ ⟨x, hx⟩)
  obtain ⟨n, hn, hk⟩ := exists_common_multiple fun s : Finset V ↦ h (e s)
  choose k hk using hk
  refine ⟨n, hn, Finsupp.linearCombination ℤ k, fun x hx ↦ ?_⟩
  have h1 (y : C V) : ((Finsupp.linearCombination ℤ k y : ℤ) : ℚ) = n * h y := by
    rw [← sum_e y]
    simp only [map_sum, map_smul, Int.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun s _ ↦ ?_
    rw [e, Finsupp.linearCombination_single, one_smul, smul_eq_mul, Int.cast_mul, hk,
      zsmul_eq_mul, ← e]
    ring
  have h2 := h1 (d x)
  rw [key x hx] at h2
  exact_mod_cast h2

/-- The dual of a torsional complex is torsional. -/
theorem torsional_dual [LinearOrder V] [Finite V] [Nonempty V] (K : CWTube.Complex V)
    (h : Torsional (simplices K)) : Torsional (simplices K.dual) := by
  let := Fintype.ofFinite V
  intro x hx hz
  let a := Classical.arbitrary V
  let u := (pairing x).comp (cone a)
  have hu (z : C V) : u (d z) = pairing x z := by
    have h := congrArg (pairing x) (cone_id a z)
    rw [map_add, ← pairing_d, hz, map_zero, LinearMap.zero_apply, zero_add] at h
    exact h
  have hc (z : C V) (hm : z ∈ supported (simplices K)) (hd : d z = 0) : u z = 0 := by
    obtain ⟨n, hn, y, hy, dy⟩ := h z hm hd
    have h1 : n • u z = 0 := by
      rw [← map_nsmul, ← dy, hu]
      exact (supported_dual_iff K x).mp hx y hy
    rw [nsmul_eq_mul] at h1
    exact (mul_eq_zero.mp h1).resolve_left (Nat.cast_ne_zero.mpr hn)
  obtain ⟨n, hn, l, hl⟩ := exists_primitive (simplices K) u hc
  obtain ⟨w, hw⟩ := pairing_surjective (n • u - l.comp d)
  refine ⟨n, hn, w, (supported_dual_iff K w).mpr ?_, pairing_injective ?_⟩
  · intro z hm
    rw [hw]
    change n • u z - l (d z) = 0
    rw [hl z hm, nsmul_eq_mul, sub_self]
  · apply LinearMap.ext
    intro z
    rw [pairing_d, hw]
    change n • u (d z) - l (d (d z)) = pairing (n • x) z
    rw [hu, d_d, map_zero, sub_zero, map_nsmul, LinearMap.smul_apply]

end TopologyByExample.OpenProblems.Resolved.BlowUp
