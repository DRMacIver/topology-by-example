/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Defs.Filter

/-!
# Enumerating countable restrictions at the continuum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {I J : Type} {S T : Set I}

/-- The countable subsets of a given set. -/
def parts (S : Set I) := {K : Set I | K.Countable ∧ K ⊆ S}

theorem countable_le (h : S.Countable) : #S ≤ 𝔠 :=
  (le_aleph0_iff_set_countable.mpr h).trans aleph0_le_continuum

theorem union_le (hs : #S ≤ 𝔠) (ht : #T ≤ 𝔠) : #(S ∪ T : Set I) ≤ 𝔠 :=
  (mk_union_le S T).trans ((add_le_add hs ht).trans_eq (add_eq_self aleph0_le_continuum))

theorem family_le {f : I → Set J} (hi : #I ≤ 𝔠) (hf : ∀ i, #(f i) ≤ 𝔠) :
    #(⋃ i, f i : Set J) ≤ 𝔠 :=
  (mk_iUnion_le f).trans ((mul_le_mul' hi (ciSup_le' hf)).trans_eq
    (mul_eq_self aleph0_le_continuum))

theorem indexed_le {f : I → Set J} (hs : #S ≤ 𝔠) (hf : ∀ i ∈ S, #(f i) ≤ 𝔠) :
    #(⋃ i ∈ S, f i : Set J) ≤ 𝔠 :=
  (mk_biUnion_le f S).trans ((mul_le_mul' hs (ciSup_le' fun i : S ↦ hf i.val i.property)).trans_eq
    (mul_eq_self aleph0_le_continuum))

theorem parts_bound {κ : Cardinal.{0}} (hs : #S ≤ κ) (hk : ℵ₀ ≤ κ) :
    #(parts S) ≤ κ ^ ℵ₀ := by
  let g (f : ℕ → Option S) := {i : I | ∃ j : S, i = j.val ∧ some j ∈ range f}
  have h : parts S ⊆ range g := by
    rintro K ⟨hc, hsub⟩
    by_cases hn : K.Nonempty
    · obtain ⟨t, rfl⟩ := hc.exists_eq_range hn
      refine ⟨fun n ↦ some ⟨t n, hsub (mem_range_self _)⟩, ?_⟩
      ext i
      constructor
      · rintro ⟨j, rfl, k, he⟩
        exact ⟨k, congrArg Subtype.val (Option.some.inj he)⟩
      rintro ⟨k, rfl⟩
      exact ⟨_, rfl, k, rfl⟩
    refine ⟨fun _ ↦ none, ?_⟩
    simp [g, not_nonempty_iff_eq_empty.mp hn]
  refine (mk_le_mk_of_subset h).trans (mk_range_le.trans ?_)
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_option]
  exact power_le_power_right
    ((add_le_add hs (one_le_aleph0.trans hk)).trans_eq (add_eq_self hk))

theorem parts_le (hs : #S ≤ 𝔠) : #(parts S) ≤ 𝔠 :=
  (parts_bound hs aleph0_le_continuum).trans_eq continuum_power_aleph0

end TopologyByExample.RankedP
