/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AcyclicModels
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SparseTwin032

/-!
# Moving a cycle into a section of a projection

On X × Y, fix a point of Y and replace the second coordinate by that point.
When Y is acyclic this operation changes each cycle by a boundary. In each
degree choose fillings on the product of a simplex with Y, correcting the
boundary by the natural operator obtained in the preceding degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.AcyclicFactor

universe u

variable {R : Type} [CommRing R] {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The section of the first projection with constant second coordinate. -/
def incl (X : Type u) [TopologicalSpace X] (y : Y) : C(X, X × Y) :=
  (ContinuousMap.id X).prodMk (ContinuousMap.const X y)

/-- The difference between the identity and projection onto the section. -/
def difference (R : Type) [CommRing R] (y : Y) (n : ℕ) : Operator R Y n n :=
  fun X _ ↦ LinearMap.id - concreteMapChain R ((incl X y).comp ContinuousMap.fst) n

private theorem difference_natural (R : Type) [CommRing R] (y : Y) (n : ℕ) :
    Natural (difference R y n) := by
  intro X W _ _ f z
  simp only [difference, LinearMap.sub_apply, LinearMap.id_apply, map_sub, map_map]
  rfl

private theorem boundary_difference (y : Y) (n : ℕ) (z : ConcreteChain R (X × Y) (n + 1)) :
    concreteBoundary R (X × Y) n (difference R y (n + 1) X z) =
      difference R y n X (concreteBoundary R (X × Y) n z) := by
  simp only [difference, LinearMap.sub_apply, LinearMap.id_apply, map_sub, boundary_map]

/-- Every chain of degree zero is a cycle. In higher degrees use the boundary operator. -/
def Cycle : ∀ n, ConcreteChain R X n → Prop
  | 0, _ => True
  | n + 1, z => concreteBoundary R X n z = 0

private theorem boundary_cycle (n : ℕ) (z : ConcreteChain R X (n + 1)) :
    Cycle n (concreteBoundary R X n z) := by
  cases n with
  | zero => trivial
  | succ m => exact LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X m) z

private theorem vertices [PathConnectedSpace X] (s t : C(Simplex 0, X)) :
    ∃ c, concreteBoundary R X 0 c = Finsupp.single s 1 - Finsupp.single t 1 := by
  obtain ⟨p⟩ := PathConnectedSpace.joined (t (.single 0)) (s (.single 0))
  refine ⟨Finsupp.single (pathToSimplex p) 1, ?_⟩
  have h0 : (pathToSimplex p).comp (stdFaceMap (0 : Fin 2)) = s := by
    ext a
    have ha : a = .single 0 := Subsingleton.elim a _
    subst a
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  have h1 : (pathToSimplex p).comp (stdFaceMap (1 : Fin 2)) = t := by
    ext a
    have ha : a = .single 0 := Subsingleton.elim a _
    subst a
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  rw [concreteBoundary_single, Fin.sum_univ_two]
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul,
    sub_eq_add_neg]

private theorem model_contractible (n : ℕ) : ContractibleSpace (Model.{u} n) :=
  Homeomorph.ulift.contractibleSpace_iff.mpr inferInstance

private theorem model_vanish (h : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R Y n))
    (n : ℕ) : Subsingleton (SingularHomology R (Model.{u} (n + 1) × Y) (n + 1)) := by
  have := model_contractible.{u} (n + 1)
  have := h (n + 1) (Nat.succ_pos _)
  let e : ContinuousMap.HomotopyEquiv (Model.{u} (n + 1) × Y) Y :=
    (Homeomorph.prodComm _ _).toHomotopyEquiv.trans CWComplexes.prodHomotopyEquivOfContractibleRight
  exact (homotopyEquivSingularHomologyEquiv R e (n + 1)).toEquiv.subsingleton

/-- The difference on cycles is the boundary of an operator natural in the first factor. -/
theorem correction [PathConnectedSpace Y] (y : Y)
    (h : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R Y n)) (n : ℕ) :
    ∃ P : Operator R Y n (n + 1), Natural P ∧
      ∀ (X : Type u) [TopologicalSpace X] z, Cycle n z →
        concreteBoundary R (X × Y) n (P X z) = difference R y n X z := by
  induction n with
  | zero =>
    have fill (s : C(Simplex 0, Y)) :
        ∃ c, concreteBoundary R (Model.{u} 0 × Y) 0 c =
          difference R y 0 (Model.{u} 0) (Finsupp.single (graph s) 1) := by
      have := model_contractible.{u} 0
      simp only [difference, LinearMap.sub_apply, LinearMap.id_apply, concreteMapChain_single]
      exact vertices _ _
    obtain ⟨P, hP, he⟩ := lift _ (difference_natural R y 0) fill
    exact ⟨P, hP, fun X _ z _ ↦ he X z⟩
  | succ n ih =>
    obtain ⟨P, hP, he⟩ := ih
    let T : Operator R Y (n + 1) (n + 1) := fun X _ ↦
      difference R y (n + 1) X - (P X).comp (concreteBoundary R (X × Y) n)
    have ht : Natural T := by
      intro X W _ _ f z
      simp only [T, LinearMap.sub_apply, LinearMap.comp_apply, difference_natural R y (n + 1) f,
        boundary_map, hP f, map_sub]
    have fill (s : C(Simplex (n + 1), Y)) :
        ∃ c, concreteBoundary R (Model.{u} (n + 1) × Y) (n + 1) c =
          T (Model.{u} (n + 1)) (Finsupp.single (graph s) 1) := by
      have := model_vanish h n
      apply CWComplexes.concrete_boundary_exists
      dsimp only [T, LinearMap.sub_apply, LinearMap.comp_apply]
      rw [map_sub, boundary_difference, he _ _ (boundary_cycle _ _), sub_self]
    obtain ⟨Q, hQ, hq⟩ := lift T ht fill
    refine ⟨Q, hQ, fun X _ z hz ↦ ?_⟩
    change concreteBoundary R (X × Y) n z = 0 at hz
    rw [hq]
    simp only [T, LinearMap.sub_apply, LinearMap.comp_apply, hz, map_zero, sub_zero]

end TopologyByExample.AcyclicFactor
