/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.AlexPoset

/-!
# TBE-OP-4777: relative covering dimensions `dim(Q, X) = m ≤ dim*(Q, X) = n ≤ r-dim(Q, X) = k`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactRelativeCoveringDims` (Question 5.17 of the
source): for all positive integers `m ≤ n ≤ k` there are an Alexandroff `T₀`-space `X` and
`Q ⊆ X` with `dim(Q, X) = m`, `dim*(Q, X) = n` and `r-dim(Q, X) = k`.

The space `Rel m n k` is a partial order with the upper-set topology, with two components:

* points `a' 0, …, a' m` below a point `y`;
* minimal points `b 0, …, b n`, points `a 0, …, a k` with `b l ≤ a i` exactly when
  `l = min i n`, and a top `t` above all the `b l` and `a i`.

`Q` consists of the `a' i`, `y` and the `a i`. Refining by the upper closures of the minimal
points of `Q` gives `r-dim ≤ k` (the worst point is `t`) and `dim ≤ m` (on `Q` the worst point
is `y`); refining by the upper closures of the `a' i` and the `b l` gives `dim* ≤ n` (the worst
point is `t`). For the lower bounds: the family `Ici (a i)` together with the first component
covers `Q`, and any refinement covering `Q` contains `k + 1` sets through `t`; the open cover of
`X` by the `Ici (b l)` and the first component forces `n + 1` sets through `t`; the open cover
of `X` by the `Ici (a' i)` and the second component forces `m + 1` sets through `y`.

The question is Question 5.17 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper. The definitions of `dim(Q, X)`, `dim*(Q, X)` and
`r-dim(Q, X)` were compared with Definitions 5.14, 5.15 and 5.1 there.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4777

/-- Counting the members of an appended family `Fin.append f g` containing a point, when no
point lies above both a member of `f` and a member of `g`. -/
theorem ncard_append_le {β : Type*} [LE β] {N₁ N₂ K : ℕ} (f : Fin N₁ → β) (g : Fin N₂ → β)
    (x : β) (π₁ : Fin N₁ → Fin K) (π₂ : Fin N₂ → Fin K) (h₁ : InjOn π₁ {i | f i ≤ x})
    (h₂ : InjOn π₂ {j | g j ≤ x}) (hfg : ∀ i j, f i ≤ x → g j ≤ x → False) :
    {j | Fin.append f g j ≤ x}.ncard ≤ K := by
  refine (ncard_le_ncard_of_injOn (Fin.addCases π₁ π₂) (fun _ _ => mem_univ _) ?_).trans
    (by simp)
  intro j hj j' hj' heq
  induction j using Fin.addCases with
  | left i =>
    induction j' using Fin.addCases with
    | left i' =>
      simp only [mem_ofPred_eq, Fin.append_left, Fin.addCases_left] at hj hj' heq
      rw [h₁ hj hj' heq]
    | right j' =>
      simp only [mem_ofPred_eq, Fin.append_left, Fin.append_right] at hj hj'
      exact (hfg _ _ hj hj').elim
  | right i =>
    induction j' using Fin.addCases with
    | left i' =>
      simp only [mem_ofPred_eq, Fin.append_left, Fin.append_right] at hj hj'
      exact (hfg _ _ hj' hj).elim
    | right j' =>
      simp only [mem_ofPred_eq, Fin.append_right, Fin.addCases_right] at hj hj' heq
      rw [h₂ hj hj' heq]

/-- The two-component poset of this file. -/
inductive Rel (m n k : ℕ) : Type
  | a' : Fin (m + 1) → Rel m n k
  | y : Rel m n k
  | b : Fin (n + 1) → Rel m n k
  | a : Fin (k + 1) → Rel m n k
  | t : Rel m n k

namespace Rel

variable {m n k : ℕ}

/-- The order relation of `Rel`. -/
def le : Rel m n k → Rel m n k → Prop
  | .a' i, .a' i' => i = i'
  | .a' _, .y => True
  | .y, .y => True
  | .b l, .b l' => l = l'
  | .b l, .a i => (l : ℕ) = min (i : ℕ) n
  | .b _, .t => True
  | .a i, .a i' => i = i'
  | .a _, .t => True
  | .t, .t => True
  | _, _ => False

instance : PartialOrder (Rel m n k) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x₁ x₂ x₃ := by
    cases x₁ <;> cases x₂ <;> cases x₃ <;> simp only [le] <;> intro h1 h2 <;>
      (first | trivial | (subst h1; exact h2) | (subst h2; exact h1))
  le_antisymm x₁ x₂ := by
    cases x₁ <;> cases x₂ <;> simp only [le] <;> intro h1 h2 <;>
      (first | trivial | (subst h1; rfl))

instance : TopologicalSpace (Rel m n k) := Topology.upperSet _
instance : Topology.IsUpperSet (Rel m n k) := ⟨rfl⟩

/-- The points `a' i` form an antichain. -/
@[simp] theorem a'_le_a' {i i' : Fin (m + 1)} : (a' i : Rel m n k) ≤ a' i' ↔ i = i' := Iff.rfl
/-- `y` lies above every `a' i`. -/
@[simp] theorem a'_le_y {i : Fin (m + 1)} : (a' i : Rel m n k) ≤ y := trivial
/-- `b l ≤ a i` iff `l = min i n`. -/
@[simp] theorem b_le_a {l : Fin (n + 1)} {i : Fin (k + 1)} :
    (b l : Rel m n k) ≤ a i ↔ (l : ℕ) = min (i : ℕ) n := Iff.rfl
/-- The points `a i` form an antichain. -/
@[simp] theorem a_le_a {i i' : Fin (k + 1)} : (a i : Rel m n k) ≤ a i' ↔ i = i' := Iff.rfl
/-- `t` lies above every `a i`. -/
@[simp] theorem a_le_t {i : Fin (k + 1)} : (a i : Rel m n k) ≤ t := trivial
/-- `t` lies above every `b l`. -/
@[simp] theorem b_le_t {l : Fin (n + 1)} : (b l : Rel m n k) ≤ t := trivial

/-- No point lies above an `a' i` and an `a j`. -/
theorem not_a'_a {i : Fin (m + 1)} {j : Fin (k + 1)} {x : Rel m n k} (h₁ : a' i ≤ x)
    (h₂ : a j ≤ x) : False := by
  cases x <;> first | exact h₁ | exact h₂

/-- No point lies above an `a' i` and a `b l`. -/
theorem not_a'_b {i : Fin (m + 1)} {l : Fin (n + 1)} {x : Rel m n k} (h₁ : a' i ≤ x)
    (h₂ : b l ≤ x) : False := by
  cases x <;> first | exact h₁ | exact h₂

/-- The subset `Q`: the points `a' i`, `y` and `a i`. -/
def inQ : Rel m n k → Prop
  | .a' _ => True
  | .y => True
  | .a _ => True
  | _ => False

/-- The first component. -/
def inC₁ : Rel m n k → Prop
  | .a' _ => True
  | .y => True
  | _ => False

/-- The second component. -/
def inC₂ : Rel m n k → Prop
  | .a' _ => False
  | .y => False
  | _ => True

/-- The first component is open. -/
theorem isOpen_C₁ : IsOpen {x : Rel m n k | inC₁ x} :=
  isOpen_iff.2 fun x z hxz hx => by
    cases x <;> cases z <;> trivial

/-- The second component is open. -/
theorem isOpen_C₂ : IsOpen {x : Rel m n k | inC₂ x} :=
  isOpen_iff.2 fun x z hxz hx => by
    cases x <;> cases z <;> trivial

end Rel

open Rel

variable {m n k : ℕ}

/-- The subset `Q` of `Rel m n k`. -/
def Q : Set (Rel m n k) := {x | inQ x}

/-- The minimal points of `Q`: the `a' i` followed by the `a i`. -/
def c : Fin (m + 1 + (k + 1)) → Rel m n k := Fin.append (fun i => a' i) (fun i => a i)

/-- The `a' i` followed by the `b l`. -/
def c' : Fin (m + 1 + (n + 1)) → Rel m n k := Fin.append (fun i => a' i) (fun l => b l)

/-- The points `c j` lie in `Q`. -/
theorem c_mem_Q (j : Fin (m + 1 + (k + 1))) : (c j : Rel m n k) ∈ Q := by
  induction j using Fin.addCases <;> simp [c, Q, inQ]

/-- Every point of `Q` lies above some `c j`. -/
theorem Q_subset_c : (Q : Set (Rel m n k)) ⊆ ⋃ j, Ici (c j) := by
  intro z hz
  simp only [mem_iUnion, mem_Ici]
  cases z with
  | a' i => exact ⟨Fin.castAdd _ i, by simp [c]⟩
  | y => exact ⟨Fin.castAdd _ 0, by simp [c]⟩
  | b _ => exact hz.elim
  | a i => exact ⟨Fin.natAdd _ i, by simp [c]⟩
  | t => exact hz.elim

/-- `r-dim(Q, X) ≤ k`. -/
theorem relRDimLe (hmk : m ≤ k) : RelRDimLe k (Q : Set (Rel m n k)) := by
  intro r U hU hQ
  have hmem : ∀ j, ∃ i, c j ∈ U i := fun j => by simpa using hQ (c_mem_Q j)
  choose i hi using hmem
  refine ⟨_, fun j => Ici (c j), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun z hz => isOpen_iff.1 (hU _) hz (hi j)⟩, Q_subset_c, fun x => ?_⟩
  exact ncard_append_le _ _ x (Fin.castLE (by omega)) (Fin.castLE le_rfl)
    ((Fin.castLE_injective _).injOn) ((Fin.castLE_injective _).injOn)
    fun _ _ h₁ h₂ => not_a'_a h₁ h₂

/-- `dim*(Q, X) ≤ n`. -/
theorem relDimStarLe (hmn : m ≤ n) : RelDimStarLe n (Q : Set (Rel m n k)) := by
  intro r U hU hcov
  have hmem : ∀ j, ∃ i, c' j ∈ U i := fun j => by
    have : c' j ∈ ⋃ i, U i := hcov ▸ mem_univ _
    simpa using this
  choose i hi using hmem
  refine ⟨_, fun j => Ici (c' j), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun z hz => isOpen_iff.1 (hU _) hz (hi j)⟩, fun z hz => ?_, fun x => ?_⟩
  · simp only [mem_iUnion, mem_Ici]
    cases z with
    | a' i => exact ⟨Fin.castAdd _ i, by simp [c']⟩
    | y => exact ⟨Fin.castAdd _ 0, by simp [c']⟩
    | b _ => exact hz.elim
    | a i => exact ⟨Fin.natAdd _ ⟨min i n, by omega⟩, by rw [c', Fin.append_right]; rfl⟩
    | t => exact hz.elim
  · exact ncard_append_le _ _ x (Fin.castLE (by omega)) (Fin.castLE le_rfl)
      ((Fin.castLE_injective _).injOn) ((Fin.castLE_injective _).injOn)
      fun _ _ h₁ h₂ => not_a'_b h₁ h₂

/-- `dim(Q, X) ≤ m`. -/
theorem relDimLe : RelDimLe m (Q : Set (Rel m n k)) := by
  intro r U hU hcov
  have hmem : ∀ j, ∃ i, c j ∈ U i := fun j => by
    have : c j ∈ ⋃ i, U i := hcov ▸ mem_univ _
    simpa using this
  choose i hi using hmem
  refine ⟨_, fun j => Ici (c j), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun z hz => isOpen_iff.1 (hU _) hz.2 (hi j)⟩, Q_subset_c, fun x hx => ?_⟩
  cases x with
  | a' i₀ =>
    refine ncard_append_le _ _ _ id (fun _ => 0) Function.injective_id.injOn (fun j hj => ?_)
      fun _ _ h₁ h₂ => not_a'_a h₁ h₂
    exact (show False from hj).elim
  | y =>
    refine ncard_append_le _ _ _ id (fun _ => 0) Function.injective_id.injOn (fun j hj => ?_)
      fun _ _ h₁ h₂ => not_a'_a h₁ h₂
    exact (show False from hj).elim
  | b _ => exact hx.elim
  | a i₀ =>
    refine ncard_append_le _ _ _ id (fun _ => 0) (fun j hj => ?_) (fun j hj j' hj' _ => ?_)
      fun _ _ h₁ h₂ => not_a'_a h₁ h₂
    · exact (show False from hj).elim
    · exact (show j = i₀ from hj).trans (show j' = i₀ from hj').symm
  | t => exact hx.elim

/-- `r-dim(Q, X) > k - 1`. -/
theorem not_relRDimLe (hk : 0 < k) : ¬ RelRDimLe (k - 1) (Q : Set (Rel m n k)) := by
  intro h
  let U : Fin (k + 2) → Set (Rel m n k) := fun i =>
    if hi : (i : ℕ) < k + 1 then Ici (a ⟨i, hi⟩) else {x | inC₁ x}
  have hUo : ∀ i, IsOpen (U i) := fun i => by
    by_cases hi : (i : ℕ) < k + 1
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_iff.2 (IsUpperSet.Ici _)
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_C₁
  obtain ⟨M, V, hV, hVQ, hord⟩ := h (k + 2) U hUo fun z hz => by
    simp only [mem_iUnion]
    cases z with
    | a' _ => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | y => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | b _ => exact hz.elim
    | a i => exact ⟨⟨i, by omega⟩, by simp [U, Nat.lt_succ_iff.mp i.isLt]⟩
    | t => exact hz.elim
  have := card_le_ncard_of_refines (fun i : Fin (k + 1) => (a i : Rel m n k)) V U
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_)
    (fun j => by simpa using hVQ (show (a j : Rel m n k) ∈ Q from trivial)) t fun _ => a_le_t
  · have := hord t
    omega
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi hj⟩
  · by_cases hi : (i : ℕ) < k + 1
    · simp only [U, hi, ↓reduceDIte, mem_Ici, a_le_a] at hj hj'
      exact hj.symm.trans hj'
    · simp only [U, hi, ↓reduceDIte, mem_ofPred_eq] at hj
      exact hj.elim

/-- `dim*(Q, X) > n - 1`. -/
theorem not_relDimStarLe (hn : 0 < n) (hnk : n ≤ k) :
    ¬ RelDimStarLe (n - 1) (Q : Set (Rel m n k)) := by
  intro h
  let U : Fin (n + 2) → Set (Rel m n k) := fun i =>
    if hi : (i : ℕ) < n + 1 then Ici (b ⟨i, hi⟩) else {x | inC₁ x}
  have hUo : ∀ i, IsOpen (U i) := fun i => by
    by_cases hi : (i : ℕ) < n + 1
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_iff.2 (IsUpperSet.Ici _)
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_C₁
  have hUcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun z => ?_
    simp only [mem_iUnion]
    cases z with
    | a' _ => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | y => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | b l => exact ⟨⟨l, by omega⟩, by simp [U, Nat.lt_succ_iff.mp l.isLt]⟩
    | a i => exact ⟨⟨min i n, by omega⟩, by simp [U]⟩
    | t => exact ⟨0, by simp [U]⟩
  obtain ⟨M, V, hV, hVQ, hord⟩ := h (n + 2) U hUo hUcov
  have := card_le_ncard_of_refines (fun l : Fin (n + 1) => (a ⟨l, by omega⟩ : Rel m n k)) V U
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_)
    (fun j => by simpa using hVQ (show (a ⟨j, by omega⟩ : Rel m n k) ∈ Q from trivial)) t
    fun _ => a_le_t
  · have := hord t
    omega
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi hj⟩
  · by_cases hi : (i : ℕ) < n + 1
    · simp only [U, hi, ↓reduceDIte, mem_Ici, b_le_a] at hj hj'
      ext
      omega
    · simp only [U, hi, ↓reduceDIte, mem_ofPred_eq] at hj
      exact hj.elim

/-- `dim(Q, X) > m - 1`. -/
theorem not_relDimLe (hm : 0 < m) : ¬ RelDimLe (m - 1) (Q : Set (Rel m n k)) := by
  intro h
  let U : Fin (m + 2) → Set (Rel m n k) := fun i =>
    if hi : (i : ℕ) < m + 1 then Ici (a' ⟨i, hi⟩) else {x | inC₂ x}
  have hUo : ∀ i, IsOpen (U i) := fun i => by
    by_cases hi : (i : ℕ) < m + 1
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_iff.2 (IsUpperSet.Ici _)
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_C₂
  have hUcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun z => ?_
    simp only [mem_iUnion]
    cases z with
    | a' i => exact ⟨⟨i, by omega⟩, by simp [U, Nat.lt_succ_iff.mp i.isLt]⟩
    | y => exact ⟨0, by simp [U]⟩
    | b _ => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | a _ => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | t => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
  obtain ⟨M, V, hV, hVQ, hord⟩ := h (m + 2) U hUo hUcov
  have := card_le_ncard_of_refines (fun i : Fin (m + 1) => (a' i : Rel m n k)) V U
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_)
    (fun j => by simpa using hVQ (show (a' j : Rel m n k) ∈ Q from trivial)) y
    fun _ => a'_le_y
  · have := hord y (show (y : Rel m n k) ∈ Q from trivial)
    omega
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi ⟨trivial, hj⟩⟩
  · by_cases hi : (i : ℕ) < m + 1
    · simp only [U, hi, ↓reduceDIte, mem_Ici, a'_le_a'] at hj hj'
      exact hj.symm.trans hj'
    · simp only [U, hi, ↓reduceDIte, mem_ofPred_eq] at hj
      exact hj.elim

/-- Every triple `dim(Q, X) = m ≤ dim*(Q, X) = n ≤ r-dim(Q, X) = k` of positive integers is
realised by a subset of an Alexandroff `T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactRelativeCoveringDims := fun m n k hm hmn hnk =>
  ⟨Rel m n k, inferInstance, Q, isAlexandroffSpace, inferInstance, relDimLe, not_relDimLe hm,
    relDimStarLe hmn, not_relDimStarLe (by omega) hnk, relRDimLe (hmn.trans hnk),
    not_relRDimLe (by omega)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4777
