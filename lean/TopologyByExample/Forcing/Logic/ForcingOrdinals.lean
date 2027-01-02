/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ChoicePresentations
public import TopologyByExample.Forcing.Logic.ForcedLaws
public import TopologyByExample.Forcing.Logic.ForcingPrinciples

/-!
# Well-orderability at a forcing condition

Keep the legacy ordinal comparison separate so a forcing background
which omits Foundation never silently treats a transitive set of
transitive sets as well-ordered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


derive_forcing WeakOrdinal
derive_forcing Onto
derive_forcing WellOrderable
derive_forcing OrdinalChoice

derive_forcing_law exists_hartogs as force_hartogs
derive_forcing_law OrdinalChoice.choice as OrdinalChoice.forcing.choice
derive_forcing_law OrdinalChoice.legacy as OrdinalChoice.forcing.legacy
derive_forcing_law ordinalChoice_of_legacy as OrdinalChoice.forcing.of_legacy
derive_forcing_law ordinalChoice_of_choice as OrdinalChoice.forcing.of_choice
derive_forcing_law choice_of_legacy as force_choice_of_legacy
derive_forcing_law legacy_of_choice as force_legacy_of_choice

end TopologyByExample.Forcing.MembershipModel
