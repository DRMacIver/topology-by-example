/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Displaced supports and normal subgroups

If a homeomorphism in a normal subgroup moves a set off itself, the
commutator of any two homeomorphisms supported in the set belongs to
the subgroup. This also holds on every translate of that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set
open scoped commutatorElement

namespace TopologyByExample.Banach

variable {G : Type*} [Group G] {N : Subgroup G} [hN : N.Normal]

/-- A normal subgroup contains commutators with any of its elements. -/
theorem commutator_mem_of_right {b : G} (hb : b ∈ N) (a : G) : ⁅a, b⁆ ∈ N := by
  rw [commutatorElement_def]
  exact N.mul_mem (hN.conj_mem _ hb _) (N.inv_mem hb)

/-- Elements commuting with a fixed element modulo a normal subgroup are
closed under multiplication. -/
theorem commutator_mul_mem {a b c : G} (ha : ⁅a, c⁆ ∈ N) (hb : ⁅b, c⁆ ∈ N) :
    ⁅a * b, c⁆ ∈ N := by
  rw [commutatorElement_mul_left_eq_conj_mul]
  exact N.mul_mem (hN.conj_mem _ hb _) ha

namespace HomeomorphismGroup

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Transport of self-homeomorphisms under a change of coordinates. -/
def transport (e : X ≃ₜ Y) : (X ≃ₜ X) →* (Y ≃ₜ Y) where
  toFun h := e.symm.trans (h.trans e)
  map_one' := Homeomorph.ext fun _ ↦ by simp
  map_mul' a b := Homeomorph.ext fun _ ↦ by simp

/-- A homeomorphism is supported in a set if it fixes every point outside. -/
def SupportedIn (a : X ≃ₜ X) (U : Set X) : Prop :=
  ∀ x ∉ U, a x = x

variable {a b h : X ≃ₜ X} {U V : Set X}

/-- A supported homeomorphism preserves its support set. -/
theorem SupportedIn.mapsTo (ha : SupportedIn a U) : MapsTo a U U :=
  fun x hx ↦ of_not_not fun hax ↦ hax (by rw [a.injective (ha _ hax)]; exact hx)

/-- A supported homeomorphism has supported inverse. -/
theorem SupportedIn.inv (ha : SupportedIn a U) : SupportedIn a⁻¹ U := by
  intro x hx
  exact a.injective (by rw [Homeomorph.inv_apply, a.apply_symm_apply, ha x hx])

/-- Conjugation transports supports. -/
theorem SupportedIn.conj (ha : SupportedIn a U) (h : X ≃ₜ X) :
    SupportedIn (h * a * h⁻¹) (h '' U) := by
  intro x hx
  have h₀ : h.symm x ∉ U := fun hm ↦ hx ⟨_, hm, h.apply_symm_apply _⟩
  simp only [Homeomorph.mul_apply, Homeomorph.inv_apply, ha _ h₀, h.apply_symm_apply]

/-- Homeomorphisms supported on disjoint sets commute. -/
theorem SupportedIn.commute (ha : SupportedIn a U) (hb : SupportedIn b V)
    (hd : Disjoint U V) : Commute a b := by
  refine Homeomorph.ext fun x ↦ ?_
  change a (b x) = b (a x)
  by_cases hx : x ∈ U
  · rw [hb _ (disjoint_left.mp hd hx), hb _ (disjoint_left.mp hd (ha.mapsTo hx))]
  by_cases hy : x ∈ V
  · rw [ha _ (disjoint_right.mp hd (hb.mapsTo hy)), ha x hx]
  simp [ha x hx, hb x hy]

variable {M : Subgroup (X ≃ₜ X)} [hM : M.Normal]

/-- The double commutator argument for a displaced support. -/
theorem commutator_mem_of_displaced (hh : h ∈ M) (hd : Disjoint U (h '' U))
    (ha : SupportedIn a U) (hb : SupportedIn b U) : ⁅a, b⁆ ∈ M := by
  have he : ⁅h * a⁻¹ * h⁻¹, b⁆ = 1 := ((ha.inv.conj h).commute hb hd.symm).commutator_eq
  have hmem : ⁅⁅a, h⁆, b⁆ ∈ M := by
    rw [← commutatorElement_inv]
    exact M.inv_mem (commutator_mem_of_right (commutator_mem_of_right hh a) b)
  have hf : ⁅a, h⁆ = a * (h * a⁻¹ * h⁻¹) := by simp [commutatorElement_def, mul_assoc]
  rwa [hf, commutatorElement_mul_left_eq_conj_mul, he, mul_one, mul_inv_cancel, one_mul] at hmem

/-- Displacement persists on every translate of the same set. -/
theorem exists_displacement_image (hh : h ∈ M) (hd : Disjoint U (h '' U)) (g : X ≃ₜ X) :
    ∃ k ∈ M, Disjoint (g '' U) (k '' (g '' U)) := by
  refine ⟨g * h * g⁻¹, hM.conj_mem _ hh _, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx, rfl⟩ ⟨_, ⟨y, hy, rfl⟩, he⟩
  have he' : h y = x := by simpa using he
  exact disjoint_left.mp hd hx ⟨_, hy, he'⟩

end HomeomorphismGroup

end TopologyByExample.Banach
