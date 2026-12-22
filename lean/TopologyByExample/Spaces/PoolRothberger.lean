/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolExample
public import TopologyByExample.Theorems.EventualCofinality

/-!
# Failure of groupability at compact cofinality ℵ₁

When category covering is large, the finite pools give single selections
on a space of size ℵ₁. Its compact cofinality is exactly ℵ₁. Martin's
axiom at ℵ₁ rules out such a space by the lower bound on compact cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LabelledLadders

open CardinalCharacteristics CoverGames SelectionPrinciples
open scoped Cardinal

/-- A compactly coherent k-Rothberger example at ℵ₁ with countably generated
compact traces but no groupable subcover for some open ω-cover. -/
def SmallCounterexample : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), #X = ℵ₁ ∧ CompactlyCoherentSpace X ∧
    Wins .compact .one .sequence X ∧ ¬OmegaChooseGroupable X ∧
    ¬Wins .point .fin .history X ∧
    (∀ f : ℕ → X, Ideals.CountablyGenerated (compactTraces f)) ∧
    ∃ (ι : Type) (C : ι → Set X), #ι = ℵ₁ ∧ (∀ i, IsCompact (C i)) ∧
      ∀ K, IsCompact K → ∃ i, K ⊆ C i

/-- Stationary escape gives the sharp example under a large category covering number. -/
theorem StationaryEscape.smallCounterexample (h : StationaryEscape)
    (hm : ℵ₁ < meagreCoveringNumber) : SmallCounterexample := by
  obtain ⟨o, hp⟩ := h.predictor
  obtain ⟨_, _, hl⟩ := o.exists_labels
  obtain ⟨d, hf, hg⟩ := Pools.exists_system hp hl
  obtain ⟨ι, C, hi, hc, hco⟩ := compact_cofinality d
  have hn := not_groupable hf hg
  have hmin := bounding_le_of_not_groupable (kLindelof d) hn C hc hco
  refine ⟨Point d, inferInstance, ?_, inferInstance,
    kRothberger_of_small_cofinality (kLindelof d) C hc hco (hi.trans_lt hm),
    hn, not_strategic hf hg, countablyGenerated_traces, ι, C,
    le_antisymm hi (aleph_one_le_boundingNumber.trans hmin), hc, hco⟩
  let e : Point d ≃ I := ⟨Point.idx, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e]
  simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

/-- Martin's axiom at ℵ₁ still gives a large covering number, but it excludes
the example by raising the bounding number as well. -/
theorem ma_exclusion (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    ℵ₁ < meagreCoveringNumber ∧ ¬SmallCounterexample := by
  refine ⟨lt_of_le_of_ne aleph_one_le_meagreCoveringNumber
    (maAlephOne_implies_not_meagreCoveringNumber_eq_aleph_one h).symm, ?_⟩
  rintro ⟨X, t, _, _, hw, hn, _, _, ι, C, hi, hc, hco⟩
  exact maAlephOne_implies_not_boundingNumber_eq_aleph_one h
    (le_antisymm ((bounding_le_of_not_groupable hw.finite.countable hn C hc hco).trans_eq hi)
      aleph_one_le_boundingNumber)

end TopologyByExample.LabelledLadders
