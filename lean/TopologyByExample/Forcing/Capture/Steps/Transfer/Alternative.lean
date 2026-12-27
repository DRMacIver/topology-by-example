/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.Boolean.SetFormula
public import TopologyByExample.Forcing.Capture.Steps.Cone.Carrier

/-!
# The two preservation tests inside a local requirement

Forcing with a tree must preserve the chain condition for positive
traces. A cone chosen in its place must destroy the chain condition of
the tree. Both assertions have uniform definitions using only carriers
and top conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureTraces TreePoset ForcingPoset

theorem uniform_traceCCC : Uniform.{u} fun V _ ρ ↦ TraceCCC V (ρ 0) := by
  unfold TraceCCC
  uform_auto [FormulaMeta.u_isCountableIn]

/-- All extensions by the sets in `A` preserve the trace chain condition. -/
def Keeps (V : Set ZFSet.{u}) (A o X : ZFSet.{u}) :=
  uniform_traceCCC.OnSets V A o X

theorem uniform_keeps : Uniform.{u} fun V _ ρ ↦ Keeps V (ρ 0) (ρ 1) (ρ 2) :=
  uniform_traceCCC.onSets

/-- All extensions by `A` destroy the chain condition for inclusion on `B`. -/
def Breaks (V : Set ZFSet.{u}) (A o B : ZFSet.{u}) :=
  uniform_inclusionCCC.not.OnSets V A o B

theorem uniform_breaks : Uniform.{u} fun V _ ρ ↦ Breaks V (ρ 0) (ρ 1) (ρ 2) :=
  uniform_inclusionCCC.not.onSets

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {X : ZFSet.{u}}

theorem keeps_iff (hp : P.SetOrder) (hx : X ∈ M.carrier) :
    Keeps M.carrier P.P P.one X ↔
      ∀ G, ∀ hg : IsGeneric P G, TraceCCC (M.extend _ hg).carrier X :=
  uniform_traceCCC.onSets_iff hp hx

theorem breaks_iff (hp : P.SetOrder) (hq : Q.SetOrder) :
    Breaks M.carrier P.P P.one Q.P ↔
      ∀ G, ∀ hg : IsGeneric P G, Q.FailsCCCIn (M.extend _ hg).carrier :=
  (uniform_inclusionCCC.not.onSets_iff hp Q.P_mem).trans
    (forall₂_congr fun _ hg ↦ (hq.failsCCCIn_iff (W := (M.extend _ hg).carrier)
      (subset_genericExtension _ hg.one_mem)).symm)

end TopologyByExample.Forcing.CaptureWide
