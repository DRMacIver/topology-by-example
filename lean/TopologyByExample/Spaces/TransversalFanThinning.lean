/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanCCC
public import TopologyByExample.Spaces.TransversalFanRequirements

/-!
# Thinning against ℵ₁ almost disjoint countable sets

The union of the points of a filter meeting all requirements
is uncountable, and each prescribed set meets it only in points
already selected when the commitment was made.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set Cardinal SetTheory Order

variable {X I : Type} {C : I → Set X}

/-- Points selected by some member of the filter. -/
def chosen (G : Set (Condition C)) : Set X := ⋃ p ∈ G, (p.points : Set X)

variable {e : First ↪ X} {G : Set (Condition C)}

theorem chosen_uncountable (h : IsGenericFilter (range (requirement e C)) G) :
    ¬(chosen G).Countable := by
  have hcof : IsCofinal (e ⁻¹' chosen G) := by
    intro a
    obtain ⟨p, hp, b, hb, hx⟩ := h.2 _ (mem_range_self (f := requirement e C) (.inr a))
    exact ⟨b, mem_biUnion hp hx, hb⟩
  intro hc
  exact aleph0_lt_aleph_one.not_ge (first_cofinality.symm.trans_le
    ((cof_le hcof).trans (hc.preimage e.injective).le_aleph0))

theorem chosen_finite (h : IsGenericFilter (range (requirement e C)) G) (i : I) :
    (chosen G ∩ C i).Finite := by
  obtain ⟨p, hp, hi⟩ := h.2 _ (mem_range_self (f := requirement e C) (.inl i))
  refine p.points.finite_toSet.subset ?_
  rintro x ⟨hx, hxi⟩
  obtain ⟨q, hq, hqx⟩ := mem_iUnion₂.mp hx
  obtain ⟨r, _, hpr, hqr⟩ := h.1.2.1 p hp q hq
  exact hpr.2.2 x (hqr.1 hqx) (mem_iUnion₂.mpr ⟨i, hi, hxi⟩)

theorem thin (hma : MartinsAxiomKappa ℵ₁) (hx : ¬Countable X) (hi : #I ≤ ℵ₁)
    (hc : ∀ i, (C i).Countable) (hf : ∀ i j, i ≠ j → (C i ∩ C j).Finite) :
    ∃ B : Set X, ¬B.Countable ∧ ∀ i, (B ∩ C i).Finite := by
  have hle : #First ≤ #X := first_size.trans_le (aleph_one_le_iff.mpr
    (lt_of_not_ge fun h ↦ hx (mk_le_aleph0_iff.mp h)))
  obtain ⟨e⟩ := hle
  obtain ⟨G, hg⟩ := (martinsAxiomKappa_iff_cofinal _).mp hma _ (ccc hc hf)
    (range (requirement e C)) (by rintro _ ⟨d, rfl⟩; exact requirement_dense e hc d)
    (requirements_size e hi)
  exact ⟨chosen G, chosen_uncountable hg, chosen_finite hg⟩

end TopologyByExample.TransversalFans.Thinning
