/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Data.List.Pairwise

/-!
# Finite-arity partition lemma for cube coordinates

We give a version of the Erdős–Rado argument on decreasing lists. The
first step makes the color independent of the leading entry. For each
possible reference point x, choose the least representatives realizing
the same colors as x on lists of earlier representatives. Their colors
alone determine the sequence. Cantor's theorem then supplies a point x
omitted by its own sequence. This gives the first step for any prescribed
target well-order. A finite induction removes the remaining entries.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Cube

variable {J X C : Type} [LinearOrder J] [WellFoundedLT J]
    [LinearOrder X] [WellFoundedLT X] [Inhabited X]

private def admissible (c : List X → C) (x : X) (j : J) (v : Iio j → X) : Set X :=
  {z | (∀ i, v i < z) ∧ ∀ l : List (Iio j), c (z :: l.map v) = c (x :: l.map v)}

private noncomputable def first (S : Set X) : X := by
  classical
  exact if h : S.Nonempty then wellFounded_lt.min S h else default

private noncomputable def seq (c : List X → C) (x : X) : J → X :=
  wellFounded_lt.fix (C := fun _ : J ↦ X)
    fun j ih ↦ first (admissible c x j fun i ↦ ih i.val i.property)

private theorem seq_eq (c : List X → C) (x : X) (j : J) :
    seq c x j = first (admissible c x j fun i ↦ seq c x i.val) := by
  unfold seq
  rw [WellFounded.fix_eq]

private noncomputable def code (c : List X → C) (x : X) (l : List J) : C :=
  c (x :: l.map (seq c x))

private theorem determined (c : List X → C) (x z : X)
    (h : code (J := J) c x = code c z) :
    (seq c x : J → X) = seq c z := by
  funext j
  induction j using (wellFounded_lt (α := J)).induction with
  | h j ih =>
    rw [seq_eq c x, seq_eq c z]
    congr 1
    have he : (fun i : Iio j ↦ seq c x i.val) = (fun i : Iio j ↦ seq c z i.val) :=
      funext fun i ↦ ih _ i.property
    have hc (l : List (Iio j)) :
        c (x :: l.map fun i ↦ seq c x i.val) = c (z :: l.map fun i ↦ seq c z i.val) := by
      simpa only [code, List.map_map, comp_def] using congrFun h (l.map Subtype.val)
    rw [he] at hc ⊢
    ext y
    simp only [admissible, mem_ofPred_eq, hc]

private theorem omitted (c : List X → C)
    (hX : ∀ f : X → (List J → C) × J, ¬ Injective f) :
    ∃ x, ∀ j : J, seq c x j ≠ x := by
  by_contra! h
  choose k hk using h
  apply hX (fun x ↦ (code c x, k x))
  intro x z he
  obtain ⟨hc, he'⟩ := Prod.mk.inj he
  exact (hk x).symm.trans ((congrFun (determined c x z hc) _).trans (he' ▸ hk z))

private theorem homogeneous_head (c : List X → C)
    (hX : ∀ f : X → (List J → C) × J, ¬ Injective f) :
    ∃ (x : X) (s : J → X), StrictMono s ∧ ∀ (j : J) (l : List J),
      (∀ i ∈ l, i < j) → c (s j :: l.map s) = c (x :: l.map s) := by
  classical
  obtain ⟨x, hx⟩ := omitted c hX
  let s : J → X := seq c x
  have good (j : J) :
      s j ∈ admissible c x j (fun i ↦ s i.val) ∧ s j < x := by
    induction j using (wellFounded_lt (α := J)).induction with
    | h j ih =>
      let S := admissible c x j (fun i ↦ s i.val)
      have h : x ∈ S := ⟨fun i ↦ (ih _ i.property).2, fun _ ↦ rfl⟩
      have hn : S.Nonempty := ⟨x, h⟩
      have he : s j = wellFounded_lt.min S hn := (seq_eq c x j).trans
        (show first S = _ from dite_eq_left hn)
      refine ⟨he.symm ▸ wellFounded_lt.min_mem S hn, lt_of_le_of_ne ?_ (hx j)⟩
      rw [he]
      exact le_of_not_gt (wellFounded_lt.not_lt_min S h)
  refine ⟨x, s, fun i j h ↦ (good j).1.1 ⟨i, h⟩, ?_⟩
  intro j l hl
  let t : List (Iio j) := l.attach.map (fun i ↦ ⟨i.val, hl _ i.property⟩)
  have he : t.map (fun i ↦ s i.val) = l.map s := by
    simp [t, List.map_map, comp_def]
  rw [← he]
  exact (good j).1.2 t

/-- For every finite arity and palette, a sufficiently large well-order
has homogeneous sequences of any prescribed well-ordered type. -/
public theorem partition (C J : Type) [LinearOrder J] [WellFoundedLT J] (n : ℕ) :
    ∃ (K : Type) (_ : LinearOrder K) (_ : WellFoundedLT K),
      ∀ c : List K → C, ∃ s : J → K, StrictMono s ∧
        ∀ l r : List J, l.Pairwise (· > ·) → r.Pairwise (· > ·) →
          l.length = r.length → l.length ≤ n → c (l.map s) = c (r.map s) := by
  classical
  induction n with
  | zero =>
    refine ⟨J, inferInstance, inferInstance, fun _ ↦ ⟨id, strictMono_id, ?_⟩⟩
    intro l r _ _ he hl
    have hr : r.length ≤ 0 := he ▸ hl
    simp only [List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero hl),
      List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero hr)]
  | succ n ih =>
    obtain ⟨H, hH, hw, ih⟩ := ih
    obtain ⟨K, hK, hbig⟩ : ∃ K : Type, Nonempty K ∧ ∀ f : K → (List H → C) × H, ¬ Injective f :=
      ⟨Set ((List H → C) × H), inferInstance, cantor_injective⟩
    let : Inhabited K := ⟨Classical.choice hK⟩
    let : LinearOrder K := linearOrderOfSTO WellOrderingRel
    let : WellFoundedLT K := ⟨(IsWellOrder.wf (α := K) (r := WellOrderingRel)).apply⟩
    refine ⟨K, inferInstance, inferInstance, ?_⟩
    intro c
    obtain ⟨x, t, ht, hx⟩ := homogeneous_head (J := H) c hbig
    obtain ⟨s, hs, h⟩ := ih (fun l ↦ c (x :: l.map t))
    refine ⟨t ∘ s, ht.comp hs, ?_⟩
    rintro (_ | ⟨a, l⟩) (_ | ⟨b, r⟩) hl hr he hn
    · rfl
    · simp at he
    · simp at he
    rw [List.pairwise_cons] at hl hr
    have ha : ∀ i ∈ l.map s, i < s a := by
      intro i hi
      obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hi
      exact hs (hl.1 j hj)
    have hb : ∀ i ∈ r.map s, i < s b := by
      intro i hi
      obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hi
      exact hs (hr.1 j hj)
    simp only [List.length_cons, Nat.succ.injEq, Nat.succ_le_succ_iff] at he hn
    rw [← List.map_map, ← List.map_map (f := s) (g := t) (l := b :: r)]
    simp only [List.map_cons]
    rw [hx _ _ ha, hx _ _ hb]
    exact h l r hl.2 hr.2 he hn

end TopologyByExample.OpenProblems.Resolved.Cube
