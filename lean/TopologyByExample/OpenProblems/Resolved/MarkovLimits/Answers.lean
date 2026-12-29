/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.MarkovLimits.Topologies
import TopologyByExample.OpenProblems.Resolved.MarkovLimits.Forced
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A countable set whose Markov closure cannot be realized

Two compact group topologies force the intersection of all unconditionally
closed supersets to contain both central targets. No Hausdorff group topology
can put both targets in the closure. The same example works when testing
only against precompact Hausdorff group topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MarkovLimits

open Cardinal

private theorem bound : #G ≤ (2 : Cardinal.{0}) ^ 𝔠 := by
  have hc : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
  have hi : #Index ≤ 𝔠 :=
    (mk_subtype_le _).trans (by rw [mk_set, mk_nat, two_power_aleph0])
  rw [show #G = #(Index → K) * #(ℤˣ) by simp only [G, mk_prod, lift_id]]
  refine mul_le_of_le hc ?_ (mk_le_aleph0.trans hc)
  rw [mk_arrow, lift_id, lift_id]
  calc
    _ ≤ ((2 : Cardinal) ^ 𝔠) ^ #Index := power_le_power_right (mk_le_aleph0.trans hc)
    _ ≤ ((2 : Cardinal) ^ 𝔠) ^ 𝔠 := power_le_power_left (aleph0_pos.trans_le hc).ne' hi
    _ = _ := by rw [← power_mul, continuum_mul_self]

/-- TBE-OP-3944 fails for a family consisting of just one countable set. -/
theorem not_precompact :
    ¬ Opit2Ch38To55.DikranjanShakhmatovRealisingPrecompactMarkovClosuresCountable := by
  intro H
  obtain ⟨t₀, hp, hs, _⟩ := realizations.1
  obtain ⟨t, ht, h₂, he⟩ := H G bound ⟨t₀, hp, hs⟩ {range point} (countable_singleton _)
  have : IsTopologicalGroup G := ht.1
  have hc (x : G) (hx : Realizable x) : x ∈ @closure G t (range point) := by
    obtain ⟨v, hv, hv₂, h⟩ := hx
    rw [he _ rfl]
    exact mem_sInter.mpr fun F hF ↦ closure_minimal hF.1 (hF.2 v hv hv₂) h
  exact incompatible t (hc _ realizations.1) (hc _ realizations.2)

/-- TBE-OP-3987 fails even when the two witnessing topologies are compact. -/
theorem not_markov :
    ¬ TopologicalGroups.DikranjanShakhmatovRealisingMarkovClosuresCountableFamily := by
  intro H
  obtain ⟨t, ht, h₂, he⟩ := H G bound {range point} (countable_singleton _)
  have hc (x : G) (hx : Realizable x) : x ∈ @closure G t (range point) := by
    obtain ⟨v, hv, hv₂, h⟩ := hx
    rw [he _ rfl]
    exact mem_sInter.mpr fun F hF ↦ closure_minimal hF.1 (hF.2 v hv.1 hv₂) h
  exact incompatible t (hc _ realizations.1) (hc _ realizations.2)

assert_standard_axioms not_precompact
assert_standard_axioms not_markov

end TopologyByExample.OpenProblems.Resolved.MarkovLimits
