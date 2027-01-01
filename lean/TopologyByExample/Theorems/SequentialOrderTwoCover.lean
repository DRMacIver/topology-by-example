/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialFrontShrinking

/-!
# Order two on a sequence of compact test sets

For each label the successive open sets are decreasing. Point-finiteness
makes their intersections a cover, and every triple of labels is eventually
forbidden. Each label stabilises on each compact test set, which gives
openness for the final topology of a sequence of maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X]

private structure Stage (K : Set X) where
  k : ℕ
  W : ℕ → Set X
  opened : ∀ i, IsOpen (W i)
  cover : ∀ x, ∃ i, x ∈ W i
  finite : ∀ x, ∃ i, x ∉ tail W i
  front : ∀ x, Front W k x
  sep : SeparatedTail K W k

private theorem Stage.advance [DimAtMostOneSpace X] {K L : Set X} (s : Stage K)
    (hl : IsCompact L) (hb : BoundedCore L) :
    ∃ t : Stage L, s.k < t.k ∧ (∀ i, t.W i ⊆ s.W i) ∧
      ∀ i < t.k, K ∩ s.W i ⊆ t.W i := by
  obtain ⟨n, V, hn, hv, hs, he, hm, ht, hstay⟩ :=
    extend_front s.opened s.cover s.finite s.front s.sep hl hb
  have hf (x : X) : ∃ i, x ∉ tail V i := by
    obtain ⟨i, hi⟩ := s.finite x
    refine ⟨i, ?_⟩
    rintro ⟨j, hj, hx⟩
    exact hi ⟨j, hj, hs j hx⟩
  exact ⟨⟨n, V, hv, he, hf, hm, ht⟩, hn, hs, hstay⟩

variable {K : ℕ → Set X}

private theorem cover_limit (s : ∀ n, Stage (K n))
    (hd : ∀ i : ℕ, Antitone fun n : ℕ ↦ ((s n).W i : Set X))
    (x : X) : ∃ i : ℕ, x ∈ ⋂ n, (s n).W i := by
  obtain ⟨m, hm⟩ := (s 0).finite x
  by_contra! h
  simp only [mem_iInter, not_forall] at h
  choose j hj using h
  let n := (Finset.range m).sup j
  obtain ⟨i, hi⟩ := (s n).cover x
  have him : i < m := lt_of_not_ge fun hmi ↦
    hm ⟨i, hmi, hd i (Nat.zero_le n) hi⟩
  exact hj i (hd i (Finset.le_sup (f := j) (Finset.mem_range.mpr him)) hi)

private theorem stabilise (s : ∀ n, Stage (K n))
    (hk : Monotone K) (hn : StrictMono fun n : ℕ ↦ ((s n).k : ℕ))
    (hd : ∀ i : ℕ, Antitone fun n : ℕ ↦ ((s n).W i : Set X))
    (hr : ∀ n i : ℕ, i < (s (n + 1)).k → K n ∩ (s n).W i ⊆ (s (n + 1)).W i)
    (m i : ℕ) :
    ∃ O : Set X, IsOpen O ∧ ∀ x ∈ K m, (x ∈ ⋂ n, (s n).W i) ↔ x ∈ O := by
  let l := max i m
  refine ⟨(s l).W i, (s l).opened i, fun x hx ↦
    ⟨fun h ↦ mem_iInter.mp h l, fun h ↦ mem_iInter.mpr fun n ↦ ?_⟩⟩
  rcases le_total n l with hnl | hln
  · exact hd i hnl h
  induction n, hln using Nat.le_induction with
  | base => exact h
  | succ n hln ih =>
    exact hr n i ((Nat.lt_succ_of_le ((le_max_left i m).trans hln)).trans_le (hn.id_le _))
      ⟨hk ((le_max_right i m).trans hln) hx, ih⟩

private theorem order_limit (s : ∀ n, Stage (K n))
    (hn : StrictMono fun n : ℕ ↦ ((s n).k : ℕ))
    (x : X) (i j l : ℕ) (hi : x ∈ ⋂ n, (s n).W i) (hj : x ∈ ⋂ n, (s n).W j)
    (hl : x ∈ ⋂ n, (s n).W l) :
    i = j ∨ i = l ∨ j = l := by
  have ord {a b c : ℕ} (ha : x ∈ ⋂ n, (s n).W a) (hb : x ∈ ⋂ n, (s n).W b)
      (hc : x ∈ ⋂ n, (s n).W c) (hab : a < b) (hbc : b < c) : False :=
    (s c).front x a b c hab hbc (hbc.trans_le (hn.id_le c))
      (mem_iInter.mp ha c) (mem_iInter.mp hb c) (mem_iInter.mp hc c)
  have hijl : ¬(i < j ∧ j < l) := fun h ↦ ord hi hj hl h.1 h.2
  have hilj : ¬(i < l ∧ l < j) := fun h ↦ ord hi hl hj h.1 h.2
  have hjil : ¬(j < i ∧ i < l) := fun h ↦ ord hj hi hl h.1 h.2
  have hjli : ¬(j < l ∧ l < i) := fun h ↦ ord hj hl hi h.1 h.2
  have hlij : ¬(l < i ∧ i < j) := fun h ↦ ord hl hi hj h.1 h.2
  have hlji : ¬(l < j ∧ j < i) := fun h ↦ ord hl hj hi h.1 h.2
  omega

/-- A countable point-finite open cover has an order-two shrinking relatively
open on each set of an increasing sequence of compact sets with bounded cores.
No relative closedness of these test sets is required. -/
theorem sequential_shrinking [DimAtMostOneSpace X] {W : ℕ → Set X}
    (ho : ∀ i, IsOpen (W i)) (hc : ∀ x, ∃ i, x ∈ W i) (hf : ∀ x, ∃ i, x ∉ tail W i)
    (h0 : K 0 = ∅) (hk : Monotone K) (hcomp : ∀ m, IsCompact (K m))
    (hb : ∀ m, BoundedCore (K m)) :
    ∃ V : ℕ → Set X, (∀ i, V i ⊆ W i) ∧ (∀ x, ∃ i, x ∈ V i) ∧
      (∀ x i j l, x ∈ V i → x ∈ V j → x ∈ V l → i = j ∨ i = l ∨ j = l) ∧
      ∀ m i, ∃ O : Set X, IsOpen O ∧ ∀ x ∈ K m, x ∈ V i ↔ x ∈ O := by
  have hsep : SeparatedTail (K 0) W 0 := by
    rw [h0]
    exact fun _ _ ↦ ⟨∅, isOpen_empty, Subset.rfl, fun _ h ↦ h.elim⟩
  let s₀ : Stage (K 0) := ⟨0, W, ho, hc, hf, fun _ _ _ _ _ _ h ↦ (Nat.not_lt_zero _ h).elim,
    hsep⟩
  choose step hstep hs hr using fun n (a : Stage (K n)) ↦
    a.advance (hcomp (n + 1)) (hb (n + 1))
  let s : ∀ n, Stage (K n) := Nat.rec s₀ step
  have hn : StrictMono fun n : ℕ ↦ ((s n).k : ℕ) :=
    strictMono_nat_of_lt_succ fun n ↦ hstep n (s n)
  have hd (i) : Antitone fun n ↦ (s n).W i :=
    antitone_nat_of_succ_le fun n ↦ hs n (s n) i
  exact ⟨fun i ↦ ⋂ n, (s n).W i, fun _ ↦ iInter_subset _ 0, cover_limit s hd,
    order_limit s hn, stabilise s hk hn hd (fun n ↦ hr n (s n))⟩

end TopologyByExample.TailDimension
