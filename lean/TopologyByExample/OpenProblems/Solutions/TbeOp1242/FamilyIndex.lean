/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.Family

/-!
# A family of continua and almost disjoint annulus systems

Section 4 of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192
(2006) 67–76, enumerates all proper continua in the plane as `K α` and attaches to each an
almost disjoint infinite subset of `ℕ`. We realise this (`exists_familyHyp`) with the index
type `ProperContinuum` of compact connected nontrivial subsets of `ℂ`:

* a closed subset of `ℂ` is determined by the set of members of a fixed countable base that it
  meets, which gives an injection `ProperContinuum → (ℕ → Bool)` (`code_injective`);
* to `x : ℕ → Bool` we attach the sequence `codeSeq x` with `codeSeq x 0 = 1` and
  `codeSeq x (n + 1) = 2 * codeSeq x n + x n` (the binary number `1 x₀ x₁ … x_{n-1}`). It is
  strictly increasing, `codeSeq x n` lies in `[2 ^ n, 2 ^ (n + 1))` and determines `x i` for
  `i < n`, so the ranges for distinct `x` meet in a finite set.

This is the standard construction of an almost disjoint family of size continuum, written in
our own words.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### Binary codes -/

/-- The sequence of binary numbers `1 x₀ x₁ … x_{n-1}`. -/
def codeSeq (x : ℕ → Bool) : ℕ → ℕ
  | 0 => 1
  | n + 1 => 2 * codeSeq x n + (x n).toNat

/-- `codeSeq x n` lies in `[2 ^ n, 2 ^ (n + 1))`. -/
theorem codeSeq_bounds (x : ℕ → Bool) (n : ℕ) :
    2 ^ n ≤ codeSeq x n ∧ codeSeq x n < 2 ^ (n + 1) := by
  induction n with
  | zero => simp [codeSeq]
  | succ n ih =>
    have hb := Bool.toNat_le (x n)
    have h1 : 2 ^ (n + 1) = 2 * 2 ^ n := by ring
    have h2 : 2 ^ (n + 1 + 1) = 2 * 2 ^ (n + 1) := by ring
    simp only [codeSeq]
    omega

/-- `codeSeq x` is strictly increasing. -/
theorem codeSeq_strictMono (x : ℕ → Bool) : StrictMono (codeSeq x) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  have := (codeSeq_bounds x n).1
  have := Nat.one_le_two_pow (n := n)
  simp only [codeSeq]
  omega

/-- Equal values of codes occur at equal positions. -/
theorem eq_of_codeSeq_eq {x y : ℕ → Bool} {n m : ℕ} (h : codeSeq x n = codeSeq y m) : n = m := by
  by_contra hnm
  rcases Nat.lt_or_gt_of_ne hnm with hlt | hlt
  · have h1 := (codeSeq_bounds x n).2
    have h2 := (codeSeq_bounds y m).1
    have : 2 ^ (n + 1) ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hlt
    omega
  · have h1 := (codeSeq_bounds y m).2
    have h2 := (codeSeq_bounds x n).1
    have : 2 ^ (m + 1) ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hlt
    omega

/-- Equal codes at position `n` come from sequences agreeing below `n`. -/
theorem eq_of_codeSeq_eq_of_lt {x y : ℕ → Bool} {n : ℕ} (h : codeSeq x n = codeSeq y n) :
    ∀ i < n, x i = y i := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    simp only [codeSeq] at h
    have hx := Bool.toNat_le (x n)
    have hy := Bool.toNat_le (y n)
    have hc : codeSeq x n = codeSeq y n := by omega
    have hb : (x n).toNat = (y n).toNat := by omega
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
    · exact ih hc i hi
    · cases hxi : x i <;> cases hyi : y i <;> simp_all

/-- The ranges of the codes of distinct sequences are almost disjoint. -/
theorem codeSeq_almostDisjoint {x y : ℕ → Bool} (hxy : x ≠ y) :
    (range (codeSeq x) ∩ range (codeSeq y)).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hxy
  refine ((finite_Iic k).image (codeSeq x)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, ⟨m, hm⟩⟩
  have hnm := eq_of_codeSeq_eq hm
  rw [hnm] at hm
  refine ⟨n, mem_Iic.2 ?_, rfl⟩
  by_contra hkn
  exact hk (eq_of_codeSeq_eq_of_lt hm.symm k (by omega))

/-! ### Coding continua -/

/-- The proper continua in the plane: compact, connected subsets with at least two points. -/
def ProperContinuum : Type := {L : Set ℂ // IsCompact L ∧ IsConnected L ∧ L.Nontrivial}

/-- `ℂ` has a countable base enumerated by `ℕ`. -/
theorem exists_basis_enum : ∃ b : ℕ → Set ℂ, IsTopologicalBasis (range b) := by
  obtain ⟨B, hB, -, -⟩ := (isBasis_countableBasis ℂ).exists_subset_of_mem_open
    (mem_univ (0 : ℂ)) isOpen_univ
  obtain ⟨b, hb⟩ := (countable_countableBasis ℂ).exists_eq_range ⟨B, hB⟩
  exact ⟨b, hb ▸ isBasis_countableBasis ℂ⟩

/-- A fixed enumeration of a countable base of `ℂ`. -/
def basisEnum : ℕ → Set ℂ := exists_basis_enum.choose

/-- `basisEnum` enumerates a base of `ℂ`. -/
theorem isTopologicalBasis_basisEnum : IsTopologicalBasis (range basisEnum) :=
  exists_basis_enum.choose_spec

open Classical in
/-- The code of a proper continuum: which members of the base it meets. -/
def code (L : ProperContinuum) : ℕ → Bool := fun n ↦ decide (basisEnum n ∩ L.val).Nonempty

/-- A closed set meeting every basic set that `L₁` meets contains `L₁`. -/
theorem subset_of_meets {L₁ L₂ : Set ℂ} (h₂ : IsClosed L₂)
    (h : ∀ n, (basisEnum n ∩ L₁).Nonempty → (basisEnum n ∩ L₂).Nonempty) : L₁ ⊆ L₂ := by
  intro z hz
  by_contra hz₂
  obtain ⟨_, ⟨n, rfl⟩, hzn, hn⟩ :=
    isTopologicalBasis_basisEnum.exists_subset_of_mem_open hz₂ h₂.isOpen_compl
  obtain ⟨w, hw, hw₂⟩ := h n ⟨z, hzn, hz⟩
  exact hn hw hw₂

/-- Distinct proper continua have distinct codes. -/
theorem code_injective : Function.Injective code := by
  intro L₁ L₂ h
  have key : ∀ n, (basisEnum n ∩ L₁.val).Nonempty ↔ (basisEnum n ∩ L₂.val).Nonempty := by
    intro n
    have := congrFun h n
    simpa [code] using this
  apply Subtype.ext
  exact Subset.antisymm (subset_of_meets L₂.property.1.isClosed fun n ↦ (key n).1)
    (subset_of_meets L₁.property.1.isClosed fun n ↦ (key n).2)

/-- **FamilyIndex.** There is a family of continua and annulus systems satisfying the
hypotheses of Section 4: all proper continua, indexed by `ProperContinuum`, with the almost
disjoint annulus systems `codeSeq (code L)`. -/
theorem exists_familyHyp : ∃ (ι : Type) (K : ι → Set ℂ) (a : ι → ℕ → ℕ), FamilyHyp K a :=
  ⟨ProperContinuum, Subtype.val, fun L ↦ codeSeq (code L),
    { compact := fun L ↦ L.property.1
      connected := fun L ↦ L.property.2.1
      nontrivial := fun L ↦ L.property.2.2
      surj := fun L hc hconn hnt ↦ ⟨⟨L, hc, hconn, hnt⟩, rfl⟩
      strictMono := fun _ ↦ codeSeq_strictMono _
      pos := fun _ ↦ le_rfl
      almostDisjoint := fun _ _ hne ↦ codeSeq_almostDisjoint (code_injective.ne hne) }⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
