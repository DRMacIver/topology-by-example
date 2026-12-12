/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Tactic

/-!
# Eventually extending rows of finite words

For each countable ordinal α, form a sequence of finite words ending in α. Every earlier row is
eventually a prefix of the α-row. At each coordinate take a common extension for the largest
compatible initial segment of an enumeration of the predecessors, then append α.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter TopologyByExample
open scoped Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Tower

/-- A finite list of countable ordinals. -/
abbrev Word := List OmegaOne
/-- A sequence of words, one at each finite stage. -/
abbrev Row := ℕ → Word

/-- An initial segment of rows admits a common word at this coordinate. -/
def Compat (s : ℕ → Row) (k n : ℕ) : Prop := ∃ w : Word, ∀ j ≤ k, s j n <+: w

/-- The first row extends itself. -/
theorem compat_zero (s : ℕ → Row) (n : ℕ) : Compat s 0 n := by
  refine ⟨s 0 n, ?_⟩
  rintro j hj
  simp [Nat.eq_zero_of_le_zero hj]

/-- Choose the extension of the longest compatible initial segment tested at this coordinate. -/
noncomputable def diag (s : ℕ → Row) (n : ℕ) : Word := by
  classical
  let k := Nat.findGreatest (fun j ↦ Compat s j n) n
  exact (Nat.findGreatest_spec (P := fun j ↦ Compat s j n) (Nat.zero_le n) (compat_zero s n)).choose

/-- The chosen diagonal word extends every earlier row in the compatible segment. -/
theorem diag_spec (s : ℕ → Row) (j n : ℕ) (hjn : j ≤ n) (h : Compat s j n) :
    s j n <+: diag s n := by
  classical
  exact (Nat.findGreatest_spec (P := fun k ↦ Compat s k n) (Nat.zero_le n)
    (compat_zero s n)).choose_spec _ (Nat.le_findGreatest hjn h)

/-- Enumerate the predecessors of a nonzero countable ordinal. -/
noncomputable def enumerate (a : OmegaOne) [Nonempty (Iio a)] : ℕ → Iio a := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (exists_surjective_nat (Iio a)).choose

/-- Every predecessor occurs in the enumeration. -/
theorem enumerate_surjective (a : OmegaOne) [Nonempty (Iio a)] :
    Function.Surjective (enumerate a) := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (exists_surjective_nat (Iio a)).choose_spec

/-- Take a diagonal extension of the earlier rows and append the current marker. -/
noncomputable def step (a : OmegaOne) (prev : (b : OmegaOne) → b < a → Row) : Row := by
  classical
  exact fun n ↦ (if h : Nonempty (Iio a) then
    diag (fun j ↦ prev (@enumerate a h j).val (@enumerate a h j).property) n else []) ++ [a]

/-- The rows constructed by well-founded recursion on the countable ordinals. -/
noncomputable def row : OmegaOne → Row := wellFounded_lt.fix step

/-- The recursion equation for a row. -/
theorem row_eq (a : OmegaOne) : row a = step a (fun b _ ↦ row b) :=
  wellFounded_lt.fix_eq _ _

/-- The ordinal indexing a row occurs in each of its words. -/
theorem mem_row (a : OmegaOne) (n : ℕ) : a ∈ row a n := by
  rw [row_eq]
  simp [step]

/-- Earlier rows eventually give prefixes of every later row. -/
theorem eventually_prefix (b : OmegaOne) : ∀ a < b, ∀ᶠ n in atTop, row a n <+: row b n := by
  classical
  induction b using (wellFounded_lt (α := OmegaOne)).induction with
  | h b ih =>
    intro a ab
    let : Nonempty (Iio b) := ⟨⟨a, ab⟩⟩
    obtain ⟨j,hj⟩ := enumerate_surjective b ⟨a,ab⟩
    let s (j : ℕ) := row (enumerate b j).val
    let L := (Finset.range (j+1)).image (fun i ↦ enumerate b i)
    have hn : L.Nonempty := ⟨enumerate b j, Finset.mem_image.mpr
      ⟨j,Finset.mem_range.mpr (Nat.lt_succ_self j),rfl⟩⟩
    let top := L.max' hn
    have hit (i : Fin (j+1)) : ∀ᶠ n in atTop, s i n <+: row top.val n := by
      have hi : enumerate b i ≤ top := Finset.le_max' L _
        (Finset.mem_image.mpr ⟨(i : ℕ),Finset.mem_range.mpr i.isLt,rfl⟩)
      rcases hi.lt_or_eq with h|h
      · exact ih top.val top.property _ h
      · exact Filter.Eventually.of_forall (fun _ ↦ by simp [s,h])
    filter_upwards [eventually_ge_atTop j, (Filter.eventually_all).mpr hit] with n jn h
    have ok : Compat s j n := ⟨row top.val n,fun i hi ↦ h ⟨i,Nat.lt_succ_of_le hi⟩⟩
    have hh := (diag_spec s j n jn ok).trans (List.prefix_append _ [b])
    change row (enumerate b j).val n <+: _ at hh
    rw [hj] at hh
    conv_rhs => rw [row_eq b]
    simpa [step, show Nonempty (Iio b) from inferInstance, s] using hh

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Tower
