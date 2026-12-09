/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# Binary expansions and meagre sets in the Cantor space

Basic tools for TBE-OP-1756: binary numbers written by a sequence on a block of positions, the
value map `2^ℕ → [0, 1]`, greedy expansions, the meagre sets `B s q` of sequences that eventually
differ from `q` somewhere on each block `[s n, s (n + 1))`, the fact that every meagre subset of
the Cantor space lies in such a set, and the fact that preimages of meagre sets of reals under
the value map are meagre.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1756

/-! ### Binary numbers on blocks -/

/-- The numerical value `0` or `1` of a bit. -/
def bit (b : Bool) : ℕ := if b then 1 else 0

lemma bit_le_one (b : Bool) : bit b ≤ 1 := by cases b <;> simp [bit]

/-- The binary number written by `x` on the positions `a, …, a + len - 1`, most significant
digit first. -/
def blk (x : ℕ → Bool) (a : ℕ) : ℕ → ℕ
  | 0 => 0
  | len + 1 => 2 * blk x a len + bit (x (a + len))

lemma blk_zero (x : ℕ → Bool) (a : ℕ) : blk x a 0 = 0 := rfl

lemma blk_succ (x : ℕ → Bool) (a len : ℕ) :
    blk x a (len + 1) = 2 * blk x a len + bit (x (a + len)) := rfl

lemma blk_lt (x : ℕ → Bool) (a len : ℕ) : blk x a len < 2 ^ len := by
  induction len with
  | zero => simp [blk]
  | succ n ih =>
    have := bit_le_one (x (a + n))
    rw [blk_succ, pow_succ]
    omega

lemma blk_eq_iff {x y : ℕ → Bool} {a len : ℕ} :
    blk x a len = blk y a len ↔ ∀ i < len, x (a + i) = y (a + i) := by
  induction len with
  | zero => simp [blk]
  | succ n ih =>
    rw [blk_succ, blk_succ]
    constructor
    · intro h
      have hbit : bit (x (a + n)) = bit (y (a + n)) := by
        have := bit_le_one (x (a + n)); have := bit_le_one (y (a + n)); omega
      have hb : x (a + n) = y (a + n) := by
        revert hbit; cases x (a + n) <;> cases y (a + n) <;> simp [bit]
      have h' : blk x a n = blk y a n := by omega
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
      · exact ih.1 h' i hi
      · exact hb
    · intro h
      rw [ih.2 (fun i hi => h i (by omega)), h n (by omega)]

lemma blk_add (x : ℕ → Bool) (a l₁ l₂ : ℕ) :
    blk x a (l₁ + l₂) = 2 ^ l₂ * blk x a l₁ + blk x (a + l₁) l₂ := by
  induction l₂ with
  | zero => simp [blk]
  | succ n ih =>
    rw [← add_assoc, blk_succ, ih, blk_succ, pow_succ, add_assoc a l₁ n]
    ring

/-- The number written on a block is the residue of the number written on the whole prefix. -/
lemma blk_eq_mod (x : ℕ → Bool) (a len : ℕ) :
    blk x a len = blk x 0 (a + len) % 2 ^ len := by
  rw [blk_add, zero_add, mul_comm, Nat.mul_add_mod_of_lt (blk_lt _ _ _)]

/-- Two sequences agree on a block iff the numbers written on the prefixes up to the end of the
block are congruent modulo `2 ^ len`. -/
lemma block_eq_iff_emod {x y : ℕ → Bool} {a len : ℕ} :
    (∀ i < len, x (a + i) = y (a + i)) ↔
      (blk x 0 (a + len) : ℤ) % 2 ^ len = (blk y 0 (a + len) : ℤ) % 2 ^ len := by
  rw [← blk_eq_iff, blk_eq_mod, blk_eq_mod (x := y), ← Int.natCast_inj]
  simp only [Int.natCast_emod, Nat.cast_pow, Nat.cast_ofNat]

/-- The partial sums appearing in the statement are binary numbers divided by powers of two. -/
lemma partialSum_eq (x : ℕ → Bool) (n : ℕ) :
    (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) =
      (blk x 0 n : ℝ) / 2 ^ n := by
  induction n with
  | zero => simp [blk]
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, blk_succ, zero_add]
    cases x n <;> simp [bit] <;> field_simp <;> ring

/-! ### Expansions -/

/-- `x` is a binary expansion of `r`: for every `n`, `2 ^ n * r` lies between the number written by
the first `n` digits of `x` and that number plus one. -/
def IsExp (x : ℕ → Bool) (r : ℝ) : Prop :=
  ∀ n : ℕ, (blk x 0 n : ℝ) ≤ 2 ^ n * r ∧ 2 ^ n * r ≤ blk x 0 n + 1

lemma isExp_iff (x : ℕ → Bool) (r : ℝ) :
    IsExp x r ↔ ∀ n : ℕ,
      (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) ≤ r ∧
      r ≤ (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) +
        ((1 : ℝ) / 2) ^ n := by
  refine forall_congr' fun n => ?_
  rw [partialSum_eq]
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have e1 : (blk x 0 n : ℝ) / 2 ^ n ≤ r ↔ (blk x 0 n : ℝ) ≤ 2 ^ n * r := by
    rw [div_le_iff₀ h2, mul_comm]
  have e2 : r ≤ (blk x 0 n : ℝ) / 2 ^ n + (1 / 2) ^ n ↔ 2 ^ n * r ≤ blk x 0 n + 1 := by
    rw [div_pow, one_pow, ← add_div, le_div_iff₀ h2, mul_comm]
  rw [e1, e2]

/-- Two reals with a common expansion are equal. -/
lemma IsExp.unique {x : ℕ → Bool} {r s : ℝ} (hr : IsExp x r) (hs : IsExp x s) : r = s := by
  by_contra hne
  have hpos : 0 < |r - s| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / |r - s|) (by norm_num : (1 : ℝ) < 2)
  have h1 : 1 < 2 ^ n * |r - s| := by
    rwa [div_lt_iff₀ hpos] at hn
  have h2 : 2 ^ n * |r - s| ≤ 1 := by
    rw [← abs_of_pos (by positivity : (0 : ℝ) < 2 ^ n), ← abs_mul, abs_le, mul_sub]
    obtain ⟨a, b⟩ := hr n
    obtain ⟨c, d⟩ := hs n
    constructor <;> linarith
  linarith

/-- The `i`-th term of the value series. -/
noncomputable def term (i : ℕ) (b : Bool) : ℝ := if b then ((1 : ℝ) / 2) ^ (i + 1) else 0

lemma term_nonneg (i : ℕ) (b : Bool) : 0 ≤ term i b := by
  unfold term; split_ifs <;> positivity

lemma term_le (i : ℕ) (b : Bool) : term i b ≤ ((1 : ℝ) / 2) ^ (i + 1) := by
  unfold term; split_ifs
  · exact le_rfl
  · positivity

lemma summable_geom_succ : Summable (fun i : ℕ => ((1 : ℝ) / 2) ^ (i + 1)) := by
  simpa [pow_succ] using (summable_geometric_two).mul_right (1 / 2 : ℝ)

lemma summable_term (x : ℕ → Bool) : Summable (fun i => term i (x i)) :=
  Summable.of_nonneg_of_le (fun _ => term_nonneg _ _) (fun _ => term_le _ _) summable_geom_succ

/-- The value `∑ x(i) 2^{-(i+1)}` of a binary sequence. -/
noncomputable def val (x : ℕ → Bool) : ℝ := ∑' i, term i (x i)

lemma continuous_val : Continuous val := by
  refine continuous_tsum (u := fun i : ℕ => ((1 : ℝ) / 2) ^ (i + 1)) (fun i => ?_)
    summable_geom_succ (fun i x => ?_)
  · exact (continuous_of_discreteTopology (f := term i)).comp (continuous_apply i)
  · rw [Real.norm_eq_abs, abs_of_nonneg (term_nonneg _ _)]
    exact term_le _ _

lemma isExp_val (x : ℕ → Bool) : IsExp x (val x) := by
  rw [isExp_iff]
  intro n
  have hsplit := (summable_term x).sum_add_tsum_nat_add n
  have hs : (Finset.range n).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0) =
      ∑ i ∈ Finset.range n, term i (x i) := rfl
  have htail_nonneg : 0 ≤ ∑' i, term (i + n) (x (i + n)) :=
    tsum_nonneg fun i => term_nonneg _ _
  have hgeom : ∑' i : ℕ, ((1 : ℝ) / 2) ^ (i + n + 1) = ((1 : ℝ) / 2) ^ n := by
    have : (fun i : ℕ => ((1 : ℝ) / 2) ^ (i + n + 1)) =
        fun i => ((1 : ℝ) / 2) ^ i * ((1 / 2) ^ n * (1 / 2)) := by
      funext i; ring
    rw [this, tsum_mul_right, tsum_geometric_two]
    ring
  have htail_le : ∑' i, term (i + n) (x (i + n)) ≤ ((1 : ℝ) / 2) ^ n := by
    rw [← hgeom]
    refine Summable.tsum_le_tsum (fun i => term_le _ _) ?_ ?_
    · exact (summable_nat_add_iff n).2 (summable_term x)
    · exact (summable_nat_add_iff n).2 summable_geom_succ
  rw [hs, val, ← hsplit]
  constructor <;> linarith

lemma IsExp.eq_val {x : ℕ → Bool} {r : ℝ} (h : IsExp x r) : r = val x :=
  h.unique (isExp_val x)

/-! ### Greedy expansions -/

/-- The greedy binary digits of a real number. -/
noncomputable def greedy (r : ℝ) (n : ℕ) : Bool :=
  decide (⌊(2 : ℝ) ^ (n + 1) * r⌋ ≠ 2 * ⌊(2 : ℝ) ^ n * r⌋)

lemma floor_two_mul_bounds (y : ℝ) : 2 * ⌊y⌋ ≤ ⌊2 * y⌋ ∧ ⌊2 * y⌋ ≤ 2 * ⌊y⌋ + 1 := by
  have h1 := Int.floor_le y
  have h2 := Int.lt_floor_add_one y
  constructor
  · apply Int.le_floor.2; push_cast; linarith
  · have : ⌊2 * y⌋ < 2 * ⌊y⌋ + 2 := by
      apply Int.floor_lt.2; push_cast; linarith
    omega

lemma bit_greedy (r : ℝ) (n : ℕ) :
    (bit (greedy r n) : ℤ) = ⌊(2 : ℝ) ^ (n + 1) * r⌋ - 2 * ⌊(2 : ℝ) ^ n * r⌋ := by
  have hb := floor_two_mul_bounds ((2 : ℝ) ^ n * r)
  have he : (2 : ℝ) ^ (n + 1) * r = 2 * ((2 : ℝ) ^ n * r) := by ring
  rw [he]
  simp only [greedy, bit, he]
  by_cases hc : ⌊2 * ((2 : ℝ) ^ n * r)⌋ = 2 * ⌊(2 : ℝ) ^ n * r⌋
  · simp [hc]
  · simp [hc]; omega

lemma blk_greedy {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) (n : ℕ) :
    (blk (greedy r) 0 n : ℤ) = ⌊(2 : ℝ) ^ n * r⌋ := by
  induction n with
  | zero =>
    simp only [blk_zero, Nat.cast_zero, pow_zero, one_mul]
    exact (Int.floor_eq_zero_iff.2 ⟨h0, h1⟩).symm
  | succ n ih =>
    rw [blk_succ, zero_add]
    push_cast
    rw [ih, bit_greedy]
    ring

lemma isExp_greedy {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) : IsExp (greedy r) r := by
  intro n
  have h := blk_greedy h0 h1 n
  have hf1 := Int.floor_le ((2 : ℝ) ^ n * r)
  have hf2 := Int.lt_floor_add_one ((2 : ℝ) ^ n * r)
  have : ((blk (greedy r) 0 n : ℤ) : ℝ) = (blk (greedy r) 0 n : ℝ) := by push_cast; rfl
  rw [← h] at hf1 hf2
  push_cast at hf1 hf2
  constructor <;> linarith

/-- A real number in the dyadic interval of a prefix has a greedy expansion with that prefix. -/
lemma greedy_mem_cylinder (v : ℕ → Bool) (L : ℕ) {r : ℝ}
    (hr₀ : (blk v 0 L : ℝ) ≤ 2 ^ L * r) (hr₁ : 2 ^ L * r < blk v 0 L + 1) :
    0 ≤ r ∧ r < 1 ∧ greedy r ∈ cylinder v L := by
  have h2 : (0 : ℝ) < 2 ^ L := by positivity
  have hlt : (blk v 0 L : ℝ) + 1 ≤ 2 ^ L := by exact_mod_cast blk_lt v 0 L
  have r0 : 0 ≤ r := by
    by_contra h; push Not at h; nlinarith [(Nat.cast_nonneg (blk v 0 L) : (0 : ℝ) ≤ _)]
  have r1 : r < 1 := by
    by_contra h; push Not at h; nlinarith
  refine ⟨r0, r1, ?_⟩
  rw [mem_cylinder_iff]
  have hfl : ⌊(2 : ℝ) ^ L * r⌋ = (blk v 0 L : ℤ) := by
    rw [Int.floor_eq_iff]; push_cast; exact ⟨hr₀, hr₁⟩
  have heq : blk (greedy r) 0 L = blk v 0 L := by
    have := blk_greedy r0 r1 L
    rw [hfl] at this
    exact_mod_cast this
  intro i hi
  simpa using (blk_eq_iff.1 heq) i hi

/-! ### Nowhere dense sets in the Cantor space -/

/-- A closed set such that every cylinder contains a point outside it is nowhere dense. -/
lemma isNowhereDense_of_cylinder {A : Set (ℕ → Bool)} (hA : IsClosed A)
    (h : ∀ (x : ℕ → Bool) (L : ℕ), ∃ y ∈ cylinder x L, y ∉ A) : IsNowhereDense A := by
  rw [hA.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨_, ⟨x, L, rfl⟩, -, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hz
      isOpen_interior
  obtain ⟨y, hy, hyA⟩ := h x L
  exact hyA (interior_subset (hsub hy))

/-- A point outside a closed set has a cylinder neighbourhood disjoint from the set. -/
lemma exists_cylinder_disjoint {A : Set (ℕ → Bool)} (hA : IsClosed A) {y : ℕ → Bool}
    (hy : y ∉ A) : ∃ L, ∀ z ∈ cylinder y L, z ∉ A := by
  obtain ⟨_, ⟨x, L, rfl⟩, hyc, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open
      (show y ∈ Aᶜ from hy) hA.isOpen_compl
  refine ⟨L, fun z hz => hsub ?_⟩
  rw [mem_cylinder_iff] at hz hyc ⊢
  intro i hi
  rw [hz i hi, hyc i hi]

/-! ### The meagre sets `B s q` -/

/-- Sequences that, for all large `n`, differ from `q` somewhere on `[s n, s (n + 1))`. -/
def B (s : ℕ → ℕ) (q : ℕ → Bool) : Set (ℕ → Bool) :=
  {v | ∀ᶠ n in atTop, ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i}

lemma isClosed_differOn (q : ℕ → Bool) (a b : ℕ) :
    IsClosed {v : ℕ → Bool | ∃ i, a ≤ i ∧ i < b ∧ v i ≠ q i} := by
  have : {v : ℕ → Bool | ∃ i, a ≤ i ∧ i < b ∧ v i ≠ q i} =
      ⋃ i ∈ Finset.Ico a b, {v | v i ≠ q i} := by
    ext v; simp [and_assoc]
  rw [this]
  refine (Finset.Ico a b).finite_toSet.isClosed_biUnion fun i _ => ?_
  have hc : Continuous fun v : ℕ → Bool => v i := continuous_apply i
  exact (isClosed_discrete ({q i}ᶜ : Set Bool)).preimage hc

/-- `B s q` is meagre when `s` is strictly increasing. -/
lemma isMeagre_B {s : ℕ → ℕ} (hs : StrictMono s) (q : ℕ → Bool) : IsMeagre (B s q) := by
  have hcov : B s q ⊆ ⋃ N : ℕ, ⋂ n ∈ Ici N,
      {v : ℕ → Bool | ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i} := by
    intro v hv
    obtain ⟨N, hN⟩ := eventually_atTop.1 hv
    exact mem_iUnion.2 ⟨N, mem_iInter₂.2 fun n hn => hN n hn⟩
  refine IsMeagre.mono hcov (isMeagre_iUnion fun N => IsNowhereDense.isMeagre ?_)
  have hcl : IsClosed (⋂ n ∈ Ici N,
      {v : ℕ → Bool | ∃ i, s n ≤ i ∧ i < s (n + 1) ∧ v i ≠ q i}) :=
    isClosed_biInter fun n _ => isClosed_differOn q _ _
  refine isNowhereDense_of_cylinder hcl fun x L => ?_
  refine ⟨fun i => if i < L then x i else q i, ?_, ?_⟩
  · rw [mem_cylinder_iff]; intro i hi; simp [hi]
  · intro hmem
    have hn := mem_iInter₂.1 hmem (max N L) (mem_Ici.2 (le_max_left _ _))
    obtain ⟨i, hi₁, hi₂, hne⟩ := hn
    have hL : L ≤ i := le_trans (le_trans (le_max_right N L) (hs.id_le _)) hi₁
    simp [show ¬ i < L by omega] at hne

/-! ### Every meagre set lies in some `B s q` -/

/-- Splice the prefix `p` (positions below `L`) with the sequence `u` (positions from `L` on). -/
def splice (p u : ℕ → Bool) (L : ℕ) : ℕ → Bool := fun i => if i < L then p i else u i

/-- One extension step: for a closed nowhere dense set `F`, a length `L` and a finite set of
prefixes, there is a longer word extending past `L` such that every listed prefix followed by
this word gives a cylinder missing `F`. -/
lemma exists_ext_finset {F : Set (ℕ → Bool)} (hF : IsClosed F) (hFn : IsNowhereDense F) (L : ℕ)
    (Ps : Finset (ℕ → Bool)) :
    ∃ L' ≥ L, ∃ u : ℕ → Bool, ∀ p ∈ Ps, ∀ z ∈ cylinder (splice p u L) L', z ∉ F := by
  classical
  induction Ps using Finset.induction_on with
  | empty => exact ⟨L, le_rfl, fun _ => false, by simp⟩
  | insert p Ps hp ih =>
    obtain ⟨L', hL', u, hu⟩ := ih
    -- the cylinder of `splice p u L` of length `L'` is not contained in `F`
    have hnot : ∃ y ∈ cylinder (splice p u L) L', y ∉ F := by
      by_contra hcon
      push Not at hcon
      have hsub : cylinder (splice p u L) L' ⊆ interior F :=
        interior_maximal hcon (isOpen_cylinder _ _ _)
      rw [← hF.closure_eq] at hsub
      rw [hFn] at hsub
      exact hsub (self_mem_cylinder _ _)
    obtain ⟨y, hy, hyF⟩ := hnot
    obtain ⟨L'', hL''⟩ := exists_cylinder_disjoint hF hyF
    refine ⟨max L' L'', le_trans hL' (le_max_left _ _), y, ?_⟩
    rw [mem_cylinder_iff] at hy
    intro p' hp' z hz
    rw [mem_cylinder_iff] at hz
    rcases Finset.mem_insert.1 hp' with rfl | hp'
    · apply hL'' z
      rw [mem_cylinder_iff]
      intro i hi
      rw [hz i (lt_of_lt_of_le hi (le_max_right _ _))]
      by_cases hiL : i < L
      · have := hy i (lt_of_lt_of_le hiL hL')
        simp only [splice, hiL, ↓reduceIte] at this ⊢
        exact this.symm
      · simp [splice, hiL]
    · apply hu p' hp' z
      rw [mem_cylinder_iff]
      intro i hi
      rw [hz i (lt_of_lt_of_le hi (le_max_left _ _))]
      by_cases hiL : i < L
      · simp [splice, hiL]
      · have := hy i hi
        simp only [splice, hiL, ↓reduceIte] at this ⊢
        exact this

/-- The extension step for all prefixes at once. -/
lemma exists_ext {F : Set (ℕ → Bool)} (hF : IsClosed F) (hFn : IsNowhereDense F) (L : ℕ) :
    ∃ L' > L, ∃ u : ℕ → Bool, ∀ p : ℕ → Bool, ∀ z ∈ cylinder (splice p u L) L', z ∉ F := by
  classical
  -- representatives of all prefixes of length `L`
  let rep : (Fin L → Bool) → (ℕ → Bool) := fun w i => if h : i < L then w ⟨i, h⟩ else false
  obtain ⟨L', hL', u, hu⟩ := exists_ext_finset hF hFn L (Finset.univ.image rep)
  refine ⟨L' + 1, by omega, u, fun p z hz => ?_⟩
  have hrep : splice p u L = splice (rep fun i => p i) u L := by
    funext i
    by_cases hi : i < L <;> simp [splice, rep, hi]
  apply hu (rep fun i => p i) (Finset.mem_image_of_mem _ (Finset.mem_univ _)) z
  rw [← hrep]
  rw [mem_cylinder_iff] at hz ⊢
  exact fun i hi => hz i (by omega)

/-- Every meagre subset of the Cantor space lies in some `B s q` with `s` strictly increasing
(Bartoszyński–Judah, *Set Theory*, Theorem 2.2.4). -/
theorem exists_B_of_isMeagre {M : Set (ℕ → Bool)} (hM : IsMeagre M) :
    ∃ s : ℕ → ℕ, StrictMono s ∧ s 0 = 0 ∧ ∃ q : ℕ → Bool, M ⊆ B s q := by
  classical
  obtain ⟨S, hSn, hSc, hMS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hM
  -- an increasing sequence of closed nowhere dense sets covering `M`
  obtain ⟨F, hF⟩ : ∃ F : ℕ → Set (ℕ → Bool), S ⊆ range F ∨ S = ∅ := by
    rcases S.eq_empty_or_nonempty with h | h
    · exact ⟨fun _ => ∅, Or.inr h⟩
    · obtain ⟨F, hF⟩ := hSc.exists_eq_range h
      exact ⟨F, Or.inl hF.le⟩
  let G : ℕ → Set (ℕ → Bool) := fun n =>
    ⋃ k ∈ Finset.range (n + 1), if F k ∈ S then closure (F k) else ∅
  have hGc : ∀ n, IsClosed (G n) := fun n =>
    (Finset.range (n + 1)).finite_toSet.isClosed_biUnion fun k _ => by
      split_ifs
      · exact isClosed_closure
      · exact isClosed_empty
  have hGn : ∀ n, IsNowhereDense (G n) := fun n =>
    IsNowhereDense.biUnion fun k _ => by
      split_ifs with h
      · exact (hSn _ h).closure
      · exact isNowhereDense_empty
  have hGmono : ∀ {m n}, m ≤ n → G m ⊆ G n := by
    intro m n hmn v hv
    simp only [G, mem_iUnion, Finset.mem_range] at hv ⊢
    obtain ⟨k, hk, hv⟩ := hv
    exact ⟨k, by omega, hv⟩
  have hMG : ∀ v ∈ M, ∃ k, v ∈ G k := by
    intro v hv
    obtain ⟨t, htS, hvt⟩ := mem_sUnion.1 (hMS hv)
    rcases hF with hF | hF
    · obtain ⟨k, rfl⟩ := hF htS
      refine ⟨k, mem_iUnion₂.2 ⟨k, Finset.mem_range.2 (by omega), ?_⟩⟩
      simp only [htS, ↓reduceIte]
      exact subset_closure hvt
    · simp [hF] at htS
  -- the extension data
  choose ext hext u hu using fun n L => exists_ext (hGc n) (hGn n) L
  let s : ℕ → ℕ := fun n => Nat.rec (motive := fun _ => ℕ) 0 (fun n sn => ext n sn) n
  have hs0 : s 0 = 0 := rfl
  have hsucc : ∀ n, s (n + 1) = ext n (s n) := fun n => rfl
  have hsmono : StrictMono s := strictMono_nat_of_lt_succ fun n => by
    rw [hsucc]; exact hext n (s n)
  -- the block containing a position
  have hex : ∀ i, ∃ n, i < s (n + 1) := fun i => ⟨i, lt_of_lt_of_le (Nat.lt_succ_self i)
    (hsmono.id_le (i + 1))⟩
  let ι : ℕ → ℕ := fun i => Nat.find (hex i)
  have hι : ∀ i, s (ι i) ≤ i ∧ i < s (ι i + 1) := by
    intro i
    refine ⟨?_, Nat.find_spec (hex i)⟩
    rcases Nat.eq_zero_or_pos (ι i) with h | h
    · rw [h, hs0]; exact Nat.zero_le _
    · have := Nat.find_min (hex i) (show ι i - 1 < ι i by omega)
      rw [Nat.sub_add_cancel h] at this
      omega
  have hιeq : ∀ n i, s n ≤ i → i < s (n + 1) → ι i = n := by
    intro n i h₁ h₂
    obtain ⟨h₃, h₄⟩ := hι i
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := hsmono.monotone (show ι i + 1 ≤ n by omega); omega
    · have := hsmono.monotone (show n + 1 ≤ ι i by omega); omega
  let q : ℕ → Bool := fun i => u (ι i) (s (ι i)) i
  refine ⟨s, hsmono, hs0, q, fun v hv => ?_⟩
  obtain ⟨k, hk⟩ := hMG v hv
  refine eventually_atTop.2 ⟨k, fun n hn => ?_⟩
  by_contra hcon
  push Not at hcon
  have hvG : v ∈ G n := hGmono hn hk
  refine hu n (s n) v v ?_ hvG
  rw [mem_cylinder_iff]
  intro i hi
  rw [← hsucc] at hi
  rcases lt_or_ge i (s n) with his | his
  · simp [splice, his]
  · simp only [splice, show ¬ i < s n by omega, ↓reduceIte]
    have := hcon i his hi
    simp only [q, hιeq n i (by omega) hi] at this
    exact this

/-! ### Preimages of meagre sets of reals -/

/-- The preimage under `val` of a meagre set of reals is meagre. -/
theorem isMeagre_preimage_val {Z : Set ℝ} (hZ : IsMeagre Z) : IsMeagre (val ⁻¹' Z) := by
  obtain ⟨S, hSn, hSc, hZS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hZ
  have hsub : val ⁻¹' Z ⊆ ⋃ t ∈ S, val ⁻¹' closure t := by
    intro v hv
    obtain ⟨t, htS, hvt⟩ := mem_sUnion.1 (hZS hv)
    exact mem_iUnion₂.2 ⟨t, htS, subset_closure hvt⟩
  refine IsMeagre.mono hsub (isMeagre_biUnion hSc fun t ht => IsNowhereDense.isMeagre ?_)
  refine isNowhereDense_of_cylinder (isClosed_closure.preimage continuous_val) fun x L => ?_
  have h2 : (0 : ℝ) < 2 ^ L := by positivity
  -- the open dyadic interval of the prefix is not inside the closure
  have hnot : ¬ Ioo ((blk x 0 L : ℝ) / 2 ^ L) (((blk x 0 L : ℝ) + 1) / 2 ^ L) ⊆ closure t := by
    intro hsub
    have hint := interior_maximal hsub isOpen_Ioo
    rw [hSn t ht] at hint
    have hne : (Ioo ((blk x 0 L : ℝ) / 2 ^ L) (((blk x 0 L : ℝ) + 1) / 2 ^ L)).Nonempty :=
      nonempty_Ioo.2 (div_lt_div_of_pos_right (by linarith) h2)
    obtain ⟨r, hr⟩ := hne
    exact hint hr
  rw [not_subset] at hnot
  obtain ⟨r, ⟨hr₁, hr₂⟩, hrt⟩ := hnot
  rw [div_lt_iff₀ h2] at hr₁
  rw [lt_div_iff₀ h2] at hr₂
  obtain ⟨r0, r1, hmem⟩ := greedy_mem_cylinder x L (r := r) (by linarith) (by linarith)
  refine ⟨greedy r, hmem, ?_⟩
  simp only [mem_preimage]
  rw [← (isExp_greedy r0 r1).eq_val]
  exact hrt

end TopologyByExample.OpenProblems.Solutions.TbeOp1756
