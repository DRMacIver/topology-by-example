/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableDensity
public import TopologyByExample.Operators.VolterraCopies
import Mathlib.Tactic.TypeStar

/-!
# Gδ properties in co-countable extensions

The almost P, Volterra and weakly Volterra properties are controlled
by the new copies. A sigma-locally finite π-base is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N] [Nonempty X] [Nonempty N]

namespace CocountableExtension

/-- The almost P property in a co-countable extension. -/
theorem almostP_iff : AlmostPSpace (CocountableExtension X N) ↔ AlmostPSpace N :=
  clopenCopies.almostP_iff

/-- The Volterra property in a co-countable extension. -/
theorem volterra_iff : VolterraSpace (CocountableExtension X N) ↔ VolterraSpace N :=
  clopenCopies.volterra_iff

/-- The weak Volterra property in a co-countable extension. -/
theorem weaklyVolterra_iff : WeaklyVolterraSpace (CocountableExtension X N) ↔
    WeaklyVolterraSpace N :=
  clopenCopies.weaklyVolterra_iff

/-- A co-countable extension cannot have a sigma-locally finite π-base. -/
theorem no_piBase : ¬ SigmaLocallyFinitePiBase (CocountableExtension X N) :=
  clopenCopies.no_piBase

end CocountableExtension

namespace PrivateCocountableExtension

/-- The almost P property in a private co-countable extension. -/
theorem almostP_iff : AlmostPSpace (PrivateCocountableExtension X N) ↔ AlmostPSpace N :=
  clopenCopies.almostP_iff

/-- The Volterra property in a private co-countable extension. -/
theorem volterra_iff : VolterraSpace (PrivateCocountableExtension X N) ↔ VolterraSpace N :=
  clopenCopies.volterra_iff

/-- The weak Volterra property in a private co-countable extension. -/
theorem weaklyVolterra_iff : WeaklyVolterraSpace (PrivateCocountableExtension X N) ↔
    WeaklyVolterraSpace N :=
  clopenCopies.weaklyVolterra_iff

/-- A private co-countable extension cannot have a sigma-locally finite π-base. -/
theorem no_piBase : ¬ SigmaLocallyFinitePiBase (PrivateCocountableExtension X N) :=
  clopenCopies.no_piBase

end PrivateCocountableExtension

end TopologyByExample
