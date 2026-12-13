/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.AsphericalAbelian
public import TopologyByExample.Slices.FiniteT0.AsphericalFree
public import TopologyByExample.Slices.FiniteT0.Exclusion
public import TopologyByExample.Slices.FiniteT0.Components
public import TopologyByExample.Slices.FiniteT0.DimensionRules
public import TopologyByExample.Slices.FiniteT0.HomologyBridge
public import TopologyByExample.Slices.FiniteT0.Homology
public import TopologyByExample.Slices.FiniteT0.Symmetry
public import TopologyByExample.Slices.FiniteT0.UpperBoundClauses
public import TopologyByExample.Slices.FiniteT0.VanKampenCover
public import TopologyByExample.Slices.FiniteT0.Aspherical.BouquetHomology
public import TopologyByExample.Slices.FiniteT0.Aspherical.TorusComparison

/-!
# Finite T₀ exclusion audit

Typed rules connect the topological proofs to the 32 study coordinates.
The JSON export is a projection of these proof-carrying definitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.FinitePoset

/-- The componentwise rational homology comparison used in the Euler obstruction. -/
def AsphericalAbelianEulerComparison : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X],
    AsphericalSpace X → AbelianFundamentalGroupSpace X → FiniteT0.RationalTorusBettiProfiles X

/-- The finite-space torus comparison needed for the Euler exclusion. -/
theorem asphericalAbelianEulerComparison : AsphericalAbelianEulerComparison.{u} := by
  intro X _ _ _ ha hab
  let : AsphericalSpace X := ha
  let : AbelianFundamentalGroupSpace X := hab
  exact FiniteT0.rationalTorusBettiProfiles_of_aspherical_abelian

private theorem locallyPathConnected (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    LocallyPathConnectedSpace X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  infer_instance

private theorem pathConnected (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X]
    (hc : PreconnectedSpace X) (hne : Nonempty X) : PathConnectedSpace X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : PathPreconnectedSpace X := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr hc
  let : Nonempty X := hne
  exact PathPreconnectedSpace.pathConnectedSpace

/-- The first-homology, connected H-space and symmetry rules with complete formal proofs. -/
def unconditionalRules : List (ExclusionRule.{u} True) :=
  [⟨"Abelian fundamental groups inherit torsion-freeness from integral homology",
      [(.abelianFundamentalGroup, true), (.torsionFreeHomology, true)],
      (.torsionFreeFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let := locallyPathConnected X
        let : AbelianFundamentalGroupSpace X := h (.abelianFundamentalGroup, true) (by simp)
        let : TorsionFreeHomologySpace X := h (.torsionFreeHomology, true) (by simp)
        exact FiniteT0.torsionFreeFundamentalGroup_of_abelian_of_torsionFreeHomology⟩,
    ⟨"Finite fundamental groups and torsion-free homology give trivial first homology",
      [(.finiteFundamentalGroup, true), (.torsionFreeHomology, true)],
      (.trivialFirstHomology, true), fun X _ _ _ _ h ↦ by
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        let : TorsionFreeHomologySpace X := h (.torsionFreeHomology, true) (by simp)
        exact FiniteT0.trivialFirstHomology_of_finiteFundamentalGroup_of_torsionFreeHomology⟩,
    ⟨"Abelian fundamental groups with trivial first homology are finite",
      [(.abelianFundamentalGroup, true), (.trivialFirstHomology, true)],
      (.finiteFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let := locallyPathConnected X
        let : AbelianFundamentalGroupSpace X := h (.abelianFundamentalGroup, true) (by simp)
        let : TrivialFirstHomologySpace X := h (.trivialFirstHomology, true) (by simp)
        exact FiniteT0.finiteFundamentalGroup_of_abelian_of_trivialFirstHomology⟩,
    ⟨"Abelian fundamental groups with trivial first homology are torsion-free",
      [(.abelianFundamentalGroup, true), (.trivialFirstHomology, true)],
      (.torsionFreeFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let := locallyPathConnected X
        let : AbelianFundamentalGroupSpace X := h (.abelianFundamentalGroup, true) (by simp)
        let : TrivialFirstHomologySpace X := h (.trivialFirstHomology, true) (by simp)
        exact FiniteT0.torsionFreeFundamentalGroup_of_abelian_of_trivialFirstHomology⟩,
    ⟨"Trivial H1 makes a connected space with abelian fundamental group simply connected",
      [(.empty, false), (.connected, true), (.abelianFundamentalGroup, true),
        (.trivialFirstHomology, true)],
      (.simplyConnected, true), fun X _ _ _ _ h ↦ by
        have hne : ¬ IsEmpty X := h (.empty, false) (by simp)
        let := pathConnected X (h (.connected, true) (by simp)) (not_isEmpty_iff.mp hne)
        let : AbelianFundamentalGroupSpace X := h (.abelianFundamentalGroup, true) (by simp)
        let : TrivialFirstHomologySpace X := h (.trivialFirstHomology, true) (by simp)
        exact pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected⟩,
    ⟨"Rational acyclicity makes abelian fundamental groups finite",
      [(.rationallyAcyclic, true), (.abelianFundamentalGroup, true)],
      (.finiteFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let : RationallyAcyclicSpace X := h (.rationallyAcyclic, true) (by simp)
        let : AbelianFundamentalGroupSpace X := h (.abelianFundamentalGroup, true) (by simp)
        exact FiniteT0.finiteFundamentalGroup_of_rationallyAcyclic_of_abelian⟩,
    ⟨"Stong: connected finite H-spaces are acyclic",
      [(.connected, true), (.hSpace, true)], (.acyclic, true), fun X _ _ _ _ h ↦ by
        let : PreconnectedSpace X := h (.connected, true) (by simp)
        let : ContractibleSpace X := FiniteT0.contractibleSpace_of_admitsHSpaceStructure
          (h (.hSpace, true) (by simp))
        exact CWComplexes.contractible_acyclic⟩,
    ⟨"Completely normal semiregular spaces with abelian homeomorphism groups and a \
      fixed-point-free homeomorphism are discrete",
      [(.completelyNormal, true), (.semiregular, true), (.abelianHomeomorphismGroup, true),
        (.homeomorphismFixedPointProperty, false)],
      (.discrete, true), fun X _ _ _ _ h ↦ by
        let : CompletelyNormalSpace X := h (.completelyNormal, true) (by simp)
        let : SemiregularSpace X := h (.semiregular, true) (by simp)
        let : AbelianHomeomorphismGroup X := h (.abelianHomeomorphismGroup, true) (by simp)
        exact discreteTopology_of_not_homeomorphismFixedPointProperty X
          (h (.homeomorphismFixedPointProperty, false) (by simp))⟩]

/-- The covering-dimension rules with the double-overlap comparison discharged. -/
def provedDimensionRules : List (ExclusionRule.{u} True) :=
  dimensionRules.map fun rule ↦ rule.discharge doubleOverlapCoverFreeFundamentalGroup

/-- The homology deductions from the aspherical graph comparison. -/
def graphRules : List (ExclusionRule.{u} AsphericalFreeComparison.{u}) :=
  [⟨"An aspherical space with a double-overlap contractible cover has torsion-free homology",
      [(.dimAtMostOne, true), (.aspherical, true)],
      (.torsionFreeHomology, true), fun X _ _ _ input h ↦ by
        let : DimAtMostOneSpace X := h (.dimAtMostOne, true) (by simp)
        exact torsionFreeHomology_of_aspherical_free input (h (.aspherical, true) (by simp))
          (dimAtMostOneSpace_freeFundamentalGroup doubleOverlapCoverFreeFundamentalGroup)⟩,
    ⟨"Aspherical connected spaces with free nonabelian pi1 have nonzero Euler characteristic",
      [(.dimAtMostOne, true), (.aspherical, true), (.connected, true),
        (.abelianFundamentalGroup, false)], (.eulerCharacteristicZero, false),
      fun X _ _ _ input h ↦ by
        let : DimAtMostOneSpace X := h (.dimAtMostOne, true) (by simp)
        exact not_eulerZero_of_aspherical_free_nonabelian input (h (.aspherical, true) (by simp))
          (dimAtMostOneSpace_freeFundamentalGroup doubleOverlapCoverFreeFundamentalGroup)
          (h (.connected, true) (by simp)) (h (.abelianFundamentalGroup, false) (by simp))⟩]

/-- The acyclicity exclusion for simply connected aspherical spaces. -/
def whiteheadRules : List (ExclusionRule.{u} True) :=
  [⟨"Simply connected aspherical spaces are acyclic",
      [(.simplyConnected, true), (.aspherical, true)], (.acyclic, true),
      fun X _ _ _ _ h ↦ by
        let : SimplyConnectedSpace X := h (.simplyConnected, true) (by simp)
        exact TopologyByExample.acyclic_of_simplyConnected_aspherical
          (h (.aspherical, true) (by simp))⟩]

/-- The Euler exclusion needing the componentwise homology comparison. -/
def eulerRules : List (ExclusionRule.{u} AsphericalAbelianEulerComparison.{u}) :=
  [⟨"Aspherical H-spaces with abelian fundamental groups have nonzero Euler characteristic",
      [(.aspherical, true), (.abelianFundamentalGroup, true), (.hSpace, true)],
      (.eulerCharacteristicZero, false), fun X _ _ _ input h ↦
        FiniteT0.not_eulerCharacteristicZeroSpace_of_torusBettiProfiles
          (input X (h (.aspherical, true) (by simp)) (h (.abelianFundamentalGroup, true) (by simp)))
          (h (.hSpace, true) (by simp))⟩]

/-- The Lefschetz fixed-point theorem for finite posets, read through the comparison of the
singular rational homology of a finite T₀ space with that of its order complex. -/
def lefschetzRules : List (ExclusionRule.{u} True) :=
  [⟨"Lefschetz: rationally acyclic finite spaces have the fixed-point property",
      [(.rationallyAcyclic, true)], (.fixedPointProperty, true), fun X _ _ _ _ h ↦ by
        let : RationallyAcyclicSpace X := h (.rationallyAcyclic, true) (by simp)
        exact FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace X⟩]

assert_standard_axioms unconditionalRules
assert_standard_axioms lefschetzRules
assert_standard_axioms provedDimensionRules
assert_standard_axioms graphRules
assert_standard_axioms whiteheadRules
assert_standard_axioms eulerRules

/-- Every additional exclusion in the finite T₀ audit holds unconditionally. -/
def provedRules : List (ExclusionRule.{u} True) :=
  unconditionalRules ++ provedDimensionRules ++ whiteheadRules ++ lefschetzRules ++
    graphRules.map (fun rule ↦ rule.discharge asphericalFreeComparison) ++
    eulerRules.map (fun rule ↦ rule.discharge asphericalAbelianEulerComparison)

assert_standard_axioms provedRules

/-- A valid clause over the 23 projected coordinates, read as an exclusion rule: when every
literal after the first fails, the first holds. -/
def ofValidClause : (cl : List (Slices.Sparse.Literal 23)) → ClauseValid cl → ExclusionRule.{0} True
  | [], h => absurd (h Empty) (by simp)
  | l :: rest, h =>
    ⟨"Projected finite-space clause of the upper bound",
      rest.map fun m ↦ (projected m.1, !m.2), (projected l.1, l.2), fun X _ _ _ _ hp ↦ by
        obtain ⟨m, hm, hmX⟩ := h X
        rcases List.mem_cons.mp hm with rfl | hm
        · unfold LitHolds at hmX
          unfold Literal.holds
          cases hb : m.2 <;> simp_all
        · have := hp _ (List.mem_map_of_mem hm)
          unfold LitHolds at hmX
          unfold Literal.holds at this
          cases hb : m.2 <;> simp_all⟩

/-- The 52 clauses of the projected upper bound (`UpperBound.upperClauses_valid`), as exclusion
rules over all 32 coordinates. -/
def projectedClauseRules : List (ExclusionRule.{0} True) :=
  UpperBound.upperClauses.attach.map fun cl ↦
    ofValidClause cl.val (UpperBound.upperClauses_valid cl.val cl.property)

assert_standard_axioms projectedClauseRules

/-- Serialize rules that share the stated theorem dependencies. -/
def exportGroup {input : Prop} (names : List String)
    (rules : List (ExclusionRule input)) : Lean.Json :=
  Lean.Json.mkObj [("inputs", Lean.toJson names),
    ("rules", Lean.toJson (rules.map ExclusionRule.toJson))]

/-- The proof-bearing rule groups, serialized for SAT enumeration. -/
def auditExport : Lean.Json :=
  Lean.Json.mkObj [("format", Lean.toJson ("finite-t0-lean-clauses-v1" : String)),
    ("groups", Lean.toJson [
      exportGroup [] (provedRules.{0} ++ projectedClauseRules)])]

end TopologyByExample.FinitePoset
