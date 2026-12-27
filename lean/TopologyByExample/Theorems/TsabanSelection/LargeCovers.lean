/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.GammaReductions

/-!
# Large open covers and repetition-free thinning

Each large cover of a Lindelöf space has a countable large subcover. A sequence of
countable families can be trimmed by finite deletions so that each individual member
occurs only finitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.SelectionPrinciples

/-- Large open covers, denoted by Λ. Each point belongs to infinitely many distinct
members of the cover. -/
def largeCovers (X : Type) [TopologicalSpace X] : Set (Set (Set X)) :=
  {U | IsOpenCover U ∧ ∀ x, {u ∈ U | x ∈ u}.Infinite}

variable {X : Type} [TopologicalSpace X]

theorem largeCovers_subset_openCovers : largeCovers X ⊆ openCovers X := fun _ h ↦ h.1

theorem omegaCovers_subset_largeCovers : omegaCovers X ⊆ largeCovers X := by
  intro U h
  refine ⟨h.1, fun x hf ↦ ?_⟩
  obtain ⟨u, ⟨hu, hn⟩, hx⟩ := h.2.finite_subset_avoid {x} hf
  exact hn ⟨hu, hx (Finset.mem_singleton_self x)⟩

/-- Finite removal preserves largeness of a cover. -/
theorem largeCovers_sdiff {U W : Set (Set X)} (hu : U ∈ largeCovers X) (hw : W.Finite) :
    U \ W ∈ largeCovers X := by
  have hi (x : X) : {v ∈ U \ W | x ∈ v}.Infinite :=
    by
      refine Set.Infinite.mono ?_ ((hu.2 x).sdiff hw)
      rintro u ⟨⟨hu, hx⟩, hn⟩
      exact ⟨⟨hu, hn⟩, hx⟩
  obtain ⟨x⟩ := hu.1.toIsCover.nonempty_type
  obtain ⟨_, h, _⟩ := (hi x).nonempty
  exact ⟨⟨⟨⟨_, h⟩, fun y ↦ (hi y).nonempty, fun h ↦ hu.1.not_univ h.1⟩,
    fun _ h ↦ hu.1.isOpen _ h.1⟩, hi⟩

/-- Every large open cover has a countable large subcover in a Lindelöf space. -/
theorem largeCovers_countable [LindelofSpace X] {U : Set (Set X)} (hu : U ∈ largeCovers X) :
    ∃ V ⊆ U, V ∈ largeCovers X ∧ V.Countable := by
  classical
  let : Nonempty X := hu.1.toIsCover.nonempty_type
  choose F hf he using fun (n : ℕ) (x : X) ↦ (hu.2 x).exists_subset_card_eq n
  let W (n : ℕ) (x : X) := ⋂ v ∈ F n x, v
  have ho (n x) : IsOpen (W n x) :=
    isOpen_biInter_finset fun v hv ↦ hu.1.isOpen v (hf n x hv).1
  have hcov (n) : univ ⊆ ⋃ x, W n x :=
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_iInter₂.mpr fun v hv ↦ (hf n x hv).2⟩
  choose e hc using fun n ↦ isLindelof_univ.indexed_countable_subcover (W n) (ho n) (hcov n)
  let V := ⋃ n, ⋃ j, (F n (e n j) : Set (Set X))
  have hs : V ⊆ U := iUnion_subset fun n ↦ iUnion_subset fun j ↦
    fun _ h ↦ (hf n (e n j) h).1
  have hi (x) : {v ∈ V | x ∈ v}.Infinite := by
    intro h
    let n := h.toFinset.card + 1
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc n (mem_univ x))
    have hsub : F n (e n j) ⊆ h.toFinset := fun v hv ↦
      h.mem_toFinset.mpr ⟨mem_iUnion₂.mpr ⟨n, j, hv⟩, mem_iInter₂.mp hj v hv⟩
    exact Nat.not_succ_le_self _ ((he n (e n j)).ge.trans (Finset.card_le_card hsub))
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨_, h, _⟩ := (hi x).nonempty
  exact ⟨V, hs, ⟨⟨⟨⟨_, h⟩, fun y ↦ (hi y).nonempty, fun h ↦ hu.1.not_univ (hs h)⟩,
    fun _ h ↦ hu.1.isOpen _ (hs h)⟩, hi⟩, countable_iUnion fun _ ↦
      countable_iUnion fun _ ↦ Finset.countable_toSet _⟩

omit [TopologicalSpace X] in
/-- Finite deletions suffice to make every member occur in only finitely many rows. -/
theorem trim_countable {U : ℕ → Set (Set X)} (hu : ∀ n, (U n).Countable) :
    ∃ D : ℕ → Set (Set X), (∀ n, (D n).Finite) ∧ ∀ u, ∀ᶠ n in atTop, u ∉ U n \ D n := by
  classical
  rcases (⋃ n, U n).eq_empty_or_nonempty with h | h
  · refine ⟨fun _ ↦ ∅, fun _ ↦ finite_empty, fun u ↦ Eventually.of_forall fun n hn ↦ ?_⟩
    exact notMem_empty u (h ▸ mem_iUnion.mpr ⟨n, hn.1⟩)
  obtain ⟨e, he⟩ := (countable_iUnion hu).exists_eq_range h
  refine ⟨fun n ↦ e '' Iic n, fun n ↦ (finite_Iic n).image e, fun u ↦ ?_⟩
  by_cases hm : u ∈ ⋃ n, U n
  · rw [he] at hm
    obtain ⟨j, rfl⟩ := hm
    filter_upwards [eventually_ge_atTop j] with n hn h
    exact h.2 (mem_image_of_mem e hn)
  · exact Eventually.of_forall fun n h ↦ hm (mem_iUnion.mpr ⟨n, h.1⟩)

/-- Thin a sequence of large covers without preserving any member infinitely often. -/
theorem thin_large [LindelofSpace X] {U : ℕ → Set (Set X)} (hu : ∀ n, U n ∈ largeCovers X) :
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n) ∧ (∀ n, V n ∈ largeCovers X) ∧
      ∀ u, ∀ᶠ n in atTop, u ∉ V n := by
  choose W hw hm hc using fun n ↦ largeCovers_countable (hu n)
  obtain ⟨D, hd, he⟩ := trim_countable hc
  exact ⟨fun n ↦ W n \ D n, fun n ↦ sdiff_subset.trans (hw n),
    fun n ↦ largeCovers_sdiff (hm n) (hd n), he⟩

/-- The analogous thinning for sequences of γ-covers needs no Lindelöf hypothesis. -/
theorem thin_gamma {U : ℕ → Set (Set X)} (hu : ∀ n, U n ∈ gammaCovers X) :
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n) ∧ (∀ n, V n ∈ gammaCovers X) ∧
      ∀ u, ∀ᶠ n in atTop, u ∉ V n := by
  choose w hw hi using fun n ↦ (hu n).2.exists_injective_seq
  obtain ⟨D, hd, he⟩ := trim_countable (fun n ↦ countable_range (w n))
  let V (n) := range (w n) \ D n
  have hs (n) : V n ⊆ U n := sdiff_subset.trans (range_subset_iff.mpr (hw n))
  refine ⟨V, hs, fun n ↦ ?_, he⟩
  have hinf : (V n).Infinite := (infinite_range_of_injective (hi n)).sdiff (hd n)
  have hfin (x) : {v ∈ V n | x ∉ v}.Finite :=
    ((hu n).2.finite_missing x).subset fun _ h ↦ ⟨hs n h.1, h.2⟩
  have hc : IsCover (V n) := by
    refine ⟨hinf.nonempty, fun x ↦ ?_, fun h ↦ (hu n).1.not_univ (hs n h)⟩
    obtain ⟨v, hv, h⟩ := (hinf.sdiff (hfin x)).nonempty
    exact ⟨v, hv, by_contra fun hx ↦ h ⟨hv, hx⟩⟩
  exact ⟨⟨hc, fun _ h ↦ (hu n).1.isOpen _ (hs n h)⟩, hc, hinf, hfin⟩

end TopologyByExample.SelectionPrinciples
