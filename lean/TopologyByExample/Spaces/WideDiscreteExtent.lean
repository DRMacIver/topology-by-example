/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteCutRange
public import TopologyByExample.Spaces.WideDiscreteTransfer
public import TopologyByExample.Spaces.WideDiscreteInvariants
public import TopologyByExample.Cardinals.CountableExtent

/-!
# Closed discrete sets in uncountable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal Cardinals Filter

variable {I X : Type} [Uncountable I] [TopologicalSpace X] [T1Space X] [SecondCountableTopology X]

/-- A closed copy of the first uncountable power in a larger power. -/
theorem at_omega (h : ¬CompactSpace X) :
    ∃ f : (OmegaOne × Bool → ℕ) → (I → X), IsClosedEmbedding f := by
  have he : #(OmegaOne × Bool) ≤ #I := by
    rw [mk_prod, lift_id, lift_id, mul_eq_left (aleph0_le_mk OmegaOne)
      ((mk_le_aleph0 (α := Bool)).trans (aleph0_le_mk _)) (mk_ne_zero_iff.mpr inferInstance)]
    exact OrdinalCardinalities.omegaOne.trans_le (aleph_one_le_iff.mpr aleph0_lt_mk)
  obtain ⟨e⟩ := he
  obtain ⟨g, hg⟩ := pad e
  obtain ⟨u, hu⟩ := factor h
  have hp : IsClosedEmbedding (fun v : I → ℕ ↦ fun i ↦ u (v i)) :=
    IsClosedEmbedding.piMap fun _ ↦ hu
  exact ⟨_, hp.comp hg⟩

theorem discrete_aleph_one (h : ¬CompactSpace X) :
    ∃ s : Set (I → X), IsClosed s ∧ IsDiscrete s ∧ #s = ℵ₁ := by
  obtain ⟨f, hf⟩ := at_omega (I := I) h
  refine ⟨_, hf.isClosed_iff_image_isClosed.mp Cuts.closed,
    Cuts.discrete.image hf.isInducing, ?_⟩
  rw [mk_image_eq hf.injective, Cuts.card]

theorem not_countable_extent (h : ¬CompactSpace X) :
    ¬∀ s : Set (I → X), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨s, hc, hd, hs⟩ := discrete_aleph_one (I := I) h
  exact fun ht ↦ aleph0_lt_aleph_one.not_ge (hs.ge.trans
    ((mk_le_extent hc hd).trans_eq (extent_eq_aleph0_iff.mpr ht)))

theorem discrete_first [Nontrivial X] (hi : #I = ℵ₁) (h : ¬CompactSpace X) :
    (∃ s : Set (I → X), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) ↔
      Cardinal.continuum.{0} = ℵ₁ := by
  constructor
  · rintro ⟨s, _, hd, hs⟩
    exact ((hs.trans (mk_le_spread hd)).trans_eq
      ((hereditary_eq I X).1.trans hi)).antisymm aleph_one_le_continuum
  intro ch
  obtain ⟨s, hc, hd, hs⟩ := discrete_aleph_one (I := I) h
  exact ⟨s, hc, hd, ch.trans_le hs.ge⟩

end TopologyByExample.WideDiscrete
