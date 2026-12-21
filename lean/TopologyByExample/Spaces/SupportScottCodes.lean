/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SupportScottTree
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Basic.Finite.Prod
public import Mathlib.Basic.Finite.Set

/-!
# Finite observations of trees

At each depth we record one more digit and the preceding observations of all
labels in the support. The admissible batches are those in which the sequence
of supports eventually approximates the support of the root from above.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.SupportScott

open Tree Set Filter

/-- The possible observations at each depth. -/
def Sig : ℕ → Type
  | 0 => Unit
  | n + 1 => Sig n × (Bool × Bool) × Set (Sig n)

instance (n : ℕ) : Finite (Sig n) := by
  induction n with
  | zero => rw [Sig]; infer_instance
  | succ n ih => rw [Sig]; infer_instance

/-- The observation of a label, including the shallower observations of its support. -/
def code : (n : ℕ) → Tree → Sig n
  | 0, _ => ()
  | n + 1, x => (code n x, tag x n, code n '' supp x)

/-- Every label in the first support looks like one in the second up to depth `n`. -/
def Below (n : ℕ) (x y : Tree) := code n '' supp x ⊆ code n '' supp y

/-- Every entry in an admissible batch is a nonzero admissible label. The supports
of the entries must eventually lie in each finite approximation to the root support. -/
def Good : Tree → Prop
  | atom _ => True
  | batch p z _ => (Good p ∧ p ≠ atom 0) ∧ (∀ i, Good (z i) ∧ z i ≠ atom 0) ∧
      ∀ n, ∀ᶠ j in atTop, Below n (z j) p

/-- The auxiliary zero label is excluded from the space. -/
abbrev Point := {x : Tree // Good x ∧ x ≠ atom 0}

theorem code_mono {m n : ℕ} {x y : Tree} (h : m ≤ n) (g : code n x = code n y) :
    code m x = code m y := by
  induction h with
  | refl => exact g
  | @step k _ ih =>
    rw [code, code] at g
    exact ih (congrArg Prod.fst g)

theorem below_mono {m n : ℕ} {x y : Tree} (h : m ≤ n) (g : Below n x y) :
    Below m x y := by
  rintro _ ⟨a, ha, rfl⟩
  obtain ⟨b, hb, e⟩ := g (mem_image_of_mem _ ha)
  exact ⟨b, hb, code_mono h e⟩

theorem below_of_eq {n : ℕ} {x y : Tree} (h : code (n + 1) x = code (n + 1) y) :
    Below n x y := by
  rw [code, code] at h
  exact (congrArg (fun a => a.2.2) h).subset

theorem code_ext {x y : Tree} (h : ∀ n, code n x = code n y) : x = y := by
  apply tag_injective
  funext n
  have e := h (n + 1)
  rw [code, code] at e
  exact congrArg (fun a => a.2.1) e

theorem atom_limit (n : ℕ) : ∀ᶠ j in atTop, code n (atom (j + 1)) = code n (atom 0) := by
  induction n with
  | zero => exact Eventually.of_forall fun _ => rfl
  | succ n ih =>
    filter_upwards [ih, eventually_gt_atTop n] with i hi hi'
    rw [code, code, hi, tag_atom hi']
    simp [supp, hi]
    rfl

theorem good_mem {x y : Tree} (hx : Good x) (hy : y ∈ supp x) : Good y := by
  induction x with
  | atom n =>
    simp only [supp, mem_insert_iff, mem_singleton_iff] at hy
    rcases hy with rfl | rfl <;> trivial
  | batch p z n hp hz =>
    rw [Good] at hx
    simp only [supp, mem_union, mem_iUnion, mem_ofPred_eq] at hy
    rcases hy with (h | ⟨j, _, h⟩) | ⟨j, _, rfl⟩
    · exact hp hx.1.1 h
    · exact hz j (hx.2.1 j).1 h
    · exact hx

/-- Once the entries of a chain approximate the root, so do the chain labels.
The proof goes by observation depth, since the support at depth `n + 1` uses
only depth `n` observations of the later chain labels. -/
theorem batch_limit {p : Tree} {z : ℕ → Tree}
    (hz : ∀ n, ∀ᶠ j in atTop, Below n (z j) p) (n : ℕ) :
    ∀ᶠ j in atTop, code n (batch p z j) = code n p := by
  induction n with
  | zero => exact Eventually.of_forall fun _ => rfl
  | succ n ih =>
    obtain ⟨N, hN⟩ := eventually_atTop.1 (ih.and (hz n))
    filter_upwards [eventually_ge_atTop N, eventually_gt_atTop n] with i hi hi'
    rw [code, code, (hN i hi).1, tag_batch hi']
    suffices code n '' supp (batch p z i) = code n '' supp p by rw [this]
    rw [supp]
    refine subset_antisymm ?_ (image_mono (subset_union_left.trans subset_union_left))
    rintro _ ⟨x, (h | h) | ⟨j, hj, rfl⟩, rfl⟩
    · exact mem_image_of_mem _ h
    · obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp h
      exact (hN j (hi.trans hj)).2 (mem_image_of_mem _ hx)
    · exact ⟨p, mem_supp p, (hN j (hi.trans hj)).1.symm⟩

/-- An ultrafilter is near a set if no finite observation separates it from that set. -/
private def Near (F : Ultrafilter Tree) (s : Set Tree) : Prop :=
  ∀ n, {t | code n t ∈ code n '' s} ∈ F

private theorem near_union {F : Ultrafilter Tree} {s t : Set Tree} (h : Near F (s ∪ t)) :
    Near F s ∨ Near F t := by
  by_cases hs : Near F s
  · exact .inl hs
  right
  unfold Near at hs
  push Not at hs
  obtain ⟨m, hm⟩ := hs
  intro n
  apply Or.resolve_left (a := {x | code m x ∈ code m '' s} ∈ F) _ hm
  rw [← Ultrafilter.union_mem_iff]
  refine mem_of_superset (h (max m n)) ?_
  rintro x ⟨y, hy | hy, e⟩
  · exact .inl ⟨y, hy, code_mono (le_max_left _ _) e⟩
  · exact .inr ⟨y, hy, code_mono (le_max_right _ _) e⟩

private theorem near_singleton {F : Ultrafilter Tree} {r : Tree} (h : Near F {r}) (n : ℕ) :
    {t | code n t = code n r} ∈ F := by
  simpa using h n

private theorem supp_step (p : Tree) (z : ℕ → Tree) (n : ℕ) :
    supp (batch p z n) = supp (batch p z (n + 1)) ∪ supp (z n) ∪ {batch p z n} := by
  refine subset_antisymm ?_ (union_subset (union_subset (supp_tail p z (Nat.le_succ n)) ?_)
    (singleton_subset_iff.mpr (mem_supp _)))
  · rw [supp, supp]
    rintro x ((h | h) | ⟨j, hj, rfl⟩)
    · exact .inl (.inl (.inl (.inl h)))
    · obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp h
      rcases hj.eq_or_lt with rfl | lt
      · exact .inl (.inr hx)
      · exact .inl (.inl (.inl (.inr (mem_iUnion₂.mpr ⟨j, lt, hx⟩))))
    · rcases hj.eq_or_lt with rfl | lt
      · exact .inr rfl
      · exact .inl (.inl (.inr ⟨j, lt, rfl⟩))
  · rw [supp]
    exact fun x hx => .inl (.inr (mem_iUnion₂.mpr ⟨n, le_rfl, hx⟩))

/-- Each admissible support is compact for finite observations. An ultrafilter
which misses the root support at some depth must be near one of finitely many
early entries or chain labels. -/
theorem tight {x : Tree} (hx : Good x) (F : Ultrafilter Tree)
    (h : ∀ n, {t | code n t ∈ code n '' supp x} ∈ F) :
    ∃ r ∈ supp x, ∀ n, {t | code n t = code n r} ∈ F := by
  change Near F (supp x) at h
  induction x with
  | atom n =>
    rw [supp, ← singleton_union] at h
    rcases near_union h with h | h
    · exact ⟨_, zero_mem _, near_singleton h⟩
    · exact ⟨_, mem_supp _, near_singleton h⟩
  | batch p z n hp hz =>
    rw [Good] at hx
    by_cases hroot : Near F (supp p)
    · obtain ⟨r, hr, he⟩ := hp hx.1.1 hroot
      exact ⟨r, by rw [supp]; exact .inl (.inl hr), he⟩
    unfold Near at hroot
    push Not at hroot
    obtain ⟨m, hm⟩ := hroot
    obtain ⟨N, hN⟩ := eventually_atTop.1 (batch_limit hx.2.2 (m + 1))
    by_contra hnone
    have tail (j : ℕ) (hj : n ≤ j) : Near F (supp (batch p z j)) := by
      induction hj with
      | refl => exact h
      | @step i hi ih =>
        rw [supp_step] at ih
        have sub := supp_tail p z hi
        rcases near_union ih with h' | h'
        · rcases near_union h' with ht | ht
          · exact ht
          · obtain ⟨r, hr, he⟩ := hz i (hx.2.1 i).1 ht
            apply False.elim
            apply hnone
            exact ⟨r, sub (by rw [supp_step]; exact .inl (.inr hr)), he⟩
        · exact False.elim (hnone ⟨_, sub (mem_supp _), near_singleton h'⟩)
    exact hm (mem_of_superset (tail (max n N) (le_max_left _ _) m)
      fun _ ht => below_of_eq (hN _ (le_max_right _ _)) ht)

end TopologyByExample.SupportScott
