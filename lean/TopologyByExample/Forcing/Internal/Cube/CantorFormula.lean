/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.RealChoice
public import TopologyByExample.Forcing.Internal.ChoiceFormula

/-!
# Fixed sentences for Cantor space and restricted Choice

The topology is interpreted from finite cylinders in the model. In particular
the carrier and open subsets may grow even with an unchanged ω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace InternalCube

open TransitiveModel

variable (M : Set ZFSet.{u}) [TransitiveZF M]

/-- Countable tightness of Cantor space. -/
def CantorTight : Prop :=
  Internal.CountablyTight M (powersetIn M ZFSet.omega) (opens M ZFSet.omega)

/-- Sequentiality of Cantor space. -/
def CantorSequential : Prop :=
  Internal.Sequential M (powersetIn M ZFSet.omega) (opens M ZFSet.omega)

/-- Sequential compactness of Cantor space. -/
def CantorSeqCompact : Prop :=
  Internal.SeqCompact M (powersetIn M ZFSet.omega) (opens M ZFSet.omega)

/-- Fréchet–Urysohn property of Cantor space. -/
def CantorFrechet : Prop :=
  Internal.FrechetUrysohn M (powersetIn M ZFSet.omega) (opens M ZFSet.omega)

/-- Open-cover compactness of Cantor space. -/
def CantorCompact : Prop :=
  Internal.Compact M (powersetIn M ZFSet.omega) (opens M ZFSet.omega)

interpret_membership CantorTight from MembershipModel.Topology.CantorTight
  using Language.cantorTight
interpret_membership CantorSequential from MembershipModel.Topology.CantorSequential
  using Language.cantorSequential
interpret_membership CantorSeqCompact from MembershipModel.Topology.CantorSeqCompact
  using Language.cantorSeqCompact
interpret_membership CantorFrechet from MembershipModel.Topology.CantorFrechet
  using Language.cantorFrechet
interpret_membership CantorCompact from MembershipModel.Topology.CantorCompact
  using Language.cantorCompact

end InternalCube

end TopologyByExample.Forcing
