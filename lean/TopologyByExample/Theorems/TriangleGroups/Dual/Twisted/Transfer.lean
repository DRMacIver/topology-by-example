/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Attach

/-!
# Induced maps on chains with coefficients

An equivariant integral map acts on the cell factor. A map of
coefficients acts pointwise. The two induced maps commute.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G S T A B : Type} [Group G] [MulAction G S] [MulAction G T]
  [AddCommGroup A] [AddCommGroup B]

/-- Equivariance of an integral cellular map. -/
def Compatible (G : Type) [Group G] [MulAction G S] [MulAction G T]
    (d : Ch S →ₗ[ℤ] Ch T) : Prop :=
  ∀ (g : G) z, d (push (g • ·) z) = push (g • ·) (d z)

/-- Apply a linear map to the coefficient at every representative. -/
def vertical (G S : Type) [Group G] [MulAction G S] (p : A →ₗ[ℤ] B) :
    Orb G S A →ₗ[ℤ] Orb G S B :=
  LinearMap.pi fun i ↦ p.comp (LinearMap.proj i)

theorem vertical_apply (p : A →ₗ[ℤ] B) (z : Orb G S A) (i) :
    vertical G S p z i = p (z i) := rfl

variable {a : Rep G A} {b : Rep G B} {p : A →ₗ[ℤ] B}

theorem Equivariant.vertical_single (h : Equivariant a b p) (s : S) (x) :
    vertical G S p (single a s x) = single b s (p x) := by
  funext i
  rw [vertical_apply]
  by_cases hi : i = orbitOf G s
  · rw [hi, single_apply, single_apply, h]
  rw [single_other _ _ _ hi, single_other _ _ _ hi, map_zero]

theorem Equivariant.vertical_put (h : Equivariant a b p) (z : Ch S) (x) :
    vertical G S p (put a z x) = put b z (p x) := by
  suffices (vertical G S p).comp ((put a).flip x) = (put b).flip (p x) from
    DFunLike.congr_fun this z
  apply on_atoms
  intro s
  rw [LinearMap.comp_apply, LinearMap.flip_apply, LinearMap.flip_apply, put_atom, put_atom,
    h.vertical_single]

theorem Equivariant.read_vertical (h : Equivariant a b p) (s : S) (z) :
    read b s (vertical G S p z) = p (read a s z) := by
  rw [read_apply, read_apply, vertical_apply, h]

/-- Induce an integral map using the given coefficient action. -/
def transfer (a : Rep G A) (d : Ch S →ₗ[ℤ] Ch T) : Orb G S A →ₗ[ℤ] Orb G T A :=
  extend G fun s ↦ put a (d (atom s))

variable [Finite (Orbits G S)] [IsCancelSMul G T] {d : Ch S →ₗ[ℤ] Ch T}

theorem Compatible.transfer_single (hd : Compatible G d) (a : Rep G A) (s x) :
    transfer a d (single a s x) = put a (d (atom s)) x := by
  apply extend_single
  intro g y v
  rw [← push_atom (fun z ↦ g • z), hd, put_translate]

theorem Compatible.transfer_put (hd : Compatible G d) (a : Rep G A) (z x) :
    transfer a d (put a z x) = put a (d z) x := by
  suffices (transfer a d).comp ((put a).flip x) = ((put a).flip x).comp d from
    DFunLike.congr_fun this z
  apply on_atoms
  intro s
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.flip_apply, LinearMap.flip_apply,
    put_atom, hd.transfer_single]

theorem Compatible.commute [IsCancelSMul G S] (hd : Compatible G d)
    (h : Equivariant a b p) (z) :
    vertical G T p (transfer a d z) = transfer b d (vertical G S p z) := by
  suffices (vertical G T p).comp (transfer a d) = (transfer b d).comp (vertical G S p) from
    DFunLike.congr_fun this z
  apply ext_single a
  intro s x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, h.vertical_single, hd.transfer_single,
    hd.transfer_single, h.vertical_put]

end TopologyByExample.TriangleGroups.Dual.Twisted
