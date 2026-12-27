/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreDimension
public import TopologyByExample.Spaces.EscapingTraceProfiles
public import TopologyByExample.Theorems.Door

/-!
# The Toronto obstruction for escaping extensions

One of the three pieces has the cardinality of the whole space. The
discrete pieces and a countably paracompact old copy are all excluded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Cardinal Space

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem not_toronto [CountablyParacompactSpace X] (hn : ¬ CountablyCompactSpace X) :
    ¬TorontoSpace M.Space := by
  intro h
  have small {S : Set M.Space} (hs : ¬Nonempty (M.Space ≃ₜ S)) : #S < #M.Space := by
    refine (mk_set_le _).lt_of_ne fun he ↦ ?_
    exact hs (h.out _ (Cardinal.eq.mp he.symm))
  have sd {S : Set M.Space} (hd : IsDiscrete S) : #S < #M.Space := by
    apply small
    rintro ⟨e⟩
    exact M.nondiscrete (e.discreteTopology_iff.mpr (isDiscrete_iff_discreteTopology.mp hd))
  have so : #(range (old (M := M))) < #M.Space := by
    apply small
    rintro ⟨e⟩
    have f : M.Space ≃ₜ X := e.trans M.embedding.isEmbedding.toHomeomorph.symm
    exact M.not_countably_paracompact hn
      ((Homeomorph.countablyParacompactSpace_iff f).mpr inferInstance)
  have he : (range old ∪ (range added ∪ range limit) : Set M.Space) = Set.univ := by
    apply eq_univ_of_forall
    rintro (x | n | a)
    · exact Or.inl (mem_range_self _)
    · exact Or.inr (Or.inl (mem_range_self _))
    exact Or.inr (Or.inr (mem_range_self _))
  have hi : ℵ₀ ≤ #M.Space := aleph0_le_mk _
  have ht := Cardinal.add_lt_of_lt hi so ((mk_union_le _ _).trans_lt
    (Cardinal.add_lt_of_lt hi (sd M.integer_discrete) (sd M.discrete_limits)))
  have hh := (mk_union_le _ _).trans_lt ht
  rw [he, mk_univ] at hh
  exact lt_irrefl _ hh

end TopologyByExample.EscapingTraces.Data
