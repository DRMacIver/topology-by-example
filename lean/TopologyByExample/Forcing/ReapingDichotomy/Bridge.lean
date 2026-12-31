/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Codes
public import TopologyByExample.Forcing.ReapingDichotomy.Dichotomy

/-!
# The P-ideal dichotomy in the universe

Codes translate both alternatives. To pass from a countable family
covering the domain to an enumeration by the naturals, include the
empty set, so that the empty domain is covered by the same argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Set TransitiveModel ThinSets CoverGames UniverseCode

namespace PIdealDichotomyIn

variable {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X) {I : Set (Set α)}

private theorem homogeneous_iff :
    HasHomogeneous univ X (c.pow.subsetCode I) ↔
      ∃ Y : Set α, ¬ Y.Countable ∧ ∀ A ⊆ Y, A.Countable → A ∈ I := by
  unfold HasHomogeneous
  rw [c.ex_sub_iff]
  refine exists_congr fun Y ↦ and_congr c.countable_iff.not ⟨?_, ?_⟩
  · exact fun h A hs hc ↦ c.pow.enc_mem.mp (h _ (mem_univ _)
      (c.subsetCode_subset_iff.mpr hs) (c.countable_iff.mpr hc))
  intro h A _ hs hc
  have ha : A ⊆ X := fun _ hx ↦ c.subsetCode_subset Y (hs hx)
  obtain ⟨a, rfl⟩ := (c.pow.mem_iff _).mp (mem_powersetIn_univ.mpr ha)
  exact c.pow.enc_mem.mpr (h a (c.subsetCode_subset_iff.mp hs) (c.countable_iff.mp hc))

private theorem orthogonal_iff {B : Set α} :
    Orthogonal univ X (c.pow.subsetCode I) (c.subsetCode B) ↔ ∀ A ∈ I, (B ∩ A).Finite := by
  rw [Orthogonal, and_iff_right (c.subsetCode_subset _), c.pow.all_subset_iff]
  refine forall₂_congr fun A _ ↦ ?_
  change c.subsetCode A ∩ c.subsetCode B ∈ finSubsetsIn univ X ↔ _
  rw [← c.subsetCode_inter, c.mem_finSubsets, inter_comm]

private theorem cover_iff :
    CountablyCovered univ X (c.pow.subsetCode I) ↔
      ∃ C : ℕ → Set α, (⋃ n, C n) = univ ∧ ∀ n, ∀ A ∈ I, (C n ∩ A).Finite := by
  constructor
  · rintro ⟨D, -, hd, ho, hs⟩
    have hD : D ⊆ powersetIn univ X := fun _ hb ↦ mem_powersetIn_univ.mpr (ho _ hb).1
    obtain ⟨d, rfl⟩ : ∃ d, c.pow.subsetCode d = D :=
      (c.pow.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hD)
    obtain ⟨C, hC⟩ := ((c.pow.countable_iff.mp hd).insert (∅ : Set α)).exists_eq_range
      (Set.insert_nonempty _ _)
    refine ⟨C, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
    · obtain ⟨B, hb, hx⟩ := hs _ (c.mem x)
      obtain ⟨b, hbd, rfl⟩ := c.pow.mem_subsetCode.mp hb
      have h : b ∈ range C := hC ▸ Set.mem_insert_of_mem _ hbd
      obtain ⟨n, rfl⟩ := h
      exact mem_iUnion.mpr ⟨n, c.enc_mem.mp hx⟩
    have h : C n ∈ insert ∅ d := hC.symm ▸ mem_range_self n
    rcases h with h | h
    · rw [h]
      exact fun _ _ ↦ finite_empty.inter_of_left _
    exact (orthogonal_iff c).mp (ho _ (c.pow.enc_mem.mpr h))
  rintro ⟨C, hC, ho⟩
  refine ⟨_, mem_univ _, c.pow.countable_iff.mpr (countable_range C),
    c.pow.all_subset_iff.mpr ?_, c.all_iff.mpr ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (orthogonal_iff c).mpr (ho n)
  intro x
  obtain ⟨n, hx⟩ := mem_iUnion.mp (show x ∈ ⋃ n, C n from hC.symm ▸ mem_univ x)
  exact ⟨_, c.pow.enc_mem.mpr (mem_range_self n), c.enc_mem.mpr hx⟩

/-- In the universe the internal dichotomy applies to all types, and conversely. -/
theorem univ_iff :
    PIdealDichotomyIn (univ : Set ZFSet.{0}) ↔ ∀ α : Type, PIdealDichotomy α := by
  constructor
  · intro h α I hf hc hm hu hp
    obtain ⟨X, ⟨c⟩⟩ := exists_code α
    exact ((homogeneous_iff c).or (cover_iff c)).mp
      (h X (mem_univ _) _ (mem_univ _) ((code_ideal c).mpr ⟨hf, hc, hm, hu, hp⟩))
  intro h X _ I _ S
  obtain ⟨α, ⟨c⟩⟩ := exists_type X
  have hi : I ⊆ powersetIn univ X := fun _ ha ↦ mem_powersetIn_univ.mpr (S.sub ha)
  obtain ⟨i, rfl⟩ : ∃ i, c.pow.subsetCode i = I :=
    (c.pow.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hi)
  obtain ⟨hf, hc, hm, hu, hp⟩ := (code_ideal c).mp S
  exact ((homogeneous_iff c).or (cover_iff c)).mpr (h α i hf hc hm hu hp)

end PIdealDichotomyIn

end TopologyByExample.Forcing
