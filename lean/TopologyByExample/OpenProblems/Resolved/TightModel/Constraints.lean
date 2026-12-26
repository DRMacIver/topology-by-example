/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Bound

/-!
# Countable closure at the continuum

The closure construction for the Erdős–Rado pair partition theorem.
A choice operation on countable constraints with countably many possible
labels admits a closed set of cardinality at most the continuum.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics


variable {J L : Type} [Countable L]

private theorem stage_bound (F : Set (J × L) → J) {U : Set J} (hu : #U ≤ 𝔠) :
    ∃ D : Set J, #D ≤ 𝔠 ∧ ∀ t : Set (J × L), t.Countable → (∀ p ∈ t, p.1 ∈ U) → F t ∈ D := by
  let g (f : ℕ → U × L) := F (range fun n ↦ ((f n).1.val, (f n).2))
  refine ⟨{F ∅} ∪ range g, (mk_union_le _ _).trans (add_le_of_le aleph0_lt_continuum.le
    ?_ (mk_range_le.trans ?_)), ?_⟩
  · rw [mk_singleton]
    exact one_le_aleph0.trans aleph0_lt_continuum.le
  · rw [mk_arrow, lift_id, lift_id, mk_nat, mk_prod, lift_id, lift_id]
    exact (power_le_power_right (mul_le_of_le aleph0_lt_continuum.le hu
      (mk_le_aleph0.trans aleph0_lt_continuum.le))).trans_eq continuum_power_aleph0
  intro t ht hs
  rcases t.eq_empty_or_nonempty with rfl | h
  · exact Or.inl rfl
  obtain ⟨f, hf⟩ := ht.exists_eq_range h
  refine Or.inr ⟨fun n ↦ (⟨(f n).1, hs _ (hf.symm.subset (mem_range_self n))⟩, (f n).2),
    congrArg F ?_⟩
  exact hf.symm

/-- Close a set of size at most continuum under countable lists of labelled constraints. -/
theorem constraint_hull (F : Set (J × L) → J) :
    ∃ H : Set J, #H ≤ 𝔠 ∧ ∀ t : Set (J × L), t.Countable → (∀ p ∈ t, p.1 ∈ H) → F t ∈ H := by
  let P (D : Set J) := #D ≤ 𝔠
  let R (_ : Idx) (U D : Set J) :=
    ∀ t : Set (J × L), t.Countable → (∀ p ∈ t, p.1 ∈ U) → F t ∈ D
  have hidx : #Idx ≤ 𝔠 := card_index.trans_le aleph_one_le_continuum
  obtain ⟨V, hv⟩ := choose_stages P R fun a v h ↦
    stage_bound F (family_bound aleph0_lt_continuum.le ((mk_set_le (Iio a)).trans hidx) h)
  refine ⟨⋃ a, V a, family_bound aleph0_lt_continuum.le hidx fun a ↦ (hv a).1, ?_⟩
  intro t ht hs
  have hsub : Prod.fst '' t ⊆ ⋃ a, before V a := by
    rw [union_before]
    exact image_subset_iff.mpr fun p hp ↦ hs p hp
  obtain ⟨a, ha⟩ := bounded (mono_before V) (ht.image _) hsub
  exact mem_iUnion.mpr ⟨a, (hv a).2 t ht fun p hp ↦ ha (mem_image_of_mem _ hp)⟩

end TopologyByExample.TightReflection
