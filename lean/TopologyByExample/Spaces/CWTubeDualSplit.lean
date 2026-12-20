/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDualBase
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.Algebra.Module.Projective

/-!
# Relative cocycles of an acyclic subcomplex

For exact integral chains, the surjection onto cycles splits since the subgroup
of cycles is free. This also gives primitives of cocycles. A relative cocycle
can first be integrated in the full simplex by coning. On the subcomplex the
primitive is a cocycle, so subtracting a coboundary makes it relative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWTube.Dual

private theorem primitive {M : Type} [AddCommGroup M] (f : M →ₗ[ℤ] M)
    [Module.Free ℤ (LinearMap.ker f)] (hf : ∀ x, f (f x) = 0)
    (hex : ∀ x, f x = 0 → ∃ y, f y = x)
    (ψ : M →ₗ[ℤ] ℤ) (hz : ∀ x, ψ (f x) = 0) :
    ∃ l : M →ₗ[ℤ] ℤ, ∀ x, l (f x) = ψ x := by
  let g := f.codRestrict (LinearMap.ker f) (fun x ↦ hf x)
  have hg : Function.Surjective g := by
    intro x
    obtain ⟨y, hy⟩ := hex x.val x.property
    exact ⟨y, Subtype.ext hy⟩
  obtain ⟨s, hs⟩ := g.exists_rightInverse_of_surjective (LinearMap.range_eq_top.mpr hg)
  have hs' (x : LinearMap.ker f) : f (s x) = x.val :=
    congrArg Subtype.val (DFunLike.congr_fun hs x)
  let p := LinearMap.id - s.comp g
  have hp (x) : p x ∈ LinearMap.ker f := by
    change f (x - s (g x)) = 0
    rw [map_sub, hs']
    exact sub_self _
  let r := p.codRestrict (LinearMap.ker f) hp
  refine ⟨ψ.comp (s.comp r), fun x ↦ ?_⟩
  have hr : r (f x) = g x := by
    have h : g (f x) = 0 := Subtype.ext (hf x)
    apply Subtype.ext
    change f x - s (g (f x)) = f x
    rw [h, map_zero, sub_zero]
  have hψ : ψ (p x) = 0 := by
    obtain ⟨y, hy⟩ := hex _ (hp x)
    rw [← hy, hz]
  change ψ (s (r (f x))) = _
  rw [hr]
  change ψ (x - s (g x)) = 0 at hψ
  rw [map_sub, sub_eq_zero] at hψ
  exact hψ.symm

variable {V : Type} {P : Finset V → Prop}

open Classical in
private def project (P : Finset V → Prop) : C V →ₗ[ℤ] supported P :=
  Finsupp.linearCombination ℤ fun s ↦ if h : P s then ⟨e s, e_mem h⟩ else 0

private theorem project_supported {x : C V} (hx : x ∈ supported P) :
    project P x = ⟨x, hx⟩ := by
  apply Subtype.ext
  refine supported_ext (f := (supported P).subtype.comp (project P)) (g := LinearMap.id) ?_ hx
  intro s hs
  simp only [LinearMap.comp_apply, project, e, Finsupp.linearCombination_single,
    dite_eq_left hs, one_smul, Submodule.subtype_apply, LinearMap.id_apply]

variable [LinearOrder V] [Finite V]

private theorem primitive_supported (hp : Lower P) (hex : Exact P)
    (ψ : C V →ₗ[ℤ] ℤ) (hz : ∀ x ∈ supported P, ψ (d x) = 0) :
    ∃ l : C V →ₗ[ℤ] ℤ, ∀ x ∈ supported P, l (d x) = ψ x := by
  let f := d.restrict (p := supported P) (q := supported P) (fun _ hx ↦ d_mem hp hx)
  have hf (x) : f (f x) = 0 := Subtype.ext (d_d x.val)
  have he (x) (hx : f x = 0) : ∃ y, f y = x := by
    obtain ⟨y, hy, h⟩ := hex x.val x.property (congrArg Subtype.val hx)
    exact ⟨⟨y, hy⟩, Subtype.ext h⟩
  obtain ⟨l, hl⟩ := primitive f hf he (ψ.comp (supported P).subtype) (fun x ↦ hz x.val x.property)
  refine ⟨l.comp (project P), fun x hx ↦ ?_⟩
  rw [LinearMap.comp_apply, project_supported (d_mem hp hx)]
  exact hl ⟨x, hx⟩

/-- Every relative integral cocycle on a simplex modulo an acyclic subcomplex
has a primitive vanishing on that subcomplex. -/
theorem relative_primitive [Nonempty V] (hp : Lower P) (hex : Exact P)
    (φ : C V →ₗ[ℤ] ℤ) (hz : ∀ x, φ (d x) = 0) (hr : ∀ x ∈ supported P, φ x = 0) :
    ∃ ψ : C V →ₗ[ℤ] ℤ, (∀ x, ψ (d x) = φ x) ∧ ∀ x ∈ supported P, ψ x = 0 := by
  let a := Classical.arbitrary V
  let u := φ.comp (cone a)
  have hu (x : C V) : u (d x) = φ x := by
    have h := congrArg φ (cone_id a x)
    rw [map_add, hz, zero_add] at h
    exact h
  obtain ⟨l, hl⟩ := primitive_supported hp hex u (fun x hx ↦ (hu x).trans (hr x hx))
  refine ⟨u - l.comp d, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · rw [LinearMap.sub_apply, hu, LinearMap.comp_apply, d_d, map_zero, sub_zero]
  · change u x - l (d x) = 0
    rw [hl x hx, sub_self]

end TopologyByExample.CWTube.Dual
