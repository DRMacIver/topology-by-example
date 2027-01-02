/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.PairingNaturals
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Pairing of natural numbers in definable expressions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Pairing numbers is allowed wherever a definable term is expected. -/
theorem DefTerm.natPair {M : Set ZFSet.{u}} [TransitiveZF M]
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ pairNat (t ρ) (s ρ)) :=
  .app2 (((definable3_pairNat (M := M)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff
    fun _ _ ↦ Iff.rfl) (fun _ ha _ hb ↦ pairNat_mem ha hb) ht hs

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine DefTerm.natPair ?_ ?_)

end TopologyByExample.Forcing
