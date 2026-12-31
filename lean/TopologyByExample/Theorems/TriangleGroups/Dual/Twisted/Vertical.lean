/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Read
public import TopologyByExample.Theorems.TriangleGroups.Dual.Types
public import TopologyByExample.Theorems.TriangleGroups.Dual.FiniteOrbits
public import TopologyByExample.Theorems.TriangleGroups.Dual.Exact
public import TopologyByExample.Theorems.TriangleGroups.Infinite

/-!
# Chains of a normal surface cover of a triangle orbifold

The normal subgroup meets each vertex stabilizer trivially.
Its orbit chains carry the natural action of the triangle group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

attribute [local instance] vertexAction edgeAction

/-- A regular quotient of a tiling with no nonidentity stabilizers. -/
structure Surface (t : Signature) where
  /-- The subgroup identifying chambers. -/
  K : Subgroup t.D
  /-- Normality gives an action on the quotient. -/
  [normal : K.Normal]
  /-- The set of chambers downstairs is finite. -/
  [finite : K.FiniteIndex]
  /-- All vertex stabilizers are trivial. -/
  corner : ∀ x ∈ K, AtCorner x → x = 1
  /-- The rotations have the stated orders. -/
  order : ∀ i, orderOf (t.rot i) = t.n i

attribute [instance] Surface.normal Surface.finite

namespace Surface

variable {t : Signature} (L : Surface t)

instance finite_v : Finite (Orbits L.K (Vertex t)) := finite₀ L.K
instance finite_e : Finite (Orbits L.K (Edge t)) := finite₁ L.K
instance finite_c : Finite (Orbits L.K t.W) := finite₂ L.K

instance free_v : IsCancelSMul L.K (Vertex t) := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro k x h
  exact Subtype.ext (L.corner _ k.property (tr₀_fixed (x := x) h))

instance free_e : IsCancelSMul L.K (Edge t) := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro k x h
  exact Subtype.ext (L.corner _ k.property (tr₁_fixed (x := x) h))

instance free_c : IsCancelSMul L.K t.W := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro k x h
  exact Subtype.ext (L.corner _ k.property (tr₂_fixed (x := x) h))

/-- The integral vertex module. -/
abbrev F₀ := Base L.K (Vertex t)

/-- The integral edge module. -/
abbrev F₁ := Base L.K (Edge t)

/-- The integral chamber module. -/
abbrev F₂ := Base L.K t.W

/-- Action on vertices. -/
abbrev a₀ : Rep t.D L.F₀ := orbitRep L.K _

/-- Action on edges. -/
abbrev a₁ : Rep t.D L.F₁ := orbitRep L.K _

/-- Action on chambers. -/
abbrev a₂ : Rep t.D L.F₂ := orbitRep L.K _

/-- The vertex augmentation. -/
abbrev sum : L.F₀ →ₗ[ℤ] ℤ := aug _

/-- The boundary of an edge chain. -/
def ends : L.F₁ →ₗ[ℤ] L.F₀ := down L.K (d₁ t)

/-- The boundary of a chamber chain. -/
def sides : L.F₂ →ₗ[ℤ] L.F₁ := down L.K (d₂ t)

theorem ends_proj (x) : L.ends (descend L.K x) = descend L.K (d₁ t x) :=
  down_apply (d₁ t) (fun k : L.K ↦ tr_d₁ k.val) _

theorem sides_proj (x) : L.sides (descend L.K x) = descend L.K (d₂ t x) :=
  down_apply (d₂ t) (fun k : L.K ↦ tr_d₂ k.val) _

theorem sum_proj (x) : L.sum (descend L.K x) = aug _ x := by
  suffices L.sum.comp (descend L.K) = aug _ from DFunLike.congr_fun this x
  apply on_atoms
  intro v
  rw [LinearMap.comp_apply, descend, push_atom, sum, aug_atom, aug_atom]

theorem ends_equivariant : Equivariant L.a₁ L.a₀ L.ends :=
  down_equivariant L.K _ tr_d₁

theorem sides_equivariant : Equivariant L.a₂ L.a₁ L.sides :=
  down_equivariant L.K _ tr_d₂

theorem sum_equivariant : Equivariant L.a₀ 1 L.sum := by
  intro g z
  obtain ⟨x, rfl⟩ := descend_surjective L.K z
  rw [a₀, orbitRep_descend, sum_proj, sum_proj]
  change aug _ (push (g • ·) x) = aug _ x
  suffices (aug _).comp (push (fun v : Vertex t ↦ g • v)) = aug _ from DFunLike.congr_fun this x
  apply on_atoms
  intro y
  rw [LinearMap.comp_apply, push_atom, aug_atom, aug_atom]

theorem sum_ends (x) : L.sum (L.ends x) = 0 := by
  obtain ⟨x, rfl⟩ := descend_surjective L.K x
  rw [ends_proj, sum_proj, aug_d₁]

theorem ends_sides (x) : L.ends (L.sides x) = 0 := by
  obtain ⟨x, rfl⟩ := descend_surjective L.K x
  rw [sides_proj, ends_proj, d₁_d₂, map_zero]

theorem fill (x) (h : L.sum x = 0) : ∃ z, L.ends z = x := by
  obtain ⟨x, rfl⟩ := descend_surjective L.K x
  rw [sum_proj] at h
  have : Infinite t.W := t.infinite
  obtain ⟨A⟩ := contraction t
  exact ⟨descend L.K (A.path x), by rw [ends_proj, A.endpoints, h, zero_smul, sub_zero]⟩

end Surface

end TopologyByExample.TriangleGroups.Dual.Twisted
