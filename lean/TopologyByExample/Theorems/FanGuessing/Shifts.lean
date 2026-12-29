/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Proposals
public import TopologyByExample.Theorems.FanGuessing.SmallBases
public import TopologyByExample.Theorems.FanGuessing.Run

/-!
# Allowing finitely many incorrect predictions

The limit stage uses its prediction at all lengths. At the ith successor the first i
lengths are ignored. A point which is predicted eventually therefore belongs to a base
somewhere in this block. The fans are active only at limit ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)
open Order

variable {H : OmegaOne → ℕ} {T : OmegaOne → Prediction} {R : Run}
  {a b c d : OmegaOne} {i j : ℕ} {L : ℕ → Finset OmegaOne}

open Classical in
/-- The fans assigned to an ordinal. -/
@[expose] def assigned (H : OmegaOne → ℕ) (T : OmegaOne → Prediction) (b : OmegaOne) : ℕ → Fan :=
  if Valid H (T b) b then fans H (T b).path else fun _ ↦ (0, ∅)

/-- A prediction can be used when the width is small at the endpoints of all earlier fans. -/
structure Usable (H : OmegaOne → ℕ) (T : OmegaOne → Prediction) (b : OmegaOne) : Prop where
  valid : Valid H (T b) b
  earlier : ∀ d < b, Slow (T b) fun k ↦ (assigned H T d k).1

theorem Usable.slow (h : Usable H T b) (hd : d ≤ b) :
    Slow (T b) fun k ↦ (assigned H T d k).1 := by
  rcases hd.lt_or_eq with hd | rfl
  · exact h.earlier d hd
  · simp only [assigned, ite_eq_left h.valid]
    exact h.valid.slow

/-- The ith successor of the ordinal `b`. -/
@[expose] def shift (b : OmegaOne) (i : ℕ) : OmegaOne := succ^[i] b

theorem shift_strict (b : OmegaOne) : StrictMono (shift b) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  rw [shift, shift, Function.iterate_succ_apply']
  exact lt_succ _

theorem le_shift (b : OmegaOne) (i : ℕ) : b ≤ shift b i :=
  le_succ_iterate _ _

private theorem before_limit {P : Prediction} (hv : Valid H P d) (h : b < d) (i : ℕ) :
    shift b i < d := by
  induction i with
  | zero => exact h
  | succ i ih =>
    obtain ⟨x, hx, h'⟩ := hv.limit _ ih
    rw [shift, Function.iterate_succ_apply']
    exact (succ_le_of_lt h').trans_lt hx

theorem shift_eq (hb : Usable H T b) (hc : Usable H T c) (h : shift b i = shift c j) :
    b = c ∧ i = j := by
  have hbc : b = c := by
    rcases lt_trichotomy b c with h' | h' | h'
    · exact ((before_limit hc.valid h' i).not_ge ((le_shift c j).trans_eq h.symm)).elim
    · exact h'
    · exact ((before_limit hb.valid h' j).not_ge ((le_shift b i).trans_eq h)).elim
  subst c
  exact ⟨rfl, (shift_strict b).injective h⟩

private theorem slim_after (hd : b < d) (ha : d ≤ shift b i) (Z : Set Point)
    (L : ℕ → Finset OmegaOne) : Slim Z L (assigned H T d) := by
  have hn : ¬ Valid H (T d) d := fun h ↦ (before_limit h hd i).not_ge ha
  intro r
  filter_upwards [eventually_ge_atTop 1] with k hk h
  simp only [assigned, ite_eq_right hn] at h
  exact (Nat.not_lt_of_ge h hk).elim

/-- The requirements at each ordinal of the construction. -/
structure Follows (H : OmegaOne → ℕ) (T : OmegaOne → Prediction) (R : Run) (a : OmegaOne) :
    Prop where
  step : IsStep R a
  fans_eq : (R a).fan = assigned H T a
  level_eq : Valid H (T a) a → (R a).level = level R (T a).path
  base_eq : ∀ b i, Usable H T b → shift b i = a → (R a).base = base (T b) (R b).level i

/-- Smallness of the base from `b`, measured on the finite sets of a later stage. -/
private theorem slim_shift (h : ∀ x < a, Follows H T R x) (hL : Continues R a L)
    (hb : Usable H T b) (ha : shift b i = a)
    {D : ℕ → Finset OmegaOne} (hD : Continues R b D)
    (he : b = a → D = L) (hbefore : b < a → (R b).level = D) (hd : d ≤ a) :
    Slim (base (T b) D i) L (assigned H T d) := by
  rcases lt_or_ge b d with hl | hl
  · exact slim_after hl (hd.trans_eq ha.symm) _ _
  have hs := base_slim hb.valid (hb.slow hl) D i
  rcases hd.lt_or_eq with hd | rfl
  · have ht := hL.thin d hd
    rw [(h d hd).fans_eq] at ht
    apply slim_later hs ht
    rcases hl.lt_or_eq with hl | rfl
    · filter_upwards [hD.coheres d hl] with n hn x hx
      exact ((hn x).mp hx).1
    · rw [hbefore hd]
      exact .of_forall fun _ ↦ Finset.Subset.refl _
  · have heq := le_antisymm ((le_shift b i).trans_eq ha) hl
    exact he heq ▸ hs

/-- A closed base small on all fans up to and including the current stage. -/
private theorem exists_base (h : ∀ x < a, Follows H T R x) (hL : Continues R a L) :
    ∃ Z : Set Point,
      (∀ x, (∀ n, ∃ y ∈ Z, Agree (L n) x y) → x ∈ Z) ∧
      (∀ d ≤ a, Slim Z L (assigned H T d)) ∧
      ∀ b i, Usable H T b → shift b i = a →
        Z = base (T b) (Function.update (fun d ↦ (R d).level) a L b) i := by
  classical
  by_cases he : ∃ b i, Usable H T b ∧ shift b i = a
  · obtain ⟨b, i, hb, ha⟩ := he
    let D := Function.update (fun d ↦ (R d).level) a L b
    have h₁ (he : b = a) : D = L := by simp [D, he]
    have h₂ (hl : b < a) : (R b).level = D := by simp [D, hl.ne]
    have hba := (le_shift b i).trans_eq ha
    have hD : Continues R b D := by
      rcases hba.lt_or_eq with hl | rfl
      · rw [← h₂ hl]
        exact (h _ hl).step.continues
      · rw [h₁ rfl]
        exact hL
    refine ⟨base (T b) D i, base_closed hD.isLevel hL.isLevel hba,
      fun _ hd ↦ slim_shift h hL hb ha hD h₁ h₂ hd, fun c j hc he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := shift_eq hb hc (ha.trans he.symm)
    rfl
  · exact ⟨∅, fun _ h ↦ by obtain ⟨_, hy, -⟩ := h 0; exact hy.elim,
      fun _ _ ↦ slim_empty _ _,
      fun b i hb ha ↦ (he ⟨b, i, hb, ha⟩).elim⟩

/-- A stage can always be added to the run. -/
theorem exists_follows (h : ∀ x < a, Follows H T R x) :
    ∃ s, Follows H T (Function.update R a s) a := by
  classical
  have hs (x) (hx : x < a) := (h x hx).step
  obtain ⟨L, hL, hl⟩ : ∃ L, Continues R a L ∧ (Valid H (T a) a → L = level R (T a).path) := by
    by_cases hv : Valid H (T a) a
    · exact ⟨_, hv.continues hs, fun _ ↦ rfl⟩
    obtain ⟨L, hL⟩ := exists_continues hs
    exact ⟨L, hL, fun h ↦ (hv h).elim⟩
  obtain ⟨Z, hc, hz, hb⟩ := exists_base h hL
  obtain ⟨f, hf⟩ := exists_isStep hs hL (assigned H T a) hc
    (fun d hd ↦ by rw [(h d hd).fans_eq]; exact hz d hd.le) (hz a le_rfl)
  let s : Stage := ⟨L, assigned H T a, Z, f⟩
  refine ⟨s, hf, ?_, fun hv ↦ ?_, fun b i hv he ↦ ?_⟩
  · rw [Function.update_self]
  · rw [Function.update_self]
    exact (hl hv).trans (hv.level_eq fun x hx ↦ (Function.update_of_ne hx.ne _ _).symm)
  · rw [Function.update_self]
    have heq : (Function.update R a s b).level =
        Function.update (fun d ↦ (R d).level) a L b := by
      by_cases hba : b = a
      · subst b
        rw [Function.update_self, Function.update_self]
      · rw [Function.update_of_ne hba, Function.update_of_ne hba]
    rw [heq]
    exact hb b i hv he

end TopologyByExample.Capturing.Guided
