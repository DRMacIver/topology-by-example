/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactFresh
public import TopologyByExample.Spaces.AlphaTwoCompactFusion
import Mathlib.Topology.Sequences

/-!
# Choosing a graph character and two null sets

First deal with the triangle and subsequence requests in the visible coordinates.
Then decide the test for the first row using the enlarged family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)

variable {α : OmegaOne} (c : Iio α → Char) (a : Matrix)

/-- The first row doubles as a test for uncontrolled convergence. -/
def target (a : Matrix) : Set K := range fun j ↦ (a (0, j)).1

/-- An infinite triangle, required when each row converges visibly and is controlled. -/
def Triangle (A : Set (Set K)) (c : Iio α → Char) (a : Matrix) (Q : Set K) : Prop :=
  (∀ i, Tendsto (fun j ↦ view c (a (i, j))) atTop (𝓝 0)) →
  (∀ i, Controlled A (range fun j ↦ (a (i, j)).1)) →
    ∃ M : Set ℕ, M.Infinite ∧ Tendsto (view c ∘ a) (corners M) (𝓝 0) ∧
      (fun p ↦ (a p).1) '' pairs M = Q

/-- A visibly convergent subsequence and its first-coordinate differences. -/
def Capture (c : Iio α → Char) (a : Matrix) (P : Set K) : Prop :=
  ∃ (f : ℕ → ℕ) (p : Visible α), StrictMono f ∧
    Tendsto (fun j ↦ view c (a (0, f j))) atTop (𝓝 p) ∧
    range (fun j ↦ (a (0, f j)).1 - p.1) = P

variable {A : Set (Set K)}

private theorem choose_triangle (ha : A.Countable) (hr : range row ⊆ A) (hg : Good A)
    (had : Admissible A) :
    ∃ Q, Good (insert Q A) ∧ Admissible (insert Q A) ∧ Triangle A c a Q := by
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  by_cases h : (∀ i, Tendsto (fun j ↦ view c (a (i, j))) atTop (𝓝 0)) ∧
      ∀ i, Controlled A (range fun j ↦ (a (i, j)).1)
  · obtain ⟨S, hs, ht⟩ := tendsto_corners (view c ∘ a) 0 h.1
    let x := fun p ↦ (a p).1
    have hx : Tendsto x (corners S) (𝓝 0) := ht.fst_nhds
    obtain ⟨M, hm, hi, hgood⟩ := fuse_triangle ha hg hs hx h.2
    have ht' := ht.mono_left (corners_mono hm)
    refine ⟨_, hgood, ?_, fun _ _ ↦ ⟨M, hi, ht', rfl⟩⟩
    rintro P (rfl | hp) d hd
    · exact null_of_tendsto ((hd.tendsto' 0 0 (map_zero _)).comp ht'.fst_nhds)
    exact had P hp d hd
  refine ⟨row 0, ?_, ?_, fun ht hc ↦ (h ⟨ht, hc⟩).elim⟩
  · rwa [insert_eq_of_mem (hr (mem_range_self 0))]
  rwa [insert_eq_of_mem (hr (mem_range_self 0))]

private theorem choose_capture (ha : A.Countable) (hg : Good A) (had : Admissible A) :
    ∃ P, Good (insert P A) ∧ Admissible (insert P A) ∧ Capture c a P := by
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  obtain ⟨p, _, hp⟩ := isCompact_univ.isCountablyCompact.seq_clusterPt
    (fun n ↦ view c (a (0, n))) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨t, ht, hp⟩ := hp.tendsto_subseq
  let v := fun j ↦ (a (0, t j)).1 - p.1
  have hv : Tendsto v atTop (𝓝 0) := by simpa [v, view] using hp.fst_nhds.sub_const p.1
  obtain ⟨f, hf, hgood⟩ := fuse_sequence ha hg hv
  refine ⟨_, hgood, ?_, t ∘ f, p, ht.comp hf, hp.comp hf.tendsto_atTop, rfl⟩
  rintro P (rfl | hm) d hd
  · exact null_range ((hd.tendsto' 0 0 (map_zero _)).comp (hv.comp hf.tendsto_atTop))
  exact had P hm d hd

/-- The output of a stage. -/
structure Node where
  /-- A new character. -/
  char : Char
  /-- The selected triangle in the first factor. -/
  tri : Set K
  /-- The selected sequence of differences in the first factor. -/
  seq : Set K

/-- All null sets prescribed by the end of a stage. -/
def after (A : Set (Set K)) (n : Node) : Set (Set K) := insert n.seq (insert n.tri A)

/-- Requirements on the output, given the earlier decisions. -/
structure Accepted (A : Set (Set K)) (c : Iio α → Char) (a : Matrix) (n : Node) : Prop where
  good : Good (after A n)
  admissible : Admissible (after A n)
  respects : ∀ P ∈ after A n, Null n.char P
  detect : Controlled (after A n) (target a) ∨ ¬ Null n.char (target a)
  fresh : Fresh c n.char
  triangle : Triangle A c a n.tri
  capture : Capture c a n.seq

theorem choose_node (ha : A.Countable) (hr : range row ⊆ A) (hg : Good A) (had : Admissible A)
    (hc : ∀ i n, Null (c i) (row n)) :
    ∃ n, Accepted A c a n := by
  obtain ⟨Q, hg', hd', ht⟩ := choose_triangle c a ha hr hg had
  obtain ⟨P, hg'', hd'', hs⟩ := choose_capture c a (ha.insert _) hg' hd'
  obtain ⟨d, hd, hn, hf⟩ := choose_fresh c ((ha.insert _).insert _) hg'' hd'' hc (target a)
  exact ⟨⟨d, Q, P⟩, hg'', hd'', hd, hn, hf, ht, hs⟩

end TopologyByExample.Alpha.CompactRamsey
