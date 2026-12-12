/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Singular
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.TateBasic

/-!
# Detection of the external square

The lowest nonzero ordinary class survives pullback of its external square
along the higher diagonal. We work one degree at a time and keep the same
primitive on all the patches of a cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.HigherDiagonal

open Face
open Tate (F)

variable {X : Type} [TopologicalSpace X]

/-- Patches from subsets are suitable for pulling back along the diagonal. -/
def Good (s : Set (Sx X)) := ∃ U, s = patch U

theorem good_closed (s : Set (Sx X)) (hs : Good s) : (sing X).Closed s := by
  obtain ⟨U, rfl⟩ := hs
  exact closed_patch U

theorem good_inter (s t : Set (Sx X)) (hs : Good s) (ht : Good t) : Good (s ∩ t) := by
  obtain ⟨U, rfl⟩ := hs
  obtain ⟨V, rfl⟩ := ht
  exact ⟨U ∩ V, Set.ext fun i ↦ Set.subset_inter_iff.symm⟩

/-- Square of a cochain on the product. -/
def sq (f : Sx X → F) (x y : Sx X) := f x * f y

/-- Correction term for a change of cocycle representative. -/
def corr (f t : Sx X → F) (x y : Sx X) :=
  t x * t y + (sing X).d t x * t y + f x * (sing X).d t y

theorem sq_add_d (f t : Sx X → F) (x y : Sx X)
    (hx : (sing X).d f x = 0) :
    sq (fun i ↦ f i + (sing X).d t i) x y =
      sq f x y + (sing X).delta (corr f t) x y := by
  unfold corr
  rw [(sing X).delta_add (fun i j ↦ t i * t j + (sing X).d t i * t j)
    (fun i j ↦ f i * (sing X).d t j), (sing X).delta_mul, (sing X).delta_primitive,
    hx, (sing X).d_d, zero_mul, mul_zero, zero_add, zero_add]
  simp only [sq, add_mul, mul_add]
  rw [mul_comm ((sing X).d t x) (f y)]
  grind

variable {Q : Finset (Set (Sx X))}

/-- In a degree range where the pulled-back square is a coboundary the original
cocycle is a coboundary in the same range. -/
theorem detects_low (hQ : ∀ s ∈ Q, Good s) (f L : Sx X → F)
    (hf : ∀ s ∈ Q, ∀ i ∈ s, (sing X).d f i = 0) (n : ℕ)
    (he : ∀ s ∈ Q, ∀ i ∈ s, i.1 < n → pull (sq f) i = (sing X).d L i) :
    ∃ t : Sx X → F, ∀ s ∈ Q, ∀ i ∈ s, i.1 < n → f i = (sing X).d t i := by
  induction n with
  | zero => exact ⟨0, fun _ _ _ _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ n ih =>
    obtain ⟨t, ht⟩ := ih fun s hs i hi h ↦ he s hs i hi (Nat.lt_succ_of_lt h)
    refine ⟨fun i ↦ t i + (L i + pull (corr f t) i), ?_⟩
    intro s hs i hi h
    obtain ⟨U, rfl⟩ := hQ s hs
    let f' := fun j ↦ f j + (sing X).d t j
    have hlow (j : Sx X) (hj : j ∈ patch U) (hji : j.1 < i.1) : f' j = 0 := by
      exact (congrArg (· + (sing X).d t j) (ht _ hs j hj (by omega))).trans
        (CharTwo.add_self_eq_zero _)
    have ha : pull (sq f') i = f' i := pull_square_low hi f' hlow
    have hb : pull (sq f') i =
        pull (fun x y ↦ sq f x y + (sing X).delta (corr f t) x y) i :=
      pull_congr hi fun x hx y _ ↦ sq_add_d f t x y (hf _ hs x hx)
    rw [ha, pull_add, pull_delta, he _ hs i hi h] at hb
    rw [(sing X).d_add t (fun j ↦ L j + pull (corr f t) j), (sing X).d_add,
      ← hb]
    dsimp only [f']
    rw [add_left_comm, CharTwo.add_self_eq_zero, add_zero]

/-- A bounded cocycle whose pulled-back square is a coboundary through its last
possible degree is exact. -/
theorem detects_through (hQ : ∀ s ∈ Q, Good s) (f L : Sx X → F)
    (hf : ∀ s ∈ Q, ∀ i ∈ s, (sing X).d f i = 0) (n : ℕ)
    (hb : ∀ i, n ≤ i.1 → f i = 0)
    (he : ∀ s ∈ Q, ∀ i ∈ s, i.1 < n → pull (sq f) i = (sing X).d L i) :
    ∃ t : Sx X → F, ∀ s ∈ Q, ∀ i ∈ s, f i = (sing X).d t i := by
  obtain ⟨t, ht⟩ := detects_low hQ f L hf n he
  refine ⟨fun i ↦ if i.1 + 1 < n then t i else 0, ?_⟩
  intro s hs i hi
  by_cases h : i.1 < n
  · rw [ht s hs i hi h]
    exact (sing X).d_congr fun j hj ↦ (ite_eq_left (show j.1 + 1 < n from
      ((bd_support i j hj).1.trans_lt h))).symm
  rw [hb i (le_of_not_gt h)]
  exact ((sing X).d_zero fun j hj ↦ ite_eq_right fun hj' ↦ h
    (((bd_support i j hj).1.symm).trans_lt hj')).symm

/-- Detection on an arbitrary finite union of patches. -/
theorem sing_detects (X : Type) [TopologicalSpace X] : (sing X).Detects Good := by
  intro Q hQ f k q hb hf he
  apply detects_through hQ f (pull k) hf (q + 1) hb
  intro s hs i hi _
  obtain ⟨U, rfl⟩ := hQ s hs
  rw [← pull_delta]
  exact pull_congr hi (he _ hs)

/-- The pullback of a square of a coboundary is a coboundary. -/
theorem exact_pull {f t : Sx X → F} (hQ : ∀ s ∈ Q, Good s)
    (h : ∀ s ∈ Q, ∀ i ∈ s, f i = (sing X).d t i) :
    ∃ L, ∀ s ∈ Q, ∀ i ∈ s, pull (sq f) i = (sing X).d L i := by
  refine ⟨pull (fun x y ↦ t x * t y + (sing X).d t x * t y), ?_⟩
  intro s hs i hi
  obtain ⟨U, rfl⟩ := hQ s hs
  rw [← pull_delta]
  apply pull_congr hi
  intro x hx y hy
  rw [sq, h _ hs x hx, h _ hs y hy, (sing X).delta_primitive]

end TopologyByExample.OpenProblems.Schauder.HigherDiagonal
