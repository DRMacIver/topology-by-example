/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OstaszewskiCardinals
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.UltranormalAndRealcompact

/-!
# Ostaszewski's space is ultranormal

One of any two disjoint closed sets is compact, so a clopen set separates them.

This file was written by Codex (OpenAI's AI model) and adapted by Claude (Anthropic's AI model),
working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Ostaszewski

variable (h : OrdinalCombinatorics.Diamond)

/-- Disjoint closed subsets of Ostaszewski's space are separated by a clopen set. -/
theorem ultranormal : UltranormalSpace (OstaszewskiSpace h) := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  rcases closed_dichotomy h ha with ⟨-, hka⟩ | hca
  · exact SatV3.exists_isClopen_of_isCompact hka hb hd
  rcases closed_dichotomy h hb with ⟨-, hkb⟩ | hcb
  · obtain ⟨U, hu, hbu, hau⟩ := SatV3.exists_isClopen_of_isCompact hkb ha hd.symm
    exact ⟨Uᶜ, hu.compl, hau, by rwa [compl_compl]⟩
  have hc : (univ : Set (OstaszewskiSpace h)).Countable := by
    refine (hca.union hcb).mono fun x _ ↦ ?_
    by_cases hx : x ∈ A
    · exact .inr (disjoint_left.mp hd hx)
    exact .inl hx
  have := countable_univ_iff.mp hc
  exact (not_lindelof h inferInstance).elim

end TopologyByExample.Ostaszewski
