/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Necessary

/-!
# Countably compact abelian groups up to the continuum

For a group of cardinality at most the continuum, the two algebraic
conditions are necessary and sufficient in ZFC. Sufficiency also gives
a topology without nontrivial convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open Opit2Ch38To55

/-- In ZFC a group of size at most continuum satisfying the two algebraic
conditions admits a countably compact Hausdorff group topology in which
convergent sequences are eventually constant. -/
public theorem small_topology (G : Type) [CommGroup G] (hg : #G ≤ 𝔠)
    (hps : SatisfiesPS G) (hcc : SatisfiesCC G) : Wallace.HasMainGroupTopology (Additive G) := by
  refine MixedGroups.of_supply aleph0_lt_continuum ?_ (Cardinal.cantor _).le
    (fun _ _ hs ↦ supply (G := Additive G) hps hcc hs)
  apply (mk_subtype_le _).trans
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right hg).trans_eq continuum_power_aleph0

/-- The algebraic characterization up to the continuum holds in ZFC. -/
public theorem small_iff (G : Type) [CommGroup G] (hg : #G ≤ 𝔠) :
    (∃ t : TopologicalSpace G, @IsTopologicalGroup G t _ ∧ @T2Space G t ∧
      @CountablyCompactSpace G t) ↔ SatisfiesPS G ∧ SatisfiesCC G := by
  constructor
  · rintro ⟨t, ht, h₂, h⟩
    exact necessary G
  rintro ⟨hps, hcc⟩
  obtain ⟨t, _, -, -, ht, h₂, h, -⟩ := small_topology G hg hps hcc
  have htop : @IsTopologicalGroup (Multiplicative (Additive G)) t _ := inferInstance
  exact ⟨t, htop, h₂, h⟩

end TopologyByExample.OpenProblems.Resolved.FinalRows
