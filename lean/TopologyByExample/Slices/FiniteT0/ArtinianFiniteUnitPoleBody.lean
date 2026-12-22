/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleMotion
import Mathlib.Tactic.FinCases

/-!
# Collecting invariants of finite suspensions

The fixed-point property of the quotient is immaterial to the thickened
space. Quantify over this coordinate to retain precisely the data
used in the fibre construction. The same tests also apply to sums.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set TopologicalSpace FastCap Moving IndependentProjection

/-- Invariants required from a dim-at-most-one quotient with neither
normality nor extremal disconnectedness. -/
structure Target where
  /-- The homotopy and homology properties. -/
  data : HomotopyValues
  /-- Whether there is a homotopy unit. -/
  unitSign : Bool
  /-- Connectedness. -/
  connected : Bool
  /-- Pointed contractions. -/
  pointed : Bool
  /-- Integer Euler characteristic. -/
  euler : ℤ

/-- The target data for a single connected component. -/
def Kind.target (k : Kind) : Target :=
  ⟨k.data, k.unitSign, true, k.pointed, k.euler⟩

/-- Adjoining another connected component. -/
def Target.sum (a b : Target) : Target :=
  ⟨FastSum.combine a.data b.data, a.unitSign || b.unitSign, false, false, a.euler + b.euler⟩

/-- Coordinates read by the construction, allowing either value in position 19. -/
def Target.row (t : Target) (fp : Bool) : Slices.Row 32 :=
  ![false, false, false, false, false, false, false, false, false, false, false, false,
    true, t.connected, false, false, false, false, false, fp, false, t.unitSign,
    t.data.simplyConnected, t.data.aspherical, t.data.abelianFundamentalGroup,
    t.data.finiteFundamentalGroup, t.data.torsionFreeFundamentalGroup, t.data.acyclic,
    t.data.rationallyAcyclic, t.data.torsionFreeHomology, t.data.trivialFirstHomology,
    decide (t.euler = 0)]

/-- Data used by either a single component or a sum. -/
structure Fits (X : Type) [TopologicalSpace X] (t : Target) : Prop where
  /-- Homotopy and homology. -/
  agrees : t.data.Agrees X
  /-- H-space structure. -/
  unit : AdmitsHSpaceStructure X ↔ t.unitSign = true
  /-- Connectedness. -/
  connected : PreconnectedSpace X ↔ t.connected = true
  /-- Pointed contractions. -/
  pointed : Contracts X ↔ t.pointed = true
  /-- Euler characteristic. -/
  euler : HasEuler X t.euler
  /-- Covering dimension. -/
  dim : DimAtMostOneSpace X
  /-- Failure of normality. -/
  normal : ¬ NormalSpace X
  /-- Failure of extremal disconnectedness. -/
  extremal : ¬ ExtremallyDisconnected X
  /-- Failure of semiregularity. -/
  semi : ¬ SemiregularSpace X

variable {X : Type} [PartialOrder X] [Finite X] {t : Target} {k : Kind}

/-- A prepared suspension has all the required tests. -/
theorem Ready.fits [Nonempty X] (h : Ready X k) : Fits (Suspension X) k.target := by
  have := Suspension.preconnectedSpace (V := X)
  have hf : Finite (Opens (Suspension X)) :=
    Finite.of_injective (fun U ↦ (U : Set (Suspension X))) SetLike.coe_injective
  refine ⟨h.data, ?_, iff_of_true inferInstance rfl, h.toSource.pointed, h.euler,
    Suspension.dimAtMostOneSpace, Suspension.not_normalSpace, h.not_extremal,
    Suspension.not_semiregularSpace⟩
  exact Iff.trans ⟨fun _ ↦ FiniteOpens.contractible hf, fun _ ↦ FiniteOpens.admitsHSpace hf⟩ h.unit

omit [PartialOrder X] in
/-- The same target data describe all choices of action on the quotient. -/
theorem Fits.body [TopologicalSpace X] [T0Space X] (h : Fits X t) :
    ∃ fp : Bool, Body X (t.row fp) t.pointed false := by
  classical
  have he : EulerCharacteristicZeroSpace X ↔ decide (t.euler = 0) = true := by
    rw [decide_eq_true_iff, ← hasEuler_zero_iff]
    exact ⟨h.euler.unique, fun hz ↦ hz ▸ h.euler⟩
  obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := negative h.normal h.extremal
  refine ⟨decide (FixedPointProperty X), ⟨decide (RigidSpace X),
    decide (AbelianHomeomorphismGroup X), decide (HomeomorphismFixedPointProperty X),
    ?_⟩, h.pointed⟩
  intro i
  fin_cases i
  exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
    iff_of_false n2 Bool.false_ne_true, iff_of_false n3 Bool.false_ne_true,
    iff_of_false n4 Bool.false_ne_true, iff_of_false n5 Bool.false_ne_true,
    decide_eq_true_iff.symm, decide_eq_true_iff.symm, iff_of_false h.normal Bool.false_ne_true,
    iff_of_false n9 Bool.false_ne_true, iff_of_false h.semi Bool.false_ne_true,
    iff_of_false h.extremal Bool.false_ne_true, iff_of_true h.dim rfl, h.connected,
    iff_of_false n14 Bool.false_ne_true, iff_of_false n15 Bool.false_ne_true,
    iff_of_false n16 Bool.false_ne_true, iff_of_false n17 Bool.false_ne_true,
    iff_of_false n18 Bool.false_ne_true, decide_eq_true_iff.symm, decide_eq_true_iff.symm,
    h.unit, h.agrees.simplyConnected, h.agrees.aspherical, h.agrees.abelianFundamentalGroup,
    h.agrees.finiteFundamentalGroup, h.agrees.torsionFreeFundamentalGroup, h.agrees.acyclic,
    h.agrees.rationallyAcyclic, h.agrees.torsionFreeHomology, h.agrees.trivialFirstHomology, he]


variable {Y : Type} [PartialOrder Y] [Finite Y] [TopologicalSpace X] [Topology.IsUpperSet X]
  [TopologicalSpace Y] [Topology.IsUpperSet Y] [Nonempty X] [Nonempty Y]

/-- Only the connectedness, homotopy signature and dimension of the right
summand are required. Its action and semiregularity are immaterial here. -/
theorem Fits.sum [PreconnectedSpace Y] (h : Fits X t) (g : Signature Y k)
    (hd : DimAtMostOneSpace Y) : Fits (X ⊕ Y) (t.sum k.target) := by
  have hk : AdmitsHSpaceStructure Y ↔ k.unitSign = true :=
    Iff.trans ⟨fun _ ↦ FiniteOpens.contractible FiniteOpens.of_finite,
      fun _ ↦ FiniteOpens.admitsHSpace FiniteOpens.of_finite⟩ g.unit
  have hn : ¬ PreconnectedSpace (X ⊕ Y) := not_preconnectedSpace_sum
  have hp : ¬ Contracts (X ⊕ Y) := by
    intro hc
    let z := Classical.arbitrary (X ⊕ Y)
    have : ContractibleSpace (X ⊕ Y) :=
      (contractible_iff_id_nullhomotopic _).mpr ⟨z, (hc z).homotopic⟩
    exact hn inferInstance
  exact ⟨FastSum.agrees_sum h.agrees g.data,
    by simp only [FastSum.hSpace_sum_iff, h.unit, hk, Target.sum, Kind.target, Bool.or_eq_true],
    iff_of_false hn Bool.false_ne_true, iff_of_false hp Bool.false_ne_true,
    h.euler.sum g.euler, dimAtMostOneSpace_sum_iff.mpr ⟨h.dim, hd⟩,
    fun l ↦ h.normal (normalSpace_sum_iff.mp l).1,
    fun l ↦ h.extremal (extremallyDisconnected_sum_iff.mp l).1,
    fun l ↦ h.semi (semiregularSpace_sum_iff.mp l).1⟩

end TopologyByExample.FinitePoset.Extended.Poles
