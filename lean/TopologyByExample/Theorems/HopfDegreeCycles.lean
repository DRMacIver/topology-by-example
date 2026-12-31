/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Theorems.SparseTwin012

/-!
# Vanishing homology maps and based loops

An integral cycle maps to a boundary if the map on homology vanishes.
In degree one this makes every image loop null when the fundamental group
of the target is abelian.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- If the induced map in a positive degree is zero, every cycle in that degree
maps to a boundary. -/
theorem mapCycle_mem_range_of_homologyMap_zero {R : Type} [CommRing R] {n : ℕ}
    (f : C(X, Y)) (h : singularHomologyMap R f (n + 1) = 0)
    (z : ConcreteChain R X (n + 1)) (hz : concreteBoundary R X n z = 0) :
    concreteMapChain R f (n + 1) z ∈ LinearMap.range (concreteBoundary R Y (n + 1)) := by
  let a : concreteZSucc R X n := ⟨z, hz⟩
  have he := (CWManifolds.singularHomologySuccEquivConcrete_map R f n a).symm
  have zero (x : SingularHomology R X (n + 1)) : singularHomologyMap R f (n + 1) x = 0 := by
    rw [h]
    rfl
  rw [zero, map_zero, ← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff,
    Submodule.coe_zero, sub_zero] at he
  exact he

variable [PathConnectedSpace Y] [AbelianFundamentalGroupSpace Y]

private theorem loop_eq_one_of_boundary {y : Y} (p : Path y y)
    (h : pathChain p ∈ LinearMap.range (concreteBoundary ℤ Y 1)) :
    FundamentalGroup.fromPath ⟦p⟧ = 1 := by
  apply (abelianFundamentalGroupMulEquivH1 y).injective
  rw [map_one]
  apply Multiplicative.toAdd.injective
  change (singularHomologyOneEquivConcreteH1 Y).symm
    (Submodule.Quotient.mk ⟨pathChain p, pathChain_mem_concreteZ1 p⟩) = 0
  apply (singularHomologyOneEquivConcreteH1 Y).injective
  rw [LinearEquiv.apply_symm_apply, map_zero, ← Submodule.Quotient.mk_zero,
    concreteH1_mk_eq_iff, Submodule.coe_zero, sub_zero]
  exact h

/-- A map to a path connected space with abelian fundamental group that
kills first homology also kills all based loops. -/
theorem genLoopMap_one_null_of_homologyMap_zero (f : C(X, Y))
    (h : singularHomologyMap ℤ f 1 = 0) {x : X} (p : GenLoop (Fin 1) X x) :
    GenLoop.Homotopic (genLoopMap f x p) GenLoop.const := by
  let γ := genLoopEquivOfUnique (Fin 1) p
  let δ := genLoopEquivOfUnique (Fin 1) (genLoopMap f x p)
  have hb := mapCycle_mem_range_of_homologyMap_zero (n := 0) f h (pathChain γ)
    (pathChain_mem_concreteZ1 γ)
  rw [pathChain, concreteMapChain_single] at hb
  have hδ : FundamentalGroup.fromPath ⟦δ⟧ = 1 := loop_eq_one_of_boundary δ hb
  have he : (⟦genLoopMap f x p⟧ : HomotopyGroup.Pi 1 Y (f x)) = ⟦GenLoop.const⟧ :=
    (HomotopyGroup.pi1EquivFundamentalGroup (x := f x)).injective hδ
  exact Quotient.exact he

end TopologyByExample.CWComplexes
