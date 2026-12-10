/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeGroupsExistence
public import Mathlib.Analysis.Real.OfDigits

/-!
# TBE-OP-3938: the free abelian topological group of the Cantor space is a continuous image of
the Sorgenfrey line

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
7.10.4, p. 511, asks whether there is an uncountable Tychonoff space `X` such that the free
abelian topological group `A(X)` is a continuous image of the Sorgenfrey line. The formalized
statement follows the printed wording, which was checked against the book; the problem carries no
further hypothesis or comment there.

For the question as printed the answer is yes, by an elementary construction with
`X = ℕ → Bool`. The map is a composite of three continuous surjections:
`x ↦ (⌊x⌋, ternary digits of x - ⌊x⌋ read as bits)` from the Sorgenfrey line onto
`ℕ × (ℕ → Bool)`, a reindexing of coordinates onto `ℕ × (ℕ → X × Bool)`, and the map sending
`(k, s)` to the signed word `∏ i < k, ι(sᵢ)^{±1}` of `A(X)`. Floors are constant on half-open
intervals `[x, x + δ)`, which is what makes the first map continuous for the Sorgenfrey topology;
reals with ternary digits `0` and `1` only realise every bit sequence. The construction was
proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean
(the agents replaced Codex's binary digits by ternary ones). Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3938

open SorgenfreyLine

/-! ### From the Sorgenfrey line onto `ℕ × (ℕ → Bool)` -/

/-- For `c > 0`, the function `x ↦ ⌊c x⌋` is locally constant on the Sorgenfrey line. -/
theorem isLocallyConstant_floor_mul {c : ℝ} (hc : 0 < c) :
    IsLocallyConstant fun x : ℝₗ => ⌊toReal x * c⌋ := by
  refine (IsLocallyConstant.iff_eventually_eq _).2 fun x => ?_
  have hb : x < toReal.symm ((⌊toReal x * c⌋ + 1) / c) := by
    rw [← toReal_lt_toReal, RingEquiv.apply_symm_apply, lt_div_iff₀ hc]
    exact Int.lt_floor_add_one _
  filter_upwards [(nhds_basis_Ico x).mem_of_mem hb] with y ⟨hxy, hyb⟩
  rw [← toReal_le_toReal] at hxy
  rw [← toReal_lt_toReal, RingEquiv.apply_symm_apply, lt_div_iff₀ hc] at hyb
  rw [Int.floor_eq_iff]
  exact ⟨(Int.floor_le _).trans (by gcongr), hyb⟩

/-- The `n`-th ternary digit of the fractional part of `x`, read as a bit (digit `1`). -/
noncomputable def bit (x : ℝₗ) (n : ℕ) : Bool :=
  decide ((⌊toReal x * 3 ^ (n + 1)⌋ - ⌊toReal x * 1⌋ * 3 ^ (n + 1)) % 3 = 1)

/-- Integer part and ternary bits. -/
noncomputable def intBits (x : ℝₗ) : ℕ × (ℕ → Bool) := (⌊toReal x * 1⌋.toNat, bit x)

/-- The integer-part-and-bits map is continuous on the Sorgenfrey line. -/
theorem continuous_intBits : Continuous intBits := by
  have h1 := isLocallyConstant_floor_mul (c := 1) one_pos
  refine (h1.comp Int.toNat).continuous.prodMk (continuous_pi fun n => ?_)
  have h2 := isLocallyConstant_floor_mul (c := 3 ^ (n + 1)) (by positivity)
  exact ((h2.prodMk h1).comp fun p : ℤ × ℤ =>
    decide ((p.1 - p.2 * 3 ^ (n + 1)) % 3 = 1)).continuous

/-- Bits as ternary digits. -/
def tern (d : ℕ → Bool) : ℕ → Fin 3 := fun i => if d i then 1 else 0

/-- A real with ternary digits `0` and `1` only is at most `1/2`. -/
theorem ofDigits_tern_le (d : ℕ → Bool) : Real.ofDigits (tern d) ≤ 1 / 2 := by
  have hs : HasSum (fun i : ℕ => ((3 : ℝ) ^ (i + 1))⁻¹) (1 / 2) := by
    have := (hasSum_geometric_of_lt_one (r := (3 : ℝ)⁻¹) (by norm_num) (by norm_num)).mul_left
      (3 : ℝ)⁻¹
    convert this using 1
    · ext i; rw [pow_succ', mul_inv, inv_pow]
    · norm_num
  refine (Summable.tsum_le_tsum (fun i => ?_) Real.summable_ofDigitsTerm hs.summable).trans_eq
    hs.tsum_eq
  unfold Real.ofDigitsTerm tern
  split_ifs <;> simp

/-- The integer `∑ i < m, dᵢ 3^(m-1-i)` read off the first `m` bits. -/
def bitsInt (d : ℕ → Bool) : ℕ → ℤ
  | 0 => 0
  | m + 1 => 3 * bitsInt d m + if d m then 1 else 0

/-- Scaling the first `m` ternary terms by `3^m` gives `bitsInt d m`. -/
theorem pow_mul_sum_eq_bitsInt (d : ℕ → Bool) (m : ℕ) :
    (3 : ℝ) ^ m * ∑ i ∈ Finset.range m, Real.ofDigitsTerm (tern d) i = bitsInt d m := by
  induction m with
  | zero => simp [bitsInt]
  | succ m ih =>
    rw [Finset.sum_range_succ, mul_add, pow_succ', mul_assoc, ih, bitsInt]
    unfold Real.ofDigitsTerm tern
    split_ifs
    · simp; field_simp; ring
    · simp

/-- The floor of `3^m` times a `0`/`1`-digit ternary real is `bitsInt d m`. -/
theorem floor_ofDigits_tern (d : ℕ → Bool) (m : ℕ) :
    ⌊Real.ofDigits (tern d) * 3 ^ m⌋ = bitsInt d m := by
  rw [Real.ofDigits_eq_sum_add_ofDigits _ m, Int.floor_eq_iff]
  have h0 := Real.ofDigits_nonneg (fun i => tern d (i + m))
  have h1 : Real.ofDigits (fun i => tern d (i + m)) ≤ 1 / 2 := ofDigits_tern_le fun i => d (i + m)
  have : (∑ i ∈ Finset.range m, Real.ofDigitsTerm (tern d) i +
      ((3 : ℕ) ^ m : ℝ)⁻¹ * Real.ofDigits (fun i => tern d (i + m))) * 3 ^ m =
      bitsInt d m + Real.ofDigits (fun i => tern d (i + m)) := by
    rw [← pow_mul_sum_eq_bitsInt]; push_cast; field_simp
  rw [this]
  constructor <;> linarith

/-- The integer-part-and-bits map is onto `ℕ × (ℕ → Bool)`. -/
theorem surjective_intBits : Function.Surjective intBits := by
  rintro ⟨k, d⟩
  set y := Real.ofDigits (tern d)
  have hy0 : 0 ≤ y := Real.ofDigits_nonneg _
  have hy1 : y ≤ 1 / 2 := ofDigits_tern_le d
  have hk : ⌊((k : ℝ) + y) * 1⌋ = k := by
    rw [mul_one, Int.floor_eq_iff]; push_cast; constructor <;> linarith
  refine ⟨toReal.symm (k + y), Prod.ext ?_ (funext fun n => ?_)⟩
  · simp only [intBits, RingEquiv.apply_symm_apply, hk, Int.toNat_natCast]
  · simp only [intBits, bit, RingEquiv.apply_symm_apply, hk]
    have : ((k : ℝ) + y) * 3 ^ (n + 1) = y * 3 ^ (n + 1) + ((k * 3 ^ (n + 1) : ℤ) : ℝ) := by
      push_cast; ring
    rw [this, Int.floor_add_intCast, floor_ofDigits_tern, add_sub_cancel_right, bitsInt]
    cases d n <;> simp

/-! ### Reindexing coordinates -/

/-- A fixed bijection `(ℕ × ℕ) ⊕ ℕ ≃ ℕ`. -/
def pairSum : (ℕ × ℕ) ⊕ ℕ ≃ ℕ := Denumerable.eqv _

/-- Split one bit sequence into a sequence of (bit sequence, bit) pairs. -/
def reindex (d : ℕ → Bool) : ℕ → (ℕ → Bool) × Bool :=
  fun i => (fun j => d (pairSum (.inl (i, j))), d (pairSum (.inr i)))

/-- Reindexing coordinates is continuous. -/
theorem continuous_reindex : Continuous reindex :=
  continuous_pi fun _ => (continuous_pi fun _ => continuous_apply _).prodMk (continuous_apply _)

/-- Reindexing coordinates is surjective. -/
theorem surjective_reindex : Function.Surjective reindex := fun s =>
  ⟨fun n => Sum.elim (fun p : ℕ × ℕ => (s p.1).1 p.2) (fun i => (s i).2) (pairSum.symm n),
    funext fun i => by simp [reindex]⟩

/-! ### Signed words in `A(X)` -/

variable {X : Type} [TopologicalSpace X]

/-- A generator or its inverse, according to the sign bit. -/
def signed (p : X × Bool) : FreeAbelianTopGroup X :=
  cond p.2 (FreeAbelianTopGroup.ι p.1) (FreeAbelianTopGroup.ι p.1)⁻¹

/-- Signed generators depend continuously on the point and the sign. -/
theorem continuous_signed : Continuous (signed : X × Bool → FreeAbelianTopGroup X) := by
  refine continuous_prod_of_discrete_right.2 fun b => ?_
  cases b
  · exact FreeAbelianTopGroup.continuous_ι.inv
  · exact FreeAbelianTopGroup.continuous_ι

/-- The signed word of length `k` spelled by `s`. -/
def word (p : ℕ × (ℕ → X × Bool)) : FreeAbelianTopGroup X :=
  ∏ i ∈ Finset.range p.1, signed (p.2 i)

/-- The signed-word map is continuous. -/
theorem continuous_word : Continuous (word : ℕ × (ℕ → X × Bool) → FreeAbelianTopGroup X) :=
  continuous_prod_of_discrete_left.2 fun k =>
    continuous_finsetProd (Finset.range k) fun i _ => continuous_signed.comp (continuous_apply i)

variable [Nonempty X]

/-- The values of signed words form a submonoid. -/
def wordSubmonoid (X : Type) [Nonempty X] :
    Submonoid (FreeAbelianTopGroup X) where
  carrier := range word
  one_mem' := ⟨(0, fun _ => Classical.arbitrary _), Finset.prod_range_zero _⟩
  mul_mem' := by
    rintro _ _ ⟨⟨k, s⟩, rfl⟩ ⟨⟨l, t⟩, rfl⟩
    refine ⟨(k + l, fun i => if i < k then s i else t (i - k)), ?_⟩
    simp only [word, Finset.prod_range_add]
    congr 1
    · exact Finset.prod_congr rfl fun i hi => by simp [Finset.mem_range.1 hi]
    · exact Finset.prod_congr rfl fun i _ => by simp

omit [TopologicalSpace X] [Nonempty X] in
/-- The generators generate `A(X)` as a group. -/
theorem closure_range_ι :
    Subgroup.closure (range (FreeAbelianTopGroup.ι : X → FreeAbelianTopGroup X)) = ⊤ := by
  refine eq_top_iff.2 fun g _ => ?_
  suffices h : ∀ f : X →₀ ℤ, (Multiplicative.ofAdd f : FreeAbelianTopGroup X) ∈
      Subgroup.closure (range FreeAbelianTopGroup.ι) from h (Multiplicative.toAdd g)
  intro f
  induction f using Finsupp.induction_linear with
  | zero => exact Subgroup.one_mem _
  | add f₁ f₂ h₁ h₂ => exact Subgroup.mul_mem _ h₁ h₂
  | single x n =>
    have hs : (Multiplicative.ofAdd (Finsupp.single x n) : FreeAbelianTopGroup X) =
        FreeAbelianTopGroup.ι x ^ n := by
      change Multiplicative.ofAdd (Finsupp.single x n) =
        Multiplicative.ofAdd (Finsupp.single x (1 : ℤ)) ^ n
      rw [← ofAdd_zsmul, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hs]
    exact Subgroup.zpow_mem _ (Subgroup.subset_closure (mem_range_self x)) n

omit [TopologicalSpace X] in
/-- Every element of `A(X)` is a signed word. -/
theorem surjective_word :
    Function.Surjective (word : ℕ × (ℕ → X × Bool) → FreeAbelianTopGroup X) := by
  intro g
  have hg : g ∈ (Subgroup.closure (range (FreeAbelianTopGroup.ι : X → _))).toSubmonoid := by
    rw [closure_range_ι]; trivial
  rw [Subgroup.closure_toSubmonoid] at hg
  refine (Submonoid.closure_le (S := wordSubmonoid X)).2 ?_ hg
  rintro _ (⟨x, rfl⟩ | ⟨x, hx⟩)
  · exact ⟨(1, fun _ => (x, true)), by simp [word, signed]⟩
  · refine ⟨(1, fun _ => (x, false)), ?_⟩
    simp only [word, signed, Finset.prod_range_one, Bool.cond_false]
    rw [hx, inv_inv]

open TopologyByExample.OpenProblems

/-- TBE-OP-3938 (Arhangel'skii–Tkachenko 2008, Open Problem 7.10.4, as printed): the free
abelian topological group of the Cantor space `ℕ → Bool` is a continuous image of the Sorgenfrey
line. -/
theorem proved : ArhangelskiiTkachenkoGroups2.UncountableSpaceFreeAbelianImageOfSorgenfrey := by
  refine ⟨ℕ → Bool, FreeAbelianTopGroup (ℕ → Bool), inferInstance, inferInstance, inferInstance,
    FreeAbelianTopGroup.ι, word ∘ Prod.map id reindex ∘ intBits, inferInstance, ?_,
    FreeAbelianTopGroup.isFreeAbelianTopGroup, ?_, ?_⟩
  · rw [← Cardinal.mk_le_aleph0_iff, not_le, Cardinal.mk_arrow]
    simpa using Cardinal.cantor Cardinal.aleph0
  · exact continuous_word.comp ((continuous_id.prodMap continuous_reindex).comp continuous_intBits)
  · exact surjective_word.comp ((Function.surjective_id.prodMap surjective_reindex).comp
      surjective_intBits)

end TopologyByExample.OpenProblems.Solutions.TbeOp3938
