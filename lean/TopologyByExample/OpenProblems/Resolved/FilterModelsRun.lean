/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsWide

/-!
# Skeletons which are wide for a growing family of sets

A run of the skeleton construction may be accompanied by an increasing sequence of families of sets
of numbers, each stage being wide for its family. Then the result of the run is wide for the union
of the families. The proof uses an ultrafilter which avoids this union.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing.FilterMiller Set

variable {R D : ℕ → Pre → Prop} {P : ℕ → Pre} {o : Finset ℕ} {𝒜 𝒯 : Set (Set ℕ)}

/-- The result of a run is wide, provided that the dense sets can be met inside all sets of a class
`𝒯` for which the parts of the run are wide, and that the class suffices for testing bigness. -/
theorem wide_result (h : Run o R D P) (hcut : ∀ j d t, D j d → Cond d t → D j (above t d))
    (hw : ∀ n, Wide 𝒜 (P n).Z) (hne : ∀ n, ∀ z ∈ (P n).Z, z.Nonempty)
    (hF : ∀ F ⊆ 𝒜, F.Finite → (⋃₀ F)ᶜ ∈ 𝒯)
    (hT : ∀ A ∈ 𝒯, ∀ B ∈ 𝒯, ∀ a : ℕ, A ∩ B ∩ {b | a < b} ∈ 𝒯)
    (hd : ∀ s ∈ Run.nodes P, ∀ A ∈ 𝒯, Cond (Run.part P s A) s → Wide 𝒜 (Run.part P s A).Z →
      ∀ j, ∃ d t, D j d ∧ Cond d t ∧ t ≠ s ∧ Below' d (Run.part P s A))
    (hbig : ∀ B ∈ 𝒯, (∀ (k : ℕ) (c : ℕ → ℕ), (∀ n, c n < k) → (∀ v, {a | c a = v} ∈ 𝒯) →
      ∀ m : ℕ, ∃ z ∈ inside (Run.result P).Z B, z.Nonempty ∧ (∀ a ∈ z, m ≤ a) ∧
        ∃ v, ∀ a ∈ z, c a = v) → Big (inside (Run.result P).Z B)) :
    Wide 𝒜 (Run.result P).Z := by
  classical
  obtain ⟨U, hU, hUA⟩ := exists_ultrafilter_avoiding hw h.refine_succ hne
  intro F hFA hFf
  refine hbig _ (hF F hFA hFf) fun k c hc h𝒯 m ↦ ?_
  have hFU := compl_sUnion_mem hUA hFA hFf
  obtain ⟨v, hv⟩ := exists_class U hc
  obtain ⟨a, -, ham, z, haz, hz, hp⟩ := Run.exists_core hU (Filter.inter_mem hv hFU) m
  let A := {b | c b = v} ∩ (⋃₀ F)ᶜ ∩ {b | a < b}
  have hA : A ∈ U := Filter.inter_mem (Filter.inter_mem hv hFU)
    (tail_mem (Z := (P 0).Z) (fun A hA _ ↦ hU A hA 0) (a + 1))
  have hx (s : Finset ℕ) : ∃ x : Finset ℕ, (∀ b ∈ x, b ∈ A) ∧
      (s ∈ Run.nodes P → x.Nonempty ∧ s ∪ x ∈ Run.nodes P) := by
    by_cases hs : s ∈ Run.nodes P
    · have hW : Wide 𝒜 (Run.part P s A).Z := fun G hG hGf ↦ by
        refine Big.mono (Run.pool_big hU (Filter.inter_mem hA (compl_sUnion_mem hUA hG hGf)) s) ?_
        exact fun y hy ↦ ⟨⟨hy.1, fun b hb ↦ (hy.2.1 b hb).1, hy.2.2⟩, fun b hb ↦ (hy.2.1 b hb).2⟩
      obtain ⟨t, ht, hst, hts, htA⟩ := h.exists_node hcut hs
        (hd s hs _ (hT _ (h𝒯 v) _ (hF F hFA hFf) a) (h.part_cond hs (Run.pool_big hU hA s)) hW)
      refine ⟨t \ s, fun b hb ↦ ?_, fun _ ↦ ⟨?_, ?_⟩⟩
      · exact htA b (Finset.mem_sdiff.mp hb).1 (Finset.mem_sdiff.mp hb).2
      · exact Finset.sdiff_nonempty.mpr fun h' ↦ hts (h'.antisymm hst.1)
      · rwa [Finset.union_sdiff_of_subset hst.1]
    · exact ⟨∅, by simp, fun h ↦ (hs h).elim⟩
  choose x hxA hx using hx
  let e := (Finset.range (2 ^ a)).biUnion fun n ↦ x (fs n)
  have he : ∀ b ∈ e, b ∈ A := fun b hb ↦ by
    obtain ⟨n, -, hb⟩ := Finset.mem_biUnion.mp hb
    exact hxA _ b hb
  refine ⟨z ∪ e, ⟨⟨hp e, fun s hs hsz ↦ ?_⟩, fun b hb ↦ ?_⟩, ⟨a, Finset.mem_union_left _ haz⟩,
    fun b hb ↦ ?_, v, fun b hb ↦ ?_⟩
  · refine ⟨x s, fun b hb ↦ Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨code s, Finset.mem_range.mpr ?_, by simpa using hb⟩), (hx s hs).1, (hx s hs).2⟩
    exact lt_two_pow fun b hb ↦ hsz b (by simpa using hb) a (Finset.mem_union_left _ haz)
  · rcases Finset.mem_union.mp hb with hb | hb
    · exact (hz b hb).1.2
    · exact (he b hb).1.2
  · rcases Finset.mem_union.mp hb with hb | hb
    · exact ham.trans (hz b hb).2
    · exact ham.trans (he b hb).2.le
  · rcases Finset.mem_union.mp hb with hb | hb
    · exact (hz b hb).1.1
    · exact (he b hb).1.1

/-- If the result of a run is wide, then it is a condition. -/
theorem result_cond (h : Run o R D P) (hw : Wide 𝒜 (Run.result P).Z) : Cond (Run.result P) o where
  big := hw.big
  stem := h.stem_mem
  ext _ hs := h.nodes_ext hs
  step _ hs _ hz hsz := hz.2 _ hs hsz

/-- Increasing families: each stage is wide for the union. -/
theorem wide_iUnion {Z : ℕ → Set (Finset ℕ)} {ℬ : ℕ → Set (Set ℕ)} (hB : Monotone ℬ)
    (hw : ∀ n, Wide (ℬ n) (Z n)) (hr : ∀ n, Refine (Z (n + 1)) (Z n))
    (hne : ∀ n, ∀ z ∈ Z n, z.Nonempty) (n : ℕ) : Wide (⋃ i, ℬ i) (Z n) := by
  have hmono : ∀ {m n}, m ≤ n → Refine (Z n) (Z m) := fun {m n} h ↦ by
    induction h with
    | refl => exact .refl _
    | step _ ih => exact (hr _).trans ih
  intro F hF hf
  obtain ⟨m, hm⟩ : ∃ m, F ⊆ ℬ m := by
    induction F, hf using Set.Finite.induction_on with
    | empty => exact ⟨0, empty_subset _⟩
    | @insert A F _ _ ih =>
      obtain ⟨m, hm⟩ := ih ((subset_insert _ _).trans hF)
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hF (mem_insert _ _))
      exact ⟨max m k, insert_subset (hB (le_max_right _ _) hk) (hm.trans (hB (le_max_left _ _)))⟩
  exact (hw (max m n) F (hm.trans (hB (le_max_left _ _))) hf).refine (hmono (le_max_right _ _))
    (hne n)

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
