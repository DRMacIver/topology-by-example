/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceMetacompact
public import TopologyByExample.Theorems.PseudocompactMeta
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Cardinality and the countable chain condition

The tips give the lower bound on extent. The isolated points in just one
column already suffice to test the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Function Filter Topology TopologicalSpace Space Cardinal CardinalCharacteristics

variable {I : Type} (A : Data I)

/-- The tips realize the cardinality of the label set. -/
theorem mk_tips : #A.tips = #I :=
  mk_range_eq _ fun _ _ h ↦ Space.tip.inj h

/-- There is a copy of the natural numbers in the bottom. -/
theorem injective_zero : Injective (fun n ↦ (base n 0 : A.Space)) := by
  intro m n h
  cases h
  rfl

/-- The underlying cardinality. -/
theorem cardinality : #A.Space = max ℵ₀ #I := by
  apply le_antisymm
  · let f : (Σ n, Cube n) ⊕ I ⊕ (I × ℕ) → A.Space
      | .inl p => base p.1 p.2
      | .inr (.inl i) => tip i
      | .inr (.inr p) => term p.1 p.2
    have hs : Surjective f := by
      rintro (⟨n, x⟩ | ⟨i⟩ | ⟨i, n⟩)
      · exact ⟨.inl ⟨n, x⟩, rfl⟩
      · exact ⟨.inr (.inl i), rfl⟩
      exact ⟨.inr (.inr (i, n)), rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    simp only [mk_sum, mk_prod, lift_id, mk_nat]
    have hn : ℵ₀ ≤ max ℵ₀ #I := le_max_left _ _
    have hi : #I ≤ max ℵ₀ #I := le_max_right _ _
    exact Cardinal.add_le_of_le hn (mk_le_aleph0.trans hn)
      (Cardinal.add_le_of_le hn hi (Cardinal.mul_le_of_le hn hi hn))
  exact max_le (mk_nat ▸ mk_le_of_injective A.injective_zero)
    (mk_le_of_injective (show Injective (tip : I → A.Space) from fun _ _ h ↦ Space.tip.inj h))

/-- Countable label sets produce countable spaces. -/
theorem countable (h : Countable I) : Countable A.Space := by
  apply mk_le_aleph0_iff.mp
  rw [A.cardinality]
  exact max_le le_rfl mk_le_aleph0

/-- If there are at least continuum many labels, there are that many
members of a closed discrete subspace. -/
theorem continuum_tips (h : 𝔠 ≤ #I) :
    ∃ S : Set A.Space, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S :=
  ⟨_, A.tips_profile.1, A.tips_profile.2, A.mk_tips.symm ▸ h⟩

/-- Countable extent is equivalent to countability of the labels. -/
theorem countableExtent_iff :
    (∀ S : Set A.Space, ¬ S.Countable → ∃ x, AccPt x (𝓟 S)) ↔ Countable I := by
  rw [TopologyByExample.countableExtent_iff]
  constructor
  · intro h
    have hc := le_aleph0_iff_set_countable.mpr (h _ A.tips_profile.1 A.tips_profile.2)
    rw [A.mk_tips] at hc
    exact mk_le_aleph0_iff.mp hc
  intro h S _ _
  have := A.countable h
  exact to_countable _

/-- Uncountably many labels give uncountably many isolated points. -/
theorem not_ccc (h : ¬Countable I) :
    ¬ ∀ S : Set (Set A.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro ha
  let f (i : I) := ({term i 0} : Set A.Space)
  have hi : Injective f := fun _ _ e ↦ (Space.term.inj (singleton_injective e)).1
  have hd : (range f).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
    exact disjoint_singleton.mpr fun he ↦ hn (congrArg singleton he)
  have hc := ha (range f) (forall_mem_range.mpr fun i ↦
    ⟨A.isOpen_term i 0, singleton_nonempty _⟩) hd
  have : #I ≤ ℵ₀ := (mk_range_eq f hi) ▸ le_aleph0_iff_set_countable.mpr hc
  exact h (mk_le_aleph0_iff.mp this)

/-- The bottom contains an infinite closed discrete subspace. -/
theorem not_compact : ¬CompactSpace A.Space := by
  intro hc
  let D (n : ℕ) := ({0} : Set (Cube n))
  have hf := (A.isClosed_portions (D := D) (fun _ ↦ isClosed_singleton)).isCompact.finite
    (A.isDiscrete_portions (D := D) (fun _ ↦ finite_singleton _))
  exact infinite_range_of_injective A.injective_zero
    (hf.subset (range_subset_iff.mpr fun _ ↦ base_mem_portions.mpr rfl))

/-- Metacompactness would turn pseudocompactness into compactness. -/
theorem not_pseudocompact : ¬PseudocompactSpace A.Space := by
  intro hp
  have := A.metacompact
  exact A.not_compact compactSpace_of_pseudocompact_metacompact

end TopologyByExample.ColumnSequences.Data
