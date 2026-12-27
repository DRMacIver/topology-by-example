/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Minimal
import Mathlib.Data.Set.Card

/-!
# Better quasi ordering of sequences

A sequence may be indexed by any subset of the natural numbers. We first
minimize a bad array of finite sequences under deletion of terms, and then
pass to infinite sequences by matching each index as early as possible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

variable {Q : Type*} {r : Q → Q → Prop} {P : Ellentuck → Set Q}

/-- A sequence indexed by a subset of the natural numbers. -/
structure NatWord (Q : Type*) where
  /-- Positions used. -/
  dom : Set ℕ
  /-- The entries away from the domain have no bearing on the order. -/
  label : ℕ → Q

namespace NatWord

/-- The subsequence relation with domination on labels. -/
def Below (r : Q → Q → Prop) (a b : NatWord Q) : Prop :=
  ∃ e : ℕ → ℕ, StrictMonoOn e a.dom ∧ MapsTo e a.dom b.dom ∧
    ∀ i ∈ a.dom, r (a.label i) (b.label (e i))

/-- The labels at all positions belong to the given set. -/
def Uses (S : Set Q) (a : NatWord Q) : Prop := ∀ i ∈ a.dom, a.label i ∈ S

variable {a b c : NatWord Q}

/-- A sequence with empty domain embeds into every other sequence. -/
theorem below_of_empty (ha : ¬ a.dom.Nonempty) (r : Q → Q → Prop) (b : NatWord Q) :
    Below r a b :=
  ⟨id, strictMono_id.strictMonoOn _, fun i hi ↦ (ha ⟨i, hi⟩).elim,
    fun i hi ↦ (ha ⟨i, hi⟩).elim⟩

/-- One may enlarge the target domain without changing the labels. -/
theorem Below.weaken (h : Below r a b) (hbc : b.dom ⊆ c.dom)
    (he : b.label = c.label) : Below r a c := by
  obtain ⟨e, hs, hd, hl⟩ := h
  exact ⟨e, hs, hd.mono_right hbc, he ▸ hl⟩

private def Smaller (a b : NatWord Q) : Prop :=
  b.dom.Finite ∧ a.dom ⊂ b.dom ∧ a.label = b.label

private theorem descent (r : Q → Q → Prop) : Descent (Below r) Smaller where
  wf := Subrelation.wf (fun h ↦ ncard_lt_ncard h.2.1 h.1)
    (measure (fun a : NatWord Q ↦ a.dom.ncard)).wf
  trans := fun _ _ _ h g ↦ ⟨g.1, h.2.1.trans g.2.1, h.2.2.trans g.2.2⟩
  back := fun _ _ _ h g ↦ h.weaken g.2.1.1 g.2.2

private def head (a : NatWord Q) : ℕ := sInf a.dom

private def drop (a : NatWord Q) : NatWord Q :=
  { a with dom := a.dom \ {a.head} }

private theorem drop_smaller (ha : a.dom.Nonempty) (hfin : a.dom.Finite) :
    Smaller a.drop a :=
  ⟨hfin, ⟨sdiff_subset, fun h ↦ (h (Nat.sInf_mem ha)).2 rfl⟩, rfl⟩

private theorem head_lt {i : ℕ} (hi : i ∈ a.drop.dom) : a.head < i :=
  lt_of_le_of_ne (Nat.sInf_le hi.1) (fun he ↦ hi.2 he.symm)

private theorem below_cons (hb : b.dom.Nonempty)
    (h : r (a.label a.head) (b.label b.head)) (h' : Below r a.drop b.drop) : Below r a b := by
  obtain ⟨e, hs, hd, hl⟩ := h'
  refine ⟨fun i ↦ if i = a.head then b.head else e i, ?_, ?_, ?_⟩
  · intro i hi j hj hij
    have hj' : j ≠ a.head := (lt_of_le_of_lt (Nat.sInf_le hi) hij).ne'
    dsimp only
    rw [ite_eq_right hj']
    by_cases he : i = a.head
    · rw [ite_eq_left he]
      exact head_lt (hd ⟨hj, hj'⟩)
    · rw [ite_eq_right he]
      exact hs ⟨hi, he⟩ ⟨hj, hj'⟩ hij
  · intro i hi
    dsimp only
    split
    · exact Nat.sInf_mem hb
    · next hne => exact (hd ⟨hi, hne⟩).1
  · intro i hi
    dsimp only
    split
    · next he => exact he.symm ▸ h
    · next hne => exact hl i ⟨hi, hne⟩

end NatWord

open NatWord

/-- The relative better quasi order property lifts to finite sequences. -/
theorem Good.finiteSeq (h : Good r P) :
    Good (Below r) (fun X ↦ {a | a.dom.Finite ∧ Uses (P X) a}) := by
  apply good_iff.mpr
  intro a ha
  obtain ⟨b, hb, hmin⟩ := a.minimal_good (NatWord.descent r)
  have hlegal (X) (hx : X ≤ b.root) : (b.lab X).dom.Finite ∧ Uses (P X) (b.lab X) := by
    have hh : (a.lab X).dom.Finite ∧ Uses (P X) (a.lab X) := ha X (hx.trans hb.1)
    rcases hb.2 X hx with he | hs
    · rwa [he]
    · refine ⟨hh.1.subset hs.2.1.1, fun i hi ↦ ?_⟩
      rw [hs.2.2]
      exact hh.2 i (hs.2.1.1 hi)
  have hne (X) (hx : X ≤ b.root) : (b.lab X).dom.Nonempty :=
    by_contra fun hn ↦ b.bad X hx (below_of_empty hn r _)
  obtain ⟨B, hB, he⟩ := h.thin (A := b.root) (b.arr.map fun q ↦ q.label q.head)
    (fun X hx ↦ (hlegal X hx).2 _ (Nat.sInf_mem (hne X hx)))
  obtain ⟨X, hx, hg⟩ := hmin B _ (b.arr.map NatWord.drop) fun X hx ↦
    ⟨hx.trans hB, drop_smaller (hne X (hx.trans hB)) (hlegal X (hx.trans hB)).1⟩
  exact b.bad X (hx.trans hB)
    (below_cons (hne _ ((shift_le X).trans (hx.trans hB))) (he X hx) hg)

namespace NatWord

/-- The prefix ending at position n, including that position. -/
def take (a : NatWord Q) (n : ℕ) : NatWord Q :=
  { a with dom := a.dom ∩ Iic n }

/-- If every finite prefix of the source embeds, the whole sequence embeds.
Choose the least attainable image of each position. -/
theorem below_of_take {a b : NatWord Q} (h : ∀ n, Below r (a.take n) b) :
    Below r a b := by
  let ok (n : ℕ) (e : ℕ → ℕ) :=
    StrictMonoOn e (a.take n).dom ∧ MapsTo e (a.take n).dom b.dom ∧
      ∀ i ∈ (a.take n).dom, r (a.label i) (b.label (e i))
  let poss (n : ℕ) := {v | ∃ e, ok n e ∧ e n = v}
  let f (n : ℕ) := sInf (poss n)
  have hm (n) : f n ∈ poss n := by
    obtain ⟨e, he⟩ := h n
    exact Nat.sInf_mem ⟨e n, e, he, rfl⟩
  refine ⟨f, ?_, ?_, ?_⟩
  · intro i hi j hj hij
    obtain ⟨e, he, hje⟩ := hm j
    have hsub : (a.take i).dom ⊆ (a.take j).dom :=
      inter_subset_inter_right _ (Iic_subset_Iic.mpr hij.le)
    have hei : e i ∈ poss i :=
      ⟨e, ⟨he.1.mono hsub, he.2.1.mono_left hsub,
        fun k hk ↦ he.2.2 k (hsub hk)⟩, rfl⟩
    rw [← hje]
    exact lt_of_le_of_lt (Nat.sInf_le hei) (he.1 ⟨hi, hij.le⟩ ⟨hj, self_mem_Iic⟩ hij)
  · intro i hi
    obtain ⟨e, he, hie⟩ := hm i
    rw [← hie]
    exact he.2.1 ⟨hi, self_mem_Iic⟩
  · intro i hi
    obtain ⟨e, he, hie⟩ := hm i
    rw [← hie]
    exact he.2.2 i ⟨hi, self_mem_Iic⟩

end NatWord

/-- Subsequence domination for arbitrary sequences preserves the relative
better quasi order property. -/
theorem Good.seq (h : Good r P) :
    Good (Below r) (fun X ↦ {a | Uses (P X) a}) := by
  apply good_iff.mpr
  intro a ha
  have fail (p : NatWord Q × NatWord Q) (hp : ¬ Below r p.1 p.2) :
      ∃ k, ¬ Below r (p.1.take k) p.2 := not_forall.mp (mt below_of_take hp)
  choose! k hk using fail
  let q (p : NatWord Q × NatWord Q) := p.1.take (k p)
  obtain ⟨X, hx, he⟩ := h.finiteSeq a.root _ ((a.arr.pair a.arr.shifted).map q)
    (fun X hx ↦ ⟨(finite_Iic _).subset inter_subset_right,
      fun i hi ↦ ha X hx i hi.1⟩)
  exact hk (a.lab X, a.lab (shift X)) (a.bad X hx) (he.weaken inter_subset_left rfl)

end TopologyByExample.BetterQuasiOrder
