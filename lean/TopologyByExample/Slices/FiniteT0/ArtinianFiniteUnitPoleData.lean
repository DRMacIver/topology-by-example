/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitSuspension
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleCore
public import TopologyByExample.Slices.FiniteT0.FiniteT0FullUpperBoundEasy
import TopologyByExample.Theorems.DoubleAspherical
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Slices.FiniteT0.BundlePart12
import all TopologyByExample.Operators.TwoPoleTransfers
import all TopologyByExample.Theorems.BinaryHomology

/-!
# Homology tests on finite suspensions

For a connected equator with arbitrary Euler characteristic, adjoining
a discrete summand prescribes the first Betti number of the suspension.
Nonvanishing higher homology then excludes asphericity. With a discrete
equator instead, Whitehead's union theorem gives asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FinitePoset.Extended.Poles

open IndependentProjection FullUpperBoundEasy TwoPoleExtension
open CWComplexes hiding HasEuler

/-- The nine signs depend on the first Betti number and the tests
for asphericity, the two kinds of acyclicity and integral torsion. -/
def values (n : ℕ) (s a q t : Bool) : HomotopyValues :=
  ⟨decide (n = 0), s, decide (n ≤ 1), decide (n = 0), true, a, q, t, decide (n = 0)⟩

variable {X : Type} [TopologicalSpace X]

private theorem art [Finite X] : ArtinianSpace X :=
  inferInstanceAs (WellFoundedLT (Opens X))

/-- Collect the nine tests from invariants of the equator. -/
theorem agrees [Finite X] [Nonempty X] {n : ℕ} {s a q t : Bool}
    (hn : Module.finrank ℚ (SingularHomology ℚ X 0) = n + 1)
    (hs : AsphericalSpace (TwoPoleExtension X) ↔ s = true)
    (ha : AcyclicSpace X ↔ a = true) (hq : RationallyAcyclicSpace X ↔ q = true)
    (ht : TorsionFreeHomologySpace X ↔ t = true) :
    (values n s a q t).Agrees (TwoPoleExtension X) := by
  have := art (X := X)
  have := finite_zero X
  have hb := Nat.add_right_cancel ((betti X).trans hn)
  have hc : PathPreconnectedSpace X ↔ decide (n = 0) = true := by
    rw [path_iff, hb, decide_eq_true_iff]
  refine ⟨simplyConnectedSpace_iff.trans hc, hs, ?_, (finite_groups X).trans hc,
    iff_of_true (torsion_free X) rfl, acyclicSpace_iff.trans ha,
    rationallyAcyclicSpace_iff.trans hq, torsionFreeHomologySpace_iff.trans ht,
    trivialFirstHomologySpace_iff.trans hc⟩
  change AbelianFundamentalGroupSpace _ ↔ decide (n ≤ 1) = true
  rw [abelian_groups, hb, decide_eq_true_iff]

theorem finEuler (n : ℕ) : HasEuler (Fin n) n := by
  apply hasEuler_iff_over_rat.mpr
  simpa only [Nat.card_fin] using HasEulerOver.of_discrete (K := ℚ) (Z := Fin n)

theorem finRank (n : ℕ) : Module.finrank ℚ (SingularHomology ℚ (Fin n) 0) = n := by
  have := art (X := Fin n)
  have h : HasEuler (Fin n) (Module.finrank ℚ (SingularHomology ℚ (Fin n) 0)) :=
    hasEuler_iff_over_rat.mpr (HasEulerOver.of_zero_higher (finite_zero _) rfl
      fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton ℚ hn)
  exact_mod_cast h.unique (finEuler n)

theorem zeroRank [PathConnectedSpace X] : Module.finrank ℚ (SingularHomology ℚ X 0) = 1 := by
  rw [(pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_self]

theorem sumRank [PathConnectedSpace X] [Finite X] (n : ℕ) :
    Module.finrank ℚ (SingularHomology ℚ (X ⊕ Fin n) 0) = n + 1 := by
  have := art (X := X)
  have := art (X := Fin n)
  have := finite_zero X
  have := finite_zero (Fin n)
  rw [← (sumHomologyEquiv ℚ X (Fin n) 0).finrank_eq, Module.finrank_prod, zeroRank, finRank,
    add_comm]

private theorem injective {U : Set X} [FiniteFundamentalGroupSpace U]
    [TorsionFreeFundamentalGroupSpace U] : AsphericalUnion.PiOneInjective U := by
  apply AsphericalUnion.piOneInjective_of_injectiveProjection (ContinuousMap.id X)
  intro x
  have := fundamentalGroup_subsingleton_of_finite_of_torsionFree x
  exact Function.injective_of_subsingleton _

private theorem injective_patch (b : Bool) :
    AsphericalUnion.PiOneInjective (patchSet X b) := by
  have := contractible_patchSet (X := X) b
  have := simplyConnected_finiteFundamentalGroup (X := patchSet X b)
  have := simplyConnected_torsionFreeFundamentalGroup (X := patchSet X b)
  exact injective

theorem graph [Finite X] [DiscreteTopology X] [Nonempty X] :
    AsphericalSpace (TwoPoleExtension X) := by
  let U := patchSet X false
  let V := patchSet X true
  have : Finite (TwoPoleExtension X) := finite_iff.mpr inferInstance
  have : T0Space (TwoPoleExtension X) := t0Space_iff.mpr inferInstance
  have := paths X
  have : ContractibleSpace U := contractible_patchSet _
  have : ContractibleSpace V := contractible_patchSet _
  have : AsphericalSpace U := contractible_aspherical
  have : AsphericalSpace V := contractible_aspherical
  obtain ⟨ha, -, hf, ht, -, -⟩ := homotopyProperties_of_contractible_pathComponent
    (contractibleSpace_pathComponent_of_normalSpace (X := X))
  let e : ↥(U ∩ V : Set _) ≃ₜ X := overlapHomeo X
  have := (Homeomorph.asphericalSpace_iff e).mpr ha
  have := (Homeomorph.finiteFundamentalGroupSpace_iff e).mpr hf
  have := (Homeomorph.torsionFreeFundamentalGroupSpace_iff e).mpr ht
  exact AsphericalUnion.asphericalSpace_finite (isOpen_patchSet false) (isOpen_patchSet true)
    patchSet_cover (injective_patch _) (injective_patch _) injective

theorem finFree (n : ℕ) : TorsionFreeHomologySpace (Fin n) :=
  (homotopyProperties_of_contractible_pathComponent
    contractibleSpace_pathComponent_of_normalSpace).2.2.2.2.1

theorem nonGraph [Finite X] [PathConnectedSpace X] (h : ¬ AcyclicSpace X) (n : ℕ) :
    ¬ AsphericalSpace (TwoPoleExtension (X ⊕ Fin n)) := by
  intro ha
  have := art (X := X ⊕ Fin n)
  refine h ⟨inferInstance, ?_⟩
  rintro (_ | k) hk
  · omega
  exact ((sub_sum_iff ℤ _).mp (vanishing (X ⊕ Fin n) k)).1

theorem nonGraphOfConnected [Finite X] [PathConnectedSpace X] (h : ¬ AcyclicSpace X) :
    ¬ AsphericalSpace (TwoPoleExtension X) := by
  intro ha
  have := art (X := X)
  refine h ⟨inferInstance, ?_⟩
  rintro (_ | k) hk
  · omega
  exact vanishing _ k

end TopologyByExample.FinitePoset.Extended.Poles
