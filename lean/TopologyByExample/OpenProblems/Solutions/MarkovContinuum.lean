/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.MarkovWitness.RowGroup
import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Closed
import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Fresh
import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words
import Mathlib.Data.Finsupp.Encodable

/-!
# The cardinality of the Markov witness

A countable sequence of finitely supported rows accounts for the continuum
cardinality of the central extension. The remaining coordinates form countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal TopologyByExample.GroupTopologies
namespace TopologyByExample.OpenProblems.Solutions.MarkovContinuum
open MarkovWitness

/-- The central extension carrying the witness has cardinality continuum. -/
theorem cardinal_witness : #G = 𝔠 := by
  let e : G ≃ P × K := ⟨fun g => (g.p, g.z), fun y => ⟨y.1, y.2⟩, fun _ => rfl, fun _ => rfl⟩
  have hT : #T = 𝔠 := by
    change #(ℕ → (ℕ →₀ K)) = 𝔠
    simp only [mk_arrow, mk_nat, lift_id]
    apply power_aleph0_of_le_continuum
    · exact two_le_iff.mpr (nontrivial_iff.mp inferInstance)
    · exact mk_le_aleph0.trans aleph0_le_continuum
  simp only [mk_congr e, mk_prod, lift_id]
  change #(V × T) * #K = _
  simp only [mk_prod, lift_id, hT]
  rw [mul_eq_right aleph0_le_continuum
    (mk_le_aleph0.trans aleph0_le_continuum) (mk_ne_zero _)]
  exact mul_eq_left aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) (mk_ne_zero _)

/-- An unconditionally closed nonalgebraic set exists in a group of cardinality continuum. -/
theorem proved : Opit2Ch38To55.DikranjanShakhmatovMinCardZariskiNeqMarkovIsC := by
  refine ⟨G, inferInstance, A, cardinal_witness, isClosed_A, ?_⟩
  intro h
  exact Words.not_closed_of_fresh A one_not_mem fresh (isClosed_zariskiTopology_iff.mpr h)

end TopologyByExample.OpenProblems.Solutions.MarkovContinuum
