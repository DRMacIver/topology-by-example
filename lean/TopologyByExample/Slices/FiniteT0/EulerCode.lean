/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Code
public import TopologyByExample.Slices.FiniteT0.Euler
meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Computing the Euler characteristic of a poset code

For a poset code labelled along a linear extension, the heights `h(i) = 1 - ∑_{j > i} h(j)` are
computed from the top label down, each in one pass over the masks above it. Their sum is the
Euler number of the space of the code, so the rational Euler characteristic of the space
vanishes exactly when this sum does; `decide +kernel` evaluates it.

## Main definitions and results

* `TopologyByExample.FinitePoset.Code.euler`: the computed Euler number of a code.
* `TopologyByExample.FinitePoset.Code.eulerNumber_space`: it is the Euler number of the space.
* `TopologyByExample.FinitePoset.Code.eulerCharacteristicZeroSpace_iff`: the space has
  vanishing Euler characteristic if and only if `c.euler = 0`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open TopologyByExample.FiniteT0

/-- `eulerWeight i rows hs` sums the entries of `hs` whose matching mask in `rows` contains
the bit `i`. -/
def eulerWeight (i : ℕ) (rows : List ℕ) : List ℤ → ℤ :=
  rows.rec (fun _ ↦ 0) fun r _ ih hs ↦ hs.casesOn 0 fun a l ↦
    bif bit r i then Int.add a (ih l) else ih l

private theorem eulerWeight_cons (i r : ℕ) (rs : List ℕ) (a : ℤ) (l : List ℤ) :
    eulerWeight i (r :: rs) (a :: l) =
      (bif r.testBit i then a else 0) + eulerWeight i rs l := by
  change (bif bit r i then a + eulerWeight i rs l else eulerWeight i rs l) = _
  rw [bit_eq_testBit]
  cases r.testBit i <;> simp

/-- The heights of the labels `k, k + 1, …` of the masks `rows` (the masks of these labels):
`h(k) = 1 - ∑_{j > k, k ≤ j} h(j)`. -/
def eulerHeights : List ℕ → ℕ → List ℤ
  | [], _ => []
  | _ :: rs, k =>
    let l := eulerHeights rs (k + 1)
    (1 - eulerWeight k rs l) :: l

namespace Code

/-- The computed Euler number of a code: the sum of its heights. -/
def euler (c : Code) : ℤ := (eulerHeights c.rows 0).sum

private theorem sum_map_range' (h : ℕ → ℤ) (m d : ℕ) :
    ((List.range' m d).map h).sum = ∑ j ∈ Finset.Ico m (m + d), h j := by
  induction d generalizing m with
  | zero => simp
  | succ d ih =>
    rw [List.range'_succ, List.map_cons, List.sum_cons, ih, show m + (d + 1) = m + 1 + d by omega,
      Finset.sum_eq_sum_Ico_succ_bot (show m < m + 1 + d by omega)]

variable (c : Code)

private theorem drop_eq_cons {m : ℕ} (hm : m < c.n) :
    c.rows.drop m = c.row m :: c.rows.drop (m + 1) := by
  rw [List.drop_eq_getElem_cons hm, c.row_eq_getElem hm]

private theorem eulerWeight_spec (i : ℕ) (h : ℕ → ℤ) :
    ∀ d m, m + d = c.n → eulerWeight i (c.rows.drop m) ((List.range' m d).map h) =
      ∑ j ∈ Finset.Ico m (m + d), bif (c.row j).testBit i then h j else 0 := by
  intro d
  induction d with
  | zero =>
    intro m _
    cases c.rows.drop m <;> simp [eulerWeight]
  | succ d ih =>
    intro m hm
    rw [c.drop_eq_cons (m := m) (by omega), List.range'_succ, List.map_cons,
      eulerWeight_cons, ih (m + 1) (by omega), show m + (d + 1) = m + 1 + d by omega,
      Finset.sum_eq_sum_Ico_succ_bot (show m < m + 1 + d by omega)]

private theorem eulerHeights_spec (h : ℕ → ℤ)
    (hrec : ∀ k < c.n, h k =
      1 - ∑ j ∈ Finset.Ico (k + 1) c.n, bif (c.row j).testBit k then h j else 0) :
    ∀ d k, k + d = c.n → eulerHeights (c.rows.drop k) k = (List.range' k d).map h := by
  intro d
  induction d with
  | zero =>
    intro k hk
    rw [List.drop_of_length_le (by change c.n ≤ k; omega)]
    rfl
  | succ d ih =>
    intro k hk
    rw [c.drop_eq_cons (m := k) (by omega), List.range'_succ, List.map_cons, eulerHeights]
    simp only
    rw [ih (k + 1) (by omega), c.eulerWeight_spec k h d (k + 1) (by omega),
      hrec k (by omega), show k + 1 + d = c.n by omega]

variable {c}

/-- Sums over the space of a code are sums over its labels. -/
private theorem sum_space (f : c.Space → ℤ) :
    ∑ x, f x = ∑ j ∈ Finset.range c.n, if hj : j < c.n then f ⟨j, hj⟩ else 0 := by
  refine Finset.sum_bij' (fun x _ ↦ x.val) (fun j hj ↦ ⟨j, Finset.mem_range.mp hj⟩)
    (fun x _ ↦ Finset.mem_range.mpr x.lt) (fun _ _ ↦ Finset.mem_univ _) (fun _ _ ↦ rfl)
    (fun _ _ ↦ rfl) (fun x _ ↦ ?_)
  rw [dite_eq_left x.lt]

/-- The heights of the points of a code satisfy the recursion read off its masks. -/
private theorem upHeight_label [DecidableRel (α := c.Space) (· < ·)] (k : ℕ) (hk : k < c.n) :
    upHeight (⟨k, hk⟩ : c.Space) = 1 - ∑ j ∈ Finset.Ico (k + 1) c.n,
      bif (c.row j).testBit k then
        (if hj : j < c.n then upHeight (⟨j, hj⟩ : c.Space) else 0) else 0 := by
  rw [upHeight_eq]
  congr 1
  rw [Finset.sum_filter, sum_space]
  rw [Finset.range_eq_Ico, ← Finset.sum_Ico_consecutive _ (Nat.zero_le (k + 1)) (by omega)]
  rw [Finset.sum_eq_zero (s := Finset.Ico 0 (k + 1)), zero_add]
  · refine Finset.sum_congr rfl fun j hj ↦ ?_
    have hj' := Finset.mem_Ico.mp hj
    rw [dite_eq_left hj'.2, dite_eq_left hj'.2]
    have hlt : (⟨k, hk⟩ : c.Space) < ⟨j, hj'.2⟩ ↔ (c.row j).testBit k = true := by
      rw [lt_iff_le_and_ne, le_iff_testBit]
      refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun he ↦ ?_⟩⟩
      have := congrArg Space.val he
      simp only at this
      omega
    by_cases hb : (c.row j).testBit k = true
    · rw [ite_eq_left (hlt.mpr hb), hb]; rfl
    · rw [ite_eq_right (fun h ↦ hb (hlt.mp h)), Bool.eq_false_iff.mpr hb]; rfl
  · intro j hj
    have hj' := Finset.mem_Ico.mp hj
    split_ifs with h1 h2
    · exfalso
      have := val_le_of_le h2.le
      have hne := h2.ne
      simp only at this
      exact hne (Space.ext (by simp only; omega))
    · rfl
    · rfl

/-- The computed Euler number of a code is the Euler number of its space. -/
theorem eulerNumber_space (c : Code) : eulerNumber c.Space = c.euler := by
  classical
  let h : ℕ → ℤ := fun j ↦ if hj : j < c.n then upHeight (⟨j, hj⟩ : c.Space) else 0
  have hrec : ∀ k < c.n, h k =
      1 - ∑ j ∈ Finset.Ico (k + 1) c.n, bif (c.row j).testBit k then h j else 0 := by
    intro k hk
    simp only [h, dite_eq_left hk]
    exact upHeight_label k hk
  have hs := c.eulerHeights_spec h hrec c.n 0 (by omega)
  rw [List.drop_zero] at hs
  rw [euler, hs, sum_map_range', eulerNumber_eq_sum_upHeight, sum_space, Finset.range_eq_Ico,
    zero_add]

/-- **Euler characteristic of a code.** The space of a code has vanishing rational Euler
characteristic if and only if its computed Euler number vanishes. -/
theorem eulerCharacteristicZeroSpace_iff (c : Code) :
    EulerCharacteristicZeroSpace c.Space ↔ c.euler = 0 := by
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_space]

end Code

/-! ### Examples -/

/-- A fourteen-point poset with a least point (the reverse face poset of a tree with a least
point added), so a contractible space. -/
def rootedTreeCode : Code :=
  ⟨[1, 3, 7, 9, 27, 33, 105, 129, 385, 513, 1665, 2049, 6145, 10785], by decide +kernel⟩

example : circleModelCode.euler = 0 := by decide +kernel

example : rootedTreeCode.euler = 1 := by decide +kernel

example : pseudocircleCode.euler = 0 := by decide +kernel

example : sierpinskiCode.euler = 1 := by decide +kernel

example : discrete3Code.euler = 3 := by decide +kernel

example : EulerCharacteristicZeroSpace circleModelCode.Space :=
  (Code.eulerCharacteristicZeroSpace_iff _).mpr (by decide +kernel)

example : ¬ EulerCharacteristicZeroSpace rootedTreeCode.Space := by
  rw [Code.eulerCharacteristicZeroSpace_iff]
  decide +kernel

assert_standard_axioms FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero
assert_standard_axioms Code.eulerNumber_space
assert_standard_axioms Code.eulerCharacteristicZeroSpace_iff

end TopologyByExample.FinitePoset
