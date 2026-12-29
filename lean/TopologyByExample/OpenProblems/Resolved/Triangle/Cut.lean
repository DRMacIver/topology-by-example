/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Restriction at a cut

Triangularity gives a representative on each initial square by intersecting the
row with its support. Thus restricting a condition yields a weaker condition.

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

variable {p q r s d A : ZFSet.{u}}

theorem factor (h : (poset M).Le p q) (g : (poset M).Le p r)
    (hs : labels q ⊆ labels r) : (poset M).Le r q := by
  have hr := g.mem_right
  have hq := h.mem_right
  have he := (le_iff.mp h).2.2
  have ge := (le_iff.mp g).2.2
  refine le_iff.mpr ⟨hr, hq, hs, fun s ht ↦ ?_, fun s ht ↦ ?_⟩
  · exact (((ge.2.1 _ (fin_mono (lm hq) (lm hr) hs ht)).mono (bits_mono hs)).symm).trans
      (he.2.1 _ ht)
  obtain ⟨t, hv, hh⟩ := he.2.2 _ (inc_fin g ht)
  exact ⟨_, hv, ((ge.2.1 _ ht).mono (bits_mono hs)).symm.trans hh⟩

theorem reduce (hp : p ∈ pool M) (hd : d ∈ K M) :
    ∃ r, (poset M).Le p r ∧ labels r = labels p ∩ d := by
  let A := labels p ∩ d
  have ha : A ∈ M := inter_mem (lm hp) (trans (km M) hd)
  have hs : A ⊆ labels p := fun _ h ↦ (mem_inter.mp h).1
  have hf := fin_mono ha (lm hp) hs
  let m := ZFSet.pairSep (fun s b ↦ b ∈ row p s) (finSubsetsIn M A) (bits A)
  have hp' := obj hp
  have hm : m ∈ M := pairSep_mem (by unfold row line right; zfdef)
    (finSubsetsIn_mem ha) (bits_mem ha)
  have key {s} (ht : s ∈ finSubsetsIn M A) : EqOn (bits A) (row p s) (line m s) := by
    intro b hb
    simp only [mem_line, m, pair_mem_pairSep, ht, hb, true_and]
  have hg : Good M A m := by
    refine ⟨?_, fun s ht j hj i hi ↦ ?_⟩
    · intro z hz
      obtain ⟨x, hx, b, hb, rfl, _⟩ := mem_pairSep.mp hz
      exact pair_mem_prod.mpr ⟨hx, hb⟩
    have hb : pair j i ∈ bits A := pair_mem_prod.mpr ⟨hj, hi⟩
    have h := good hp (hf ht) (hs hj) (hs hi)
    rw [← key ht _ hb]
    exact ⟨h.1, fun t hu e ↦ (h.2 _ (hf hu) e).trans (key hu _ hb)⟩
  refine ⟨pair A m, le_iff.mpr ⟨hp, pack (km M) ha (hs.trans (sub hp))
    (isCountableIn_of_subset ha (lm hp) hs (small hp)) hm hg, ?_⟩, lab_pair _ _⟩
  simp only [Extends, lab_pair, row_pair]
  refine ⟨hs, fun _ ht ↦ key ht, fun s ht ↦ ?_⟩
  have hu := fin_cut (lm hp) ha ht
  refine ⟨_, hu, CoverRows.EqOn.trans ?_ (key hu)⟩
  intro b hb
  obtain ⟨j, hj, i, hi, rfl⟩ := mem_prod.mp hb
  refine (good hp ht (hs hj) (hs hi)).2 _ (hf hu) ?_
  intro k hk
  have hk' : k ∈ d := by
    rcases mem_insert_iff.mp hk with rfl | he
    · exact (mem_inter.mp hj).2
    exact ((prm M).ord.mem hd).subset_of_mem (mem_inter.mp hj).2 he
  rw [mem_inter]
  exact ⟨fun h ↦ ⟨h, mem_inter.mpr ⟨subset_of_mem_finSubsetsIn (lm hp) ht h, hk'⟩⟩,
    And.left⟩

theorem below (hp : p ∈ pool M) (hs : labels p ⊆ A) (ha : A ∈ M) : p ∈ part M A := by
  have h := pack ha (lm hp) hs (small hp) (right_mem (obj hp)) (valid hp)
  obtain ⟨x, _, y, _, e⟩ := mem_prod.mp (mem_sep.mp hp).1
  simpa only [e, lab_pair, right_pair] using h

theorem bound (hp : p ∈ pool M) : ∃ d ∈ K M, labels p ⊆ d :=
  exists_bound_lt_of_regular (km M) (prm M).kr (prm M).ok
    (lm hp) (sub hp) ⟨_, (prm M).ok, small hp⟩

end TopologyByExample.Forcing.Triangle
