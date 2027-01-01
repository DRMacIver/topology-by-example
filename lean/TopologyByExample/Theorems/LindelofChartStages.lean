/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSeparatedTails
public import TopologyByExample.Theorems.SequentialFrontShrinking
import all TopologyByExample.Theorems.SequentialFrontShrinking

/-!
# Finite stages of a refinement over a closed Lindelöf set

Enlarge the initial segment far enough to cover the current compact
image. Prepare a fresh tail for the next image. On the current image we
retain the entire enlarged initial segment when shrinking the finite
cover. Once an index enters this segment, its sets can only decrease.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X] {Y K L : Set X} {W : ℕ → Set X}

/-- A finite initial segment and a countable supply of later charts.
Each chart refines one of the given open sets. -/
structure ChartStage (W : ℕ → Set X) (Y K : Set X) where
  /-- Length of the finite initial segment. -/
  k : ℕ
  /-- The open sets used at this stage, including the tail. -/
  U : ℕ → Set X
  refines : ∀ i, ∃ j, U i ⊆ W j
  opened : ∀ i, IsOpen (U i)
  cover : ∀ x ∈ Y, ∃ i, x ∈ U i
  front : ∀ x, Front U k x
  sep : SeparatedTail K U k

namespace ChartStage

/-- A later stage protects the part of the previous cover needed on K. -/
@[expose] def Extends (s : ChartStage W Y K) (t : ChartStage W Y L) : Prop :=
  s.k < t.k ∧ (∀ x ∈ K, ∃ i < t.k, x ∈ t.U i) ∧
    (∀ i < t.k, t.U i ⊆ s.U i) ∧ ∀ i < t.k, K ∩ s.U i ⊆ t.U i

private theorem covered_early (s : ChartStage W Y K) (hk : IsCompact K) (hky : K ⊆ Y) :
    ∃ m, ∀ x ∈ K, ∃ i < m, x ∈ s.U i := by
  obtain ⟨a, ha⟩ := hk.elim_finite_subcover s.U s.opened fun x hx ↦
    mem_iUnion.mpr (s.cover x (hky hx))
  refine ⟨a.sup id + 1, ?_⟩
  intro x hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ha hx)
  exact ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) hi), hxi⟩

/-- A stage covering one more test set, with separated tails near the next one. -/
theorem advance [DimAtMostOneSpace X] (s : ChartStage W Y K)
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) (hY : IsClosed Y) (hy : IsLindelof Y)
    (hk : IsCompact K) (hky : K ⊆ Y) (hl : IsCompact L) (hb : BoundedCore L) :
    ∃ t : ChartStage W Y L, s.Extends t := by
  obtain ⟨m, hm⟩ := s.covered_early hk hky
  obtain ⟨n, P, r, hn, hP, hsub, hcov, hsep⟩ :=
    lindelof_tail hp hY hy s.opened s.cover hl hb (max m (s.k + 1))
  obtain ⟨O, ho, hko, hf⟩ := longer_front s.front s.sep n
  let A (i : ℕ) := if i < n then s.U i else P (i - n) ∩ tail s.U n
  have hA (i) : IsOpen (A i) := by
    unfold A
    split
    · exact s.opened i
    · exact (hP _).inter (isOpen_tail s.opened _)
  have ha (i) (hi : i < n) : A i = s.U i := ite_eq_left hi
  have hb' (i) (hi : n ≤ i) : A i = P (i - n) ∩ tail s.U n := ite_eq_right hi.not_gt
  have hcov' (x) (hx : x ∈ Y) : ∃ i, x ∈ A i := by
    by_cases h : x ∈ residue s.U n
    · obtain ⟨i, hi⟩ := hcov x ⟨hx, h⟩
      obtain ⟨j, hj⟩ := s.cover x hx
      refine ⟨n + i, ?_⟩
      rw [hb' _ (by omega), Nat.add_sub_cancel_left]
      exact ⟨hi, j, le_of_not_gt fun h' ↦ h j h' hj, hj⟩
    simp only [residue, mem_ofPred_eq, not_forall, not_not] at h
    obtain ⟨i, hi, hxi⟩ := h
    exact ⟨i, by rwa [ha i hi]⟩
  have hfront (x) (hx : x ∈ O) : Front A n x := by
    intro i j l hij hjl hjn hi hj hL
    rw [ha _ (hij.trans hjn)] at hi
    rw [ha _ hjn] at hj
    rcases lt_or_ge l n with h | h
    · rw [ha l h] at hL
      exact hf x hx i j l hij hjl hjn hi hj hL
    rw [hb' l h] at hL
    obtain ⟨q, hq, hxq⟩ := hL.2
    exact hf x hx i j q hij (hjn.trans_le hq) hjn hi hj hxq
  obtain ⟨V, hv, hs, hc, hvf, hr⟩ := shrink_front hY hA hcov' ho hfront
  have href (i) : ∃ j, V i ⊆ W j := by
    suffices ∃ j, V i ⊆ s.U j by
      obtain ⟨j, hj⟩ := this
      obtain ⟨l, hl⟩ := s.refines j
      exact ⟨l, hj.trans hl⟩
    rcases lt_or_ge i n with h | h
    · exact ⟨i, (hs i).trans (ha i h).le⟩
    exact ⟨_, (hs i).trans ((hb' i h).le.trans (inter_subset_left.trans (hsub _)))⟩
  have htail : SeparatedTail L V n := by
    have hvp (i) (hi : n ≤ i) : V i ⊆ P (i - n) :=
      (hs i).trans ((hb' i hi).le.trans inter_subset_left)
    intro i hi
    obtain ⟨T, ht, hT, he⟩ := hsep (i - n) (Nat.zero_le _)
    refine ⟨T, ht, hT, ?_⟩
    rintro x hx hi' ⟨j, hj, hj'⟩
    exact he x hx (hvp i hi hi') ⟨j - n, by omega, hvp j (by omega) hj'⟩
  have hkeep (i) (hi : i < n) : K ∩ s.U i ⊆ V i := by
    intro x hx
    exact hr i ⟨hko hx.1, by rw [ha i hi]; exact hx.2⟩
  refine ⟨⟨n, V, href, hv, hc, hvf, htail⟩, show s.k < n by omega, ?_,
    fun i hi ↦ (hs i).trans (ha i hi).le, hkeep⟩
  intro x hx
  obtain ⟨i, hi, hxi⟩ := hm x hx
  have hin : i < n := by omega
  exact ⟨i, hin, hkeep i hin ⟨hx, hxi⟩⟩

end ChartStage

end TopologyByExample.TailDimension
