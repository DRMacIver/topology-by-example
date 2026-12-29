/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Euler

/-!
# Connected square complexes and their end kernels

A function with zero edge differences is constant on a connected
complex. Dually, a face weight pairing trivially with every edge
is constant if faces connect across edges. Such a weight vanishes
in the presence of a boundary edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Squares

open Module LinearMap

variable {V E F : Type*}

open Classical in
/-- The elementary function supported at a single entry. -/
def single {ι : Type*} (x : ι) : ι → Bit := fun y ↦ if y = x then 1 else 0

@[simp] theorem single_self (x : V) : single x x = 1 := by simp only [single, ↓reduceIte]

theorem single_other {x y : V} (h : y ≠ x) : single x y = 0 := by simp only [single, h, ↓reduceIte]

theorem sum_single [Fintype V] (x : V) : ∑ y, single x y = 1 := by
  classical
  simp [single]

theorem span_single [Fintype V] (p : V → Bit) : p = ∑ x, p x • single x := by
  ext y
  classical
  simp [Finset.sum_apply, single]

theorem dual_ext [Finite V] {φ : Module.Dual Bit (V → Bit)}
    (h : ∀ x, φ (single x) = 0) : φ = 0 := by
  let := Fintype.ofFinite V
  ext p
  change φ p = 0
  rw [span_single p]
  simp only [map_sum, map_smul, h, smul_zero, Finset.sum_const_zero]

/-- An additive edge operator with constants as its kernel. -/
structure Connected (d : (V → Bit) →ₗ[Bit] (E → Bit)) : Prop where
  one : d (fun _ ↦ 1) = 0
  common : ∀ p, d p = 0 → ∀ x y, p x = p y

theorem Connected.vertices [Nonempty V] {d : (V → Bit) →ₗ[Bit] (E → Bit)} (h : Connected d) :
    finrank Bit (ker d) = 1 := by
  let x : V := Classical.arbitrary V
  apply one_dimensional _ (LinearMap.proj x)
  · intro p hp he
    exact funext fun y ↦ (h.common p hp y x).trans he
  exact ⟨fun _ ↦ 1, h.one, one_ne_zero⟩

/-- Face weights satisfying the dual equations are constant. -/
def Common (g : (E → Bit) →ₗ[Bit] (F → Bit)) : Prop :=
  ∀ φ : Module.Dual Bit (F → Bit), φ ∈ ker g.dualMap →
    ∀ x y, φ (single x) = φ (single y)

variable {g : (E → Bit) →ₗ[Bit] (F → Bit)}

theorem Common.with_boundary [Finite F] (h : Common g) {x : F} {y : E}
    (he : g (single y) = single x) :
    finrank Bit (ker g.dualMap) = 0 := by
  suffices ker g.dualMap = ⊥ by rw [this, finrank_bot]
  rw [eq_bot_iff]
  intro φ hp
  apply dual_ext
  intro t
  rw [h φ hp t x, ← he]
  exact DFunLike.congr_fun (show g.dualMap φ = 0 from hp) _

/-- Every edge has two incident faces. -/
def Two (g : (E → Bit) →ₗ[Bit] (F → Bit)) : Prop :=
  ∀ e, ∃ x y, g (single e) = single x + single y

theorem Common.closed [Finite E] [Finite F] [Nonempty F] (h : Common g) (ht : Two g) :
    finrank Bit (ker g.dualMap) = 1 := by
  let := Fintype.ofFinite F
  let x : F := Classical.arbitrary F
  let a : Module.Dual Bit (Module.Dual Bit (F → Bit)) :=
    Module.Dual.eval Bit (F → Bit) (single x)
  apply one_dimensional _ a
  · intro φ hp he
    exact dual_ext fun y ↦ (h φ hp y x).trans he
  let σ : Module.Dual Bit (F → Bit) := ∑ y, LinearMap.proj y
  have hs (w) : σ w = ∑ y, w y := by simp only [σ, LinearMap.sum_apply, LinearMap.proj_apply]
  refine ⟨σ, ?_, show σ (single x) ≠ 0 by rw [hs, sum_single]; exact one_ne_zero⟩
  apply dual_ext
  intro e
  obtain ⟨y, z, he⟩ := ht e
  change σ (g (single e)) = 0
  rw [he, map_add, hs, hs, sum_single, sum_single, bit_double]

end TopologyByExample.FixedPointIndex.Cubical.Squares
