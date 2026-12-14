/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Set.Countable
public import Mathlib.Topology.Closure

/-!
# Defeating strategies in the point-picking game

For POINT, the set of possible replies to the next open move is dense. We keep
a compatible history of open moves for each finite sequence of points, so that
a dense selection from the reply sets yields a single play against POINT.

For OPEN on a countable space, all possible moves form a countable family.
A nondense set meeting every member lets POINT stay in that set throughout play.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.BranchGame

variable {X : Type} [TopologicalSpace X]

private abbrev Move (X : Type) [TopologicalSpace X] :=
  {W : Set X // IsOpen W ∧ W.Nonempty}

private def reply (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X)
    {n : ℕ} (p : Fin n → Move X) (W : Move X) : X :=
  τ n (fun i => (Fin.snoc (α := fun _ => Move X) p W i).val)

-- For an unattainable point, invFun chooses an arbitrary legal open move.
private noncomputable def history [Nonempty (Move X)]
    (τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X) :
    (n : ℕ) → (Fin n → X) → Fin n → Move X
  | 0, _ => Fin.elim0
  | n + 1, h =>
    let p := history τ n (fun i => h i.castSucc)
    Fin.snoc p (Function.invFun (reply τ p) (h (Fin.last n)))

/-- A dense selection against every tree of dense sets defeats every POINT strategy. -/
public theorem no_point [Nonempty X]
    (hs : ∀ D : List X → Set X, (∀ s, Dense (D s)) →
      ∃ x : ℕ → X, (∀ n, x n ∈ D (List.ofFn fun i : Fin n => x i.val)) ∧ Dense (range x)) :
    ¬ ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X,
      (∀ n U, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → τ n U ∈ U ⟨n, Nat.lt_succ_self n⟩) ∧
      ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
        ¬ Dense (range (fun n => τ n (fun i : Fin (n + 1) => U i.val))) := by
  rintro ⟨τ, hτ, hwin⟩
  let : Nonempty (Move X) := ⟨⟨univ, isOpen_univ, univ_nonempty⟩⟩
  have legal {n : ℕ} (p : Fin n → Move X) (W : Move X) : reply τ p W ∈ W.val := by
    let q : Fin (n + 1) → Move X := Fin.snoc p W
    have hq : q (Fin.last n) = W := Fin.snoc_last _ _
    have h := hτ n (fun i => (q i).val) (fun i => (q i).property)
    change reply τ p W ∈ (q (Fin.last n)).val at h
    rw [hq] at h
    exact h
  let D (s : List X) : Set X := List.ofFnRec (C := fun _ => Set X)
    (fun n h => range (reply τ (history τ n h))) s
  have hD (n : ℕ) (h : Fin n → X) :
      D (List.ofFn h) = range (reply τ (history τ n h)) :=
    List.ofFnRec_ofFn (C := fun _ => Set X) (fun m f => range (reply τ (history τ m f))) h
  have denseD (s : List X) : Dense (D s) := by
    rw [← List.ofFn_get s, hD]
    apply dense_iff_inter_open.mpr
    intro W ho hw
    let V : Move X := ⟨W, ho, hw⟩
    exact ⟨_, legal _ V, mem_range_self V⟩
  obtain ⟨x, hx, hd⟩ := hs D denseD
  let p (n : ℕ) := history τ n (fun i => x i.val)
  let U (n : ℕ) := Function.invFun (reply τ (p n)) (x n)
  have step (n : ℕ) : p (n + 1) = Fin.snoc (p n) (U n) := by
    unfold p
    rw [history]
    rfl
  have hp (n : ℕ) : p n = fun i => U i.val := by
    induction n with
    | zero => exact funext fun i => Fin.elim0 i
    | succ n ih =>
      rw [step, ih]
      exact Fin.snoc_init_self (fun i : Fin (n + 1) => U i.val)
  have he : (fun n => τ n (fun i : Fin (n + 1) => (U i.val).val)) = x := by
    funext n
    have hn := hx n
    rw [hD] at hn
    have eq : reply τ (p n) (U n) = x n :=
      Function.invFun_eq (f := reply τ (p n)) (b := x n) hn
    unfold reply at eq
    rw [← step n, hp] at eq
    exact eq
  apply hwin (fun n => (U n).val) (fun n => (U n).property)
  rw [he]
  exact hd

private def play (m : ∀ n : ℕ, (Fin n → X) → X) (n : ℕ) : X :=
  m n (fun i => play m i.val)
termination_by n
decreasing_by exact i.isLt

/-- On a countable space, a nondense transversal for every countable family of
nonempty open sets defeats every OPEN strategy. -/
public theorem no_open [Countable X]
    (hs : ∀ U : Set (Set X), U.Countable → (∀ W ∈ U, IsOpen W ∧ W.Nonempty) →
      ∃ L : Set X, ¬ Dense L ∧ ∀ W ∈ U, (L ∩ W).Nonempty) :
    ¬ ∃ σ : ∀ n : ℕ, (Fin n → X) → Set X,
      (∀ n h, IsOpen (σ n h) ∧ (σ n h).Nonempty) ∧
      ∀ x : ℕ → X, (∀ n, x n ∈ σ n (fun i : Fin n => x i.val)) → Dense (range x) := by
  rintro ⟨σ, hσ, hwin⟩
  let U := range (fun p : Σ n : ℕ, Fin n → X => σ p.1 p.2)
  obtain ⟨L, hL, hmeet⟩ := hs U (countable_range _) (by
    rintro _ ⟨⟨n, s⟩, rfl⟩
    exact hσ n s)
  have hit (n : ℕ) (s : Fin n → X) : ∃ x, x ∈ L ∧ x ∈ σ n s :=
    hmeet _ ⟨⟨n, s⟩, rfl⟩
  let m (n : ℕ) (s : Fin n → X) := (hit n s).choose
  have hx (n : ℕ) : play m n ∈ L ∧ play m n ∈ σ n (fun i => play m i.val) := by
    rw [play]
    exact (hit n (fun i => play m i.val)).choose_spec
  apply hL
  apply (hwin (play m) (fun n => (hx n).2)).mono
  rintro _ ⟨n, rfl⟩
  exact (hx n).1

end TopologyByExample.BranchGame
