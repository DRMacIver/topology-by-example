/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Data.Set.Countable

/-!
# Counting countable subsets

For sets of size at most continuum, the countable subsets also number
at most continuum, by coding nonempty ones with sequences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraceTests

open Cardinal Set Function

theorem countable_sets_le {X : Type} (h : #X ≤ 𝔠) :
    #{S : Set X // S.Countable} ≤ 𝔠 := by
  let d : Option (ℕ → X) → {S : Set X // S.Countable}
    | none => ⟨∅, countable_empty⟩
    | some f => ⟨range f, countable_range _⟩
  have hd : Surjective d := by
    rintro ⟨S, hs⟩
    rcases S.eq_empty_or_nonempty with rfl | hn
    · exact ⟨none, rfl⟩
    obtain ⟨f, rfl⟩ := hs.exists_eq_range hn
    exact ⟨some f, rfl⟩
  refine (mk_le_of_surjective hd).trans ?_
  rw [mk_option, mk_arrow, lift_id, lift_id, mk_nat]
  exact add_le_of_le aleph0_le_continuum
    ((power_le_power_right h).trans_eq continuum_power_aleph0)
    (one_le_aleph0.trans aleph0_le_continuum)

end TopologyByExample.CompactTraceTests
