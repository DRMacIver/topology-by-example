/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScreenableWings.Wing

/-!
# A full set lemma for countable colourings of ordinal sequences

Give each colour a finite length. Mark its prefixes at that length,
then work backwards, marking a shorter prefix when uncountably many
immediate extensions are marked. If the root is never marked, one branch
can avoid all colours. A marked root produces two entwined sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.ScreenableWings

private def full (S : Set F) : ℕ → ℕ → F → Prop
  | 0, k, x => ∃ u ∈ S, Same k x u
  | d + 1, k, x => ¬{a | full S d (k + 1) (update x k a)}.Countable

private theorem full_next {S : Set F} {d k : ℕ} {x : F} (h : full S (d + 1) k x)
    (b : OmegaOne) : ∃ a > b, full S d (k + 1) (update x k a) := by
  by_contra! hn
  rw [full] at h
  exact h ((OmegaOne.countable_Iic b).mono fun a ha ↦ le_of_not_gt fun he ↦ hn a he ha)

private theorem extend {x y : F} {k : ℕ} (h : Entwined k x y)
    {a b : OmegaOne} (ha : y (k - 1) < a) (hb : a < b) :
    Entwined (k + 1) (update x k a) (update y k b) := by
  intro i hi
  rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hik
  · rw [update_self, update_self]
    exact ⟨hb, fun he ↦ (lt_irrefl _ he).elim⟩
  rw [update_of_ne hik.ne, update_of_ne hik.ne]
  refine ⟨(h _ hik).1, fun hi' ↦ ?_⟩
  by_cases he : i + 1 = k
  · subst k
    rw [update_self]
    exact ha
  rw [update_of_ne he]
  exact (h _ hik).2 ((Nat.le_of_lt_succ hi').lt_of_ne he)

private theorem full_pair {S : Set F} {d k : ℕ} {x y : F}
    (hx : full S d k x) (hy : full S d k y) (h : Entwined k x y) :
    ∃ u ∈ S, ∃ v ∈ S, Entwined (k + d) u v := by
  induction d generalizing k x y with
  | zero =>
    rw [full] at hx hy
    obtain ⟨u, hu, hxu⟩ := hx
    obtain ⟨v, hv, hyv⟩ := hy
    refine ⟨u, hu, v, hv, fun i hi ↦ ?_⟩
    rw [← hxu i hi, ← hyv i hi]
    exact ⟨(h _ hi).1, fun hi' ↦ ((h _ hi).2 hi').trans_eq (hxu _ hi')⟩
  | succ d ih =>
    obtain ⟨a, ha, ha'⟩ := full_next hx (y (k - 1))
    obtain ⟨b, hb, hb'⟩ := full_next hy a
    rw [show k + (d + 1) = k + 1 + d by omega]
    exact ih ha' hb' (extend h ha hb)

private def cut (f : F) (n : ℕ) : F := fun i ↦ if i < n then f i else ⊥

private theorem cut_succ (f : F) (n : ℕ) :
    cut f (n + 1) = update (cut f n) n (f n) := by
  funext i
  rcases lt_trichotomy i n with h | rfl | h
  · rw [update_of_ne h.ne]
    simp only [cut, h, Nat.lt_succ_of_lt h, ite_true]
  · rw [update_self]
    exact ite_eq_left (Nat.lt_succ_self _)
  rw [update_of_ne h.ne']
  simp only [cut, not_lt.mpr (Nat.succ_le_of_lt h), not_lt.mpr h.le, ite_false]

private theorem full_root {ι : Type} [Countable ι] (c : F → ι) (d : ι → ℕ) :
    ∃ i, full {x | c x = i} (d i) 0 (fun _ ↦ ⊥) := by
  classical
  by_contra! h
  let T (n : ℕ) (x : F) (i : ι) :=
    {a | full {y | c y = i} (d i - (n + 1)) (n + 1) (update x n a)}
  have step (n : ℕ) (x : F) : ∃ a, ∀ i, (T n x i).Countable → a ∉ T n x i := by
    let I := {i | (T n x i).Countable}
    have hct := (to_countable I).biUnion (fun i hi ↦ (show (T n x i).Countable from hi))
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hct
    obtain ⟨a, ha⟩ := exists_gt b
    exact ⟨a, fun i hi he ↦ ha.not_ge (hb (mem_iUnion₂.mpr ⟨i, hi, he⟩))⟩
  let next (n : ℕ) (old : ∀ i, i < n → OmegaOne) :=
    (step n (fun i ↦ if h : i < n then old i h else ⊥)).choose
  let f : F := fun n ↦ Nat.strongRecOn n next
  have hf (n : ℕ) : f n = (step n (cut f n)).choose := by
    rw [show f n = next n (fun i _ ↦ f i) from Nat.strongRecOn_eq next n]
    exact congrArg (fun x ↦ (step n x).choose)
      (show (fun i ↦ if _h : i < n then f i else ⊥) = cut f n by
        funext i; simp only [cut, dite_eq_ite])
  have avoid (i) (n : ℕ) (hn : n ≤ d i) :
      ¬full {y | c y = i} (d i - n) n (cut f n) := by
    induction n with
    | zero => simpa [show cut f 0 = fun _ ↦ ⊥ by funext i; simp [cut]] using h i
    | succ n ih =>
      have hc := ih (Nat.le_of_succ_le hn)
      rw [show d i - n = d i - (n + 1) + 1 by omega, full] at hc
      rw [cut_succ, hf n]
      exact (step n (cut f n)).choose_spec i (not_not.mp hc)
  have hh := avoid (c f) (d (c f)) le_rfl
  rw [Nat.sub_self, full] at hh
  exact hh ⟨f, rfl, fun _ hi ↦ ite_eq_left hi⟩

theorem full_set {ι : Type} [Countable ι] (c : F → ι) (d : ι → ℕ) :
    ∃ x y, c x = c y ∧ Entwined (d (c x)) x y := by
  obtain ⟨i, hi⟩ := full_root c d
  obtain ⟨x, hx, y, hy, he⟩ := full_pair hi hi (fun _ h ↦ (Nat.not_lt_zero _ h).elim)
  change c x = i at hx
  change c y = i at hy
  rw [zero_add] at he
  exact ⟨x, y, hx.trans hy.symm, hx.symm ▸ he⟩

end TopologyByExample.ScreenableWings
