/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEmbedding
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.TinyBundle027

/-!
# Open envelopes from countable paracompactness

Choose a descending sequence of open envelopes in the old space with
empty intersection of closures. A basic open set used at one stage
must miss all sufficiently late envelopes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Filter Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem countably_metacompact [CountablyParacompactSpace X] :
    CountablyMetacompactSpace M.Space := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hf hm hh
  let A (n) := old (M := M) ⁻¹' F n
  have he : ⋂ n, A n = ∅ := by
    unfold A
    rw [← preimage_iInter, hh, preimage_empty]
  obtain ⟨U, ho, hs, hm', hu⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
      (F := A) (fun n ↦ (hf n).preimage M.old_continuous)
      (fun _ _ h ↦ preimage_mono (hm h)) he
  let B (n) := {i : M.core.base | i.val ⊆ U n ∧ ∃ m, i.val ⊆ (U m)ᶜ}
  let W (n) := (⋃ i ∈ B n, M.patch i n) ∪ (⋃ a, ⋃ _ : limit a ∈ F n, M.tail a n) ∪
    ⋃ k, ⋃ _ : added k ∈ F n, {added k}
  have hoW (n) : IsOpen (W n) :=
    ((isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ M.patch_open i n).union
      (isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ M.tail_open a n)).union
      (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ M.singleton_open k)
  have miss (x : X) : ∃ m, x ∉ closure (U m) := by
    by_contra! h
    exact (show x ∉ ⋂ n, closure (U n) by rw [hu]; exact notMem_empty x) (mem_iInter.mpr h)
  refine ⟨W, hoW, ?_, eq_empty_of_forall_notMem ?_⟩
  · rintro n (x | k | a) hx
    · obtain ⟨m, h⟩ := miss x
      obtain ⟨V, hv, hxV, ht⟩ := M.core.basis.exists_subset_of_mem_open
        (show x ∈ U n ∩ (closure (U m))ᶜ from ⟨hs n hx, h⟩)
        ((ho n).inter isClosed_closure.isOpen_compl)
      refine .inl (.inl (mem_iUnion₂.mpr ⟨⟨V, hv⟩, ?_, old_patch.mpr hxV⟩))
      exact ⟨ht.trans inter_subset_left, m,
        (ht.trans inter_subset_right).trans (compl_subset_compl.mpr subset_closure)⟩
    · exact .inr (mem_iUnion₂.mpr ⟨k, hx, rfl⟩)
    exact .inl (.inr (mem_iUnion₂.mpr ⟨a, hx, limit_tail.mpr rfl⟩))
  intro y hy
  have late : ∃ n, y ∉ F n := by
    by_contra! h
    exact (show y ∉ ⋂ n, F n by rw [hh]; exact notMem_empty y) (mem_iInter.mpr h)
  obtain ⟨n, hn⟩ := late
  have aux (m : ℕ) (hmn : n ≤ m) :
      (∃ i ∈ B m, y ∈ M.patch i m) ∨ (∃ a, limit a ∈ F m ∧ y ∈ M.tail a m) := by
    rcases mem_iInter.mp hy m with h | h
    · exact h.imp (fun h ↦ by
        obtain ⟨i, hi, ht⟩ := mem_iUnion₂.mp h
        exact ⟨i, hi, ht⟩) (fun h ↦ by
        obtain ⟨a, ha, ht⟩ := mem_iUnion₂.mp h
        exact ⟨a, ha, ht⟩)
    obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp h
    exact (hn (hm hmn ((mem_singleton_iff.mp h).symm ▸ hk))).elim
  cases y with
  | old x =>
    obtain ⟨m, h⟩ := miss x
    rcases aux (max n m) (le_max_left _ _) with ⟨i, hi, hp⟩ | ⟨_, _, ht⟩
    · exact h (subset_closure (hm' (le_max_right _ _) (hi.1 (old_patch.mp hp))))
    exact old_tail ht
  | added k =>
    have h := lt_of_lt_of_le (Nat.lt_succ_self k) (le_max_right n (k + 1))
    rcases aux _ (le_max_left n (k + 1)) with ⟨_, _, hp⟩ | ⟨_, _, ht⟩
    · exact h.not_ge (added_patch.mp hp).2
    exact h.not_ge (added_tail.mp ht).2
  | limit a =>
    have patch (m) (hmn : n ≤ m) : ∃ i ∈ B m, i.val ∈ M.point a.val := by
      rcases aux m hmn with ⟨i, hi, hp⟩ | ⟨b, hb, ht⟩
      · exact ⟨i, hi, limit_patch.mp hp⟩
      exact (hn (hm hmn ((limit_tail.mp ht).symm ▸ hb))).elim
    obtain ⟨i, ⟨_, r, hi⟩, hp⟩ := patch n le_rfl
    obtain ⟨j, hj, hq⟩ := patch (max n r) (le_max_left _ _)
    obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem
      (inter_mem (show i.val ∈ (M.point a.val : Filter X) from hp) hq)
    exact hi hx (hm' (le_max_right _ _) (hj.1 hy))

end TopologyByExample.EscapingTraces.Data
