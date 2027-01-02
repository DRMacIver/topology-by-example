/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Countable
public import TopologyByExample.Forcing.Internal.Frechet
public import TopologyByExample.Forcing.Internal.Language.CubeLaws

/-!
# The exact choice strength of countable tightness in Cantor space

Use the derivations over Zermelo set theory without Foundation.
The codes, choices and topology in those derivations are interpreted
in the transitive model by the membership language bridge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- The exact choice hypothesis for countable tightness of Cantor space. -/
theorem cantor_tight_iff :
    Internal.CountablyTight M (powersetIn M ZFSet.omega) (opens M ZFSet.omega) ↔
      RealChoiceIn M :=
  Language.cantor_tight_choice

/-- Only tightness at the empty point is used in the membership proof. -/
theorem realChoice_of_tight
    (ht : Internal.CountablyTight M (powersetIn M ZFSet.omega) (opens M ZFSet.omega)) :
    RealChoiceIn M :=
  cantor_tight_iff.mp ht

/-- Equivalently, every adherent point in Cantor space can be reached by a sequence. -/
theorem cantor_frechet_iff :
    Internal.FrechetUrysohn M (powersetIn M ZFSet.omega) (opens M ZFSet.omega) ↔ RealChoiceIn M :=
  Language.cantor_frechet_choice

/-- J already implies countable choice for sets of reals. -/
theorem realChoice_of_J (h : Internal.J M) : RealChoiceIn M := realChoice_of_tight (J_cantor h)

end TopologyByExample.Forcing.InternalCube
