/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Fusion
public import TopologyByExample.OpenProblems.Resolved.Triangle.Join
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The generic assignment of bits

The projection clause gives representatives for arbitrary generic rows on any
square in the filter. Each omitted column admits a fresh bit of value one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p q s u j A : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The union of the matrices in the generic filter. -/
def matrix (M : Set ZFSet.{u}) [TransitiveModel M] (G : Set ZFSet.{u}) :=
  ZFSet.pairSep (fun s b ↦ ∃ p ∈ genericSet (poset M) G, b ∈ row p s)
    (finSubsetsIn M (K M)) (bits (K M))

theorem matrix_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hsub : M ⊆ N)
    (hm : genericSet (poset M) G ∈ N) : matrix M G ∈ N :=
  pairSep_mem (by unfold row line right; zfdef)
    (hsub (finSubsetsIn_mem (km M))) (bits_mem (hsub (km M)))

theorem matrix_old (hg : IsGeneric (poset M) G) (hp : p ∈ G)
    (hs : s ∈ finSubsetsIn M (labels p)) :
    EqOn (bits (labels p)) (line (matrix M G) s) (row p s) := by
  intro b hb
  have h := sub (hg.subset hp)
  rw [mem_line, matrix, pair_mem_pairSep]
  refine ⟨?_, fun e ↦ ⟨fin_mono (lm (hg.subset hp)) (km M) h hs, bits_mono h hb, p,
    (mem_genericSet hg.subset).mpr hp, e⟩⟩
  rintro ⟨_, _, q, hq, he⟩
  have hq' := (mem_genericSet hg.subset).mp hq
  obtain ⟨r, _, hrp, hrq⟩ := hg.directed hp hq'
  obtain ⟨hxq, hbq⟩ := pair_mem_prod.mp (mat_sub (hg.subset hq') (mem_line.mp he))
  exact ((le_iff.mp hrp).2.2.2.1 _ hs _ hb).mp
    (((le_iff.mp hrq).2.2.2.1 _ hxq _ hbq).mpr he)

theorem covered (hg : IsGeneric (poset M) G) (ha : A ∈ M)
    (hc : IsCountableIn M A) (hs : A ⊆ K M) : ∃ p ∈ G, A ⊆ labels p := by
  refine hg.meets_of_refinements (F := fun p ↦ A ⊆ labels p)
    (by unfold labels left; zfdef) ?_
  intro p hp
  obtain ⟨q, he, hq⟩ := include_set (hg.subset hp) ha hc hs
  exact ⟨q, he.mem_left, he, hq⟩

theorem has_row (hg : IsGeneric (poset M) G) (hs : s ∈ finSubsetsIn M (K M)) :
    ∃ p ∈ G, s ∈ finSubsetsIn M (labels p) := by
  have hm := mem_of_mem_finSubsetsIn (km M) hs
  have hf := finite_of_mem_finSubsetsIn (km M) hs
  obtain ⟨p, hp, he⟩ := covered hg hm (isCountableIn_of_finite hm hf)
    (subset_of_mem_finSubsetsIn (km M) hs)
  exact ⟨_, hp, mem_finSubsetsIn_of_finite (lm (hg.subset hp)) hf he⟩

theorem has_label (hg : IsGeneric (poset M) G) (hj : j ∈ K M) : ∃ p ∈ G, j ∈ labels p := by
  obtain ⟨p, hp, h⟩ := has_row hg (singleton_mem_finSubsetsIn (km M) hj)
  exact ⟨_, hp, subset_of_mem_finSubsetsIn (lm (hg.subset hp)) h (mem_singleton.mpr rfl)⟩

theorem projects (hg : IsGeneric (poset M) G) (hp : p ∈ G)
    (hs : s ∈ finSubsetsIn M (K M)) :
    ∃ t ∈ finSubsetsIn M (labels p),
      EqOn (bits (labels p)) (line (matrix M G) s) (line (matrix M G) t) := by
  obtain ⟨q, hq, hq'⟩ := has_row hg hs
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  have hsr := inc_fin hrq hq'
  obtain ⟨t, ht, he⟩ := (le_iff.mp hrp).2.2.2.2 _ hsr
  exact ⟨_, ht, ((matrix_old hg hr hsr).mono (bits_mono (inc hrp))).trans
    (he.trans (matrix_old hg hp ht).symm)⟩

theorem all_bits (hg : IsGeneric (poset M) G) (hp : p ∈ G)
    (hu : u ∈ finSubsetsIn M (bits (K M))) :
    ∃ r ∈ G, (poset M).Le r p ∧ u ∈ finSubsetsIn M (bits (labels r)) := by
  have hm := bits_mem (km M)
  obtain ⟨r, hr, he, h⟩ := filter_finite_lower_bound _ hg.toIsFilter hm hu hp
    (P := fun b t ↦ b ∈ bits (labels t)) (by
      intro b hb
      obtain ⟨j, hj, i, hi, rfl⟩ := mem_prod.mp (subset_of_mem_finSubsetsIn hm hu hb)
      obtain ⟨t, ht, ht'⟩ := has_label hg hj
      obtain ⟨v, hv, hv'⟩ := has_label hg hi
      obtain ⟨w, hw, hwt, hwv⟩ := hg.directed ht hv
      exact ⟨w, hw, pair_mem_prod.mpr ⟨inc hwt ht', inc hwv hv'⟩⟩)
  refine ⟨r, hr, he, mem_finSubsetsIn_of_finite (bits_mem (lm (hg.subset hr)))
    (finite_of_mem_finSubsetsIn hm hu) ?_⟩
  intro b hb
  obtain ⟨t, _, hbt, hrt⟩ := h _ hb
  exact bits_mono (inc hrt) hbt

theorem matrix_one (hg : IsGeneric (poset M) G) (hs : s ∈ finSubsetsIn M (K M))
    (hj : j ∈ K M) : (∃ i ∈ aleph1In M, pair j i ∈ line (matrix M G) s) ↔ j ∉ s := by
  constructor
  · rintro ⟨i, _, he⟩
    obtain ⟨_, _, p, hp, hh⟩ := pair_mem_pairSep.mp (mem_line.mp he)
    have hp' := hg.subset ((mem_genericSet hg.subset).mp hp)
    have hu := (pair_mem_prod.mp (mat_sub hp' (mem_line.mp hh))).1
    obtain ⟨hj', hi⟩ := row_bits hp' hh
    exact ((good hp' hu hj' hi).1 hh).1
  intro hn
  have hw := aleph1In_mem (M := M)
  have hm := mem_of_mem_finSubsetsIn (km M) hs
  have hj' := trans (km M) hj
  obtain ⟨p, hp, ht⟩ := hg.meets_of_refinements
    (F := fun p ↦ ∃ i ∈ aleph1In M, pair j i ∈ row p s)
    (by unfold row line right; zfdef) (by
      intro p hp
      have hr := hg.subset hp
      have hi : ∃ i ∈ aleph1In M, i ∉ labels p := by
        by_contra! h
        exact not_isCountableIn_aleph1In (isCountableIn_of_subset hw (lm hr) h (small hr))
      obtain ⟨i, hi, hn'⟩ := hi
      have hi' := trans hw hi
      have hc := isCountableIn_of_finite hm (finite_of_mem_finSubsetsIn (km M) hs)
      let B := labels p ∪ s
      have hb : B ∈ M := union_mem (lm hr) hm
      have hb' := insert_mem hj' hb
      have hbc := isCountableIn_union (lm hr) hm (small hr) hc
      have ea : B ⊆ K M := fun _ e ↦ (mem_union.mp e).elim (sub hr ·)
        (subset_of_mem_finSubsetsIn (km M) hs ·)
      have ei : i ∈ K M := (prm M).ord.subset_of_mem (prm M).wk hi
      have eb : insert j B ⊆ K M := fun _ e ↦
        (mem_insert_iff.mp e).elim (fun e ↦ e.symm ▸ hj) (ea ·)
      let A := insert i (insert j B)
      have ha : A ∈ M := insert_mem hi' hb'
      have es : B ⊆ A := fun _ e ↦ mem_insert_iff.mpr (.inr (mem_insert_iff.mpr (.inr e)))
      obtain ⟨q, he, _, hh⟩ := expand hr ha
        (isCountableIn_insert hi' hb' (isCountableIn_insert hj' hb hbc))
        (fun _ e ↦ (mem_insert_iff.mp e).elim (fun e ↦ e.symm ▸ ei) (eb ·))
        (fun _ e ↦ es (mem_union.mpr (.inl e)))
      have he' := mem_finSubsetsIn_of_finite ha (finite_of_mem_finSubsetsIn (km M) hs)
        (fun _ e ↦ es (mem_union.mpr (.inr e)))
      exact ⟨q, he.mem_left, he, i, hi, hh _ he' _ (mem_insert_iff.mpr (.inr (mem_insert _ _)))
        _ (mem_insert _ _) hi hn' hn⟩)
  obtain ⟨i, hi, he⟩ := ht
  exact ⟨i, hi, mem_line.mpr (pair_mem_pairSep.mpr ⟨hs, pair_mem_prod.mpr
    ⟨hj, (prm M).ord.subset_of_mem (prm M).wk hi⟩, p, (mem_genericSet hg.subset).mpr hp, he⟩)⟩

end TopologyByExample.Forcing.Triangle
