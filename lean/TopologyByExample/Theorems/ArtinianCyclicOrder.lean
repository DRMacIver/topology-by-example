/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Order.Hom.Basic

/-!
# Finite partial orders with cyclic automorphism groups

Start with disjoint three-point chains indexed by residues. Adding
the relations from the foot of each chain to the head of its predecessor
makes the successor relation on their indices recoverable. The remaining
order automorphisms are precisely the translations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

/-- Three-point chains around a cycle. The extra comparisons are present
when `linked` is true. -/
inductive ChainCycle (linked : Bool) (n : ℕ) where
  | foot (i : ZMod (n + 3))
  | middle (i : ZMod (n + 3))
  | head (i : ZMod (n + 3))

namespace ChainCycle

variable {a : Bool} {n : ℕ}

instance : Nonempty (ChainCycle a n) := ⟨foot 0⟩

instance : Finite (ChainCycle a n) := by
  let tag : ChainCycle a n → Fin 3 × ZMod (n + 3)
    | foot i => (0, i)
    | middle i => (1, i)
    | head i => (2, i)
  apply Finite.of_injective tag
  intro x y
  cases x <;> cases y <;> simp [tag]

/-- The order within chains, together with the optional comparisons between chains. -/
def rel : ChainCycle a n → ChainCycle a n → Prop
  | foot i, foot j | middle i, middle j | head i, head j
  | foot i, middle j | middle i, head j => i = j
  | foot i, head j => i = j ∨ a = true ∧ i = j + 1
  | _, _ => False

instance : PartialOrder (ChainCycle a n) where
  le := rel
  le_refl x := by cases x <;> exact rfl
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [rel] <;> grind
  le_antisymm x y := by cases x <;> cases y <;> simp only [rel] <;> grind

/-- The only three-element chains are the original ones. -/
theorem triple (x y z : ChainCycle a n) (h : x < y) (k : y < z) :
    ∃ i, x = foot i ∧ y = middle i ∧ z = head i := by
  rw [lt_iff_le_and_ne] at h k
  change rel x y ∧ _ at h
  change rel y z ∧ _ at k
  cases x <;> cases y <;> cases z <;> simp only [rel] at h k <;> grind

/-- The action on each of the three layers is by the same permutation. -/
theorem indices (e : ChainCycle a n ≃o ChainCycle a n) :
    ∃ g : ZMod (n + 3) → ZMod (n + 3), Function.Injective g ∧
      ∀ i, e (foot i) = foot (g i) ∧ e (middle i) = middle (g i) ∧
        e (head i) = head (g i) := by
  have h (i) : (foot i : ChainCycle a n) < middle i :=
    lt_of_le_not_ge (by exact Eq.refl i) (by exact fun h ↦ h)
  have k (i) : (middle i : ChainCycle a n) < head i :=
    lt_of_le_not_ge (by exact Eq.refl i) (by exact fun h ↦ h)
  choose g hg using fun i ↦ triple _ _ _ (e.strictMono (h i)) (e.strictMono (k i))
  refine ⟨g, ?_, hg⟩
  intro i j he
  exact foot.inj (e.injective (by rw [(hg i).1, (hg j).1, he]))

/-- The successor comparison forces an automorphism of the linked order to translate. -/
theorem translation (e : ChainCycle true n ≃o ChainCycle true n) :
    ∃ k : ZMod (n + 3), ∀ i, e (foot i) = foot (i + k) ∧
      e (middle i) = middle (i + k) ∧ e (head i) = head (i + k) := by
  obtain ⟨g, hi, hg⟩ := indices e
  have step (i : ZMod (n + 3)) : g (i + 1) = g i + 1 := by
    have h : (foot (i + 1) : ChainCycle true n) ≤ head i := Or.inr ⟨rfl, rfl⟩
    have he := e.monotone h
    rw [(hg _).1, (hg _).2.2] at he
    change g (i + 1) = g i ∨ true = true ∧ g (i + 1) = g i + 1 at he
    have : Fact (1 < n + 3) := ⟨by omega⟩
    exact (he.resolve_left (fun hh ↦ (one_ne_zero : (1 : ZMod (n + 3)) ≠ 0) (add_left_cancel
      ((hi hh).trans (add_zero i).symm)))).2
  have add (m : ℕ) : g m = m + g 0 := by
    induction m with
    | zero => simp
    | succ m ih => rw [Nat.cast_succ, step, ih, add_right_comm]
  refine ⟨g 0, fun i ↦ ?_⟩
  obtain ⟨m, rfl⟩ := ZMod.natCast_zmod_surjective i
  simpa only [add] using hg m


/-- Relabel the three-point chains. -/
def reindex (g : ZMod (n + 3) → ZMod (n + 3)) : ChainCycle a n → ChainCycle a n
  | foot i => foot (g i)
  | middle i => middle (g i)
  | head i => head (g i)

/-- Rotate all the chains one step. -/
def rotate : ChainCycle a n ≃o ChainCycle a n where
  toFun := reindex (· + 1)
  invFun := reindex (· - 1)
  left_inv x := by cases x <;> simp [reindex]
  right_inv x := by cases x <;> simp [reindex]
  map_rel_iff' := by
    intro x y
    change rel (reindex (· + 1) x) (reindex (· + 1) y) ↔ rel x y
    cases x <;> cases y <;> simp [reindex, rel]

/-- Reflect the unlinked chains in the index zero. -/
def reflect : ChainCycle false n ≃o ChainCycle false n where
  toFun := reindex (-·)
  invFun := reindex (-·)
  left_inv x := by cases x <;> simp [reindex]
  right_inv x := by cases x <;> simp [reindex]
  map_rel_iff' := by
    intro x y
    change rel (reindex (-·) x) (reindex (-·) y) ↔ rel x y
    cases x <;> cases y <;> simp [reindex, rel]

/-- Rotations and reflections differ in their order of composition. -/
theorem noncommute : reflect (rotate (foot 0 : ChainCycle false n)) ≠
    rotate (reflect (foot 0)) := by
  have : Fact (2 < n + 3) := ⟨by omega⟩
  change foot (-(0 + 1)) ≠ (foot (-0 + 1) : ChainCycle false n)
  simpa using (ZMod.neg_one_ne_one (n := n + 3))

/-- With links, every two automorphisms commute. -/
theorem commute (e f : ChainCycle true n ≃o ChainCycle true n) (x : ChainCycle true n) :
    e (f x) = f (e x) := by
  obtain ⟨i, hi⟩ := translation e
  obtain ⟨j, hj⟩ := translation f
  cases x <;> simp only [(hi _).1, (hj _).1, (hi _).2.1, (hj _).2.1, (hi _).2.2, (hj _).2.2,
    add_right_comm]

/-- The orbit of the first foot has length at least n + 3. -/
theorem rotate_ne (k : ℕ) (hk : 0 < k) (h : k < n + 3) :
    rotate^[k] (foot 0 : ChainCycle a n) ≠ foot 0 := by
  have step (m : ℕ) : rotate^[m] (foot 0 : ChainCycle a n) = foot ↑m := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, Nat.cast_succ]
      rfl
  rw [step]
  exact fun he ↦ (Nat.not_dvd_of_pos_of_lt hk h) ((ZMod.natCast_eq_zero_iff _ _).mp (foot.inj he))

end ChainCycle

end TopologyByExample
