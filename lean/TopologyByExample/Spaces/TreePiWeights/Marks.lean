/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle001

/-!
# A second independent family on the Kannan alphabet

Decode the last coordinate of a letter as a second test code and a spare natural number.
Varying that spare number makes any two finite assignments compatible on a row-filter set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Kannan

/-- The second set of tests on the same letters. -/
def mark (i : Bit) (d : D) : Prop :=
  read i (0, 0, reindex ℕ Aux d.2.2.2)

private theorem realize_both (s t : Finset Bit) (b c : Bit → Prop) (U : Set D) (hu : U ∈ rows) :
    ∃ d ∈ U, (∀ i ∈ s, read i d ↔ b i) ∧ (∀ i ∈ t, mark i d ↔ c i) := by
  obtain ⟨x, _, hx⟩ := rows_reserve s (by simp) b univ univ_mem
  obtain ⟨y, _, hy⟩ := rows_reserve t (by simp) c univ univ_mem
  obtain ⟨V, hv, hs⟩ := mem_bind.mp hu
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hv
  have hf := mem_cofinite.mp (mem_map.mp (hs n hn))
  let e := reindex ℕ Aux
  let a (k : ℕ) : Aux := (x.2.2.1, e.symm (y.2.2.1, k))
  have ha : Injective a := fun _ _ h ↦
    congrArg Prod.snd (e.symm.injective (congrArg Prod.snd h))
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := ((infinite_range_of_injective ha).sdiff hf).nonempty
  refine ⟨(n, 0, a k), not_not.mp hk, hx, fun i hi ↦ ?_⟩
  change read i (0, 0, e (e.symm (y.2.2.1, k))) ↔ c i
  rw [e.apply_symm_apply]
  exact hy i hi

open Classical in
/-- Adjoin every positive mark and forbid intersections over infinite lists of marks. -/
def marked : Filter D where
  sets := {W | ∃ U ∈ rows, ∃ s : Finset Bit, ∃ t : Finset (Set Bit),
    (∀ T ∈ t, T.Infinite) ∧ ∀ d ∈ U, (∀ i ∈ s, mark i d) →
      (∀ T ∈ t, ∃ i ∈ T, ¬mark i d) → d ∈ W}
  univ_sets := ⟨univ, univ_mem, ∅, ∅, by simp, fun _ _ _ _ ↦ trivial⟩
  sets_of_superset := by
    rintro _ _ ⟨U, hu, s, t, ht, hr⟩ h
    exact ⟨U, hu, s, t, ht, fun d hd hs ht ↦ h (hr d hd hs ht)⟩
  inter_sets := by
    rintro _ _ ⟨U, hu, s, t, ht, hr⟩ ⟨V, hv, a, b, hb, hp⟩
    refine ⟨U ∩ V, inter_mem hu hv, s ∪ a, t ∪ b, ?_, ?_⟩
    · exact fun T h ↦ (Finset.mem_union.mp h).elim (ht T) (hb T)
    intro d hd h k
    exact ⟨hr d hd.1 (fun i hi ↦ h i (Finset.mem_union_left _ hi))
        (fun T hT ↦ k T (Finset.mem_union_left _ hT)),
      hp d hd.2 (fun i hi ↦ h i (Finset.mem_union_right _ hi))
        (fun T hT ↦ k T (Finset.mem_union_right _ hT))⟩

theorem marked_le_rows : marked ≤ rows :=
  fun U hu ↦ ⟨U, hu, ∅, ∅, by simp, fun _ hd _ _ ↦ hd⟩

theorem mark_mem (i : Bit) : {d | mark i d} ∈ marked :=
  ⟨univ, univ_mem, {i}, ∅, by simp, fun _ _ h _ ↦ h i (by simp)⟩

theorem miss_mem {T : Set Bit} (h : T.Infinite) : {d | ∃ i ∈ T, ¬mark i d} ∈ marked := by
  classical
  exact ⟨univ, univ_mem, ∅, {T}, by simpa using h, fun _ _ _ k ↦ k T (by simp)⟩

/-- The first family of tests remains independent modulo the marked filter. -/
theorem marked_reserve : Reserve marked ∅ := by
  classical
  rintro r _ b W ⟨U, hu, s, t, ht, hr⟩
  choose f hf hnf using fun T : t ↦ (ht T T.property).exists_notMem_finset s
  let a := Finset.univ.image f
  obtain ⟨d, hd, hb, hc⟩ := realize_both r (s ∪ a) b (· ∈ s) U hu
  refine ⟨d, hr d hd ?_ ?_, hb⟩
  · exact fun i hi ↦ (hc i (Finset.mem_union_left _ hi)).mpr hi
  intro T hT
  let j : t := ⟨T, hT⟩
  have hj : f j ∈ a := Finset.mem_image_of_mem _ (Finset.mem_univ j)
  exact ⟨f j, hf j, fun h ↦ hnf j ((hc _ (Finset.mem_union_right _ hj)).mp h)⟩

end TopologyByExample.TreePiWeights
