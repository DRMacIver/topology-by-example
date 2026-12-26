/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Stored
public import TopologyByExample.Forcing.Capture.Frame.Events.GermTables
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Tests

/-!
# Projection of parameterized variables

The parameters and all possible labels belong to one configuration space.
The names for the labels are given by a ground family of open codes. At a
generic point they give a Borel array if one test reads the joint graph
on parameters and labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureFrame Capture.Trace

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
  {T U : ZFSet.{u}} {f : BoundedLatticeHom Q.completion P.completion}

/-- The family of open graphs is given in the ground model. -/
def VariableFamily (S : ZFSet.{u}) (v : ZFSet.{u} → Q.ElementName T) : Prop :=
  ∃ A ∈ M.carrier, ∀ t ∈ S, (v t).Realizes (apply A t)

/-- At every generic point one test reads the whole graph of the family. -/
def BorelGraph (X S : ZFSet.{u}) (v : ZFSet.{u} → Q.ElementName T) : Prop :=
  ∀ y : Q.Generics, ∃ g ∈ tests (M.extend Q y.property).carrier X S,
    ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ (v t).eval y = z

/-- The map of germs projects Borel arrays of variables to Borel arrays. -/
def BorelVariables (X S : ZFSet.{u}) (L : GermMap f T U) : Prop :=
  ∀ v : ZFSet.{u} → Q.ElementName T, VariableFamily S v → BorelGraph X S v →
    BorelGraph X S (fun t ↦ L.label (v t))

end TopologyByExample.Forcing.CaptureEvents
