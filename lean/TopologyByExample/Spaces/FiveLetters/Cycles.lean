/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth
public import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# The class of an integral one-cycle

Use the cycle projection for singular chains to identify the concrete
quotient by boundaries in degree one with singular homology. Under this
identification the class of a loop is natural in the target space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.FiveLetters

open CWComplexes.Hopf Splitting

attribute [local instance] Kunneth.integral

universe u

variable (X : Type u) [TopologicalSpace X]

/-- Regard a concrete one-cycle as a cycle of the singular chain complex. -/
def includeCycle : concreteZ1 X →ₗ[ℤ] Z X 1 where
  toFun z := ⟨z.val, (cycle X 0 z.val).mpr z.property⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem cycle_kernel (z : concreteZ1 X) :
    q X 1 (includeCycle X z) = 0 ↔ (Submodule.Quotient.mk z : ConcreteH1 X) = 0 := by
  rw [boundary, ← Submodule.Quotient.mk_zero, concreteH1_mk_eq_iff, Submodule.coe_zero, sub_zero]
  rfl

/-- Passage to singular homology via representative cycles. -/
def classHom : ConcreteH1 X →ₗ[ℤ] SingularHomology ℤ X 1 :=
  Submodule.liftQ (concreteB1 X) ((q X 1).comp (includeCycle X)) fun z hz ↦
    (cycle_kernel X z).mpr (Submodule.Quotient.mk_eq_zero _ |>.mpr hz)

theorem classHom_bijective : Bijective (classHom X) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro z
    exact Submodule.Quotient.induction_on _ z fun u ↦ (cycle_kernel X u).mp
  intro z
  obtain ⟨u, rfl⟩ := onto X 1 z
  let v : concreteZ1 X := ⟨u.val, (cycle X 0 u.val).mp u.property⟩
  exact ⟨Submodule.Quotient.mk v, rfl⟩

/-- The quotient of integral one-cycles by boundaries, identified by the cycle map. -/
def classEquiv : ConcreteH1 X ≃ₗ[ℤ] SingularHomology ℤ X 1 :=
  LinearEquiv.ofBijective (classHom X) (classHom_bijective X)

variable {X} {Y : Type u} [TopologicalSpace Y] {x : X}

/-- The homology class of a based loop. -/
def loopClass (p : Path x x) : SingularHomology ℤ X 1 :=
  classEquiv X (Submodule.Quotient.mk ⟨pathChain p, pathChain_mem_concreteZ1 p⟩)

theorem loopClass_map (f : C(X, Y)) (p : Path x x) :
    loopClass (p.map f.continuous) = singularHomologyMap ℤ f 1 (loopClass p) := by
  let u := includeCycle X ⟨pathChain p, pathChain_mem_concreteZ1 p⟩
  let v := includeCycle Y ⟨pathChain (p.map f.continuous), pathChain_mem_concreteZ1 _⟩
  obtain ⟨w, hw, he⟩ := map_cycle X f 1 u
  have hv : w = v := by
    apply Subtype.ext
    rw [hw]
    exact concreteMapChain_single ℤ f 1 (pathToSimplex p) 1
  rw [hv] at he
  exact he

end TopologyByExample.FiveLetters
