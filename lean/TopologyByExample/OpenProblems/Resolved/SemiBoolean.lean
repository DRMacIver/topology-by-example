/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.Algebra.Group.MinimalAxioms

/-!
# Semidirect products of a Cantor cube and a permutation group

Let a group `H` act on a set `X`. The type `Semi X H` is the semidirect product of the group of all
functions from `X` to the group with two elements and `H`. If `H` is a topological group and all
stabilizers of points are open then the product topology is a group topology.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.SemiBoolean

/-- The semidirect product of the group of functions from `X` to the group with two elements and
the group `H`. -/
@[ext]
structure Semi (X H : Type) where
  /-- The function. -/
  a : X → ZMod 2
  /-- The element of the group. -/
  h : H

variable {X H : Type}

section Group

variable [Group H]

instance : One (Semi X H) := ⟨⟨0, 1⟩⟩

@[simp]
theorem one_a (x : X) : (1 : Semi X H).a x = 0 := rfl

@[simp]
theorem one_h : (1 : Semi X H).h = 1 := rfl

variable [MulAction H X]

instance : Mul (Semi X H) := ⟨fun p q ↦ ⟨fun x ↦ p.a x + q.a (p.h⁻¹ • x), p.h * q.h⟩⟩

instance : Inv (Semi X H) := ⟨fun p ↦ ⟨fun x ↦ -p.a (p.h • x), p.h⁻¹⟩⟩

@[simp]
theorem mul_a (p q : Semi X H) (x : X) : (p * q).a x = p.a x + q.a (p.h⁻¹ • x) := rfl

@[simp]
theorem mul_h (p q : Semi X H) : (p * q).h = p.h * q.h := rfl

@[simp]
theorem inv_a (p : Semi X H) (x : X) : p⁻¹.a x = -p.a (p.h • x) := rfl

@[simp]
theorem inv_h (p : Semi X H) : p⁻¹.h = p.h⁻¹ := rfl

instance : Group (Semi X H) := Group.ofLeftAxioms
  (fun p q r ↦ Semi.ext (funext fun x ↦ by simp [mul_smul, add_assoc]) (mul_assoc _ _ _))
  (fun p ↦ Semi.ext (funext fun x ↦ by simp) (one_mul _))
  (fun p ↦ Semi.ext (funext fun x ↦ by simp) (inv_mul_cancel _))

/-- The projection to the group. -/
def proj : Semi X H →* H where
  toFun := Semi.h
  map_one' := rfl
  map_mul' _ _ := rfl

theorem commutator_eq (q : Semi X H) (b : X → ZMod 2) :
    q * ⟨b, 1⟩ * q⁻¹ * (⟨b, 1⟩ : Semi X H)⁻¹ = ⟨fun x ↦ b (q.h⁻¹ • x) - b x, 1⟩ := by
  ext x
  · simp [sub_eq_add_neg]
  · simp

end Group

section Topology

variable [TopologicalSpace H]

instance : TopologicalSpace (Semi X H) :=
  TopologicalSpace.induced (fun p ↦ (p.a, p.h)) inferInstance

/-- The space is the product of the two factors. -/
def homeo : Semi X H ≃ₜ (X → ZMod 2) × H where
  toFun p := (p.a, p.h)
  invFun p := ⟨p.1, p.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.2 continuous_id

theorem continuous_a : Continuous (Semi.a : Semi X H → X → ZMod 2) :=
  continuous_fst.comp homeo.continuous

theorem continuous_h : Continuous (Semi.h : Semi X H → H) := continuous_snd.comp homeo.continuous

theorem continuous_mk {Z : Type*} [TopologicalSpace Z] {f : Z → Semi X H}
    (h1 : ∀ x, Continuous fun z ↦ (f z).a x) (h2 : Continuous fun z ↦ (f z).h) : Continuous f :=
  homeo.isInducing.continuous_iff.2 ((continuous_pi h1).prodMk h2)

instance [T2Space H] : T2Space (Semi X H) := homeo.symm.t2Space

instance [LocallyCompactSpace H] : LocallyCompactSpace (Semi X H) :=
  homeo.isClosedEmbedding.locallyCompactSpace

variable [Group H] [IsTopologicalGroup H] [MulAction H X]

theorem continuous_eval (ho : ∀ x : X, ∀ᶠ h in 𝓝 (1 : H), h • x = x) (x : X) :
    Continuous fun p : (X → ZMod 2) × H ↦ p.1 (p.2 • x) := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  have h1 : Tendsto (fun q : (X → ZMod 2) × H ↦ p.2⁻¹ * q.2) (𝓝 p) (𝓝 1) := by
    have h2 : Continuous fun q : (X → ZMod 2) × H ↦ p.2⁻¹ * q.2 := by fun_prop
    simpa using h2.tendsto p
  have h3 : (fun q : (X → ZMod 2) × H ↦ q.1 (q.2 • x)) =ᶠ[𝓝 p] fun q ↦ q.1 (p.2 • x) := by
    filter_upwards [h1.eventually (ho x)] with q hq
    rw [mul_smul, inv_smul_eq_iff] at hq
    rw [hq]
  exact ((continuous_apply (p.2 • x)).comp continuous_fst).continuousAt.congr h3.symm

theorem isTopologicalGroup (ho : ∀ x : X, ∀ᶠ h in 𝓝 (1 : H), h • x = x) :
    IsTopologicalGroup (Semi X H) where
  continuous_mul := by
    refine continuous_mk (fun x ↦ ?_) ?_
    · have h1 : Continuous fun p : Semi X H × Semi X H ↦ (p.2.a, p.1.h⁻¹) :=
        (continuous_a.comp continuous_snd).prodMk (continuous_h.comp continuous_fst).inv
      exact ((continuous_apply x).comp (continuous_a.comp continuous_fst)).add
        ((continuous_eval ho x).comp h1)
    · exact (continuous_h.comp continuous_fst).mul (continuous_h.comp continuous_snd)
  continuous_inv := by
    refine continuous_mk (fun x ↦ ?_) continuous_h.inv
    exact ((continuous_eval ho x).comp (continuous_a.prodMk continuous_h)).neg

end Topology

end TopologyByExample.OpenProblems.Resolved.SemiBoolean
