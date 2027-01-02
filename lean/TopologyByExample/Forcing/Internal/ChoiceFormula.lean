/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Frechet
public import TopologyByExample.Forcing.Internal.SeparationFormula
public import TopologyByExample.Forcing.Definability.FiniteChoice
public import TopologyByExample.Forcing.Logic.ChoiceStatements

/-!
# Sentences for restricted choice and the Fréchet–Urysohn property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

derive_zf ChoiceOn

namespace Internal

derive_zf FrechetUrysohn

end Internal

end TopologyByExample.Forcing
