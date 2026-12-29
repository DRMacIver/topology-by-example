/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.OCAReduction
public import TopologyByExample.Forcing.Principles.SmallSplitting
public import TopologyByExample.Forcing.SubOstaszewski.Bridge
public import TopologyByExample.Forcing.TreeNormality.UnpredictableBridge
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.InternalForms.SplittingRule

/-!
# Interpreting stronger or differently formulated principles

The model witnesses for small splitting and sub-Ostaszewski spaces use sufficient
conditions. Only the forward implication is used for either one. For open colouring
we pass from Baire space to arbitrary separable metric spaces. For the prediction
principle we track the sign of the internal predicate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open Forcing

/-- The numerical bound on the splitting number supplies a cofinal family. -/
theorem splittingNumberSmall_imp_SL (h : SplittingNumberSmallIn (Set.univ : Set ZFSet.{0})) : SL :=
  let ⟨hc, hs⟩ := splittingNumberSmallIn_univ_iff.mp h
  SL_of_splittingNumber_lt hc hs

/-- The dense system suffices to construct a sub-Ostaszewski space. -/
theorem denseSystem_imp_SO (h : SubOstaszewski.ExistsDenseSystemIn (Set.univ : Set ZFSet.{0})) :
    ExistsSubOstaszewskiSpace :=
  (SubOstaszewski.existsDenseSystemIn_univ_iff.mp h).existsSubOstaszewskiSpace

/-- The axiom on Baire space suffices for the full open colouring axiom. -/
theorem oca_iff_OC : OCAIn (Set.univ : Set ZFSet.{0}) ↔ OC :=
  ocaIn_univ_iff.trans SetTheory.ocaBaire_iff_oca

/-- The internal predicate expresses the failure of the prediction principle. -/
theorem unpredictable_iff_not_UC :
    Forcing.CoherentNormality.UnpredictabilityPrincipleIn (Set.univ : Set ZFSet.{0}) ↔ ¬UC :=
  Forcing.CoherentNormality.unpredictabilityPrincipleIn_univ.trans not_not.symm

assert_standard_axioms splittingNumberSmall_imp_SL
assert_standard_axioms denseSystem_imp_SO
assert_standard_axioms oca_iff_OC
assert_standard_axioms unpredictable_iff_not_UC

end TopologyByExample.UniversePrinciple
