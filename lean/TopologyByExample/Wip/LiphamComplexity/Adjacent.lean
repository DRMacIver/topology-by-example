/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Reaping with adjacent pairs

Below the reaping number a family of infinite subsets of the natural numbers
can be split by a single colouring which, infinitely often in each set, gives
a prescribed colour to the index and its successor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

namespace Reaping

open Cardinal CardinalCharacteristics

private theorem split_image {D : Set (Set ℕ)} (hD : #D < reapingNumber)
    {p : ℕ → ℕ} (hp : ∀ n, n ≤ p n) :
    ∃ c : ℕ → Bool, ∀ A ∈ D, A.Infinite → ∀ b, {n ∈ A | c (p n) = b}.Infinite := by
  classical
  let S := (image p) '' {A ∈ D | A.Infinite}
  have hs : #S < reapingNumber := (mk_image_le.trans
    (mk_le_mk_of_subset (sep_subset D fun A ↦ A.Infinite))).trans_lt hD
  have hi (A : Set ℕ) (ha : A.Infinite) : (p '' A).Infinite := by
    refine Set.infinite_of_forall_exists_gt fun n ↦ ?_
    obtain ⟨m, hm, hn⟩ := ha.exists_gt n
    exact ⟨p m, mem_image_of_mem _ hm, hn.trans_le (hp _)⟩
  have hn : ¬ IsReapingFamily S := fun h ↦ hs.not_ge (reapingNumber_le_of_witness h)
  have he : ∃ x : Set ℕ, x.Infinite ∧ ∀ y ∈ S, Splits x y := by
    by_contra h
    apply hn
    refine ⟨?_, h⟩
    rintro _ ⟨A, hA, rfl⟩
    exact hi A hA.2
  obtain ⟨x, -, hx⟩ := he
  refine ⟨fun n ↦ decide (n ∈ x), fun A hA ha b hf ↦ ?_⟩
  have h := hx (p '' A) (mem_image_of_mem _ (show A ∈ {A ∈ D | A.Infinite} from ⟨hA, ha⟩))
  cases b
  · apply h.2
    refine (hf.image p).subset ?_
    rintro _ ⟨⟨n, h₁, rfl⟩, h₂⟩
    exact ⟨n, ⟨h₁, decide_eq_false h₂⟩, rfl⟩
  · apply h.1
    refine (hf.image p).subset ?_
    rintro _ ⟨⟨n, h₁, rfl⟩, h₂⟩
    exact ⟨n, ⟨h₁, decide_eq_true h₂⟩, rfl⟩

/-- A prescribed colour appears on the whole adjacent pair at infinitely
many members of each of the given infinite sets. -/
theorem adjacent {D : Set (Set ℕ)} (hD : #D < reapingNumber) :
    ∃ c : ℕ → Bool, ∀ A ∈ D, A.Infinite → ∀ b,
      {n ∈ A | c n = b ∧ c (n + 1) = b}.Infinite := by
  let e (n : ℕ) := if n % 2 = 0 then n else n + 1
  let o (n : ℕ) := if n % 2 = 0 then n + 1 else n
  obtain ⟨c, hc⟩ := split_image hD (p := e) (fun _ ↦ by unfold e; split <;> omega)
  let E (b : Bool) (A : Set ℕ) := {n ∈ A | c (e n) = b}
  let D' := (E true '' D) ∪ (E false '' D)
  have hD' : #D' < reapingNumber :=
    (mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt
      (aleph0_lt_aleph_one.le.trans aleph_one_le_reapingNumber)
      (mk_image_le.trans_lt hD) (mk_image_le.trans_lt hD))
  obtain ⟨d, hd⟩ := split_image hD' (p := o) (fun _ ↦ by unfold o; split <;> omega)
  refine ⟨fun n ↦ if n % 2 = 0 then c n else d n, fun A hA ha b ↦ ?_⟩
  have he : E b A ∈ D' := by
    cases b
    · exact .inr (mem_image_of_mem _ hA)
    · exact .inl (mem_image_of_mem _ hA)
  refine (hd _ he (hc A hA ha b) b).mono ?_
  rintro n ⟨⟨hn, h⟩, h'⟩
  refine ⟨hn, ?_⟩
  by_cases h0 : n % 2 = 0
  · have h1 : (n + 1) % 2 ≠ 0 := by omega
    simpa [e, o, h0, h1] using And.intro h h'
  · have h1 : (n + 1) % 2 = 0 := by omega
    simpa [e, o, h0, h1] using And.intro h' h

private theorem levels (stop : ℕ → ℕ → ℕ) :
    ∃ l : ℕ → ℕ, (∀ A : Set ℕ, A.Infinite → (l '' A).Infinite) ∧
      ∀ a i j, a ≤ l i → j ∈ Ico i (stop a i) → l j = l i ∨ l j = l i + 1 := by
  let g (a k : ℕ) := (Finset.range k).sup (stop a)
  let t : ℕ → ℕ := Nat.rec 0 fun n k ↦ max (k + 1) ((Finset.range n).sup fun a ↦ g a k)
  have ht : StrictMono t := strictMono_nat_of_lt_succ fun n ↦
    (Nat.lt_succ_self _).trans_le (le_max_left _ _)
  let l (i : ℕ) := sInf {n | i < t (n + 1)}
  have hl (i) : i < t (l i + 1) :=
    Nat.sInf_mem (s := {n | i < t (n + 1)})
      ⟨i, (Nat.lt_succ_self _).trans_le (ht.id_le _)⟩
  refine ⟨l, fun A ha ↦ Set.infinite_of_forall_exists_gt fun n ↦ ?_, fun a i j ha hj ↦ ?_⟩
  · obtain ⟨i, hi, hi'⟩ := ha.exists_gt (t (n + 1))
    exact ⟨l i, mem_image_of_mem _ hi, Nat.lt_of_succ_lt_succ (ht.lt_iff_lt.mp
      (hi'.trans (hl i)))⟩
  · have h₁ : l i ≤ l j := Nat.sInf_le (s := {n | i < t (n + 1)})
      (show i < t (l j + 1) from hj.1.trans_lt (hl j))
    have h₂ : stop a i ≤ g a (t (l i + 1)) := Finset.le_sup (f := stop a)
      (Finset.mem_range.mpr (hl i))
    have h₃ : g a (t (l i + 1)) ≤ t (l i + 1 + 1) :=
      (Finset.le_sup (f := fun b ↦ g b (t (l i + 1)))
        (Finset.mem_range.mpr (Nat.lt_succ_of_le ha))).trans (le_max_right _ _)
    have h₄ : l j ≤ l i + 1 := Nat.sInf_le (s := {n | j < t (n + 1)})
      (hj.2.trans_le (h₂.trans h₃))
    omega

/-- One colouring simultaneously gives a whole interval of the desired
colour, starting in a prescribed infinite set and ending at a prescribed bound.
The collection of bounds is countable. -/
theorem intervals {D : Set (Set ℕ)} (hD : #D < reapingNumber) (stop : ℕ → ℕ → ℕ) :
    ∃ c : ℕ → Bool, ∀ A ∈ D, A.Infinite → ∀ a b, ∃ i ∈ A,
      ∀ j ∈ Ico i (stop a i), c j = b := by
  obtain ⟨l, hl, hs⟩ := levels stop
  obtain ⟨c, hc⟩ := adjacent (D := (image l) '' D) (mk_image_le.trans_lt hD)
  refine ⟨c ∘ l, fun A ha hi a b ↦ ?_⟩
  obtain ⟨_, ⟨⟨i, him, rfl⟩, h, h'⟩, hlt⟩ :=
    (hc _ (mem_image_of_mem _ ha) (hl A hi) b).exists_gt a
  refine ⟨i, him, fun j hj ↦ ?_⟩
  rw [Function.comp_apply]
  rcases hs a i j hlt.le hj with he | he
  · exact (congrArg c he).trans h
  · exact (congrArg c he).trans h'

end Reaping
end TopologyByExample.LiphamComplexity
