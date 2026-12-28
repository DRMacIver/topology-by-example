/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Cover
public import TopologyByExample.Theorems.Paracompactness

/-!
# Bounding the levels needed at a club of stages

For each colouring of the cover, close a club under finite subcovers of
the compact closures with the high levels removed. Countable paracompactness
then forces every point in the closure of a partial union, at a club stage,
to be in the closure of one of its bounded sublevel unions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Cover

variable (V : Cover X)

/-- The open union before a given stage. -/
def initial (a : Stage) := ⋃ i ∈ Iio a, V.v i

/-- Retain just those sets appearing at or below a chosen level. -/
def part (h : Stage → ℕ) (n : ℕ) (i : Stage) : Set X :=
  if h i ≤ n then V.v i else ∅

/-- An initial segment of a sublevel union. -/
def low (h : Stage → ℕ) (a : Stage) (n : ℕ) := ⋃ i ∈ Iio a, V.part h n i

/-- Membership in a filtered piece. -/
theorem mem_part {h : Stage → ℕ} {n : ℕ} {i : Stage} {x : X} :
    x ∈ V.part h n i ↔ h i ≤ n ∧ x ∈ V.v i := by
  by_cases hl : h i ≤ n <;> simp [part, hl]

/-- Each sublevel piece is open. -/
theorem part_open (h : Stage → ℕ) (n : ℕ) (i : Stage) : IsOpen (V.part h n i) := by
  unfold part
  split
  · exact V.op i
  exact isOpen_empty

/-- The levels selected by the diamond guess can be compared on an initial segment. -/
theorem low_congr {h g : Stage → ℕ} {a : Stage} (he : ∀ i < a, h i = g i) (n : ℕ) :
    V.low h a n = V.low g a n := by
  unfold low
  exact iUnion_congr fun i ↦ iUnion_congr fun hi ↦ by simp only [part, he i hi]

private theorem decreasing [CountablyParacompactSpace X] (h : Stage → ℕ) :
    ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, (⋃ i, V.part h n i)ᶜ ⊆ G n) ∧
      ⋂ n, closure (G n) = ∅ := by
  let F (n : ℕ) := (⋃ i, V.part h n i)ᶜ
  have hc (n : ℕ) : IsClosed (F n) := (isOpen_iUnion (V.part_open h n)).isClosed_compl
  have ha : Antitone F := by
    intro n m hnm
    refine compl_subset_compl.mpr (iUnion_mono fun i x hx ↦ ?_)
    obtain ⟨hh, hxi⟩ := V.mem_part.mp hx
    exact V.mem_part.mpr ⟨hh.trans hnm, hxi⟩
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := V.covers x
    exact mem_iInter.mp hx (h i) (mem_iUnion.mpr ⟨i, V.mem_part.mpr ⟨le_rfl, hi⟩⟩)
  obtain ⟨G, ho, hs, -, hg⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hc ha he
  exact ⟨G, ho, hs, hg⟩

/-- Close a club under countably many choices below each of its points. -/
theorem closed_club (B : Stage → Set Stage) (hc : ∀ i, (B i).Countable) :
    ∃ E : Set Stage, IsClub E ∧ ∀ a ∈ E, ∀ i < a, B i ⊆ Iio a := by
  choose f hf using fun i ↦ bounded (hc i)
  have h : IsClub {a : Stage | ∀ i < a, a ∈ Ioi (f i)} :=
    IsClub.diag (by rw [cof_stage]; exact aleph0_lt_aleph_one.ne') fun i ↦ isClub_Ioi (f i)
  exact ⟨_, h, fun _ ha i hi ↦ (hf i).trans (Iio_subset_Iio (mem_Ioi.mp (ha i hi)).le)⟩

/-- At club many stages every closure point already occurs at a bounded level. -/
theorem bounded_levels [CountablyParacompactSpace X] (h : Stage → ℕ) :
    ∃ E : Set Stage, IsClub E ∧ ∀ a ∈ E, ∀ x ∈ closure (V.initial a),
      ∃ n, x ∈ closure (V.low h a n) := by
  obtain ⟨G, ho, hs, he⟩ := V.decreasing h
  have aux (i : Stage) (n : ℕ) :
      ∃ t : Finset Stage, closure (V.v i) \ G n ⊆ ⋃ j ∈ t, V.part h n j := by
    refine ((V.compact i).diff (ho n)).elim_finite_subcover _ (V.part_open h n) ?_
    exact fun _ hx ↦ by_contra fun hh ↦ hx.2 (hs n hh)
  choose t ht using aux
  obtain ⟨E, hE, hcl⟩ := closed_club (fun i ↦ ⋃ n, (t i n : Set Stage))
    (fun i ↦ countable_iUnion fun n ↦ (t i n).countable_toSet)
  refine ⟨E, hE, fun a ha x hx ↦ ?_⟩
  have hn : ∃ n, x ∉ closure (G n) := by
    by_contra! hn
    exact (show x ∈ (∅ : Set X) by rw [← he]; exact mem_iInter.mpr hn)
  obtain ⟨n, hn⟩ := hn
  have sub : V.initial a ⊆ G n ∪ V.low h a n := by
    intro y hy
    obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp hy
    refine or_iff_not_imp_left.mpr fun hg ↦ ?_
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht i n ⟨subset_closure hiy, hg⟩)
    exact mem_iUnion₂.mpr ⟨j, hcl a ha i hi (mem_iUnion.mpr ⟨n, hj⟩), hyj⟩
  have hx' := closure_mono sub hx
  rw [closure_union] at hx'
  exact ⟨n, hx'.resolve_left hn⟩

end Cover

end TopologyByExample.DiamondCovers
