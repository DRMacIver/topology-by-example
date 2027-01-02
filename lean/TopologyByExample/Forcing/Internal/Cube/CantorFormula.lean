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

derive_zf Agrees
derive_zf opens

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

derive_zf CantorTight
derive_zf CantorSequential
derive_zf CantorSeqCompact
derive_zf CantorFrechet

end InternalCube

end TopologyByExample.Forcing
