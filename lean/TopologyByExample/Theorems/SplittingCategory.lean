/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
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

/-- Functions that omit a prescribed value on an infinite set past a given threshold form
a nowhere dense subset of Baire space. -/
theorem isNowhereDense_omit_on_infinite {A : Set ℕ} (ha : A.Infinite) (b k : ℕ) :
    IsNowhereDense {f : ℕ → ℕ | ∀ n ∈ A, k ≤ n → f n ≠ b} := by
  let S := {f : ℕ → ℕ | ∀ n ∈ A, k ≤ n → f n ≠ b}
  have hc : IsClosed S := by
    have he : S = ⋂ n ∈ A, ⋂ (_ : k ≤ n), (fun f : ℕ → ℕ ↦ f n) ⁻¹' ({b}ᶜ : Set ℕ) := by
      ext f
      simp [S]
    rw [he]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      (isClosed_discrete _).preimage (continuous_apply n)
  change interior (closure S) = ∅
  rw [hc.closure_eq]
  apply eq_empty_of_forall_notMem
  intro f hf
  have h : S ∈ 𝓝 f := mem_interior_iff_mem_nhds.mp hf
  rw [nhds_pi, Filter.mem_pi'] at h
  obtain ⟨I, t, ht, hs⟩ := h
  obtain ⟨n, hn, hn'⟩ := ha.exists_gt (max k (I.sup id))
  have hm : Function.update f n b ∈ S := hs fun i hi ↦ by
    have hne : i ≠ n := ne_of_lt ((Finset.le_sup (f := id) hi).trans_lt
      ((le_max_right _ _).trans_lt hn'))
    rw [Function.update_of_ne hne]
    exact mem_of_mem_nhds (ht i)
  exact hm n hn ((le_max_left _ _).trans hn'.le) (Function.update_self _ _ _)

/-- The zero sets of any nonmeagre family of functions split every infinite set. -/
theorem isSplitting_of_not_isMeagre {F : Set (ℕ → ℕ)} (hf : ¬IsMeagre F) :
    IsSplitting ((fun f ↦ {n | f n = 0}) '' F) := by
  intro A ha
  let bad (b k : ℕ) := {f : ℕ → ℕ | ∀ n ∈ A, k ≤ n → f n ≠ b}
  have hm : IsMeagre (⋃ b, ⋃ k, bad b k) :=
    isMeagre_iUnion fun b ↦ isMeagre_iUnion fun k ↦
      (isNowhereDense_omit_on_infinite ha b k).isMeagre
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
