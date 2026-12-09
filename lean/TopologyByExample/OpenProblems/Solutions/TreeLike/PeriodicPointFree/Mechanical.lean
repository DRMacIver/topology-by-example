/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Topology.Order.Real
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Tactic.LinearCombination

/-!
# Mechanical words and a frequency obstruction to periodicity

For a sequence of bits `b : ℕ → Bool`, `windowSum b j L` counts the ones among
`b j, …, b (j + L - 1)`. A sequence whose window sums from `0` of every length `L` lie in
`{⌊L α⌋, ⌊L α⌋ + 1}`, with `α` irrational, is not eventually-from-the-start periodic: a
`k`-periodic sequence with `c` ones per period has window sum `M c` at length `M k`, and
`|M c - M k α| ≤ 1` for every `M` forces `α = c / k` (`not_periodic_of_windowSum`).

The mechanical bits `mech x α t`, which record whether `⌊x + t α⌋` jumps between `t` and `t + 1`,
have telescoping window sums `⌊x + (j + L) α⌋ - ⌊x + j α⌋` (`windowSum_mech`), which lie in the
two-value set above (`windowSum_mech_mem`). The window-sum condition passes to pointwise limits
when the slopes converge to an irrational number (`windowSum_limit`). Finally, the bits read off
a phase that runs modulo `c` with rational slope `a / c` are again mechanical bits (`mech_mod`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.TreeLike.PeriodicPointFree

open Filter Topology

/-- The number of ones among `b j, …, b (j + L - 1)`. -/
def windowSum (b : ℕ → Bool) (j L : ℕ) : ℕ :=
  ∑ t ∈ Finset.range L, (b (j + t)).toNat

/-- The empty window has no ones. -/
@[simp] lemma windowSum_zero (b : ℕ → Bool) (j : ℕ) : windowSum b j 0 = 0 := by
  simp [windowSum]

/-- Extending a window by one bit. -/
lemma windowSum_succ (b : ℕ → Bool) (j L : ℕ) :
    windowSum b j (L + 1) = windowSum b j L + (b (j + L)).toNat := by
  simp [windowSum, Finset.sum_range_succ]

/-- Concatenating two adjacent windows. -/
lemma windowSum_add (b : ℕ → Bool) (j L L' : ℕ) :
    windowSum b j (L + L') = windowSum b j L + windowSum b (j + L) L' := by
  simp [windowSum, Finset.sum_range_add, add_assoc]

/-- Window sums only depend on the bits inside the window. -/
lemma windowSum_congr {b b' : ℕ → Bool} {j L : ℕ} (h : ∀ t < L, b (j + t) = b' (j + t)) :
    windowSum b j L = windowSum b' j L :=
  Finset.sum_congr rfl fun t ht ↦ by rw [h t (Finset.mem_range.mp ht)]

/-- For a `k`-periodic sequence, `M` periods contain `M` times the ones of one period. -/
lemma windowSum_mul_of_periodic {b : ℕ → Bool} {k : ℕ} (hb : ∀ t, b (t + k) = b t) (M : ℕ) :
    windowSum b 0 (M * k) = M * windowSum b 0 k := by
  have hper : ∀ m t, b (m * k + t) = b t := by
    intro m
    induction m with
    | zero => simp
    | succ m ih => intro t; rw [show (m + 1) * k + t = (m * k + t) + k by ring, hb, ih]
  induction M with
  | zero => simp
  | succ M ih =>
    have : windowSum b (M * k) k = windowSum b 0 k :=
      Finset.sum_congr rfl fun t _ ↦ by rw [hper, zero_add]
    rw [show (M + 1) * k = M * k + k by ring, windowSum_add, ih, zero_add, this]
    ring

/-- **Frequency obstruction.** If every window sum from `0` of length `L` is `⌊L α⌋` or
`⌊L α⌋ + 1`, with `α` irrational, then the sequence is not periodic. -/
theorem not_periodic_of_windowSum {α : ℝ} (hα : Irrational α) (b : ℕ → Bool)
    (hb : ∀ L : ℕ, (windowSum b 0 L : ℤ) = ⌊(L : ℝ) * α⌋ ∨
      (windowSum b 0 L : ℤ) = ⌊(L : ℝ) * α⌋ + 1) :
    ∀ k, 0 < k → ¬ ∀ t, b (t + k) = b t := by
  intro k hk hper
  set c : ℕ := windowSum b 0 k
  set δ : ℝ := c - k * α
  have hbound : ∀ M : ℕ, |(M : ℝ) * δ| ≤ 1 := by
    intro M
    have hM := hb (M * k)
    rw [windowSum_mul_of_periodic hper M] at hM
    have h1 := Int.floor_le ((((M * k : ℕ) : ℝ)) * α)
    have h2 := Int.lt_floor_add_one ((((M * k : ℕ) : ℝ)) * α)
    have hc : ((((M * windowSum b 0 k : ℕ) : ℤ)) : ℝ) = M * c := by push_cast; rfl
    rw [abs_le]
    rcases hM with hM | hM
    · have := congrArg (fun z : ℤ ↦ (z : ℝ)) hM
      simp only [hc] at this
      push_cast at this h1 h2
      constructor <;> nlinarith
    · have := congrArg (fun z : ℤ ↦ (z : ℝ)) hM
      simp only [hc] at this
      push_cast at this h1 h2
      constructor <;> nlinarith
  have hδ : δ = 0 := by
    by_contra hne
    obtain ⟨M, hM⟩ := exists_nat_gt (1 / |δ|)
    have := hbound M
    rw [abs_mul, Nat.abs_cast] at this
    have hpos : 0 < |δ| := abs_pos.mpr hne
    rw [div_lt_iff₀ hpos] at hM
    linarith
  apply hα
  refine ⟨(c : ℚ) / k, ?_⟩
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  push_cast
  field_simp
  linarith

/-- For real numbers `y`, `z`, the jump `⌊y + z⌋ - ⌊y⌋` is `⌊z⌋` or `⌊z⌋ + 1`. -/
lemma floor_add_sub_floor_mem (y z : ℝ) :
    ⌊y + z⌋ - ⌊y⌋ = ⌊z⌋ ∨ ⌊y + z⌋ - ⌊y⌋ = ⌊z⌋ + 1 := by
  have h1 := Int.le_floor_add y z
  have h2 := Int.le_floor_add_floor y z
  omega

/-- The mechanical bit at time `t`: whether `⌊x + t α⌋` jumps between `t` and `t + 1`. -/
noncomputable def mech (x α : ℝ) (t : ℕ) : Bool :=
  decide (⌊x + ((t : ℝ) + 1) * α⌋ ≠ ⌊x + (t : ℝ) * α⌋)

/-- For `0 ≤ α ≤ 1`, the jump of `⌊x + t α⌋` between `t` and `t + 1` is the mechanical bit. -/
lemma mech_toNat {x α : ℝ} (hα0 : 0 ≤ α) (hα1 : α ≤ 1) (t : ℕ) :
    ((mech x α t).toNat : ℤ) = ⌊x + ((t : ℝ) + 1) * α⌋ - ⌊x + (t : ℝ) * α⌋ := by
  have hle : ⌊x + (t : ℝ) * α⌋ ≤ ⌊x + ((t : ℝ) + 1) * α⌋ :=
    Int.floor_le_floor (by nlinarith)
  have hle' : ⌊x + ((t : ℝ) + 1) * α⌋ ≤ ⌊x + (t : ℝ) * α⌋ + 1 := by
    rw [← Int.floor_add_one]; exact Int.floor_le_floor (by nlinarith)
  unfold mech
  by_cases h : ⌊x + ((t : ℝ) + 1) * α⌋ = ⌊x + (t : ℝ) * α⌋
  · simp [h]
  · simp only [ne_eq, h, not_false_eq_true, decide_true, Bool.toNat_true, Nat.cast_one]
    omega

/-- **Telescoping.** The window sums of mechanical bits are differences of floors. -/
theorem windowSum_mech {x α : ℝ} (hα0 : 0 ≤ α) (hα1 : α ≤ 1) (j L : ℕ) :
    (windowSum (mech x α) j L : ℤ) =
      ⌊x + ((j + L : ℕ) : ℝ) * α⌋ - ⌊x + (j : ℝ) * α⌋ := by
  induction L with
  | zero => simp
  | succ L ih =>
    rw [windowSum_succ, Nat.cast_add, ih, mech_toNat hα0 hα1]
    push_cast
    ring_nf

/-- The window sums of mechanical bits of slope `α` take the two values `⌊L α⌋`, `⌊L α⌋ + 1`. -/
theorem windowSum_mech_mem {x α : ℝ} (hα0 : 0 ≤ α) (hα1 : α ≤ 1) (j L : ℕ) :
    (windowSum (mech x α) j L : ℤ) = ⌊(L : ℝ) * α⌋ ∨
      (windowSum (mech x α) j L : ℤ) = ⌊(L : ℝ) * α⌋ + 1 := by
  rw [windowSum_mech hα0 hα1]
  have := floor_add_sub_floor_mem (x + (j : ℝ) * α) ((L : ℝ) * α)
  rwa [show x + (j : ℝ) * α + (L : ℝ) * α = x + ((j + L : ℕ) : ℝ) * α by push_cast; ring]
    at this

/-- If `L α` is not an integer and `a i → α`, then eventually `⌊L a i⌋ = ⌊L α⌋`. -/
lemma eventually_floor_eq {ι : Type*} {l : Filter ι} {a : ι → ℝ} {α : ℝ}
    (ha : Tendsto a l (𝓝 α)) (hα : Irrational α) (L : ℕ) :
    ∀ᶠ i in l, ⌊(L : ℝ) * a i⌋ = ⌊(L : ℝ) * α⌋ := by
  rcases Nat.eq_zero_or_pos L with rfl | hL
  · simp
  have hirr : Irrational ((L : ℝ) * α) := hα.natCast_mul hL.ne'
  have hlo : (⌊(L : ℝ) * α⌋ : ℝ) < (L : ℝ) * α :=
    lt_of_le_of_ne (Int.floor_le _) (hirr.ne_int _).symm
  have hhi : (L : ℝ) * α < ⌊(L : ℝ) * α⌋ + 1 := Int.lt_floor_add_one _
  have hT : Tendsto (fun i ↦ (L : ℝ) * a i) l (𝓝 ((L : ℝ) * α)) := ha.const_mul _
  filter_upwards [hT (Ioo_mem_nhds hlo hhi)] with i hi
  rw [Int.floor_eq_iff]
  exact ⟨hi.1.le, hi.2⟩

/-- **Limit stability.** If bit sequences `bs i` converge coordinatewise to `b` (each coordinate
eventually constant) and each `bs i` has window sums from `0` in `{⌊L a i⌋, ⌊L a i⌋ + 1}`, where
the slopes `a i` converge to an irrational `α`, then `b` has window sums in
`{⌊L α⌋, ⌊L α⌋ + 1}`. -/
theorem windowSum_limit {ι : Type*} {l : Filter ι} [l.NeBot] {bs : ι → ℕ → Bool}
    {b : ℕ → Bool} {a : ι → ℝ} {α : ℝ} (hα : Irrational α) (ha : Tendsto a l (𝓝 α))
    (hconv : ∀ t, ∀ᶠ i in l, bs i t = b t)
    (hbs : ∀ i L, (windowSum (bs i) 0 L : ℤ) = ⌊(L : ℝ) * a i⌋ ∨
      (windowSum (bs i) 0 L : ℤ) = ⌊(L : ℝ) * a i⌋ + 1) (L : ℕ) :
    (windowSum b 0 L : ℤ) = ⌊(L : ℝ) * α⌋ ∨ (windowSum b 0 L : ℤ) = ⌊(L : ℝ) * α⌋ + 1 := by
  have hwin : ∀ᶠ i in l, windowSum (bs i) 0 L = windowSum b 0 L := by
    have : ∀ᶠ i in l, ∀ t ∈ Finset.range L, bs i t = b t :=
      (Finset.eventually_all (Finset.range L)).mpr fun t _ ↦ hconv t
    filter_upwards [this] with i hi
    exact windowSum_congr fun t ht ↦ by simpa using hi t (Finset.mem_range.mpr ht)
  obtain ⟨i, hi1, hi2⟩ := (hwin.and (eventually_floor_eq ha hα L)).exists
  rw [← hi1, ← hi2]
  exact hbs i L

/-- **Rational phases.** For integers `a`, `c` with `0 < c`, the floor jumps
`⌊(φ + 1) a / c⌋ - ⌊φ a / c⌋` read at the phase `φ = (φ₀ + t) mod c` coincide with those of the
line `x + t (a / c)` with `x = φ₀ a / c`. -/
theorem floor_jump_mod (a c φ₀ : ℤ) (hc : 0 < c) (t : ℕ) :
    ⌊((((φ₀ + t) % c : ℤ) : ℝ) + 1) * a / c⌋ - ⌊(((φ₀ + t) % c : ℤ) : ℝ) * a / c⌋ =
      ⌊(φ₀ : ℝ) * a / c + ((t : ℝ) + 1) * (a / c)⌋ -
        ⌊(φ₀ : ℝ) * a / c + (t : ℝ) * (a / c)⌋ := by
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc.ne'
  set m : ℤ := φ₀ + t
  have hm : ((m % c : ℤ) : ℝ) + c * ((m / c : ℤ) : ℝ) = (m : ℝ) := by
    exact_mod_cast Int.emod_add_mul_ediv m c
  have e1 : (φ₀ : ℝ) * a / c + ((t : ℝ) + 1) * (a / c) =
      ((((m % c : ℤ) : ℝ) + 1) * a / c) + (((m / c) * a : ℤ) : ℝ) := by
    have : (m : ℝ) = φ₀ + t := by simp [m]
    push_cast
    field_simp
    linear_combination (-(a : ℝ)) * hm - (a : ℝ) * this
  have e2 : (φ₀ : ℝ) * a / c + (t : ℝ) * (a / c) =
      ((((m % c : ℤ) : ℝ)) * a / c) + (((m / c) * a : ℤ) : ℝ) := by
    have : (m : ℝ) = φ₀ + t := by simp [m]
    push_cast
    field_simp
    linear_combination (-(a : ℝ)) * hm - (a : ℝ) * this
  rw [e1, e2, Int.floor_add_intCast, Int.floor_add_intCast]
  ring

/-- **Rational phases, as bits.** The bit "the floor of `φ a / c` jumps at the phase
`φ = (φ₀ + t) mod c`" is the mechanical bit `mech (φ₀ a / c) (a / c) t`. -/
theorem mech_mod (a c φ₀ : ℤ) (hc : 0 < c) (t : ℕ) :
    decide (⌊((((φ₀ + t) % c : ℤ) : ℝ) + 1) * a / c⌋ ≠
        ⌊(((φ₀ + t) % c : ℤ) : ℝ) * a / c⌋) =
      mech ((φ₀ : ℝ) * a / c) ((a : ℝ) / c) t := by
  have h := floor_jump_mod a c φ₀ hc t
  unfold mech
  congr 1
  apply propext
  constructor <;> intro hne heq <;> apply hne <;> omega

end TopologyByExample.TreeLike.PeriodicPointFree
