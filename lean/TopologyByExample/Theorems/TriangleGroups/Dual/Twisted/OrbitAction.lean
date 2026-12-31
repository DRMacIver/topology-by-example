/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Actions
public import TopologyByExample.Theorems.TriangleGroups.Dual.OrbitSums
public import Mathlib.GroupTheory.GroupAction.SubMulAction

/-!
# Integral chains on a normal quotient

Translations descend to the basis of orbits under a normal
subgroup. An equivariant differential descends at the same
time and intertwines the two induced actions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G S T : Type} [Group G] [MulAction G S] [MulAction G T]

/-- Orbit chains as an abelian group. -/
abbrev Base (G S : Type) [Group G] [MulAction G S] := Ch (Orbits G S)

/-- Read an orbit chain on a lift of a basis element. -/
def atCell (G : Type) [Group G] [MulAction G S] (x : S) :
    Base G S →ₗ[ℤ] ℤ := Finsupp.lapply (orbitOf G x)

theorem atCell_smul (g : G) (x : S) (z : Base G S) :
    atCell G (g • x) z = atCell G x z := by
  rw [atCell, atCell, (orbitOf_eq G _ x).mpr ⟨g, rfl⟩]

theorem atCell_ext {z w : Base G S} (h : ∀ x, atCell G x z = atCell G x w) : z = w := by
  apply Finsupp.ext
  intro i
  obtain ⟨x, rfl⟩ := orbitOf_surjective G i
  exact h x

theorem descend_smul (g : G) (z : Ch S) :
    descend G (push (g • ·) z) = descend G z := by
  suffices (descend G).comp (push (fun x : S ↦ g • x)) = descend G from
    DFunLike.congr_fun this z
  apply on_atoms
  intro x
  rw [LinearMap.comp_apply, push_atom, descend, push_atom, push_atom,
    (orbitOf_eq G _ x).mpr ⟨g, rfl⟩]

/-- Chain maps commuting with all translations induce maps of orbit chains. -/
def down (G : Type) [Group G] [MulAction G S] [MulAction G T]
    (f : Ch S →ₗ[ℤ] Ch T) : Base G S →ₗ[ℤ] Base G T :=
  lin fun x ↦ descend G (f (atom x.out))

theorem down_apply (f : Ch S →ₗ[ℤ] Ch T)
    (h : ∀ (g : G) z, f (push (g • ·) z) = push (g • ·) (f z)) (z) :
    down G f (descend G z) = descend G (f z) := by
  suffices (down G f).comp (descend G) = (descend G).comp f from DFunLike.congr_fun this z
  apply on_atoms
  intro x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, down,
    show descend G (atom x) = atom (orbitOf G x) from push_atom _ _, lin_atom]
  obtain ⟨g, hg⟩ := (orbitOf_eq G (orbitOf G x).out x).mp (Quotient.out_eq _)
  rw [← hg, ← push_atom (fun s ↦ g • s) x, h, descend_smul]

variable (K : Subgroup G) [K.Normal]

/-- The action on normal subgroup orbits. -/
def perm (g : G) : Orbits K S → Orbits K S :=
  Quotient.lift (fun x : S ↦ orbitOf K (g • x)) fun x y h ↦ by
    obtain ⟨k, rfl⟩ := (show ∃ k : K, k • y = x from h)
    refine (orbitOf_eq K _ _).mpr ⟨⟨g * k.val * g⁻¹,
      (inferInstance : K.Normal).conj_mem _ k.property _⟩, ?_⟩
    change (g * k.val * g⁻¹) • g • y = g • k.val • y
    rw [mul_smul, inv_smul_smul, mul_smul]

/-- Representation by permutations of orbit generators. -/
def orbitRep (K : Subgroup G) [K.Normal] (S : Type) [MulAction G S] :
    Rep G (Base K S) where
  toFun g := push (perm K g)
  map_one' := by
    apply on_atoms
    intro i
    obtain ⟨x, rfl⟩ := orbitOf_surjective K i
    rw [push_atom]
    exact congrArg (fun y ↦ atom (orbitOf K y)) (one_smul G x)
  map_mul' g h := by
    apply on_atoms
    intro i
    obtain ⟨x, rfl⟩ := orbitOf_surjective K i
    rw [mul_apply_eq_comp, push_atom, push_atom, push_atom]
    exact congrArg (fun y ↦ atom (orbitOf K y)) (mul_smul g h x)

theorem orbitRep_descend (g : G) (z : Ch S) :
    orbitRep K S g (descend K z) = descend K (push (g • ·) z) := by
  suffices (orbitRep K S g).comp (descend K) = (descend K).comp (push (g • ·)) from
    DFunLike.congr_fun this z
  apply on_atoms
  intro x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, descend, push_atom, push_atom, push_atom]
  exact push_atom _ _

theorem orbitRep_kernel (g : G) (hg : g ∈ K) (z : Base K S) :
    orbitRep K S g z = z := by
  obtain ⟨x, rfl⟩ := descend_surjective K z
  rw [orbitRep_descend]
  exact descend_smul (⟨g, hg⟩ : K) x

theorem down_equivariant (f : Ch S →ₗ[ℤ] Ch T)
    (h : ∀ (g : G) z, f (push (g • ·) z) = push (g • ·) (f z)) :
    Equivariant (orbitRep K S) (orbitRep K T) (down K f) := by
  intro g z
  obtain ⟨x, rfl⟩ := descend_surjective K z
  have hk (k : K) (z) : f (push (k • ·) z) = push (k • ·) (f z) := h k.val z
  rw [orbitRep_descend, down_apply _ hk, down_apply _ hk, orbitRep_descend, h]

end TopologyByExample.TriangleGroups.Dual.Twisted
