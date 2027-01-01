/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Quasicompact
public import Mathlib.Condensed.Limits

/-!
# Quasiseparated condensed sets

Quasiseparatedness controls the pullbacks of pairs of maps from quasicompact sources.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory Limits

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- A condensed set is quasiseparated if the pullback of any two maps to it from
quasicompact condensed sets is quasicompact. -/
def Quasiseparated (X : CondensedSet.{u}) : Prop :=
  ∀ ⦃Y Z : CondensedSet.{u}⦄ (f : Y ⟶ X) (g : Z ⟶ X), Quasicompact Y → Quasicompact Z →
    Quasicompact (pullback f g)

end TopologyByExample.CondensedTopology.Ordinary
