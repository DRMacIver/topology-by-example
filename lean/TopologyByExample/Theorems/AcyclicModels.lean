/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase

/-!
# Natural fillings on singular chains of a product

For fixed Y, a simplex of X × Y is the image of a simplex in Δⁿ × Y
under a map acting on the first factor. Thus a natural family of operators
can be lifted through the boundary by choosing fillings on the models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.AcyclicFactor

universe u

/-- The topological simplex of dimension n. -/
abbrev Simplex (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

/-- The first factor of a model, lifted to the universe of the spaces under study. -/
abbrev Model (n : ℕ) := ULift.{u} (Simplex n)

variable {X W Y : Type u} [TopologicalSpace X] [TopologicalSpace W] [TopologicalSpace Y]
  {R : Type} [CommRing R] {n m : ℕ}

/-- Pair a simplex with the identity on its domain. -/
def graph (s : C(Simplex n, Y)) : C(Simplex n, Model.{u} n × Y) :=
  Homeomorph.ulift.symm.toContinuousMap.prodMk s

/-- The map taking the universal first coordinate to the prescribed one. -/
def realize (s : C(Simplex n, X × Y)) : C(Model.{u} n, X) :=
  (ContinuousMap.fst.comp s).comp Homeomorph.ulift.toContinuousMap

/-- Act on the first factor, keeping the second factor fixed. -/
def over (Y : Type u) [TopologicalSpace Y] (f : C(X, W)) : C(X × Y, W × Y) :=
  f.prodMap (ContinuousMap.id Y)

/-- Linear operations on product chains, with arbitrary first factor. -/
abbrev Operator (R : Type) [CommRing R] (Y : Type u) [TopologicalSpace Y] (n m : ℕ) :=
  ∀ (X : Type u) [TopologicalSpace X],
    ConcreteChain R (X × Y) n →ₗ[R] ConcreteChain R (X × Y) m

/-- Naturality in the first factor. -/
def Natural (P : Operator R Y n m) : Prop :=
  ∀ {X W : Type u} [TopologicalSpace X] [TopologicalSpace W] (f : C(X, W)) z,
    P W (concreteMapChain R (over Y f) n z) = concreteMapChain R (over Y f) m (P X z)

theorem boundary_map (R : Type) [CommRing R] (f : C(X, W)) (n : ℕ)
    (z : ConcreteChain R X (n + 1)) :
    concreteBoundary R W n (concreteMapChain R f (n + 1) z) =
      concreteMapChain R f n (concreteBoundary R X n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain R f n) z

theorem map_map (R : Type) [CommRing R] (f : C(X, W)) (g : C(W, Y)) (n : ℕ)
    (z : ConcreteChain R X n) :
    concreteMapChain R g n (concreteMapChain R f n z) =
      concreteMapChain R (g.comp f) n z :=
  LinearMap.congr_fun (concreteMapChain_comp R g f n).symm z

/-- Fill a natural operation by choosing a chain for each model generator. -/
theorem lift (T : Operator R Y n n) (ht : Natural T)
    (fill : ∀ s : C(Simplex n, Y), ∃ c, concreteBoundary R (Model.{u} n × Y) n c =
      T (Model.{u} n) (Finsupp.single (graph s) 1)) :
    ∃ P : Operator R Y n (n + 1), Natural P ∧
      ∀ (X : Type u) [TopologicalSpace X] z, concreteBoundary R (X × Y) n (P X z) = T X z := by
  choose c hc using fill
  let P : Operator R Y n (n + 1) := fun _ _ ↦ Finsupp.lsum R fun s ↦
    LinearMap.smulRight (LinearMap.id (R := R) (M := R))
      (concreteMapChain R (over Y (realize s)) (n + 1) (c (ContinuousMap.snd.comp s)))
  have single {X : Type u} [TopologicalSpace X] (s : C(Simplex n, X × Y)) (r : R) :
      P X (Finsupp.single s r) =
        r • concreteMapChain R (over Y (realize s)) (n + 1) (c (ContinuousMap.snd.comp s)) := by
    simp only [P, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]
  refine ⟨P, ?_, ?_⟩
  · intro X W _ _ f z
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | single s r =>
      rw [concreteMapChain_single, single, single, map_smul, map_map]
      rfl
  · intro X _ z
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add _ _ ha hb => simp only [map_add, ha, hb]
    | single s r =>
      rw [single, map_smul, boundary_map, hc, ← ht, concreteMapChain_single,
        ← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
      rfl

end TopologyByExample.AcyclicFactor
