import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_6.I1_6_1
open Set Topology
namespace Engelking

-- LOCAL DEF: the index set Σ of 1.6.2 is the set of negative rationals, ordered by ≤ as a subtype of ℚ.
-- LOCAL DEF: the net S of 1.6.2, indexed by the negative rationals, with x_r = r.
/-- Engelking 1.6.2. The net `S = {x_r, r ∈ Σ}` in `ℝ`, where `Σ` is the set of negative rationals
directed by `≤` and `x_r = r`. -/
def ex162NegRatNet : Net.{0, 0} ℝ where
  Idx := {q : ℚ // q < 0}
  pt := fun r => (r.1 : ℝ)
  nonempty := ⟨⟨-1, by norm_num⟩⟩

-- LOCAL DEF: the net S' of 1.6.2, indexed by the positive integers, with x_n = -1/n.
/-- Engelking 1.6.2. The net `S' = {x_n, n ∈ Σ'}` in `ℝ`, where `Σ'` is the set of positive
integers directed by `≤` and `x_n = -1/n`. -/
noncomputable def ex162PosIntNet : Net.{0, 0} ℝ where
  Idx := ℕ+
  pt := fun n => -1 / ((n : ℕ) : ℝ)

-- LOCAL DEF: the map φ(n) = -1/n from Σ' into Σ used in 1.6.2 to compare S' with S.
/-- Engelking 1.6.2. The map `φ(n) = -1/n` from the positive integers into the negative rationals. -/
def ex162Phi (n : ℕ+) : {q : ℚ // q < 0} :=
  ⟨-1 / ((n : ℕ) : ℚ), div_neg_of_neg_of_pos (by norm_num) (Nat.cast_pos.mpr n.pos)⟩

/-- Engelking 1.6.2. The net `S` in `ℝ` (indexed by the negative rationals) converges to `0`. -/
theorem ex162NegRatNet_isLimit_zero : ex162NegRatNet.IsLimit 0 := by
  -- Given a neighbourhood of `0`, pick a negative rational `q` inside its ball; every index
  -- above `q` gives a value between `q` and `0`, hence inside the neighbourhood.
  intro U hU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU.1 0 hU.2
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show -ε < (0 : ℝ) by linarith)
  have hq : q < 0 := by exact_mod_cast hq2
  refine ⟨⟨q, hq⟩, fun σ hσ => ?_⟩
  have h1 : q ≤ σ.1 := hσ
  have h2 : (q : ℝ) ≤ (σ.1 : ℝ) := by exact_mod_cast h1
  have h3 : ((σ.1 : ℚ) : ℝ) < 0 := by exact_mod_cast σ.2
  show ((σ.1 : ℚ) : ℝ) ∈ U
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
  constructor <;> linarith

/-- Engelking 1.6.2. The limit of the net `S` is unique: the set of its limits is exactly `{0}`. -/
theorem ex162NegRatNet_lim_eq_singleton : ex162NegRatNet.lim = {0} := by
  ext x
  rw [mem_singleton_iff]
  constructor
  · intro hx
    -- uniqueness of limits in the Hausdorff space `ℝ`
    exact tendsto_nhds_unique (Net.mem_lim_iff.1 hx)
      (Net.mem_lim_iff.1 ex162NegRatNet_isLimit_zero)
  · rintro rfl
    exact ex162NegRatNet_isLimit_zero

/-- Engelking 1.6.2. The set consisting of the negative rationals together with their limit `0`
is not closed in `ℝ`. -/
theorem not_isClosed_insert_zero_negRat :
    ¬ IsClosed (insert (0 : ℝ) {x : ℝ | ∃ q : ℚ, q < 0 ∧ x = (q : ℝ)}) := by
  intro hA
  -- a negative irrational lies in the closure of the negative rationals but not in the set
  obtain ⟨y, hyneg, hyirr⟩ : ∃ y : ℝ, y < 0 ∧ Irrational y :=
    ⟨-Real.sqrt 2, by linarith [Real.sqrt_pos.2 (show (0 : ℝ) < 2 by norm_num)],
      irrational_sqrt_two.neg⟩
  have hsub : {x : ℝ | ∃ q : ℚ, q < 0 ∧ x = (q : ℝ)} ⊆
      insert (0 : ℝ) {x : ℝ | ∃ q : ℚ, q < 0 ∧ x = (q : ℝ)} :=
    fun x hx => Or.inr hx
  have hymem : y ∈ closure {x : ℝ | ∃ q : ℚ, q < 0 ∧ x = (q : ℝ)} := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show y - ε < y by linarith)
    have hq0 : q < 0 := by
      have : (q : ℝ) < 0 := by linarith
      exact_mod_cast this
    refine ⟨(q : ℝ), ⟨q, hq0, rfl⟩, ?_⟩
    rw [Real.dist_eq, abs_of_pos (show (0 : ℝ) < y - q by linarith)]
    linarith
  rcases closure_minimal hsub hA hymem with h | ⟨q, -, hqe⟩
  · linarith
  · exact hyirr ⟨q, hqe.symm⟩

/-- Engelking 1.6.2. The map `φ` from the positive integers to the negative rationals is
nondecreasing. -/
theorem ex162Phi_monotone : Monotone ex162Phi := by
  intro a b hab
  show -1 / ((a : ℕ) : ℚ) ≤ -1 / ((b : ℕ) : ℚ)
  have ha : (0 : ℚ) < ((a : ℕ) : ℚ) := by exact_mod_cast a.pos
  have hab' : ((a : ℕ) : ℚ) ≤ ((b : ℕ) : ℚ) := Nat.cast_le.2 (show (a : ℕ) ≤ (b : ℕ) from hab)
  have h1 : (1 : ℚ) / ((b : ℕ) : ℚ) ≤ 1 / ((a : ℕ) : ℚ) := one_div_le_one_div_of_le ha hab'
  rw [neg_div, neg_div]
  linarith

/-- Engelking 1.6.2. The image of `φ` is cofinal in the negative rationals: every negative
rational is below some value `φ(n)`. -/
theorem ex162Phi_range_cofinal :
    ∀ σ : {q : ℚ // q < 0}, ∃ τ ∈ Set.range ex162Phi, σ ≤ τ := by
  rintro ⟨q, hq⟩
  -- choose `n` with `1/(-q) < n`; then `φ(n+1) = -1/(n+1) ≥ q`
  have hpos : (0 : ℚ) < -q := by linarith
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / -q)
  have h1 : 1 < (n : ℚ) * (-q) := (div_lt_iff₀ hpos).1 hn
  refine ⟨ex162Phi n.succPNat, ⟨n.succPNat, rfl⟩, ?_⟩
  show q ≤ -1 / (((n.succPNat : ℕ+) : ℕ) : ℚ)
  rw [Nat.succPNat_coe, Nat.succ_eq_add_one]
  push_cast
  have hden : (0 : ℚ) < (n : ℚ) + 1 := by positivity
  rw [neg_div, le_neg, div_le_iff₀ hden]
  nlinarith

/-- Engelking 1.6.2. The net `S'` is finer than the net `S`. -/
theorem ex162PosIntNet_isFiner_negRat : ex162PosIntNet.IsFiner ex162NegRatNet := by
  refine ⟨ex162Phi, fun σ₀ => ?_, fun (n : ℕ+) => ?_⟩
  · obtain ⟨τ, ⟨m, rfl⟩, hm⟩ := ex162Phi_range_cofinal σ₀
    exact ⟨m, fun σ' hσ' => le_trans hm (ex162Phi_monotone hσ')⟩
  · show (((-1 / ((n : ℕ) : ℚ)) : ℚ) : ℝ) = -1 / ((n : ℕ) : ℝ)
    push_cast
    ring

/-- Engelking 1.6.2. The net `S'` converges to `0`, the same limit as `S`. -/
theorem ex162PosIntNet_isLimit_zero : ex162PosIntNet.IsLimit 0 :=
  Net.isLimit_of_isFiner_of_isLimit ex162PosIntNet_isFiner_negRat
    ex162NegRatNet_isLimit_zero

end Engelking
