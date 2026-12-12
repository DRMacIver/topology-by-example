/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex.MulStruct
public import TopologyByExample.Theorems.HurewiczCubeSimplex

/-!
# Simplicial and topological homotopy groups

Let `X` be a topological space and `x₀ : X`. The pointed `n`-simplices of the singular simplicial
set of `X` (morphisms `Δ[n] ⟶ Sing X` that are constant on the boundary) are the maps of the
topological simplex to `X` that are constant on its boundary. If each of them is related, by an
`(n + 1)`-simplex in the sense of `SSet.PtSimplex.RelStruct`, to the constant simplex, then the
`n`-th homotopy group `π_n(X, x₀)` (defined with cubes) is trivial: every generalized loop
factors through a pointed simplex, and the relating simplex yields a null homotopy relative to
the boundary.

## Main results

* `TopologyByExample.PiComparison.ptSimplexOfMap`: a map of the simplex that is constant on the
  boundary, as a pointed simplex of the singular simplicial set.
* `TopologyByExample.PiComparison.subsingleton_homotopyGroup_of_relStruct`: if every pointed
  `(n + 1)`-simplex of `Sing X` is related to the constant one, then `π_{n+1}(X, x₀)` is trivial.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Convexity Simplicial Topology Topology.Homotopy unitInterval
open TopologyByExample.SingKan TopologyByExample.CubeSimplex

universe u

namespace TopologyByExample.PiComparison

variable {X : TopCat.{u}}

/-- The continuous map of the topological simplex corresponding to a singular simplex. -/
noncomputable def realize {m : ℕ} (f : Δ[m] ⟶ TopCat.toSSet.obj X) :
    C(StdSimplex ℝ (Fin (m + 1)), X) :=
  X.toSSetObjEquiv _ (SSet.yonedaEquiv f)

theorem realize_injective {m : ℕ} :
    Function.Injective (realize (X := X) (m := m)) := fun _ _ h ↦
  SSet.yonedaEquiv.injective ((X.toSSetObjEquiv _).injective h)

theorem realize_δ {m : ℕ} (f : Δ[m + 1] ⟶ TopCat.toSSet.obj X) (j : Fin (m + 2))
    (z : StdSimplex ℝ (Fin (m + 1))) :
    realize (SSet.stdSimplex.δ j ≫ f) z = realize f (face j z) := by
  simp only [realize, SSet.stdSimplex.yonedaEquiv_δ_comp, TopCat.toSSetObjEquiv_δ_apply]

theorem realize_const {m : ℕ} (x₀ : X) (z : StdSimplex ℝ (Fin (m + 1))) :
    realize (SSet.const (TopCat.toSSetObj₀Equiv.symm x₀) : Δ[m] ⟶ TopCat.toSSet.obj X) z =
      x₀ := by
  unfold realize
  rw [← SSet.comp_const (SSet.stdSimplex.map (SimplexCategory.const ⦋m⦌ ⦋0⦌ 0)),
    ← SSet.yonedaEquiv_symm_zero, ← SSet.yonedaEquiv_naturality]
  simp only [TopCat.toSSetObjEquiv_naturality_apply]
  rw [Equiv.apply_symm_apply, TopCat.toSSetObj₀Equiv_symm_apply]
  simp

theorem realize_symm {m : ℕ} (φ : C(StdSimplex ℝ (Fin (m + 1)), X)) :
    realize (SSet.yonedaEquiv.symm ((X.toSSetObjEquiv _).symm φ)) = φ := by
  simp [realize]

variable (x₀ : X)

/-- The base `0`-simplex of the singular simplicial set. -/
noncomputable abbrev basePt : (TopCat.toSSet.obj X) _⦋0⦌ := TopCat.toSSetObj₀Equiv.symm x₀

/-- A map of the simplex that is constant on its boundary, as a pointed simplex. -/
noncomputable def ptSimplexOfMap {n : ℕ} (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀) :
    (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀) where
  map := SSet.yonedaEquiv.symm ((X.toSSetObjEquiv _).symm φ)
  comm := by
    refine SSet.boundary.hom_ext fun j ↦ ?_
    simp only [SSet.boundary.ι_ι_assoc, SSet.comp_const, SSet.const_comp]
    apply realize_injective
    ext z
    rw [realize_δ, realize_symm, hφ]
    exact (realize_const x₀ z).symm

theorem realize_ptSimplexOfMap {n : ℕ} (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀) :
    realize (ptSimplexOfMap x₀ φ hφ).map = φ :=
  realize_symm φ

/-- If every pointed `(n + 1)`-simplex of the singular simplicial set is related to the constant
one, then every generalized `(n + 1)`-loop is null-homotopic relative to the boundary. -/
theorem homotopic_const_of_relStruct {n : ℕ} (i : Fin (n + 2))
    (h : ∀ s : (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀),
      Nonempty (s.RelStruct .const i))
    (γ : Ω^ (Fin (n + 1)) X x₀) : GenLoop.Homotopic γ GenLoop.const := by
  obtain ⟨φ, hφ, hφb⟩ := exists_factor γ
  have hφf : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀ :=
    fun j z ↦ hφb _ j (face_weights_self j z)
  obtain ⟨r⟩ := h (ptSimplexOfMap x₀ φ hφf)
  let τ := realize r.map
  have hτi : ∀ z, τ (face i.castSucc z) = φ z := fun z ↦ by
    rw [← realize_δ, r.δ_castSucc_map, realize_ptSimplexOfMap]
  have hτ : ∀ j, j ≠ i.castSucc → ∀ z, τ (face j z) = x₀ := by
    intro j hj z
    rw [← realize_δ]
    rcases lt_or_gt_of_ne hj with hj | hj
    · rw [r.δ_map_of_lt j hj, realize_const]
    · rcases eq_or_lt_of_le (Fin.castSucc_lt_iff_succ_le.mp hj) with hj | hj
      · subst hj
        rw [r.δ_succ_map]
        exact realize_const x₀ z
      · rw [r.δ_map_of_gt j hj, realize_const]
  exact homotopic_const γ φ hφ i τ hτi hτ

/-- If every pointed `(n + 1)`-simplex of the singular simplicial set is related to the constant
one, then the homotopy group `π_{n+1}(X, x₀)` is trivial. -/
theorem subsingleton_homotopyGroup_of_relStruct {n : ℕ} (i : Fin (n + 2))
    (h : ∀ s : (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀),
      Nonempty (s.RelStruct .const i)) :
    Subsingleton (HomotopyGroup.Pi (n + 1) X x₀) := by
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  exact (homotopic_const_of_relStruct x₀ i h p).trans
    (homotopic_const_of_relStruct x₀ i h q).symm

assert_standard_axioms subsingleton_homotopyGroup_of_relStruct

end TopologyByExample.PiComparison
