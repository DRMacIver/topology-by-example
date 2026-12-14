/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# The obstruction to a winning dense-selection strategy on a countable space

After any finite history, the range of possible replies by TWO contains a
nonempty open set. Otherwise ONE can offer its dense complement. Keep one
history for each attainable finite sequence of replies. The resulting open
sets must form a countable π-base if TWO wins.

This is the countable-space case of Scheepers' criterion for TWO. The
finite history argument concerns only legal dense offers.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.DowGame

open Opit2Ch01To17

variable {X : Type} [TopologicalSpace X]

private abbrev Offer (X : Type) [TopologicalSpace X] := {A : Set X // Dense A}

private def answer (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X)
    {n : ℕ} (p : Fin n → Offer X) (D : Offer X) : X :=
  τ n (fun i ↦ (Fin.snoc (α := fun _ ↦ Offer X) p D i).val)

-- Store one legal history for each attainable string of replies.
private noncomputable def offers [Nonempty (Offer X)]
    (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X) :
    (n : ℕ) → (Fin n → X) → Fin n → Offer X
  | 0, _ => Fin.elim0
  | n + 1, h =>
    let p := offers τ n (fun i ↦ h i.castSucc)
    Fin.snoc p (Function.invFun (answer τ p) (h (Fin.last n)))

private def follow (m : ∀ n : ℕ, (Fin n → X) → X) (n : ℕ) : X :=
  m n (fun i ↦ follow m i.val)
termination_by n
decreasing_by exact i.isLt

/-- A countable space of uncountable π-weight admits no winning strategy for TWO. -/
public theorem no_two (X : Type) [TopologicalSpace X] [Countable X]
    (h : ℵ₀ < topPiWeight X) : ¬ TwoWinsG1 {D : Set X | Dense D} {D : Set X | Dense D} := by
  classical
  rintro ⟨τ, hτ⟩
  let : Nonempty (Offer X) := ⟨⟨univ, dense_univ⟩⟩
  have legal (n : ℕ) (p : Fin (n + 1) → Offer X) :
      τ n (fun i ↦ (p i).val) ∈ (p (Fin.last n)).val := by
    let d (k : ℕ) : Offer X := if h : k < n + 1 then p ⟨k, h⟩ else ⟨univ, dense_univ⟩
    have hd (i : Fin (n + 1)) : d i.val = p i := by simp only [d, dite_eq_left i.isLt]
    have he : (fun i : Fin (n + 1) ↦ (d i.val).val) = fun i ↦ (p i).val :=
      funext fun i ↦ congrArg Subtype.val (hd i)
    have ht := (hτ (fun k ↦ (d k).val) (fun k ↦ (d k).property)).1 n
    change τ n (fun i ↦ (d i.val).val) ∈ (d n).val at ht
    rw [he, show d n = p (Fin.last n) from hd (Fin.last n)] at ht
    exact ht
  have nonempty {n : ℕ} (p : Fin n → Offer X) : (interior (range (answer τ p))).Nonempty := by
    by_contra hn
    have hc := interior_eq_empty_iff_dense_compl.mp (not_nonempty_iff_eq_empty.mp hn)
    let D : Offer X := ⟨_, hc⟩
    let q : Fin (n + 1) → Offer X := Fin.snoc p D
    have hq : q (Fin.last n) = D := Fin.snoc_last _ _
    have ht := legal n q
    rw [hq] at ht
    exact ht (mem_range_self D)
  let P := range (fun s : Σ n : ℕ, Fin n → X ↦ interior (range (answer τ (offers τ s.1 s.2))))
  have hP : ∀ W ∈ P, IsOpen W ∧ W.Nonempty := by
    rintro _ ⟨s, rfl⟩
    exact ⟨isOpen_interior, nonempty _⟩
  apply h.not_ge
  refine le_trans (b := #P) (csInf_le' ⟨P, hP, ?_, rfl⟩) (countable_range _).le_aleph0
  intro V ho hv
  by_contra hmiss
  have pick (n : ℕ) (s : Fin n → X) : ∃ x ∈ range (answer τ (offers τ n s)), x ∉ V := by
    have hns : ¬ interior (range (answer τ (offers τ n s))) ⊆ V :=
      fun hs ↦ hmiss ⟨_, ⟨⟨n, s⟩, rfl⟩, hs⟩
    obtain ⟨x, hx, hxV⟩ := Set.not_subset.mp hns
    exact ⟨x, interior_subset hx, hxV⟩
  let m (n : ℕ) (s : Fin n → X) := (pick n s).choose
  let x := follow m
  let p (n : ℕ) := offers τ n (fun i ↦ x i.val)
  have hx (n : ℕ) : x n ∈ range (answer τ (p n)) ∧ x n ∉ V := by
    have he : x n = m n (fun i ↦ x i.val) := by
      unfold x
      rw [follow]
    rw [he]
    exact (pick n (fun i ↦ x i.val)).choose_spec
  let A (n : ℕ) := Function.invFun (answer τ (p n)) (x n)
  have step (n : ℕ) : p (n + 1) = Fin.snoc (p n) (A n) := by
    unfold p
    rw [offers]
    rfl
  have hp (n : ℕ) : p n = fun i ↦ A i.val := by
    induction n with
    | zero => exact funext fun i ↦ Fin.elim0 i
    | succ n ih =>
      rw [step, ih]
      exact Fin.snoc_init_self (fun i : Fin (n + 1) ↦ A i.val)
  have he : (fun n ↦ τ n (fun i : Fin (n + 1) ↦ (A i.val).val)) = x := by
    funext n
    have eq : answer τ (p n) (A n) = x n :=
      Function.invFun_eq (f := answer τ (p n)) (b := x n) (hx n).1
    unfold answer at eq
    rw [← step n, hp] at eq
    exact eq
  have hd : Dense (range (fun n ↦ τ n (fun i : Fin (n + 1) ↦ (A i.val).val))) :=
    (hτ (fun n ↦ (A n).val) (fun n ↦ (A n).property)).2
  rw [he] at hd
  obtain ⟨_, hV, n, rfl⟩ := hd.inter_open_nonempty V ho hv
  exact (hx n).2 hV

end TopologyByExample.OpenProblems.Solutions.DowGame
