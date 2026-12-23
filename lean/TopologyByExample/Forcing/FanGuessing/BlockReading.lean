/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Find
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Reading a function from a binary sequence with infinitely many ones

The interval `[i³, (i + 1)³)` is the block `i`. Let `x` be a binary sequence with infinitely many
ones. To read a number at `n` we take the first block `i ≥ n` which contains a one. In this block
there are `i` places for each `n ≤ i`, and the number is the first `k < i` such that the place `k`
for `n` contains a one, and `i` if there is no such `k`.

The function which is read can take arbitrarily large values. If we change `x` only below some
number, then we can give the value at `0` any size without a change of the other values: we make
all blocks before a late block empty and copy into this block the values which were read before.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Capturing

/-- The place `k` for `n` in the block `i`. -/
@[expose] def place (i n k : ℕ) : ℕ := i ^ 3 + 1 + n * i + k

/-- The number `k` is read at `n` from the partial binary sequence with the graph `T`. -/
@[expose] def BlockShows (T : ℕ → Bool → Prop) (n k : ℕ) : Prop :=
  ∃ i, n ≤ i ∧ (∀ j, n ^ 3 ≤ j → j < i ^ 3 → T j false) ∧
    (∃ j, i ^ 3 ≤ j ∧ j < (i + 1) ^ 3 ∧ T j true) ∧ (∀ l < k, T (place i n l) false) ∧
      (k = i ∨ k < i ∧ T (place i n k) true)

variable {T T' : ℕ → Bool → Prop} {x : ℕ → Bool} {n k i : ℕ}

theorem BlockShows.mono (h : BlockShows T n k) (hT : ∀ j b, T j b → T' j b) :
    BlockShows T' n k := by
  obtain ⟨i, h1, h2, ⟨j, h3, h4, h5⟩, h6, h7⟩ := h
  exact ⟨i, h1, fun j h h' ↦ hT _ _ (h2 j h h'), ⟨j, h3, h4, hT _ _ h5⟩,
    fun l hl ↦ hT _ _ (h6 l hl), h7.imp_right (.imp_right (hT _ _))⟩

/-- Only one number is read. -/
theorem BlockShows.unique (hT : ∀ j, T j true → ¬ T j false) {k' : ℕ} (h : BlockShows T n k)
    (h' : BlockShows T n k') : k = k' := by
  obtain ⟨i, h1, h2, ⟨j, h3, h4, h5⟩, h6, h7⟩ := h
  obtain ⟨i', h1', h2', ⟨j', h3', h4', h5'⟩, h6', h7'⟩ := h'
  obtain rfl : i = i' := by
    rcases lt_trichotomy i i' with h | h | h
    · exact (hT j h5 (h2' j ((Nat.pow_le_pow_left h1 3).trans h3)
        (h4.trans_le (Nat.pow_le_pow_left h 3)))).elim
    · exact h
    · exact (hT j' h5' (h2 j' ((Nat.pow_le_pow_left h1' 3).trans h3')
        (h4'.trans_le (Nat.pow_le_pow_left h 3)))).elim
  have key {a b : ℕ} (ha : a = i ∨ a < i ∧ T (place i n a) true)
      (hb : b = i ∨ b < i ∧ T (place i n b) true) (hz : ∀ l < b, T (place i n l) false) :
      ¬ a < b := by
    intro hab
    rcases ha with rfl | ⟨-, ha⟩
    · omega
    · exact hT _ ha (hz a hab)
  exact le_antisymm (not_lt.mp (key h7' h7 h6)) (not_lt.mp (key h7 h7' h6'))

/-- Each place of a block belongs to the block. -/
theorem place_lt (hn : n ≤ i) (hk : k < i) : place i n k < (i + 1) ^ 3 := by
  have h1 : n * i ≤ i * i := Nat.mul_le_mul_right i hn
  have h2 : (i + 1) ^ 3 = i ^ 3 + 3 * (i * i) + 3 * i + 1 := by ring
  rw [place, h2]
  omega

theorem le_place : i ^ 3 < place i n k := by
  unfold place
  omega

theorem place_inj {n' k' : ℕ} (hk : k < i) (hk' : k' < i) (h : place i n k = place i n' k') :
    n = n' ∧ k = k' := by
  have hi : 0 < i := by omega
  have h : n * i + k = n' * i + k' := by
    unfold place at h
    omega
  have h1 := congrArg (· / i) h
  have h2 := congrArg (· % i) h
  simp only [Nat.mul_comm _ i, Nat.mul_add_div hi, Nat.div_eq_of_lt hk, Nat.div_eq_of_lt hk',
    Nat.mul_add_mod, Nat.mod_eq_of_lt hk, Nat.mod_eq_of_lt hk'] at h1 h2
  omega

/-- A number is read from each sequence with infinitely many ones. -/
theorem exists_blockShows (hx : ∀ N, ∃ j ≥ N, x j = true) (n : ℕ) :
    ∃ k, BlockShows (fun j b ↦ x j = b) n k := by
  classical
  have hex : ∃ i, n ≤ i ∧ ∃ j, i ^ 3 ≤ j ∧ j < (i + 1) ^ 3 ∧ x j = true := by
    obtain ⟨j, hj, hxj⟩ := hx (n ^ 3)
    have h : ∃ i, j < (i + 1) ^ 3 := ⟨j, (Nat.lt_succ_self j).trans_le
      (Nat.le_self_pow (by omega) _)⟩
    have h1 := Nat.find_spec h
    have h2 : (Nat.find h) ^ 3 ≤ j := by
      rcases Nat.eq_zero_or_pos (Nat.find h) with h0 | h0
      · rw [h0]
        exact j.zero_le
      · have := Nat.find_min h (Nat.sub_lt h0 Nat.one_pos)
        rwa [not_lt, Nat.sub_add_cancel h0] at this
    refine ⟨Nat.find h, ?_, j, h2, h1, hxj⟩
    by_contra! hlt
    exact absurd (h1.trans_le (Nat.pow_le_pow_left hlt 3)) (not_lt.mpr hj)
  obtain ⟨hn, hj⟩ := Nat.find_spec hex
  set i := Nat.find hex with hi
  have h0 : ∀ j, n ^ 3 ≤ j → j < i ^ 3 → x j = false := by
    intro j hnj hji
    by_contra hxj
    have h : ∃ i', j < (i' + 1) ^ 3 := ⟨j, (Nat.lt_succ_self j).trans_le
      (Nat.le_self_pow (by omega) _)⟩
    have h1 := Nat.find_spec h
    have h2 : (Nat.find h) ^ 3 ≤ j := by
      rcases Nat.eq_zero_or_pos (Nat.find h) with h0 | h0
      · rw [h0]
        exact j.zero_le
      · have := Nat.find_min h (Nat.sub_lt h0 Nat.one_pos)
        rwa [not_lt, Nat.sub_add_cancel h0] at this
    refine Nat.find_min hex (lt_of_pow_lt_pow_left₀ 3 i.zero_le (h2.trans_lt hji)) ⟨?_, j, h2, h1,
      by simpa using hxj⟩
    by_contra! hlt
    exact absurd (h1.trans_le (Nat.pow_le_pow_left hlt 3)) (not_lt.mpr hnj)
  by_cases h : ∃ k, k < i ∧ x (place i n k) = true
  · exact ⟨Nat.find h, i, hn, h0, hj, fun l hl ↦ by
      simpa using fun h' ↦ Nat.find_min h hl ⟨hl.trans (Nat.find_spec h).1, h'⟩,
      .inr (Nat.find_spec h)⟩
  · push Not at h
    exact ⟨i, i, hn, h0, hj, fun l hl ↦ by simpa using h l hl, .inl rfl⟩

/-- Only finitely many bits are used. -/
theorem BlockShows.finite (h : BlockShows (fun j b ↦ x j = b) n k) :
    ∃ N, ∀ T : ℕ → Bool → Prop, (∀ j < N, T j (x j)) → BlockShows T n k := by
  obtain ⟨i, h1, h2, ⟨j, h3, h4, h5⟩, h6, h7⟩ := h
  have hk : k ≤ i := h7.elim (·.le) (·.1.le)
  refine ⟨(i + 1) ^ 3, fun T hT ↦ ⟨i, h1, fun j h h' ↦ ?_, ⟨j, h3, h4, h5 ▸ hT j h4⟩,
    fun l hl ↦ h6 l hl ▸ hT _ (place_lt h1 (hl.trans_le hk)),
    h7.imp_right fun ⟨h, h'⟩ ↦ ⟨h, h' ▸ hT _ (place_lt h1 h)⟩⟩⟩
  exact h2 j h h' ▸ hT j (h'.trans (Nat.pow_lt_pow_left (Nat.lt_succ_self i) (by omega)))

/-- The bits of the block `i` which give the value `u(n)` at each `n ≤ i`. -/
def pattern (i : ℕ) (u : ℕ → ℕ) (j : ℕ) : Bool :=
  open scoped Classical in decide (j = i ^ 3 ∨ ∃ n ≤ i, u n < i ∧ j = place i n (u n))

/-- The values are read from the pattern. -/
theorem blockShows_pattern {u : ℕ → ℕ} (hu : u n ≤ i) (hn : n ≤ i)
    (h0 : ∀ j, n ^ 3 ≤ j → j < i ^ 3 → T j false)
    (h1 : ∀ j, i ^ 3 ≤ j → j < (i + 1) ^ 3 → T j (pattern i u j)) : BlockShows T n (u n) := by
  have h3 : i ^ 3 < (i + 1) ^ 3 := Nat.pow_lt_pow_left (Nat.lt_succ_self i) (by omega)
  refine ⟨i, hn, h0, ⟨_, le_rfl, h3, ?_⟩, fun l hl ↦ ?_, ?_⟩
  · have h := h1 _ le_rfl h3
    rwa [show pattern i u (i ^ 3) = true by simp [pattern]] at h
  · have hli := hl.trans_le hu
    have h := h1 _ le_place.le (place_lt hn hli)
    rwa [show pattern i u (place i n l) = false from ?_] at h
    rw [pattern, decide_eq_false_iff_not]
    rintro (h | ⟨n', -, hn', h⟩)
    · exact le_place.ne' h
    · obtain ⟨rfl, rfl⟩ := place_inj hli hn' h
      exact lt_irrefl _ hl
  · refine hu.eq_or_lt.imp_right fun hlt ↦ ⟨hlt, ?_⟩
    have h := h1 _ le_place.le (place_lt hn hlt)
    rwa [show pattern i u (place i n (u n)) = true from
      decide_eq_true (.inr ⟨n, hn, hlt, rfl⟩)] at h

/-- **Each value can be prescribed by means of late bits.** -/
theorem exists_bits (n l : ℕ) : ∃ (y : ℕ → Bool) (N : ℕ), ∀ T : ℕ → Bool → Prop,
    (∀ j, n ≤ j → j < N → T j (y j)) → BlockShows T n l := by
  let i := max n l
  refine ⟨fun j ↦ if j < i ^ 3 then false else pattern i (fun _ ↦ l) j, (i + 1) ^ 3,
    fun T hT ↦ blockShows_pattern (u := fun _ ↦ l) (le_max_right _ _) (le_max_left n l)
      (fun j h h' ↦ ?_) fun j h h' ↦ ?_⟩
  · have := hT j ((Nat.le_self_pow (by omega) n).trans h)
      (h'.trans (Nat.pow_lt_pow_left (Nat.lt_succ_self i) (by omega)))
    simpa only [i, h', ↓reduceIte] using this
  · have := hT j ((le_max_left n l).trans ((Nat.le_self_pow (by omega) i).trans h)) h'
    simpa only [i, not_lt.mpr h, ↓reduceIte] using this

/-- **The value at zero can be changed alone** by a change of finitely many bits. -/
theorem exists_change (hx : ∀ N, ∃ j ≥ N, x j = true) (m : ℕ) : ∃ (y : ℕ → Bool) (N : ℕ),
    (∀ j ≥ N, y j = x j) ∧ BlockShows (fun j b ↦ y j = b) 0 m ∧
      ∀ n ≠ 0, ∀ k, BlockShows (fun j b ↦ x j = b) n k → BlockShows (fun j b ↦ y j = b) n k := by
  classical
  choose Y hY using exists_blockShows hx
  -- The block which is used for `m`.
  obtain ⟨i, hmi, -, ⟨j₀, h3, h4, h5⟩, -⟩ := hY m
  have hYi {n : ℕ} (hn : n ≤ i) : Y n ≤ i := by
    obtain ⟨i', h1, h2, -, -, h7⟩ := hY n
    refine (h7.elim (·.le) (·.1.le) : Y n ≤ i').trans ?_
    by_contra! hlt
    have := h2 j₀ ((Nat.pow_le_pow_left hn 3).trans h3) (h4.trans_le (Nat.pow_le_pow_left hlt 3))
    simp only [h5, Bool.true_eq_false] at this
  let u (n : ℕ) : ℕ := if n = 0 then m else Y n
  have h34 : i ^ 3 < (i + 1) ^ 3 := Nat.pow_lt_pow_left (Nat.lt_succ_self i) (by omega)
  let y (j : ℕ) : Bool := if j < i ^ 3 then false else if j < (i + 1) ^ 3 then pattern i u j
    else x j
  have hy1 : ∀ j < i ^ 3, y j = false := fun j hj ↦ ite_eq_left hj
  have hy2 : ∀ j, i ^ 3 ≤ j → j < (i + 1) ^ 3 → y j = pattern i u j := fun j hj hj' ↦
    (ite_eq_right (not_lt.mpr hj)).trans (ite_eq_left hj')
  have hy3 : ∀ j ≥ (i + 1) ^ 3, y j = x j := fun j hj ↦
    (ite_eq_right (not_lt.mpr (h34.le.trans hj))).trans (ite_eq_right (not_lt.mpr hj))
  refine ⟨y, (i + 1) ^ 3, hy3, ?_, fun n hn k hk ↦ ?_⟩
  · exact blockShows_pattern (u := u) (T := fun j b ↦ y j = b) (n := 0) hmi i.zero_le
      (fun j _ h ↦ hy1 j h) hy2
  · obtain rfl := hk.unique (fun j h ↦ by simp [h]) (hY n)
    have hun : u n = Y n := ite_eq_right hn
    rcases le_or_gt n i with hni | hni
    · rw [← hun]
      exact blockShows_pattern (T := fun j b ↦ y j = b) (hun ▸ hYi hni) hni (fun j _ h ↦ hy1 j h)
        hy2
    · obtain ⟨i', h1, h2, ⟨j, h3', h4', h5'⟩, h6, h7⟩ := hY n
      have hle {j : ℕ} (hj : n ^ 3 ≤ j) : y j = x j :=
        hy3 j ((Nat.pow_le_pow_left hni 3).trans hj)
      have hpl (l : ℕ) : n ^ 3 ≤ place i' n l :=
        (Nat.pow_le_pow_left h1 3).trans le_place.le
      exact ⟨i', h1, fun j hj hj' ↦ (hle hj).trans (h2 j hj hj'),
        ⟨j, h3', h4', (hle ((Nat.pow_le_pow_left h1 3).trans h3')).trans h5'⟩,
        fun l hl ↦ (hle (hpl l)).trans (h6 l hl),
        h7.imp_right (.imp_right (hle (hpl _)).trans)⟩

end TopologyByExample.Forcing.Capturing
