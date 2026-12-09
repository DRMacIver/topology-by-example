/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.TodBasic

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`: the jump lemma

We prove `JumpProp`: for an uncountable family of `n`-tuples of functions `ℕ → ℕ` whose first
coordinate is eventually the smallest and whose first coordinates are unbounded modulo finite sets
on every uncountable subfamily, every tuple of finite sequences with uncountably many followers has
a jumpable extension.

The proof is by contradiction. If no extension of `σ` is jumpable, every extension `τ` comes with
a bound `L τ` that only countably many followers of `τ` exceed in every coordinate. Outside this
countable set, a follower of `σ` determines a path of extensions of `σ`, each step revealing one
more value, bounded by `L`, of some coordinate. The paths of length `k` lie in a finite set
depending only on `k`, so the revealed values are bounded by a single function. Counting the
steps, every position beyond the lengths of `σ` is revealed in some coordinate within a bounded
number of steps, which bounds the first coordinate modulo finite sets, by domination.

## Main results

* `TodJump.exists_le_bound`: the combinatorial core;
* `jumpProp`: the jump lemma `JumpProp`.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  for the statement, which they attribute to S. Todorčević, *Partition Problems in Topology*,
  Contemp. Math. 84, AMS, 1989, Theorem 1.3. That book was not consulted.
* L. Fontanella and B. Veličković, arXiv:1110.0614, §4, for the oscillation method used here.
  The step from nodes to oscillations is proved here by a different argument (a jump lemma) from
  the one given there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace TodJump

variable {n : ℕ}

/-- Append the value `v` to the `j`-th sequence of the tuple `τ`. -/
def extend (τ : Fin n → List ℕ) (j : Fin n) (v : ℕ) : Fin n → List ℕ :=
  Function.update τ j (τ j ++ [v])

/-- Lengths of the sequences of `extend τ j v`. -/
theorem length_extend (τ : Fin n → List ℕ) (j i : Fin n) (v : ℕ) :
    (extend τ j v i).length = if i = j then (τ j).length + 1 else (τ i).length := by
  unfold extend
  split_ifs with h
  · subst h; simp
  · simp [Function.update_of_ne h]

/-- Each sequence of `τ` is a prefix of the corresponding sequence of `extend τ j v`. -/
theorem prefix_extend (τ : Fin n → List ℕ) (j i : Fin n) (v : ℕ) : τ i <+: extend τ j v i := by
  unfold extend
  by_cases h : i = j
  · subst h; simp
  · simp [Function.update_of_ne h]

/-- If `f` extends `t`, it extends `t` followed by the next value of `f`. -/
theorem extends_append {f : ℕ → ℕ} {t : List ℕ} (h : Extends f t) :
    Extends f (t ++ [f t.length]) := by
  intro i hi
  simp only [List.length_append, List.length_singleton] at hi
  rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
  · rw [List.getElem_append_left hi]; exact h i hi
  · simp

/-- Extending a tuple adds one to the total length. -/
theorem sum_length_extend (τ : Fin n → List ℕ) (j : Fin n) (v : ℕ) :
    ∑ i, (extend τ j v i).length = ∑ i, (τ i).length + 1 := by
  have h : ∀ i, (extend τ j v i).length = (τ i).length + if j = i then 1 else 0 := by
    intro i
    rw [length_extend]
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij, Ne.symm hij]
  simp only [h, Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.mem_univ, ite_true]

variable (L : (Fin n → List ℕ) → ℕ) (σ : Fin n → List ℕ)

open scoped Classical in
/-- The finite set of tuples reachable from `σ` in `k` steps, each step appending to one
coordinate of the current tuple `τ` a value at most `L τ`. -/
def level : ℕ → Finset (Fin n → List ℕ)
  | 0 => {σ}
  | k + 1 => (level k).biUnion fun τ ↦
      (Finset.univ ×ˢ Finset.range (L τ + 1)).image fun x ↦ extend τ x.1 x.2

/-- A bound for the values revealed at position `p`: the largest `L τ` over the tuples reachable in
at most `n * p` steps. -/
def bound (p : ℕ) : ℕ :=
  (Finset.range (n * p + 1)).sup fun k ↦ (level L σ k).sup L

/-- One step of the path of a tuple of functions `f`: reveal the next value of some coordinate
whose next value is at most `L τ`. -/
def next (f : Fin n → ℕ → ℕ) (τ : Fin n → List ℕ) : Fin n → List ℕ :=
  if h : ∃ j, f j (τ j).length ≤ L τ then extend τ h.choose (f h.choose (τ h.choose).length)
  else τ

variable {L σ}

/-- An admissible extension of a tuple reachable in `k` steps is reachable in `k + 1` steps. -/
theorem mem_level_succ {τ : Fin n → List ℕ} {k : ℕ} (hτ : τ ∈ level L σ k) (j : Fin n) {v : ℕ}
    (hv : v ≤ L τ) : extend τ j v ∈ level L σ (k + 1) := by
  classical
  simp only [level, Finset.mem_biUnion, Finset.mem_image, Finset.mem_product, Finset.mem_univ,
    Finset.mem_range, true_and, Prod.exists]
  exact ⟨τ, hτ, j, v, Nat.lt_succ_of_le hv, rfl⟩

/-- When some coordinate's next value is at most `L τ`, `next` reveals such a value. -/
theorem next_eq {f : Fin n → ℕ → ℕ} {τ : Fin n → List ℕ} (h : ∃ j, f j (τ j).length ≤ L τ) :
    ∃ j, f j (τ j).length ≤ L τ ∧ next L f τ = extend τ j (f j (τ j).length) :=
  ⟨h.choose, h.choose_spec, by unfold next; split_ifs; rfl⟩

/-- **The combinatorial core of the jump lemma.** If every extension of `σ` followed by `f` has a
coordinate whose next value is at most `L τ`, then every position `p` beyond the lengths of `σ`
has a coordinate whose value at `p` is at most `bound L σ p`. -/
theorem exists_le_bound (f : Fin n → ℕ → ℕ) (hσ : ∀ j, Extends (f j) (σ j))
    (hH : ∀ τ : Fin n → List ℕ, (∀ j, σ j <+: τ j) → (∀ j, Extends (f j) (τ j)) →
      ∃ j, f j (τ j).length ≤ L τ)
    (p : ℕ) (hp : ∀ j, (σ j).length ≤ p) : ∃ j, f j p ≤ bound L σ p := by
  set path : ℕ → Fin n → List ℕ := fun k ↦ (next L f)^[k] σ with hpath
  have hsucc : ∀ k, path (k + 1) = next L f (path k) := fun k ↦
    Function.iterate_succ_apply' _ _ _
  -- The invariants of the path.
  have inv : ∀ k, (∀ j, Extends (f j) (path k j)) ∧ (∀ j, σ j <+: path k j) ∧
      path k ∈ level L σ k ∧ ∑ j, (path k j).length = ∑ j, (σ j).length + k := by
    intro k
    induction k with
    | zero => exact ⟨hσ, fun _ ↦ List.prefix_refl _, Finset.mem_singleton_self _, rfl⟩
    | succ k ih =>
      obtain ⟨hext, hpre, hlev, hsum⟩ := ih
      obtain ⟨j, hj, he⟩ := next_eq (hH _ hpre hext)
      rw [hsucc, he]
      refine ⟨fun i ↦ ?_, fun i ↦ (hpre i).trans (prefix_extend _ _ _ _),
        mem_level_succ hlev j hj, by rw [sum_length_extend, hsum, add_assoc]⟩
      by_cases hij : i = j
      · subst hij; simpa [extend] using extends_append (hext i)
      · simpa [extend, Function.update_of_ne hij] using hext i
  -- Each step reveals at most one more value of each coordinate, bounded by `L`.
  have hstep : ∀ k j, (path (k + 1) j).length ≤ (path k j).length + 1 ∧
      ((path (k + 1) j).length ≠ (path k j).length → f j (path k j).length ≤ L (path k)) := by
    intro k j
    obtain ⟨i, hi, he⟩ := next_eq (hH _ (inv k).2.1 (inv k).1)
    rw [hsucc, he, length_extend]
    by_cases hji : j = i
    · subst hji; simpa using hi
    · simp [hji]
  -- Some coordinate is longer than `p` after `n * p + 1` steps.
  obtain ⟨j, hj⟩ : ∃ j, p < (path (n * p + 1) j).length := by
    by_contra hc
    push Not at hc
    have h1 := (inv (n * p + 1)).2.2.2
    have h2 : ∑ j, (path (n * p + 1) j).length ≤ ∑ _j : Fin n, p := Finset.sum_le_sum fun j _ ↦ hc j
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at h2
    omega
  -- The first step at which it becomes longer than `p` reveals its value at `p`.
  classical
  have hex : ∃ k, p < (path k j).length := ⟨_, hj⟩
  set k₀ := Nat.find hex with hk₀
  have hk₀p : p < (path k₀ j).length := Nat.find_spec hex
  have hk₀le : k₀ ≤ n * p + 1 := Nat.find_min' hex hj
  have hk₀pos : k₀ ≠ 0 := by
    intro h0
    rw [h0] at hk₀p
    exact absurd (hp j) (by simpa [hpath] using hk₀p)
  obtain ⟨k, hk⟩ : ∃ k, k₀ = k + 1 := Nat.exists_eq_succ_of_ne_zero hk₀pos
  rw [hk] at hk₀p hk₀le
  have hkp : (path k j).length ≤ p := not_lt.1 (Nat.find_min hex (show k < k₀ by omega))
  obtain ⟨hs1, hs2⟩ := hstep k j
  have heq : (path k j).length = p := by omega
  refine ⟨j, ?_⟩
  calc f j p = f j (path k j).length := by rw [heq]
    _ ≤ L (path k) := hs2 (by omega)
    _ ≤ (level L σ k).sup L := Finset.le_sup (inv k).2.2.1
    _ ≤ bound L σ p :=
      Finset.le_sup (f := fun k ↦ (level L σ k).sup L) (Finset.mem_range.2 (by omega))

end TodJump

open TodJump in
/-- **The jump lemma.** For an uncountable family of `n`-tuples (`n ≥ 1`) whose first
coordinates form a family that is unbounded on every uncountable subfamily, and whose first
coordinate is eventually the smallest, every node with uncountably many followers has a jumpable
extension. -/
theorem jumpProp : JumpProp := by
  intro n _ G Ξ hmin hunb σ hσ
  by_contra hno
  push Not at hno
  have hL : ∀ τ : Fin n → List ℕ, ∃ L : ℕ, (∀ j, σ j <+: τ j) →
      {ξ ∈ Ξ | Follows G τ ξ ∧ ∀ j, L < G ξ j (τ j).length}.Countable := by
    intro τ
    by_cases h : ∀ j, σ j <+: τ j
    · have h' := hno τ h
      simp only [Jumpable, not_forall, not_not] at h'
      obtain ⟨L, hL⟩ := h'
      exact ⟨L, fun _ ↦ hL⟩
    · exact ⟨0, fun h' ↦ absurd h' h⟩
  choose L hL using hL
  set E : Set OmegaOne := ⋃ τ : Fin n → List ℕ,
    {ξ ∈ Ξ | Follows G τ ξ ∧ (∀ j, σ j <+: τ j) ∧ ∀ j, L τ < G ξ j (τ j).length} with hEdef
  have hE : E.Countable := by
    refine countable_iUnion fun τ ↦ ?_
    by_cases h : ∀ j, σ j <+: τ j
    · refine (hL τ h).mono fun ξ hξ ↦ ?_
      exact ⟨hξ.1, hξ.2.1, hξ.2.2.2⟩
    · refine countable_empty.mono fun ξ hξ ↦ ?_
      exact h hξ.2.2.1
  set U : Set OmegaOne := {ξ ∈ Ξ | Follows G σ ξ} \ E with hUdef
  have hU : ¬ U.Countable := fun h ↦
    hσ ((h.union hE).mono fun ξ hξ ↦ by by_cases hξE : ξ ∈ E <;> simp_all [U])
  obtain ⟨ξ, hξU, hξ⟩ := hunb U (sdiff_subset.trans (sep_subset _ _)) hU (bound L σ)
  apply hξ
  have hH : ∀ τ : Fin n → List ℕ, (∀ j, σ j <+: τ j) → (∀ j, Extends (G ξ j) (τ j)) →
      ∃ j, G ξ j (τ j).length ≤ L τ := by
    intro τ hpre hf
    by_contra hc
    push Not at hc
    exact hξU.2 (mem_iUnion.2 ⟨τ, hξU.1.1, hf, hpre, hc⟩)
  have hdom : ∀ᶠ p in atTop, ∀ j, G ξ 0 p ≤ G ξ j p :=
    eventually_all.2 fun j ↦ hmin ξ hξU.1.1 j
  have hlen : ∀ᶠ p in atTop, ∀ j, (σ j).length ≤ p :=
    eventually_all.2 fun j ↦ eventually_ge_atTop _
  filter_upwards [hdom, hlen] with p h1 h2
  obtain ⟨j, hj⟩ := exists_le_bound (G ξ) hξU.1.2 hH p h2
  exact (h1 j).trans hj

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
