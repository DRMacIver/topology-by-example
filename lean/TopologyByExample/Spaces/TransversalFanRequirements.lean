/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanCondition

/-!
# Dense conditions for almost disjoint thinning

The requirements add commitments one at a time and force the
selected set to meet every tail of a fixed ω₁-sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set Cardinal SetTheory Order

/-- The standard well order of length ω₁. -/
abbrev First := (aleph 1 : Cardinal.{0}).ord.ToType

theorem first_size : #First = ℵ₁ := mk_ord_toType _

theorem first_cofinality : cof First = ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord

theorem countable_initial (a : First) : (Iio a).Countable := by
  have h : #(Iio a) < ℵ₁ := (mk_Iio_lt a (by simp [First])).trans_eq first_size
  exact le_aleph0_iff_set_countable.mp (le_of_not_gt fun h' ↦
    h.not_ge (aleph_one_le_iff.mpr h'))

variable {X I : Type} {C : I → Set X} (e : First ↪ X)

/-- Demand either that a given set is avoided henceforth or that a point from
a given tail of the sequence has already been selected. -/
def requirement (C : I → Set X) : I ⊕ First → Set (Condition C)
  | .inl i => {p | i ∈ p.avoid}
  | .inr a => {p | ∃ b ≥ a, e b ∈ p.points}

theorem requirement_dense (h : ∀ i, (C i).Countable) (d) :
    IsCofinal (requirement e C d) := by
  intro p
  cases d with
  | inl i =>
    obtain ⟨q, hq, hi⟩ := p.add_set i
    exact ⟨q, hi, hq⟩
  | inr a =>
    have hb := (Condition.banned_countable h p).preimage e.injective
    obtain ⟨b, -, hbe⟩ := not_subset.mp (show ¬Set.univ ⊆ Iio a ∪ e ⁻¹' p.banned by
      intro hs
      have h' := (((countable_initial a).union hb).mono hs).le_aleph0
      rw [mk_univ, first_size] at h'
      exact aleph0_lt_aleph_one.not_ge h')
    obtain ⟨hn, hn'⟩ := not_or.mp hbe
    obtain ⟨q, hq, hmem⟩ := p.add_point (show e b ∉ p.banned from hn')
    exact ⟨q, ⟨b, le_of_not_gt hn, hmem⟩, hq⟩

theorem requirements_size (hi : #I ≤ ℵ₁) :
    #(range (requirement e C)) ≤ ℵ₁ := by
  apply mk_range_le.trans
  rw [mk_sum, lift_id, lift_id, first_size]
  exact (add_le_add_left hi _).trans_eq (add_eq_self aleph0_lt_aleph_one.le)

end TopologyByExample.TransversalFans.Thinning
