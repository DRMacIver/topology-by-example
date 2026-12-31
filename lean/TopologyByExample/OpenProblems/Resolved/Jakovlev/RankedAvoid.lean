/-
Copyright (c) 2026 Deklan Webster and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Jakovlev.RankedCuts
public import TopologyByExample.OpenProblems.Resolved.RankedSpace

/-!
# Avoiding the earlier neighbourhoods in a long recursion

Adapt the ranked system argument of Deklan Webster. In the current column
the earlier first neighbourhoods still form a countable family. Earlier
columns are handled by a countable family of cuts. Shrinking away from one
cut at once lets us avoid uncountably many previous neighbourhoods.

The original proof was written by Claude Opus 5.6 (Anthropic's AI model) working
under the direction of Deklan Webster. This adaptation was written by
Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LongRanked

open RankedSystem

/-- Choices of a decreasing local base and a finite rank. -/
abbrev Data := (ℕ → Set Stage) × ℕ

/-- The additional requirement on the neighbourhoods at a stage. -/
def Escapes (c : Cuts) (x : Stage) (e : Data) : Prop :=
  ∀ n, ∃ j, ∀ z ∈ e.1 j, col z ∉ c.part (col x) n

variable {S : Stage → Set Stage} {N : Stage → Data} {c : Cuts} {x : Stage}

/-- Without an earlier accumulation point, intersections are finite even in
the first neighbourhood. -/
theorem finite_inter {T : Set Stage}
    (h : ∀ y ≤ x, Good S N y) (ht : ∀ y ≤ x, ∃ j, ((N y).1 j ∩ T).Finite) :
    ((N x).1 0 ∩ T).Finite := by
  induction x using WellFoundedLT.induction with
  | ind x ih =>
    obtain ⟨j, hj⟩ := ht x le_rfl
    obtain ⟨F, hF, hFN⟩ := (h x le_rfl).comp j
    have hf : (⋃ y ∈ F, (N y.val).1 0 ∩ T).Finite := hF.biUnion fun y _ ↦
      ih y.val y.property (fun z hz ↦ h z (hz.trans (mem_Iio.mp y.property).le))
        fun z hz ↦ ht z (hz.trans (mem_Iio.mp y.property).le)
    refine (hj.union hf).subset ?_
    rintro z ⟨hz, hzT⟩
    rcases hFN hz with hz | hz
    · exact .inl ⟨hz, hzT⟩
    · obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hz
      exact .inr (mem_iUnion₂.mpr ⟨y, hy, hzy, hzT⟩)

/-- Countably many sets suffice to control the earlier first neighbourhoods
as well as the cuts that must be avoided at the current point. -/
theorem barriers (ht : Reaches (col x) (S x)) (h : ∀ y < x, Good S N y)
    (ha : ∀ y < x, Escapes c y (N y))
    (hf : ∀ y : Iio x, ∃ j, ((N y.val).1 j ∩ S x).Finite) :
    ∃ A : ℕ → Set Stage,
      (∀ y : Iio x, ∃ i, (N y.val).1 0 ⊆ A i) ∧
      (∀ n, ∃ i, (col ⁻¹' c.part (col x) n) ⊆ A i) ∧
      (∀ i, (A i ∩ S x).Finite) ∧
      ∀ i y, y < x → y ∉ A i → ∃ j, Disjoint ((N y).1 j) (A i) := by
  let E := {y : Stage | y < x ∧ col y = col x}
  have hc : E.Countable := by
    refine ((OmegaOne.countable_Iio (ofLex x).2).image
      (fun i ↦ toLex (col x, i))).mono ?_
    rintro y ⟨hy, he⟩
    have hlt := ((Prod.Lex.lt_iff.mp hy).resolve_left (not_lt.mpr he.ge)).2
    exact ⟨(ofLex y).2, hlt, ofLex.injective (Prod.ext he.symm rfl)⟩
  let B (n : ℕ) := col ⁻¹' c.part (col x) n
  let C (y : Stage) := (N y).1 0
  obtain ⟨A, hA⟩ := ((countable_range B).union (hc.image C)).exists_eq_range
    ⟨B 0, Or.inl (mem_range_self _)⟩
  refine ⟨A, fun y ↦ ?_, fun n ↦ ?_, fun i ↦ ?_, fun i y hy hn ↦ ?_⟩
  · rcases (col_mono (mem_Iio.mp y.property).le).lt_or_eq with hlt | he
    · obtain ⟨n, hn⟩ := c.cover _ _ hlt
      obtain ⟨i, hi⟩ := hA.le (.inl (mem_range_self n))
      exact ⟨i, hi.symm ▸ (show C y ⊆ B n from fun z hz ↦
        c.down hn (col_mono ((h _ y.property).le hz)))⟩
    · obtain ⟨i, hi⟩ := hA.le (.inr ⟨y, ⟨y.property, he⟩, rfl⟩)
      exact ⟨i, hi.ge⟩
  · obtain ⟨i, hi⟩ := hA.le (.inl (mem_range_self n))
    exact ⟨i, hi.ge⟩
  · rcases hA.ge (mem_range_self i) with ⟨n, hn⟩ | ⟨z, hz, he⟩
    · rw [← hn, inter_comm]
      exact c.sparse _ _ ht n
    · rw [← he]
      exact finite_inter (x := z) (fun y hy ↦ h y (hy.trans_lt hz.1))
        (fun y hy ↦ hf ⟨y, hy.trans_lt hz.1⟩)
  · rcases hA.ge (mem_range_self i) with ⟨n, he⟩ | ⟨z, hz, he⟩
    · rw [← he] at hn ⊢
      obtain ⟨m, hm⟩ := c.lift_cut (col_mono hy.le) (show col y ∉ c.part (col x) n from hn)
      obtain ⟨j, hj⟩ := ha y hy m
      exact ⟨j, disjoint_left.mpr fun z hz hzn ↦ hj z hz (hm hzn)⟩
    · rw [← he] at hn ⊢
      exact (h _ hz.1).exists_disjoint (h _ hy) hn

/-- A sequence from the assigned set, with neighbourhoods eventually disjoint
from each earlier first neighbourhood and each cut. -/
theorem choose_blocks (ht : Reaches (col x) (S x)) (hx : S x ⊆ Iio x)
    (h : ∀ y < x, Good S N y) (ha : ∀ y < x, Escapes c y (N y))
    (hf : ∀ y : Iio x, ∃ j, ((N y.val).1 j ∩ S x).Finite) :
    ∃ (s : ℕ → Stage) (j : ℕ → ℕ), (∀ k, s k ∈ S x) ∧
      (∀ y : Iio x, ∃ i, ∀ k ≥ i, Disjoint ((N (s k)).1 (j k)) ((N y.val).1 0)) ∧
      ∀ n, ∃ i, ∀ k ≥ i, ∀ z ∈ (N (s k)).1 (j k), col z ∉ c.part (col x) n := by
  obtain ⟨A, hA, hB, hfin, hshrink⟩ := barriers ht h ha hf
  have hs (k : ℕ) : ∃ s ∈ S x, ∀ i < k, s ∉ A i := by
    obtain ⟨s, hs, hs'⟩ := ht.2.1.exists_notMem_finite
      ((finite_Iio k).biUnion fun i _ ↦ hfin i)
    exact ⟨s, hs, fun i hi h1 ↦ hs' (mem_iUnion₂.mpr ⟨i, hi, h1, hs⟩)⟩
  choose s hsT hs using hs
  have hj (k : ℕ) : ∃ j, ∀ i < k, Disjoint ((N (s k)).1 j) (A i) := by
    have h1 (i : ℕ) : ∃ j, i < k → Disjoint ((N (s k)).1 j) (A i) := by
      by_cases hi : i < k
      · obtain ⟨j, hj⟩ := hshrink i _ (hx (hsT k)) (hs k i hi)
        exact ⟨j, fun _ ↦ hj⟩
      · exact ⟨0, fun h ↦ (hi h).elim⟩
    choose j hj using h1
    exact ⟨(Finset.range k).sup j, fun i hi ↦ (hj i hi).mono_left
      ((h _ (hx (hsT k))).anti (Finset.le_sup (Finset.mem_range.mpr hi)))⟩
  choose j hj using hj
  refine ⟨s, j, hsT, fun y ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hA y
    exact ⟨i + 1, fun k hk ↦ (hj k i hk).mono_right hi⟩
  · obtain ⟨i, hi⟩ := hB n
    exact ⟨i + 1, fun k hk z hz hn ↦ disjoint_left.mp (hj k i hk) hz (hi hn)⟩

end TopologyByExample.OpenProblems.Resolved.LongRanked
