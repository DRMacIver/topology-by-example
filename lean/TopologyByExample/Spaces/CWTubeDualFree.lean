/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDual
public import TopologyByExample.Spaces.CWTubeDualSaturated
import all TopologyByExample.Spaces.CWTubeDual
import all TopologyByExample.Spaces.CWTubeDualSplit
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.Algebra.Module.Projective

/-!
# Preserving torsion freedom under Alexander duality

Saturation of the boundary subgroup makes its quotient in all chains free over
the integers. Splitting the quotient map now permits any functional vanishing on
cycles to be written as a coboundary. For a relative cocycle whose multiple is a
relative coboundary, the primitive obtained by coning vanishes on cycles of the
subcomplex. Correcting that primitive gives a relative one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWTube.Dual

section Algebra

variable {M : Type} [AddCommGroup M]

private theorem mk_zero_iff (N : Submodule ℤ M) (x : M) : N.mkQ x = 0 ↔ x ∈ N := by
  rw [← LinearMap.mem_ker, Submodule.ker_mkQ]

private theorem quotient_free (N : Submodule ℤ M)
    (hs : ∀ (x : M) (n : ℕ), n ≠ 0 → n • x ∈ N → x ∈ N) :
    Module.IsTorsionFree ℤ (M ⧸ N) := by
  refine Module.IsTorsionFree.of_smul_eq_zero fun r y hy ↦ ?_
  by_cases hr : r = 0
  · exact Or.inl hr
  right
  obtain ⟨x, rfl⟩ := N.mkQ_surjective y
  apply (mk_zero_iff N x).mpr
  apply hs x r.natAbs (Int.natAbs_ne_zero.mpr hr)
  rw [← mk_zero_iff, map_nsmul, natAbs_nsmul_eq_zero]
  exact hy

/-- An integral functional vanishing on cycles has a primitive if the boundary
subgroup is a direct summand. -/
private theorem primitive_of_cycles (f : M →ₗ[ℤ] M)
    [Module.Free ℤ (LinearMap.range f)] [Module.Free ℤ (M ⧸ LinearMap.range f)]
    (ψ : M →ₗ[ℤ] ℤ) (hz : ∀ x, f x = 0 → ψ x = 0) :
    ∃ l : M →ₗ[ℤ] ℤ, ∀ x, l (f x) = ψ x := by
  let B := LinearMap.range f
  obtain ⟨s, hs⟩ := B.mkQ.exists_rightInverse_of_surjective B.range_mkQ
  have hf : Function.Surjective f.rangeRestrict := by
    rintro ⟨x, y, hy⟩
    exact ⟨y, Subtype.ext hy⟩
  obtain ⟨t, ht⟩ := f.rangeRestrict.exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr hf)
  let p := LinearMap.id - s.comp B.mkQ
  have hp (x) : p x ∈ B := by
    apply (mk_zero_iff B _).mp
    change B.mkQ (x - s (B.mkQ x)) = 0
    rw [map_sub, sub_eq_zero]
    exact (DFunLike.congr_fun hs (B.mkQ x)).symm
  let r := p.codRestrict B hp
  refine ⟨ψ.comp (t.comp r), fun x ↦ ?_⟩
  have he : r (f x) = f.rangeRestrict x := by
    apply Subtype.ext
    change f x - s (B.mkQ (f x)) = f x
    rw [(mk_zero_iff B _).mpr ⟨x, rfl⟩, map_zero, sub_zero]
  change ψ (t (r (f x))) = ψ x
  rw [he, ← sub_eq_zero, ← map_sub]
  apply hz
  rw [map_sub, sub_eq_zero]
  exact congrArg Subtype.val (DFunLike.congr_fun ht (f.rangeRestrict x))

end Algebra

variable {V : Type} [LinearOrder V] [Finite V] {P : Finset V → Prop}

private theorem primitive_on_cycles (hp : Lower P) (hs : Saturated P)
    (ψ : C V →ₗ[ℤ] ℤ) (hz : ∀ x ∈ supported P, d x = 0 → ψ x = 0) :
    ∃ l : C V →ₗ[ℤ] ℤ, ∀ x ∈ supported P, l (d x) = ψ x := by
  let f := d.restrict (p := supported P) (q := supported P) (fun _ hx ↦ d_mem hp hx)
  have : Module.IsTorsionFree ℤ (supported P ⧸ LinearMap.range f) := by
    apply quotient_free
    rintro x n hn ⟨y, hy⟩
    have he : d y.val = n • x.val := congrArg Subtype.val hy
    have hc : d x.val = 0 := by
      have h := d_d y.val
      rw [he, map_nsmul, ← Nat.cast_smul_eq_nsmul ℤ, smul_eq_zero] at h
      exact h.resolve_left (Nat.cast_ne_zero.mpr hn)
    obtain ⟨z, hz, he'⟩ := hs x.val x.property hc n hn y.val y.property he
    exact ⟨⟨z, hz⟩, Subtype.ext he'⟩
  obtain ⟨l, hl⟩ := primitive_of_cycles f (ψ.comp (supported P).subtype)
    (fun x hx ↦ hz x.val x.property (congrArg Subtype.val hx))
  refine ⟨l.comp (project P), fun x hx ↦ ?_⟩
  rw [LinearMap.comp_apply, project_supported (d_mem hp hx)]
  exact hl ⟨x, hx⟩

/-- If the augmented homology is torsion-free, the dual complex also has
torsion-free augmented homology. -/
theorem saturated_dual [Nonempty V] (K : Complex V) (hs : Saturated (simplices K)) :
    Saturated (simplices K.dual) := by
  let := Fintype.ofFinite V
  intro x hx hz n hn y hy he
  let a := Classical.arbitrary V
  let u := (pairing x).comp (cone a)
  have hu (z : C V) : u (d z) = pairing x z := by
    have h := congrArg (pairing x) (cone_id a z)
    rw [map_add, ← pairing_d, hz, map_zero, LinearMap.zero_apply, zero_add] at h
    exact h
  have hz' (z) (hm : z ∈ supported (simplices K)) (hd : d z = 0) : u z = 0 := by
    have h := cone_id a z
    rw [hd, map_zero, add_zero] at h
    have h₀ := (supported_dual_iff K y).mp hy z hm
    have he' : n • u z = 0 := by
      change n • pairing x (cone a z) = 0
      rw [← LinearMap.smul_apply, ← map_nsmul, ← he, pairing_d, h, h₀]
    rw [nsmul_eq_mul] at he'
    exact (mul_eq_zero.mp he').resolve_left (Nat.cast_ne_zero.mpr hn)
  obtain ⟨l, hl⟩ := primitive_on_cycles (lower_simplices K) hs u hz'
  obtain ⟨w, hw⟩ := pairing_surjective (u - l.comp d)
  refine ⟨w, (supported_dual_iff K w).mpr ?_, pairing_injective ?_⟩
  · intro z hm
    rw [hw]
    change u z - l (d z) = 0
    rw [hl z hm, sub_self]
  · apply LinearMap.ext
    intro z
    rw [pairing_d, hw]
    change u (d z) - l (d (d z)) = pairing x z
    rw [hu, d_d, map_zero, sub_zero]

end TopologyByExample.CWTube.Dual
