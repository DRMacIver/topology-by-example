/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.MeagreCovering
import Mathlib.Topology.Baire.Lemmas

/-!
# Nonmeagre families split infinite sets

For a fixed infinite set of coordinates, a typical function on the naturals takes both
values zero and one arbitrarily far out on that set. Thus taking zero sets turns any
nonmeagre family into a splitting family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.CardinalCharacteristics


/-- The zero sets of any nonmeagre family of functions split every infinite set. -/
theorem isSplitting_of_not_isMeagre {F : Set (ℕ → ℕ)} (hf : ¬IsMeagre F) :
    IsSplitting ((fun f ↦ {n | f n = 0}) '' F) := by
  intro A ha
  let bad (b k : ℕ) := {f : ℕ → ℕ | ∀ n ∈ A, k ≤ n → f n ≠ b}
  have hm : IsMeagre (⋃ b, ⋃ k, bad b k) :=
    isMeagre_iUnion fun b ↦ isMeagre_iUnion fun k ↦
      (isNowhereDense_omit_on_infinite ha (fun _ ↦ b) k).isMeagre
  obtain ⟨f, hfF, hg⟩ := not_subset.mp (mt hm.mono hf)
  have he (b k : ℕ) : ∃ n ∈ A, k < n ∧ f n = b := by
    by_contra! h
    exact hg (mem_iUnion₂.mpr ⟨b, k + 1, h⟩)
  refine ⟨_, mem_image_of_mem _ hfF, infinite_of_forall_exists_gt fun k ↦ ?_,
    infinite_of_forall_exists_gt fun k ↦ ?_⟩
  · obtain ⟨n, hn, hkn, hfn⟩ := he 0 k
    exact ⟨n, ⟨hn, hfn⟩, hkn⟩
  · obtain ⟨n, hn, hkn, hfn⟩ := he 1 k
    exact ⟨n, ⟨hn, fun h ↦ one_ne_zero (hfn.symm.trans h)⟩, hkn⟩

/-- The splitting number is at most the least cardinality of a nonmeagre set. -/
theorem splittingNumber_le_meagreUniformityNumber :
    splittingNumber ≤ meagreUniformityNumber := by
  have he : {κ | ∃ F : Set (ℕ → ℕ), ¬IsMeagre F ∧ #F = κ}.Nonempty :=
    ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  obtain ⟨F, hf, hc⟩ := csInf_mem he
  exact (isSplitting_of_not_isMeagre hf).splittingNumber_le.trans (mk_image_le.trans_eq hc)

end TopologyByExample.CardinalCharacteristics
