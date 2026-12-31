/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.SpreadLindelofPFA
import TopologyByExample.Theorems.CountableSpread

/-!
# Strong S-spaces under the Proper Forcing Axiom

Apply Todorčević's theorem on regular spaces of countable spread to the
one-coordinate power. This excludes strong S-spaces under PFA, regardless
of extremal disconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.StrongS

/-- The negative consistency direction of TBE-OP-3723 under PFA. -/
public theorem of_pfa (h : SetTheory.PFA) :
    ¬ PearlTopologyProceedings1.PearlE02ExtremallyDisconnectedStrongSSpace := by
  rintro ⟨X, _, ⟨_, _, hn, hs⟩, _⟩
  have := hs 1
  have : CountableSpread (Fin 1 → X) := countableSpread_of_hereditarilySeparable
  have : HereditarilyLindelofSpace (Fin 1 → X) := NoS.pfa_regular h
  exact hn (.of_continuous_surjective (continuous_apply (0 : Fin 1)) fun x ↦ ⟨fun _ ↦ x, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.StrongS
