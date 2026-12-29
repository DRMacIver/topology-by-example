/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Suitable
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Avoid

/-!
# Avoiding countably many members of an ideal

If no family captures convergent tails, apply this to increasing finite
unions. Pick a subsequence missing the first n sets at stage n.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

variable {G : Type} [Group G] [TopologicalSpace G] {J : Set G → Prop}

open AnalyticGroups FrechetGroups.Nowhere

/-- Failure of capture gives a sequence avoiding each small set eventually. -/
theorem diagonal (h₁ : J {1}) (hu : ∀ A, J A → ∀ B, J B → J (A ∪ B))
    (hn : ¬ Captures 1 J) (N : ℕ → Set G) (hs : ∀ i, J (N i)) :
    ∃ u : ℕ → G, (∀ n, u n ≠ 1) ∧ Tendsto u atTop (𝓝 1) ∧
      ∀ j, ∀ᶠ n in atTop, u n ∉ N j := by
  let F : ℕ → Set G := Nat.rec ({1} ∪ N 0) fun i A ↦ A ∪ N (i + 1)
  have hf (i) : J (F i) := by
    induction i with
    | zero => exact hu _ h₁ _ (hs 0)
    | succ i ih => exact hu _ ih _ (hs _)
  have hm : Monotone F := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hs' (i) : N i ⊆ F i := by
    cases i <;> exact subset_union_right
  have hex : ∃ s : ℕ → G, Tendsto s atTop (𝓝 1) ∧
      ∀ i, ¬ ∀ᶠ n in atTop, s n ∈ F i := by
    by_contra! h
    exact hn ⟨F, hf, h⟩
  obtain ⟨s, ht, ha⟩ := hex
  have h (i) : ∃ n, i ≤ n ∧ s n ∉ F i := by
    by_contra! h
    exact ha i (eventually_atTop.mpr ⟨i, h⟩)
  choose f hge he using h
  refine ⟨s ∘ f, fun i hi ↦ he i ?_, ht.comp (tendsto_atTop_mono hge tendsto_id),
    fun j ↦ (eventually_ge_atTop j).mono fun n hn h ↦ he n (hm hn (hs' j h))⟩
  change s (f i) = 1 at hi
  exact hm (Nat.zero_le i) (Or.inl (mem_singleton_iff.mpr hi))

/-- An infinite convergent set almost disjoint from each set in a countable family. -/
theorem avoid [T2Space G] (hj : Suitable J) (hn : ¬ Captures 1 J)
    {ι : Type} [Countable ι] [Nonempty ι] (N : ι → Set G) (hs : ∀ j, J (N j)) :
    ∃ E : Set G, E.Infinite ∧ Converges 1 E ∧ ∀ j, (E ∩ N j).Finite := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ι
  obtain ⟨u, hu, ht, he⟩ := diagonal (hj.small _ (finite_singleton 1)) hj.union hn
    (N ∘ f) fun i ↦ hs _
  refine ⟨range u, fun hfin ↦ ?_, converges_range ht, fun j ↦ ?_⟩
  · obtain ⟨n, h⟩ := hfin.isClosed.mem_of_tendsto ht (.of_forall fun n ↦ mem_range_self n)
    exact hu n h
  obtain ⟨i, rfl⟩ := hf j
  obtain ⟨k, hk⟩ := eventually_atTop.mp (he i)
  refine ((finite_lt_nat k).image u).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, lt_of_not_ge fun hl ↦ hk m hl hm, rfl⟩

end TopologyByExample.OpenProblems.Resolved.IdealGroups
