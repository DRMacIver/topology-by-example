/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Pairs
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.OrbitAction
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Extend

/-!
# Orbit generators for a diagonal extension

A pair consisting of a horizontal cell and a vertical cell gives
a generator in the horizontal chains with coefficients in vertical
orbit chains. The ambiguity in lifting a horizontal translation is
exactly a vertical kernel translation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Dual.Extension

variable {G T D S U : Type} [Group G] [Group T] [Group D] [MulAction G S] [MulAction D U]
  (p : T →* G) (q : T →* D) (r : G →* D) (K : Subgroup D)

/-- A coefficient action realizing the second projection modulo the kernel. -/
structure Monodromy : Prop extends Fibre p q K where
  /-- Both choices act identically on every kernel orbit. -/
  difference : ∀ g, q g * (r (p g))⁻¹ ∈ K

variable [K.Normal]

/-- A horizontal cell with one vertical orbit as coefficient. -/
def packet (s : S) (u : U) : Orb G S (Base K U) :=
  single ((orbitRep K U).comp r) s (atom (orbitOf K u))

theorem orbitRep_atom (d : D) (u : U) :
    orbitRep K U d (atom (orbitOf K u)) = atom (orbitOf K (d • u)) :=
  push_atom (perm K d) _

variable {p q r K} (F : Monodromy p q r K)

include F

omit [K.Normal] in
theorem Monodromy.same (g : T) (u : U) : orbitOf K (q g • u) = orbitOf K (r (p g) • u) := by
  refine (orbitOf_eq K _ _).mpr ⟨⟨_, F.difference g⟩, ?_⟩
  change (q g * (r (p g))⁻¹) • r (p g) • u = _
  rw [mul_smul, inv_smul_smul]

theorem Monodromy.packet_move [IsCancelSMul G S] (g : T) (s : S) (u : U) :
    packet r K (p g • s) (q g • u) = packet r K s u := by
  rw [packet, packet, F.same, ← orbitRep_atom]
  exact (single_smul ((orbitRep K U).comp r) _ _ _).trans
    (congrArg _ (act_inv ((orbitRep K U).comp r) _ _))

variable {A : Type} [AddCommGroup A]

omit [K.Normal] [AddCommGroup A] in
theorem Monodromy.invariant (f : S → U → A)
    (h : ∀ g s u, f (p g • s) (q g • u) = f s u) (s : S) (u : U) :
    f s (orbitOf K u).out = f s u := by
  obtain ⟨k, hk⟩ := (orbitOf_eq K (orbitOf K u).out u).mp (Quotient.out_eq _)
  obtain ⟨g, hg, hq⟩ := F.lift k
  have he := h g s u
  rw [hg, one_smul, hq] at he
  rw [← hk]
  exact he

variable [Finite (Orbits G S)]

theorem Monodromy.unpack (f : S → U → A)
    (h : ∀ g s u, f (p g • s) (q g • u) = f s u) :
    ∃ j : Orb G S (Base K U) →ₗ[ℤ] A, ∀ s u, j (packet r K s u) = f s u := by
  let j (s : S) := lin fun i : Orbits K U ↦ f s i.out
  have hj (s : S) (u : U) : j s (atom (orbitOf K u)) = f s u := by
    unfold j
    rw [lin_atom]
    exact F.invariant f h s u
  have he (g : G) (s : S) : j (g • s) = (j s).comp (((orbitRep K U).comp r) g⁻¹) := by
    obtain ⟨t, rfl⟩ := F.onto g
    apply on_atoms
    intro i
    obtain ⟨u, rfl⟩ := orbitOf_surjective K i
    rw [hj, LinearMap.comp_apply, MonoidHom.comp_apply, orbitRep_atom,
      ← map_inv p, ← F.same, hj, map_inv]
    symm
    simpa only [map_inv, inv_smul_smul] using h t⁻¹ (p t • s) u
  refine ⟨extend G j, fun s u ↦ ?_⟩
  rw [packet, extend_single _ (fun g x v ↦ DFunLike.congr_fun (he g x) v), hj]

omit F in
theorem packet_span [IsCancelSMul G S] {B : Type} [AddCommGroup B] (r : G →* D)
    (K : Subgroup D) [K.Normal] (f : B →ₗ[ℤ] A) (i : Orb G S (Base K U) →ₗ[ℤ] A)
    (h : ∀ s u, i (packet r K s u) ∈ LinearMap.range f) (x) : i x ∈ LinearMap.range f := by
  let q := (LinearMap.range f).mkQ
  have he : q.comp i = 0 := by
    apply ext_single ((orbitRep K U).comp r)
    intro s v
    suffices (q.comp i).comp (single ((orbitRep K U).comp r) s) = 0 from
      DFunLike.congr_fun this v
    apply on_atoms
    intro j
    obtain ⟨u, rfl⟩ := orbitOf_surjective K j
    exact (Submodule.Quotient.mk_eq_zero _).mpr (h s u)
  exact (Submodule.Quotient.mk_eq_zero _).mp (DFunLike.congr_fun he x)

end TopologyByExample.TriangleGroups.Dual.Twisted
