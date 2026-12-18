/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTree
public import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# The cofinite dyadic tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DyadicTree

open DyadicTree.Tree

instance : SequentialSpace CofiniteTree where
  isClosed_of_seq S hs := by
    apply isOpen_compl_iff.mp
    constructor
    · intro ht
      by_contra hn
      have hbad : ∀ N : ℕ, ∃ x : CofiniteTree, x ∈ tailSet N ∧ x ∈ S := by
        intro N
        by_contra! h
        exact hn ⟨N, fun x hx ↦ h x hx⟩
      choose u hu hv using hbad
      apply ht
      refine hs hv (tendsto_nhds.mpr fun U ho hU ↦ ?_)
      obtain ⟨N, hN⟩ := ho.1 hU
      exact (eventually_ge_atTop N).mono fun i hi ↦ hN (tailSet_anti hi (hu i))
    intro s n hx
    apply Eventually.filter_mono Nat.cofinite_eq_atTop.le
    by_contra hn
    have hbad : ∀ N : ℕ, ∃ i ≥ N, ∃ m : ℤ,
        2 * n - 1 ≤ m ∧ m ≤ 2 * n + 1 ∧ node (i :: s) m ∈ S := by
      intro N
      obtain ⟨i, hi, hb⟩ := frequently_atTop.mp (not_eventually.mp hn) N
      refine ⟨i, hi, ?_⟩
      by_contra! h
      exact hb (fun m hl hr ↦ h m hl hr)
    choose i hi m hl hr hm using hbad
    apply hx
    refine hs hm (tendsto_nhds.mpr fun U ho hU ↦ ?_)
    have h := ho.2 s n hU
    have h := h.filter_mono Nat.cofinite_eq_atTop.ge
    obtain ⟨N, hN⟩ := eventually_atTop.mp h
    exact (eventually_ge_atTop N).mono fun j hj ↦ hN (i j) (hj.trans (hi j)) (m j) (hl j) (hr j)

private def oddChild (i : ℕ) : CofiniteTree := node [i] 1

private theorem tendsto_oddChild (n : ℤ) (hl : 2 * n - 1 ≤ 1) (hr : 1 ≤ 2 * n + 1) :
    Tendsto oddChild atTop (𝓝 (node [] n)) := by
  refine tendsto_nhds.mpr fun U ho hU ↦ ?_
  rw [← Nat.cofinite_eq_atTop]
  exact (ho.2 [] n hU).mono fun _ h ↦ h 1 hl hr

/-- The odd children at height one approach two neighbouring nodes. -/
theorem cofinite_not_us : ¬ UniqueSequentialLimitsSpace CofiniteTree := by
  intro h
  have he := h.eq_of_tendsto (tendsto_oddChild 0 (by omega) (by omega))
    (tendsto_oddChild 1 (by omega) (by omega))
  simp at he

/-- The two convergent sequences with their respective limits intersect in an infinite
discrete subspace. -/
theorem cofinite_not_coherent : ¬ CoherentSpace CofiniteTree := by
  intro h
  have hk := h.isCompact_inter _ _
    (tendsto_oddChild 0 (by omega) (by omega)).isCompact_insert_range
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    (tendsto_oddChild 1 (by omega) (by omega)).isCompact_insert_range
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  let U := fun i : ℕ ↦ {x : CofiniteTree | ∃ s m, x = node s m ∧
    s ≠ [] ∧ (s.length = 1 → s = [i])}
  have ho : ∀ i, IsOpen (U i) := by
    intro i
    refine ⟨by simp [U], fun s n hn ↦ Eventually.of_forall fun j m _ _ ↦ ?_⟩
    have hs : s ≠ [] := by
      rintro rfl
      simp [U] at hn
    exact ⟨_, _, rfl, by simp, by simp [hs]⟩
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U ho (by
    rintro x ⟨(rfl | ⟨i, rfl⟩), hx⟩
    · simp [oddChild] at hx
    exact mem_iUnion.mpr ⟨i, by simp [U, oddChild]⟩)
  let n := t.sup id + 1
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (ht (a := oddChild n)
    ⟨Or.inr (mem_range_self n), Or.inr (mem_range_self n)⟩)
  have he : n = i := by simpa [U, oddChild] using hu
  have hle : i ≤ t.sup id := Finset.le_sup (f := id) hi
  unfold n at he
  omega

end TopologyByExample.DyadicTree
