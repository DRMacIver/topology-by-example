/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Productivity
public import TopologyByExample.Forcing.Internal.Reals.Collapse
public import TopologyByExample.Forcing.Internal.RowWitnesses
public import TopologyByExample.Forcing.Symmetric.Forces

/-!
# Names for a failing Menger selection in the collapse

The ground is a countable transitive model of ZFC. The collapse gives a
negative answer to Mp, and the membership library extracts the witnesses
densely. The conclusion does not prescribe a particular pair of factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.Internal.CollapseProductivity

open TransitiveModel MembershipModel TopologyByExample.Foundations.Productivity

universe u

variable (M : CTM.{u})

/-- Collapse the ground continuum to ℵ₁. -/
abbrev poset := collapsePoset M.carrier

/-- All names for this ordinary forcing. -/
abbrev names := IsNameDomain.all (poset M)

theorem row :
    (poset M).Forces (poset M).one (Row.statement [.no .Mp, .no .Tr]) := by
  apply ForcingPoset.force_top M
  intro G hg
  obtain ⟨_, hm, ht⟩ := collapse_both hg
  exact Row.holds_cons.mpr ⟨hm, Row.holds_cons.mpr ⟨ht, Row.holds_nil _⟩⟩

/-- From any starting condition obtain all ten names at one strengthening. -/
theorem dense_cover :
    (poset M).order.DenseBelow ⟨(poset M).one, (row M).mem⟩ fun q =>
      ∃ w b R X τ Y σ Z T f, Naturals.forcing (names M).semantics q w ∧
        Two.forcing (names M).semantics q b ∧ FunctionSpace.forcing (names M).semantics q w b R ∧
        Topology.Mp.Counterexample.forcing (names M).semantics q w b R X τ Y σ ∧
        Product.forcing (names M).semantics q X Y Z ∧
        Topology.ProductOpens.forcing (names M).semantics q Z τ σ T ∧
        Obstruction.forcing (names M).semantics q w Z T f := by
  have hp := (row M).mem
  have hn := ((names M).forces_row hp [.no .Mp, .no .Tr]).mp (row M) (.no .Mp) (by decide)
  apply dense_counterexample
  · exact ((names M).forces_statement ⟨_, hp⟩ (Test.no .Mp).statement).mpr hn
  · exact ((names M).forces_zf ⟨_, hp⟩).from_zf

end TopologyByExample.Forcing.Internal.CollapseProductivity
