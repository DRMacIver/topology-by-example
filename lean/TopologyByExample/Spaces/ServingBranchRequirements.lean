/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ServingBranchChoose

/-!
# Preserving countable families when adding branches

A sequence of sets serves a finite list of branches if the entire list of
supports together with any finitely many points lies in one of its terms.
We extend this guarantee to a new branch whenever it holds for an old list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ServingBranch

open SplitBranch

variable {X : Type} [Levels X] {S T : Set (Branch X)} {K : Set X} {t : ℝ}
  {W : Set (ℕ → Set X)} {V : ℕ → Set X} {s : Finset (Branch X)}

/-- The member containing any given point reaches above its height apart from
a small set, as witnessed by the current family of branches. -/
def Available (S : Set (Branch X)) (V : ℕ → Set X) : Prop :=
  ∀ n, ∀ x ∈ V n, Room S (height x) (V n)

theorem Available.mono (h : Available S V) (hst : S ⊆ T) : Available T V :=
  fun n x hx ↦ (h n x hx).mono hst le_rfl

/-- The sequence covers these supports together with any finitely many points. -/
def Serves (V : ℕ → Set X) (s : Finset (Branch X)) : Prop :=
  ∀ F : Finset X, ∃ n, carrier s F ⊆ V n

open Classical in
/-- The new branch is covered simultaneously with each list of old supports
that the given sequences already cover. -/
def Preserves (S : Set (Branch X)) (W : Set (ℕ → Set X)) (B : Branch X) : Prop :=
  ∀ V ∈ W, Available S V → ∀ s : Finset (Branch X), ↑s ⊆ S →
    Serves V s → Serves V (insert B s)

theorem countable_lists (hs : S.Countable) :
    {s : Finset (Branch X) | ↑s ⊆ S}.Countable := by
  have h := (countable_ofPred_finite_subset hs).preimage
    (f := ((↑) : Finset (Branch X) → Set (Branch X))) Finset.coe_injective
  apply h.mono
  intro s hs
  exact ⟨s.finite_toSet, hs⟩

private def task (V : ℕ → Set X) (s : Finset (Branch X)) (F : Finset X) : Set (Set X) :=
  {U ∈ range V | carrier s F ⊆ U}

private theorem ample_task (ht : 0 ≤ t) (ha : Available S V) (h : Serves V s) (F : Finset X) :
    Ample S t (task V s F) := by
  classical
  intro P
  obtain ⟨x, hx, -⟩ := Levels.between (X := X) ht (lt_add_of_pos_right t zero_lt_one)
  obtain ⟨n, hn⟩ := h (insert x (F ∪ P))
  have hx' : x ∈ V n := hn (.inl (Finset.mem_insert_self _ _))
  have hF : F ⊆ insert x (F ∪ P) := Finset.subset_union_left.trans (Finset.subset_insert _ _)
  refine ⟨V n, ⟨mem_range_self _, (carrier_mono Finset.Subset.rfl hF).trans hn⟩,
    fun y hy ↦ hn (.inl ?_), (ha n x hx').mono subset_rfl hx.le⟩
  exact Finset.mem_insert_of_mem (Finset.mem_union_right _ hy)

private def requests (S : Set (Branch X)) (W : Set (ℕ → Set X)) : Set (Set (Set X)) :=
  {D | ∃ V ∈ W, Available S V ∧ ∃ s : Finset (Branch X), ↑s ⊆ S ∧
    Serves V s ∧ ∃ F, task V s F = D}

private theorem countable_requests [Countable X] (hs : S.Countable) (hw : W.Countable) :
    (requests S W).Countable := by
  have h : (⋃ V ∈ W, ⋃ s ∈ {s : Finset (Branch X) | ↑s ⊆ S}, range (task V s)).Countable :=
    hw.biUnion fun _ _ ↦ (countable_lists hs).biUnion fun _ _ ↦ countable_range _
  apply h.mono
  rintro _ ⟨V, hV, _, s, hs, _, F, rfl⟩
  exact mem_iUnion₂.mpr ⟨V, hV, mem_iUnion₂.mpr ⟨s, hs, F, rfl⟩⟩

private theorem preserving_branch [Countable X] (hs : S.Countable) (hw : W.Countable)
    (hb : ∃ b, ∀ x ∈ K, height x < b) (hn : ¬Small S K) :
    ∃ B : Branch X, (∀ C ∈ S, (B.support ∩ C.support).Finite) ∧ Preserves S W B ∧
      B.lower.Infinite ∧ B.lower ⊆ K ∧ B.upper ⊆ Kᶜ := by
  classical
  obtain ⟨t, ht⟩ := exists_supply hb hn
  have hd : ∀ D ∈ requests S W, Ample S t D := by
    rintro _ ⟨V, _, ha, s, _, h, F, rfl⟩
    exact ample_task ht.1 ha h F
  obtain ⟨B, hB, hK, h⟩ := choose_branch ht hs (countable_requests hs hw) hd
  refine ⟨B, hB, ?_, hK⟩
  intro V hV ha s hsub hv F
  have hmem : task V s F ∈ requests S W := ⟨V, hV, ha, s, hsub, hv, F, rfl⟩
  obtain ⟨_, ⟨⟨n, rfl⟩, hF⟩, hB⟩ := h _ hmem
  refine ⟨n, ?_⟩
  rintro x (hx | hx)
  · exact hF (.inl hx)
  obtain ⟨C, hC, hmemC⟩ := mem_iUnion₂.mp hx
  rcases Finset.mem_insert.mp hC with rfl | hc
  · exact hB hmemC
  exact hF (.inr (mem_iUnion₂.mpr ⟨C, hc, hmemC⟩))

/-- A single stage simultaneously preserves the given sequences and detects the
proposed bounded set if it is not small. -/
theorem stage [Countable X] (hs : S.Countable) (hw : W.Countable) (K : Set X) :
    ∃ B : Branch X, (∀ C ∈ S, (B.support ∩ C.support).Finite) ∧ Preserves S W B ∧
      ((∃ b, ∀ x ∈ K, height x < b) → ¬Small S K →
        B.lower.Infinite ∧ B.lower ⊆ K ∧ B.upper ⊆ Kᶜ) := by
  by_cases h : (∃ b, ∀ x ∈ K, height x < b) ∧ ¬Small S K
  · obtain ⟨B, had, hp, hd⟩ := preserving_branch hs hw h.1 h.2
    exact ⟨B, had, hp, fun _ _ ↦ hd⟩
  obtain ⟨B, had, hp, -⟩ := preserving_branch hs hw ⟨1, fun _ hx ↦ hx⟩ (not_small_ray S)
  exact ⟨B, had, hp, fun hb hn ↦ (h ⟨hb, hn⟩).elim⟩

end TopologyByExample.ServingBranch
