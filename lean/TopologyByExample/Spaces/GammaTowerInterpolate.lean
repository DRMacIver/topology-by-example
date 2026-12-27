/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerChain

/-!
# Inserting the missing stages of a shifted tower

The prescribed sets specify successor stages exactly. At limits the
diagonal lemma supplies infinitely many points between the preceding
sets and the next prescription.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Cardinal Ordinal Order FranklinRajagopalan

variable (C : Chain)

/-- Inside any trace there are infinitely many points almost disjoint
from each earlier trace. -/
theorem fresh (i : OmegaOne) : ∃ S ⊆ C.part i, S.Infinite ∧
    ∀ j < i, (S ∩ C.part j).Finite := by
  rcases isEmpty_or_nonempty (Iio i) with h | h
  · exact ⟨_, Subset.rfl, C.infinite i, fun j hj ↦ (h.false ⟨j, hj⟩).elim⟩
  let M (j : Iio i) := C.part i \ C.part j
  have hc : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
  have hm : ∀ ⦃j k : Iio i⦄, j ≤ k → M k ⊆* M j := by
    intro j k hjk
    refine (C.mono (show j.val ≤ k.val from hjk)).subset ?_
    rintro n ⟨⟨hi, hk⟩, hj⟩
    exact ⟨by_contra fun h' ↦ hj ⟨hi, h'⟩, hk⟩
  obtain ⟨S, hs, hm'⟩ := exists_infinite_forall_almostSubset
    (fun j ↦ show (M j).Infinite from C.strict j.property) hm
  obtain ⟨j⟩ := h
  refine ⟨S ∩ C.part i, inter_subset_right, AlmostSubset.infinite ?_ hs, ?_⟩
  · exact (hm' j).subset fun _ hx ↦ ⟨hx.1, fun hm ↦ hx.2 ⟨hx.1, hm.1⟩⟩
  exact fun k hk ↦ (hm' ⟨k, hk⟩).subset fun _ hx ↦ ⟨hx.1.1, fun hm ↦ hm.2 hx.2⟩

/-- A stage lies weakly above its predecessors and strictly below its
own prescribed trace. At a successor take the prescribed predecessor. -/
theorem insert_stage (i : OmegaOne) :
    ∃ B : Set ℕ, B ⊆* C.part i ∧ (C.part i \ B).Infinite ∧
      (∀ j < i, C.part j ⊆* B) ∧ ∀ j, i = succ j → B = C.part j := by
  by_cases h : ∃ j, i = succ j
  · obtain ⟨j, rfl⟩ := h
    exact ⟨_, C.mono (le_succ j), C.strict (lt_succ j),
      fun _ hj ↦ C.mono (lt_succ_iff.mp hj),
      fun _ he ↦ congrArg _ (succ_strictMono.injective he)⟩
  obtain ⟨S, hs, hi, hm⟩ := C.fresh i
  refine ⟨C.part i \ S, almostSubset_of_subset sdiff_subset, ?_, ?_,
    fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  · exact fun hf ↦ hi (hf.subset fun _ hn ↦ ⟨hs hn, fun h' ↦ h'.2 hn⟩)
  intro j hj
  refine ((C.mono hj.le).union (hm j hj)).subset ?_
  rintro n ⟨hn, hn'⟩
  by_cases hi' : n ∈ C.part i
  · exact Or.inr ⟨by_contra fun hh ↦ hn' ⟨hi', hh⟩, hn⟩
  exact Or.inl ⟨hn, hi'⟩

/-- The complement of the inserted stage. -/
def prefixAt (i : OmegaOne) : Set ℕ := (C.insert_stage i).chooseᶜ

theorem prefixAt_succ (i : OmegaOne) : C.prefixAt (succ i) = (C.part i)ᶜ := by
  rw [prefixAt, (C.insert_stage (succ i)).choose_spec.2.2.2 i rfl]

theorem prefixAt_infinite (i : OmegaOne) : (C.prefixAt i).Infinite := by
  intro h
  exact (C.insert_stage i).choose_spec.2.1 (h.subset fun _ hn ↦ hn.2)

theorem prefixAt_mono {i j : OmegaOne} (h : i ≤ j) : C.prefixAt j ⊆* C.prefixAt i := by
  rcases h.eq_or_lt with rfl | h
  · exact AlmostSubset.rfl
  rw [prefixAt, prefixAt, almostSubset_iff, compl_sdiff_compl]
  exact (C.insert_stage i).choose_spec.1.trans ((C.insert_stage j).choose_spec.2.2.1 _ h)

theorem prefixAt_strict {i j : OmegaOne} (h : i < j) :
    (C.prefixAt i \ C.prefixAt j).Infinite := by
  rw [prefixAt, prefixAt, compl_sdiff_compl]
  exact ((C.insert_stage j).choose_spec.2.2.1 _ h).infinite_sdiff
    (C.insert_stage i).choose_spec.2.1

end TopologyByExample.GammaTowers.Chain
