/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Logic.Equiv.List
public import Mathlib.Order.WellFounded
public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Set.Lattice.Indexed

/-!
# Trees of supports

A batch introduces a chain for a root and a prescribed sequence. Its support contains
the tail of this chain, the supports of the corresponding sequence entries and the
support of the root.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.SupportScott

/-- A label built by adjoining countably many chains at each root. -/
inductive Tree where
  | atom (n : ℕ)
  | batch (p : Tree) (z : ℕ → Tree) (n : ℕ)

open Tree

/-- The full support, including the auxiliary zero label. -/
def supp : Tree → Set Tree
  | atom n => {atom 0, atom n}
  | batch p z n => supp p ∪ (⋃ j ≥ n, supp (z j)) ∪ {t | ∃ j ≥ n, t = batch p z j}

/-- A record of the whole tree, read by following addresses from its root. -/
def path : Tree → List ℕ → ℕ
  | atom n, _ => 2 * n
  | batch _ _ n, [] => 2 * n + 1
  | batch p _ _, 0 :: l => path p l
  | batch _ z _, (j + 1) :: l => path (z j) l

/-- The characteristic function of the graph of the address record. -/
def bit (x : Tree) (i : ℕ) : Bool :=
  match (Encodable.decode i : Option (List ℕ × ℕ)) with
  | none => false
  | some (l, k) => path x l == k

/-- A sequence of digits distinguishing all labels. Batch labels copy the root's
initial digits, then carry a marker followed by a code of the whole tree. -/
def tag : Tree → ℕ → Bool × Bool
  | atom n, i => (false, n == i + 1)
  | batch p z n, i =>
    if i < n then tag p i else (i == n, bit (batch p z n) (i - n))

/-- Every tree belongs to its own support. -/
theorem mem_supp (x : Tree) : x ∈ supp x := by
  cases x with
  | atom n => simp [supp]
  | batch p z n => rw [supp]; exact .inr ⟨n, le_rfl, rfl⟩

/-- The auxiliary zero belongs to every support. -/
theorem zero_mem (x : Tree) : atom 0 ∈ supp x := by
  induction x with
  | atom n => simp [supp]
  | batch p z n ih _ => rw [supp]; exact .inl (.inl ih)

/-- Each batch gives a decreasing sequence of supports. -/
theorem supp_tail (p : Tree) (z : ℕ → Tree) {n j : ℕ} (h : n ≤ j) :
    supp (batch p z j) ⊆ supp (batch p z n) := by
  rw [supp, supp]
  refine Set.union_subset_union (Set.union_subset_union Set.Subset.rfl ?_) ?_
  · simp only [Set.iUnion_subset_iff]
    intro i hi
    exact Set.subset_iUnion₂_of_subset i (h.trans hi) Set.Subset.rfl
  · rintro _ ⟨i, hi, rfl⟩
    exact ⟨i, h.trans hi, rfl⟩

/-- Supports are closed under taking further supports. -/
theorem supp_sub {x y : Tree} (h : y ∈ supp x) : supp y ⊆ supp x := by
  induction x with
  | atom n =>
    rw [supp] at h
    rcases (show y = atom 0 ∨ y = atom n from h) with rfl | rfl <;> simp [supp]
  | batch p z n ih iz =>
    rw [supp] at h
    rcases h with (h | h) | ⟨j, hj, rfl⟩
    · rw [supp]
      exact (ih h).trans (Set.subset_union_left.trans Set.subset_union_left)
    · obtain ⟨j, hj, hy⟩ := Set.mem_iUnion₂.mp h
      rw [supp]
      intro t ht
      exact .inl (.inr (Set.mem_iUnion₂.mpr ⟨j, hj, iz j hy ht⟩))
    · exact supp_tail p z hj

/-- Strict descent to an earlier tree, excluding shifts along the same chain. -/
private def earlier (x : Tree) : Tree → Prop
  | atom n => n ≠ 0 ∧ x = atom 0
  | batch p z _ => x ∈ supp p ∨ ∃ i, x ∈ supp (z i)

private theorem earlier_wf : WellFounded earlier := by
  have aux (x : Tree) : ∀ y ∈ supp x, Acc earlier y := by
    induction x with
    | atom n =>
      have h0 : Acc earlier (atom 0) := Acc.intro _ fun t ht ↦ by simp [earlier] at ht
      intro y hy
      rw [supp] at hy
      rcases (show y = atom 0 ∨ y = atom n from hy) with rfl | rfl
      · exact h0
      · refine Acc.intro _ fun t ht ↦ ?_
        rw [earlier] at ht
        exact ht.2.symm ▸ h0
    | batch p z n ih iz =>
      intro y hy
      rw [supp] at hy
      rcases hy with (h | h) | ⟨j, _, rfl⟩
      · exact ih y h
      · obtain ⟨i, _, hi⟩ := Set.mem_iUnion₂.mp h
        exact iz i y hi
      · refine Acc.intro _ fun t ht ↦ ?_
        rw [earlier] at ht
        rcases ht with ht | ⟨i, hi⟩
        · exact ih t ht
        · exact iz i t hi
  exact ⟨fun x ↦ aux x x (mem_supp x)⟩


private theorem mem_batch_of_not_earlier {x p : Tree} {z : ℕ → Tree} {n : ℕ}
    (h : x ∈ supp (batch p z n)) (he : ¬ earlier x (batch p z n)) :
    ∃ j ≥ n, x = batch p z j := by
  rw [supp] at h
  rw [earlier] at he
  rcases h with (h | h) | h
  · exact (he (.inl h)).elim
  · obtain ⟨i, _, hi⟩ := Set.mem_iUnion₂.mp h
    exact (he (.inr ⟨i, hi⟩)).elim
  · exact h

private theorem not_earlier_of_mem {x y : Tree} (h : x ∈ supp y) : ¬ earlier y x := by
  intro he
  apply earlier_wf.irrefl.irrefl x
  cases x with
  | atom n =>
    rw [earlier] at he ⊢
    rw [he.2, supp] at h
    simp [he.1] at h
  | batch p z n =>
    rw [earlier] at he ⊢
    rcases he with he | ⟨i, hi⟩
    · exact .inl (supp_sub he h)
    · exact .inr ⟨i, supp_sub hi h⟩

/-- Two trees supporting each other are equal. -/
theorem supp_antisymm {x y : Tree} (h : y ∈ supp x) (g : x ∈ supp y) : x = y := by
  cases x with
  | atom n =>
    rw [supp] at h
    rcases (show y = atom 0 ∨ y = atom n from h) with rfl | rfl
    · simpa [supp] using g
    · rfl
  | batch p z n =>
    obtain ⟨j, hj, rfl⟩ := mem_batch_of_not_earlier h (not_earlier_of_mem g)
    obtain ⟨k, hk, he⟩ := mem_batch_of_not_earlier g (not_earlier_of_mem h)
    have hn := (batch.inj he).2.2
    rw [le_antisymm hj (hn.symm ▸ hk)]

/-- Batch tags agree with their root below their index. -/
theorem tag_batch {p : Tree} {z : ℕ → Tree} {i n : ℕ} (h : i < n) :
    tag (batch p z n) i = tag p i := by
  simp [tag, h]

/-- Positive atoms agree with zero on initial coordinates below their marker. -/
theorem tag_atom {i n : ℕ} (h : i < n) : tag (atom (n + 1)) i = tag (atom 0) i := by
  simp [tag, h.ne']


private theorem path_injective : Function.Injective path := by
  intro x
  induction x with
  | atom n =>
    intro y h
    have ha := congrFun h []
    cases y with
    | atom m => simp [path] at ha; exact congrArg atom (by omega)
    | batch p z m => simp only [path] at ha; omega
  | batch p z n ih iz =>
    intro y h
    have ha := congrFun h []
    cases y with
    | atom m => simp only [path] at ha; omega
    | batch q v m =>
      have hn : n = m := by simp only [path] at ha; omega
      have hp : p = q := ih (by
        funext l
        simpa [path] using congrFun h (0 :: l))
      have hz : z = v := by
        funext j
        apply iz j
        funext l
        simpa [path] using congrFun h ((j+1) :: l)
      rw [hn, hp, hz]

private theorem bit_injective : Function.Injective bit := by
  intro x y h
  apply path_injective
  funext l
  have he := congrFun h (Encodable.encode (l, path x l))
  simp only [bit, Encodable.encodek] at he
  symm
  simpa using he

private theorem marker (p : Tree) (z : ℕ → Tree) (n : ℕ) :
    (tag (batch p z n) n).1 = true := by
  simp [tag]

private theorem last_marker {p : Tree} {z : ℕ → Tree} {n i : ℕ}
    (h : (tag (batch p z n) i).1 = true) : i ≤ n := by
  by_contra! hlt
  simp [tag, hlt.not_gt, hlt.ne'] at h

/-- Tags separate all labels. -/
theorem tag_injective : Function.Injective tag := by
  intro x y h
  cases x with
  | atom n =>
    cases y with
    | atom m =>
      cases n <;> cases m
      · rfl
      · rename_i m
        simpa [tag] using congrFun h m
      · rename_i n
        simpa [tag] using congrFun h n
      · rename_i n m
        have he := congrFun h n
        have hm : m = n := by simpa [tag] using he
        rw [hm]
    | batch q v m =>
      have hm := marker q v m
      rw [← h] at hm
      simp [tag] at hm
  | batch p z n =>
    have hn := marker p z n
    rw [h] at hn
    cases y with
    | atom m => simp [tag] at hn
    | batch q v m =>
      have hm := marker q v m
      rw [← h] at hm
      have he := le_antisymm (last_marker hn) (last_marker hm)
      subst m
      apply bit_injective
      funext i
      simpa [tag, show ¬ i + n < n by omega] using congrArg Prod.snd (congrFun h (i + n))

/-- In a directed set, either there is a greatest element or a single batch
contains a cofinal subsequence. -/
theorem dichotomy (D : Set Tree) (hne : D.Nonempty)
    (hd : ∀ x ∈ D, ∀ y ∈ D, ∃ w ∈ D, w ∈ supp x ∧ w ∈ supp y) :
    (∃ w ∈ D, ∀ x ∈ D, w ∈ supp x) ∨
      ∃ p z, ∀ x ∈ D, ∀ n : ℕ, ∃ j ≥ n, batch p z j ∈ D ∧ batch p z j ∈ supp x := by
  classical
  obtain ⟨a, ha, hmin⟩ := earlier_wf.has_min D hne
  cases a with
  | atom n =>
    left
    refine ⟨atom n, ha, fun x hx ↦ ?_⟩
    obtain ⟨w, hw, hwx, hwa⟩ := hd x hx _ ha
    rw [supp] at hwa
    rcases (show w = atom 0 ∨ w = atom n from hwa) with rfl | rfl
    · by_cases hn : n = 0
      · rw [hn]
        exact hwx
      · exact (hmin _ hw (by rw [earlier]; exact ⟨hn, rfl⟩)).elim
    · exact hwx
  | batch p z n =>
    have cofinal (x : Tree) (hx : x ∈ D) : ∃ j, batch p z j ∈ D ∧ batch p z j ∈ supp x := by
      obtain ⟨w, hw, hwx, hwa⟩ := hd x hx _ ha
      obtain ⟨j, _, rfl⟩ := mem_batch_of_not_earlier hwa (hmin _ hw)
      exact ⟨j, hw, hwx⟩
    by_cases hu : ∀ x ∈ D, ∀ m : ℕ, ∃ j ≥ m, batch p z j ∈ D ∧ batch p z j ∈ supp x
    · exact .inr ⟨p, z, hu⟩
    left
    push Not at hu
    obtain ⟨x, hx, m, hbound⟩ := hu
    let P (j : ℕ) := batch p z j ∈ D ∧ batch p z j ∈ supp x
    have hle (j : ℕ) (hj : P j) : j ≤ m :=
      le_of_not_ge fun h ↦ hbound j h hj.1 hj.2
    obtain ⟨i, hi⟩ := cofinal x hx
    have hmax : P (Nat.findGreatest P m) := Nat.findGreatest_spec (hle i hi) hi
    refine ⟨_, hmax.1, fun y hy ↦ ?_⟩
    obtain ⟨w, hw, hwx, hwy⟩ := hd x hx y hy
    obtain ⟨j, hj, hjw⟩ := cofinal w hw
    have hp : P j := ⟨hj, supp_sub hwx hjw⟩
    have hge : j ≤ Nat.findGreatest P m := Nat.le_findGreatest (hle j hp) hp
    exact supp_sub hwy (supp_sub hjw (supp_tail p z hge (mem_supp _)))

end TopologyByExample.SupportScott
