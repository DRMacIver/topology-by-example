/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductDomination
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.TinyBundle041
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Homology of a space which dominates its square

An infinite power of a nonempty space is homeomorphic to its own square.
Its homology in a positive degree is either zero or not finitely generated,
over any commutative ring. Over the rationals this rules out vanishing
Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.ProductDomination

open CategoryTheory Function

variable {X : Type*} [TopologicalSpace X] [Nonempty X]

section Self

variable {i : C(X × X, X)} {r : C(X, X × X)} (h : (r.comp i).Homotopic (.id _))

include h


private theorem connected_of_zero (R : Type) [CommRing R] [Nontrivial R]
    (hf : Module.Finite R (SingularHomology R X 0)) : PathConnectedSpace X := by
  have : Finite (ZerothHomotopy X) :=
    (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp R X))).resolve_left
        (not_subsingleton R)
  exact pathConnected i r h

/-- Degreewise finite generation forces acyclicity, without a bound on
the degrees in which homology may be nonzero. -/
theorem acyclic (hf : ∀ n, Module.Finite ℤ (SingularHomology ℤ X n)) : AcyclicSpace X :=
  ⟨connected_of_zero h ℤ (hf 0), fun n hn ↦ positive i r h ℤ hn (hf n)⟩

/-- A nonempty space which dominates its square and has finite rational
Betti numbers in every degree is rationally acyclic. -/
theorem rationallyAcyclic (hf : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n)) :
    RationallyAcyclicSpace X :=
  ⟨connected_of_zero h ℚ (hf 0), fun n hn ↦ positive i r h ℚ hn (hf n)⟩

/-- The Euler characteristic of a nonempty space dominating its square
cannot be zero. -/
theorem not_eulerZero : ¬EulerCharacteristicZeroSpace X := by
  intro he
  obtain ⟨_, _, hf, _⟩ := he.out
  have := rationallyAcyclic h hf
  exact CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero he

end Self


variable {J : Type*} [Infinite J]

omit [Nonempty X] in
/-- Splitting the coordinates of an infinite power gives a homeomorphism
with its square. -/
def square (J : Type*) [Infinite J] (X : Type*) [TopologicalSpace X] :
    (J → X) ≃ₜ (J → X) × (J → X) :=
  let e : J ⊕ J ≃ J := Classical.choice (by
    rw [← Cardinal.eq, ← Cardinal.add_def, Cardinal.add_mk_eq_self])
  (Homeomorph.piCongrLeft (Y := fun _ ↦ X) e).symm.trans
    Homeomorph.sumArrowHomeomorphProdArrow

omit [Nonempty X] in
private theorem square_retract :
    ((square J X).toContinuousMap.comp (square J X).symm.toContinuousMap).Homotopic
      (ContinuousMap.id _) :=
  (square J X).toHomotopyEquiv.right_inv

omit [Nonempty X] in
/-- A finitely generated positive homology module of an infinite power is zero. -/
theorem power_positive (R : Type) [CommRing R] {n : ℕ} (hn : 1 ≤ n)
    (hf : Module.Finite R (SingularHomology R (J → X) n)) :
    Subsingleton (SingularHomology R (J → X) n) := by
  cases isEmpty_or_nonempty X with
  | inl _ => exact isEmpty_singularHomology_subsingleton R n
  | inr _ => exact positive _ _ square_retract R hn hf

/-- A nonempty infinite power has finitely generated total integral homology
exactly when it is acyclic. -/
theorem power_fg_iff : FinitelyGeneratedHomologySpace (J → X) ↔ AcyclicSpace (J → X) :=
  ⟨fun hf ↦ acyclic square_retract hf.fg, fun _ ↦ CWComplexes.acyclic_finitelyGeneratedHomology⟩

/-- A nonempty infinite power does not have vanishing Euler characteristic. -/
theorem power_not_eulerZero : ¬EulerCharacteristicZeroSpace (J → X) :=
  not_eulerZero square_retract

omit [Nonempty X] in
/-- Vanishing Euler characteristic of an infinite power forces the factor to be empty. -/
theorem empty_of_power_eulerZero (h : EulerCharacteristicZeroSpace (J → X)) : IsEmpty X :=
  (isEmpty_or_nonempty X).resolve_right fun _ ↦ power_not_eulerZero h

omit [Nonempty X] in
/-- Finite generation of total homology forces an infinite power to be empty
or acyclic. -/
theorem empty_or_power_acyclic (h : FinitelyGeneratedHomologySpace (J → X)) :
    IsEmpty X ∨ AcyclicSpace (J → X) :=
  (isEmpty_or_nonempty X).imp_right fun hx ↦ @power_fg_iff X _ hx J _ |>.mp h

end TopologyByExample.ProductDomination
