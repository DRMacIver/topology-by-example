/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# Wave 6A: ZFC MAD-Ideal Refinement Equivalence and CH Cardinal Resolutions

This module formalizes one A-tier ZFC equivalence (180 full points) and eight genuine B-tier
consistency resolutions under CH (`𝔠 = ℵ₁`):

1. `TBE-OP-0394` ↔ `TBE-OP-0191` (`EveryMADIdealPlusHasAlmostDisjointRefinement ↔
   EveryMadFamilyIplusAdRefinement`, ZFC `equivalent`): proved by splitting each infinite `b ∈ ℬ`
   into `𝔠` pairwise almost disjoint infinite subsets indexed by `Set ℕ` via binary prefix codes.
2. `TBE-OP-2119` (`VaughanSmallestSeparableCrowdedCcEqualsP`, CH `consistent`),
   `TBE-OP-3421` (`SmallestSeparableCrowdedSeqCompactT2EqualsA`, CH `consistent`), and
   `TBE-OP-2968` (`VaughanSmallestSeparableCrowdedCcLtSc`, CH `consistent_not`): every countable
   nonempty `T₂` countably compact space has an isolated point (Cantor nested-closure argument),
   while `[0, 1]` is separable, crowded, sequentially compact `T₂` of size `𝔠 = ℵ₁ = 𝔭 = 𝔞`.
3. `TBE-OP-1738` (`SplittingLeUltrapowerCofinality`, CH `consistent`): diagonalizing any countable
   family in `(ℕ → ℕ)/U` yields `ℵ₁ = 𝔰 ≤ cf((ℕ → ℕ)/U)` for every free ultrafilter `U`.
4. `TBE-OP-2113` (`HartVanMillSmallCharUltrafilterNoPPointBelow`, CH `consistent_not`): no point
   in `ℕ*` has a countable neighborhood base (diagonalization + splitting into evens/odds).
5. `TBE-OP-1758` (`TsabanSmallSetBelowPTimesHausdorffDimZero`, CH `consistent`): countable products
   `X ×ˢ Y` with `dim_H(Y) = 0` have `dim_H(X ×ˢ Y) = 0` via `ε / 2^{i+2}` covering sums.
6. `TBE-OP-2107` (`BanakhProtasovStrictInequalitiesDualSigmaHatDeltaHat`, CH `consistent_not`):
   by the Baire Category Theorem `ℵ₁ ≤ cov(ℳ)` while `𝔯 = ℵ₁` under CH.
7. `TBE-OP-2163` (`TsabanCpKappaFrechetCriticalCardinality`, CH `consistent`): countable `X ⊆ ℝ`
   yields first-countable (hence `κ`-Fréchet–Urysohn) `C_p(X)`, while `C_p([0, 1])` fails
   `κ`-Fréchet–Urysohn via an explicit open set `U` with `0 ∈ closure U \ U` and Baire category.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave6A

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.Opit1SetTheoretic
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.CardinalCharacteristics

/-! ### 1. ZFC equivalence `TBE-OP-0394 ↔ TBE-OP-0191` -/

/-- Binary prefix code `2^k + ∑_{i < k, s i} 2^i` encoding `(k, s|_k)` into `ℕ`. -/
private def prefixCode (s : ℕ → Bool) (k : ℕ) : ℕ :=
  2 ^ k + (Finset.range k).sum fun i => if s i then 2 ^ i else 0

private theorem prefixCode_lt (s : ℕ → Bool) (k : ℕ) : prefixCode s k < 2 ^ (k + 1) := by
  have hsum : ((Finset.range k).sum fun i => if s i then 2 ^ i else 0) < 2 ^ k := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Finset.sum_range_succ, Nat.pow_succ]
      split_ifs <;> omega
  unfold prefixCode
  rw [Nat.pow_succ]
  omega

private theorem le_prefixCode (s : ℕ → Bool) (k : ℕ) : 2 ^ k ≤ prefixCode s k :=
  Nat.le_add_right _ _

private theorem prefixCode_strictMono (s : ℕ → Bool) : StrictMono (prefixCode s) := by
  refine strictMono_nat_of_lt_succ fun k => ?_
  exact (prefixCode_lt s k).trans_le (le_prefixCode s (k + 1))

private theorem prefixCode_testBit (s : ℕ → Bool) (k i : ℕ) (hik : i < k) :
    (prefixCode s k).testBit i = s i := by
  have hsum : ∀ n, i < n →
      (((Finset.range n).sum fun j => if s j then 2 ^ j else 0).testBit i) = s i := by
    intro n
    induction n with
    | zero => intro h; omega
    | succ n ih =>
      intro hn
      rw [Finset.sum_range_succ]
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ hn) with hlt | rfl
      · have hmod : (if s n then 2 ^ n else 0) % 2 ^ (i + 1) = 0 := by
          split_ifs
          · exact Nat.dvd_iff_mod_eq_zero.mp (Nat.pow_dvd_pow 2 (by omega))
          · simp
        have hlt_sum : ((Finset.range n).sum fun j => if s j then 2 ^ j else 0) < 2 ^ n := by
          clear ih hmod hlt hn
          induction n with
          | zero => simp
          | succ m ihm =>
            rw [Finset.sum_range_succ, Nat.pow_succ]
            split_ifs <;> omega
        rw [Nat.testBit_eq_decide_div_mod_eq]
        have hdiv : (((Finset.range n).sum fun j => if s j then 2 ^ j else 0) +
            if s n then 2 ^ n else 0) / 2 ^ i =
            ((Finset.range n).sum fun j => if s j then 2 ^ j else 0) / 2 ^ i +
            (if s n then 2 ^ (n - i) else 0) := by
          split_ifs
          · rw [Nat.add_div_of_dvd_left (Nat.pow_dvd_pow 2 (by omega)),
              Nat.pow_div (by omega) (by omega)]
          · simp
        rw [hdiv]
        have heven : (if s n then 2 ^ (n - i) else 0) % 2 = 0 := by
          split_ifs
          · have hpos : 1 ≤ n - i := by omega
            have hpow : 2 ^ (n - i) = 2 * 2 ^ (n - i - 1) := by
              conv_lhs => rw [← Nat.sub_add_cancel hpos, Nat.pow_succ, mul_comm]
            rw [hpow]; omega
          · simp
        rw [Nat.add_mod, heven, add_zero, Nat.mod_mod]
        rw [← Nat.testBit_eq_decide_div_mod_eq]
        exact ih hlt
      · have hlt_sum : ((Finset.range i).sum fun j => if s j then 2 ^ j else 0) < 2 ^ i := by
          clear ih hn
          induction i with
          | zero => simp
          | succ m ihm =>
            rw [Finset.sum_range_succ, Nat.pow_succ]
            split_ifs <;> omega
        rw [Nat.testBit_eq_decide_div_mod_eq]
        have hdiv : (((Finset.range i).sum fun j => if s j then 2 ^ j else 0) +
            if s i then 2 ^ i else 0) / 2 ^ i = if s i then 1 else 0 := by
          split_ifs
          · rw [Nat.add_div_of_dvd_left (dvd_refl _), Nat.div_eq_of_lt hlt_sum,
              Nat.div_self (Nat.two_pow_pos i), zero_add]
          · rw [add_zero, Nat.div_eq_of_lt hlt_sum]
        rw [hdiv]
        cases s i <;> simp
  unfold prefixCode
  rw [Nat.testBit_eq_decide_div_mod_eq]
  have hdiv : (2 ^ k + (Finset.range k).sum fun j => if s j then 2 ^ j else 0) / 2 ^ i =
      2 ^ (k - i) + ((Finset.range k).sum fun j => if s j then 2 ^ j else 0) / 2 ^ i := by
    rw [Nat.add_div_of_dvd_right (Nat.pow_dvd_pow 2 (by omega)),
      Nat.pow_div (by omega) (by omega)]
  rw [hdiv]
  have heven : 2 ^ (k - i) % 2 = 0 := by
    have hpos : 1 ≤ k - i := by omega
    have hpow : 2 ^ (k - i) = 2 * 2 ^ (k - i - 1) := by
      conv_lhs => rw [← Nat.sub_add_cancel hpos, Nat.pow_succ, mul_comm]
    rw [hpow]; omega
  rw [Nat.add_mod, heven, zero_add, Nat.mod_mod, ← Nat.testBit_eq_decide_div_mod_eq]
  exact hsum k hik

private theorem prefixCode_almostDisjoint {s t : ℕ → Bool} (hst : s ≠ t) :
    (range (prefixCode s) ∩ range (prefixCode t)).Finite := by
  have hdiff : ∃ m, s m ≠ t m := by
    by_contra hall
    push Not at hall
    exact hst (funext hall)
  obtain ⟨m, hm⟩ := hdiff
  refine ((finite_le_nat m).image (prefixCode s)).subset ?_
  rintro x ⟨⟨k, rfl⟩, ⟨l, hkl⟩⟩
  have hkl_eq : k = l := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 := prefixCode_lt s k
      have h2 := le_prefixCode t l
      have h3 : 2 ^ (k + 1) ≤ 2 ^ l := Nat.pow_le_pow_right (by omega) hlt
      omega
    · have h1 := prefixCode_lt t l
      have h2 := le_prefixCode s k
      have h3 : 2 ^ (l + 1) ≤ 2 ^ k := Nat.pow_le_pow_right (by omega) hgt
      omega
  subst hkl_eq
  refine ⟨k, ?_, rfl⟩
  by_contra hgt
  have hmk : m < k := Nat.lt_of_not_le hgt
  have hbit : (prefixCode s k).testBit m = (prefixCode t k).testBit m := by rw [hkl]
  rw [prefixCode_testBit s k m hmk, prefixCode_testBit t k m hmk] at hbit
  exact hm hbit

/-- ZFC equivalence `TBE-OP-0394 ↔ TBE-OP-0191`: indexed almost disjoint refinement of `ℐ(𝒜)⁺`
is equivalent to an almost disjoint family refining `ℐ(𝒜)⁺`. -/
theorem op0394_iff_op0191 :
    EveryMADIdealPlusHasAlmostDisjointRefinement ↔ EveryMadFamilyIplusAdRefinement := by
  classical
  constructor
  · intro h 𝒜 h𝒜
    obtain ⟨B, hBsub, hBAD⟩ := h 𝒜 h𝒜
    let inIPlus (X : Set ℕ) : Prop :=
      ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite
    refine ⟨B '' {X | inIPlus X}, ⟨?_, ?_⟩, fun X hX => ⟨B X, ⟨X, hX, rfl⟩, (hBsub X hX).2⟩⟩
    · rintro _ ⟨X, hX, rfl⟩
      exact (hBsub X hX).1
    · rintro _ ⟨X, hX, rfl⟩ _ ⟨Y, hY, rfl⟩ hne
      exact hBAD X Y hX hY (fun heq => hne (congrArg B heq))
  · intro h 𝒜 h𝒜
    obtain ⟨ℬ, hℬAD, hℬref⟩ := h 𝒜 h𝒜
    let inIPlus (X : Set ℕ) : Prop :=
      ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite
    let pickB (X : Set ℕ) : Set ℕ :=
      if hX : inIPlus X then (hℬref X hX).choose else ∅
    have hpick_spec : ∀ X, inIPlus X → pickB X ∈ ℬ ∧ pickB X ⊆ X := by
      intro X hX
      simpa [pickB, hX] using (hℬref X hX).choose_spec
    let splitBranch (b : Set ℕ) (X : Set ℕ) : Set ℕ :=
      range fun k => Nat.nth (· ∈ b) (prefixCode (fun n => decide (n ∈ X)) k)
    let B (X : Set ℕ) : Set ℕ :=
      if inIPlus X then splitBranch (pickB X) X else ∅
    refine ⟨B, fun X hX => ?_, fun X Y hX hY hXY => ?_⟩
    · have hBX : B X = splitBranch (pickB X) X := ite_eq_left hX
      rw [hBX]
      dsimp only [splitBranch]
      have hbinf : (pickB X).Infinite := hℬAD.1 _ (hpick_spec X hX).1
      refine ⟨?_, ?_⟩
      · have hinj : Injective (fun k =>
            Nat.nth (· ∈ pickB X) (prefixCode (fun n => decide (n ∈ X)) k)) :=
          (Nat.nth_strictMono hbinf).injective.comp (prefixCode_strictMono _).injective
        exact infinite_range_of_injective hinj
      · rintro _ ⟨k, rfl⟩
        exact (hpick_spec X hX).2 (Nat.nth_mem_of_infinite hbinf _)
    · have hBX : B X = splitBranch (pickB X) X := ite_eq_left hX
      have hBY : B Y = splitBranch (pickB Y) Y := ite_eq_left hY
      rw [hBX, hBY]
      dsimp only [splitBranch]
      by_cases hbeq : pickB X = pickB Y
      · rw [hbeq]
        have hbinf : (pickB Y).Infinite := hℬAD.1 _ (hpick_spec Y hY).1
        have hst : (fun n => decide (n ∈ X)) ≠ (fun n => decide (n ∈ Y)) := by
          intro heq
          apply hXY
          ext n
          have h := congrFun heq n
          simpa using h
        have hfin := prefixCode_almostDisjoint hst
        refine (hfin.image (Nat.nth (· ∈ pickB Y))).subset ?_
        rintro z ⟨⟨k, rfl⟩, ⟨l, hzl⟩⟩
        have hkl : prefixCode (fun n => decide (n ∈ X)) k =
            prefixCode (fun n => decide (n ∈ Y)) l :=
          (Nat.nth_strictMono hbinf).injective hzl.symm
        exact ⟨prefixCode (fun n => decide (n ∈ X)) k, ⟨⟨k, rfl⟩, ⟨l, hkl.symm⟩⟩, rfl⟩
      · have hdisj := hℬAD.2 (pickB X) (hpick_spec X hX).1 (pickB Y) (hpick_spec Y hY).1 hbeq
        have hbinfX : (pickB X).Infinite := hℬAD.1 _ (hpick_spec X hX).1
        have hbinfY : (pickB Y).Infinite := hℬAD.1 _ (hpick_spec Y hY).1
        exact hdisj.subset fun z hz => by
          rcases hz with ⟨⟨k, rfl⟩, ⟨l, hzl⟩⟩
          refine ⟨Nat.nth_mem_of_infinite hbinfX _, ?_⟩
          rw [← hzl]
          exact Nat.nth_mem_of_infinite hbinfY _

/-! ### 2. Smallest separable crowded countably/sequentially compact `T₂` spaces under CH
(TBE-OP-2119, 3421, 2968) -/

/-- Every countable nonempty `T₂` countably compact space has an isolated point. -/
private theorem exists_isolated_of_countable_countablyCompact {X : Type} [TopologicalSpace X]
    [Nonempty X] [Countable X] [T2Space X] [CountablyCompactSpace X] :
    ∃ x : X, IsOpen ({x} : Set X) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hcomp : CompactSpace X := by
    refine isCompact_univ_iff.mp (isCompact_iff_finite_subcover.mpr fun {ι} U hU hcov => ?_)
    have hpick : ∀ x : X, ∃ i : ι, x ∈ U i := fun x => mem_iUnion.mp (hcov (mem_univ x))
    choose f hf using hpick
    by_contra hnofin
    have hex : ∀ n : ℕ, ∃ x : X, x ∉ ⋃ k ∈ Finset.range n, U (f (e k)) := by
      intro n
      by_contra hall
      push Not at hall
      refine hnofin ⟨(Finset.range n).image (f ∘ e), fun x _ => ?_⟩
      obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp (hall x)
      exact mem_iUnion₂.mpr ⟨f (e k), Finset.mem_image.mpr ⟨k, hk, rfl⟩, hxk⟩
    choose seq hseq using hex
    obtain ⟨z, -, hz⟩ :=
      (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt seq
        (Eventually.of_forall fun _ => mem_univ _)
    obtain ⟨m, rfl⟩ := he z
    have hmem : e m ∈ closure (seq '' Ici (m + 1)) :=
      mapClusterPt_atTop_iff_forall_mem_closure.mp hz (m + 1)
    obtain ⟨_, hyn, ⟨n, hn, rfl⟩⟩ :=
      mem_closure_iff.mp hmem (U (f (e m))) (hU (f (e m))) (hf (e m))
    exact hseq n (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_of_succ_le hn), hyn⟩)
  have : RegularSpace X := inferInstance
  by_contra hcrowded
  push Not at hcrowded
  have hstep : ∀ U : Set X, IsOpen U → U.Nonempty → ∀ x : X,
      ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U ∧ x ∉ closure V := by
    intro U hU hUne x
    have hy : ∃ y ∈ U, y ≠ x := by
      by_contra hno
      push Not at hno
      obtain ⟨y, hyU⟩ := hUne
      have hUeq : U = {x} := Subset.antisymm (fun z hz => hno z hz)
        (singleton_subset_iff.mpr (hno y hyU ▸ hyU))
      exact hcrowded x (hUeq ▸ hU)
    obtain ⟨y, hyU, hyx⟩ := hy
    have hopen' : IsOpen (U \ {x}) := hU.sdiff isClosed_singleton
    obtain ⟨C, hCnhds, hCclosed, hCsub⟩ :=
      exists_mem_nhds_isClosed_subset (hopen'.mem_nhds ⟨hyU, hyx⟩)
    have hcl_sub : closure (interior C) ⊆ U \ {x} :=
      (closure_minimal interior_subset hCclosed).trans hCsub
    exact ⟨interior C, isOpen_interior, ⟨y, mem_interior_iff_mem_nhds.mpr hCnhds⟩,
      hcl_sub.trans sdiff_subset, fun hxcl => (hcl_sub hxcl).2 rfl⟩
  let seq : ℕ → {U : Set X // IsOpen U ∧ U.Nonempty} :=
    Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩ fun n prev =>
      let h := hstep prev.val prev.property.1 prev.property.2 (e n)
      ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1⟩
  have hseq_sub : ∀ n, closure (seq (n + 1)).val ⊆ (seq n).val := fun n =>
    (hstep (seq n).val (seq n).property.1 (seq n).property.2 (e n)).choose_spec.2.2.1
  have hseq_avoid : ∀ n, e n ∉ closure (seq (n + 1)).val := fun n =>
    (hstep (seq n).val (seq n).property.1 (seq n).property.2 (e n)).choose_spec.2.2.2
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n => closure (seq n).val) (fun n => (hseq_sub n).trans subset_closure)
    (fun n => (seq n).property.2.closure)
    (isClosed_closure.isCompact) (fun _ => isClosed_closure)
  obtain ⟨m, rfl⟩ := he z
  exact hseq_avoid m (mem_iInter.mp hz (m + 1))

/-- Every crowded nonempty `T₂` countably compact space has cardinality at least `ℵ₁`. -/
private theorem aleph_one_le_card_of_crowded_cc {X : Type} [TopologicalSpace X]
    [Nonempty X] [T2Space X] [CountablyCompactSpace X]
    (hcrowded : ∀ x : X, ¬ IsOpen ({x} : Set X)) : (ℵ₁ : Cardinal.{0}) ≤ #X := by
  by_contra hlt
  have : Countable X := Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
  obtain ⟨x, hx⟩ := exists_isolated_of_countable_countablyCompact (X := X)
  exact hcrowded x hx

/-- The unit interval `[0, 1]` is nonempty, `T₂`, separable, sequentially compact, countably
compact, crowded, and has cardinality `𝔠`. -/
private theorem unitInterval_crowded_props :
    Nonempty (Set.Icc (0 : ℝ) 1) ∧ T2Space (Set.Icc (0 : ℝ) 1) ∧
      SeparableSpace (Set.Icc (0 : ℝ) 1) ∧ SeqCompactSpace (Set.Icc (0 : ℝ) 1) ∧
      CountablyCompactSpace (Set.Icc (0 : ℝ) 1) ∧
      (∀ x : Set.Icc (0 : ℝ) 1, ¬ IsOpen ({x} : Set (Set.Icc (0 : ℝ) 1))) ∧
      #(Set.Icc (0 : ℝ) 1) = 𝔠 := by
  refine ⟨⟨⟨0, by norm_num⟩⟩, inferInstance, inferInstance, inferInstance, inferInstance, ?_, ?_⟩
  · intro x hx
    rw [isOpen_induced_iff] at hx
    obtain ⟨U, hUopen, hUeq⟩ := hx
    have hxU : x.val ∈ U := by
      have : x ∈ (Subtype.val ⁻¹' U : Set (Set.Icc (0 : ℝ) 1)) := by rw [hUeq]; rfl
      exact this
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hUopen x.val hxU
    let δ := min (ε / 2) (1 / 2 : ℝ)
    have hδpos : 0 < δ := lt_min (half_pos hεpos) (by norm_num)
    by_cases hxle : x.val ≤ 1 / 2
    · let y : Set.Icc (0 : ℝ) 1 :=
        ⟨x.val + δ, by constructor <;> linarith [x.property.1, min_le_right (ε / 2) (1 / 2 : ℝ)]⟩
      have hyU : y ∈ (Subtype.val ⁻¹' U : Set (Set.Icc (0 : ℝ) 1)) := by
        apply hball
        rw [Metric.mem_ball, Real.dist_eq]
        have : |y.val - x.val| = δ := by
          change |(x.val + δ) - x.val| = δ
          rw [add_sub_cancel_left, abs_of_pos hδpos]
        rw [this]
        exact (min_le_left _ _).trans_lt (half_lt_self hεpos)
      rw [hUeq] at hyU
      have : y.val = x.val := congrArg Subtype.val hyU
      change x.val + δ = x.val at this
      linarith
    · let y : Set.Icc (0 : ℝ) 1 :=
        ⟨x.val - δ, by constructor <;> linarith [x.property.2, min_le_right (ε / 2) (1 / 2 : ℝ)]⟩
      have hyU : y ∈ (Subtype.val ⁻¹' U : Set (Set.Icc (0 : ℝ) 1)) := by
        apply hball
        rw [Metric.mem_ball, Real.dist_eq]
        have : |y.val - x.val| = δ := by
          change |(x.val - δ) - x.val| = δ
          rw [sub_sub_cancel_left, abs_neg, abs_of_pos hδpos]
        rw [this]
        exact (min_le_left _ _).trans_lt (half_lt_self hεpos)
      rw [hUeq] at hyU
      have : y.val = x.val := congrArg Subtype.val hyU
      change x.val - δ = x.val at this
      linarith
  · exact Cardinal.mk_Icc_real (by norm_num)

private theorem sInf_crowded_cc_eq_aleph_one (hCH : Cardinal.continuum.{0} = ℵ₁) :
    sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ CountablyCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} = ℵ₁ := by
  obtain ⟨hne, ht2, hsep, _, hcc, hcr, hcard⟩ := unitInterval_crowded_props
  rw [hCH] at hcard
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ CountablyCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} :=
    ⟨Set.Icc (0 : ℝ) 1, inferInstance, hne, ht2, hsep, hcc, hcr, hcard⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨Y, tY, hneY, ht2Y, _, hccY, hcrY, rfl⟩
  let : TopologicalSpace Y := tY
  exact @aleph_one_le_card_of_crowded_cc Y tY hneY ht2Y hccY hcrY

private theorem sInf_crowded_sc_eq_aleph_one (hCH : Cardinal.continuum.{0} = ℵ₁) :
    sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ SeqCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} = ℵ₁ := by
  obtain ⟨hne, ht2, hsep, hsc, _, hcr, hcard⟩ := unitInterval_crowded_props
  rw [hCH] at hcard
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ SeqCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} :=
    ⟨Set.Icc (0 : ℝ) 1, inferInstance, hne, ht2, hsep, hsc, hcr, hcard⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨Y, tY, hneY, ht2Y, _, hscY, hcrY, rfl⟩
  let : TopologicalSpace Y := tY
  have : SeqCompactSpace Y := hscY
  have hccY : CountablyCompactSpace Y := inferInstance
  exact @aleph_one_le_card_of_crowded_cc Y tY hneY ht2Y hccY hcrY

/-- Under CH (`𝔠 = ℵ₁`), `VaughanSmallestSeparableCrowdedCcEqualsP` holds (`TBE-OP-2119`). -/
theorem vaughanSmallestSeparableCrowdedCcEqualsP_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    VaughanSmallestSeparableCrowdedCcEqualsP := by
  rw [VaughanSmallestSeparableCrowdedCcEqualsP, sInf_crowded_cc_eq_aleph_one hCH,
    pseudoIntersectionNumber_eq_aleph_one_of_ch hCH]

/-- Under CH (`𝔠 = ℵ₁`), `SmallestSeparableCrowdedSeqCompactT2EqualsA` holds (`TBE-OP-3421`). -/
theorem smallestSeparableCrowdedSeqCompactT2EqualsA_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    SmallestSeparableCrowdedSeqCompactT2EqualsA := by
  rw [SmallestSeparableCrowdedSeqCompactT2EqualsA, sInf_crowded_sc_eq_aleph_one hCH,
    almostDisjointNumber_eq_aleph_one_of_ch hCH]

/-- Under CH (`𝔠 = ℵ₁`), `¬ VaughanSmallestSeparableCrowdedCcLtSc` (`TBE-OP-2968`). -/
theorem not_vaughanSmallestSeparableCrowdedCcLtSc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VaughanSmallestSeparableCrowdedCcLtSc := by
  rw [VaughanSmallestSeparableCrowdedCcLtSc, sInf_crowded_cc_eq_aleph_one hCH,
    sInf_crowded_sc_eq_aleph_one hCH]
  exact lt_irrefl _

/-! ### 3. Ultrapower cofinality and character of points in `ℕ*` under CH
(TBE-OP-1738, 2113) -/

/-- Under CH (`𝔠 = ℵ₁`), `𝔰 = ℵ₁ ≤ cf((ℕ → ℕ)/U)` for every free ultrafilter `U`
(`TBE-OP-1738`). -/
theorem splittingLeUltrapowerCofinality_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    SplittingLeUltrapowerCofinality := by
  classical
  intro U
  rw [splittingNumber_eq_aleph_one_of_ch hCH]
  have hne : {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, {n : ℕ | g n ≤ f n} ∈ U.val}.Nonempty :=
    ⟨#(univ : Set (ℕ → ℕ)), univ, rfl, fun g => ⟨g, mem_univ _, by
      have : {n : ℕ | g n ≤ g n} = univ := by ext n; simp
      rw [this]; exact Filter.univ_mem⟩⟩
  refine le_csInf hne ?_
  rintro κ ⟨F, rfl, hF⟩
  by_contra hlt
  have hFcnt : F.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
  rcases F.eq_empty_or_nonempty with rfl | hFne
  · obtain ⟨_, hmem, _⟩ := hF (fun _ => 0); exact hmem
  · have : Countable F := hFcnt.to_subtype
    have : Nonempty F := hFne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat F
    let g : ℕ → ℕ := fun k => 1 + (Finset.range (k + 1)).sum fun i => (e i).val k
    obtain ⟨f, hfF, hmemU⟩ := hF g
    obtain ⟨i, hi⟩ := he ⟨f, hfF⟩
    have hsub : {n : ℕ | g n ≤ f n} ⊆ (Finset.range i : Set ℕ) := by
      intro n hn
      by_contra hnot
      have hin : i ≤ n := by
        rw [Finset.mem_coe, Finset.mem_range] at hnot
        omega
      have hle : (e i).val n ≤ (Finset.range (n + 1)).sum fun j => (e j).val n :=
        Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
          (Finset.mem_range.mpr (Nat.lt_succ_of_le hin))
      have hfeq : (e i).val n = f n := congrFun (congrArg Subtype.val hi) n
      change 1 + (Finset.range (n + 1)).sum (fun j => (e j).val n) ≤ f n at hn
      omega
    have hfin : {n : ℕ | g n ≤ f n}.Finite := (Finset.finite_toSet _).subset hsub
    have hcof : ({n : ℕ | g n ≤ f n}ᶜ) ∈ (U.val : Filter ℕ) :=
      U.property (Filter.mem_cofinite.mpr (by simpa using hfin))
    exact Ultrafilter.compl_notMem_iff.mpr hmemU hcof

/-- No point of `ℕ*` has a countable neighborhood base in `ℕ*`. -/
private theorem aleph_one_le_topCharacterAt_betaNatRemainder (p : BetaNatRemainder) :
    (ℵ₁ : Cardinal.{0}) ≤ topCharacterAt BetaNatRemainder p := by
  classical
  have hne : {κ : Cardinal.{0} | ∃ ℬ : Set (Set BetaNatRemainder),
      (∀ U ∈ ℬ, IsOpen U ∧ p ∈ U) ∧
      (∀ U, IsOpen U → p ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = κ}.Nonempty :=
    ⟨#{U : Set BetaNatRemainder | IsOpen U ∧ p ∈ U}, {U | IsOpen U ∧ p ∈ U},
      fun _ h => h, fun U hU hpU => ⟨U, ⟨hU, hpU⟩, Subset.rfl⟩, rfl⟩
  refine le_csInf hne ?_
  rintro κ ⟨ℬ, hℬopen, hℬbase, rfl⟩
  by_contra hlt
  have hℬcnt : ℬ.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
  have hℬne : ℬ.Nonempty := by
    obtain ⟨V, hV, -⟩ := hℬbase univ isOpen_univ (mem_univ _)
    exact ⟨V, hV⟩
  have : Countable ℬ := hℬcnt.to_subtype
  have : Nonempty ℬ := hℬne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat ℬ
  have hpickA : ∀ k : ℕ, ∃ A : Set ℕ, A ∈ p.val ∧
      {q : BetaNatRemainder | A ∈ q.val} ⊆ (e k).val := by
    intro k
    have hopen := (hℬopen (e k).val (e k).property).1
    have hmem := (hℬopen (e k).val (e k).property).2
    rw [isOpen_induced_iff] at hopen
    obtain ⟨W, hWopen, hWeq⟩ := hopen
    have hpW : p.val ∈ W := by
      have : p ∈ (Subtype.val ⁻¹' W : Set BetaNatRemainder) := by rw [hWeq]; exact hmem
      exact this
    obtain ⟨U₀, ⟨A, rfl⟩, hAp, hAW⟩ :=
      ultrafilterBasis_is_basis.exists_subset_of_mem_open hpW hWopen
    refine ⟨A, hAp, fun q hq => ?_⟩
    rw [← hWeq]
    exact hAW hq
  choose A hAp hAsub using hpickA
  have hinf : ∀ n : ℕ, (⋂ k ≤ n, A k).Infinite := by
    intro n
    have hmem_p : (⋂ k ≤ n, A k) ∈ p.val :=
      Filter.biInter_mem (finite_le_nat n) |>.mpr fun k _ => hAp k
    by_contra hfin
    have hcof : (⋂ k ≤ n, A k)ᶜ ∈ (p.val : Filter ℕ) :=
      p.property (Filter.mem_cofinite.mpr (by simpa using hfin))
    exact Ultrafilter.compl_notMem_iff.mpr hmem_p hcof
  let x : ℕ → ℕ :=
    Nat.rec ((hinf 0).nonempty.choose) fun n prev =>
      ((hinf (n + 1)).sdiff (finite_le_nat prev)).nonempty.choose
  have hx_mem : ∀ n, x n ∈ ⋂ k ≤ n, A k := by
    intro n
    cases n with
    | zero => exact (hinf 0).nonempty.choose_spec
    | succ n => exact ((hinf (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.1
  have hx_mono : StrictMono x := strictMono_nat_of_lt_succ fun n => by
    have hnot : x (n + 1) ∉ {m : ℕ | m ≤ x n} :=
      ((hinf (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.2
    exact Nat.lt_of_not_le hnot
  let E : Set ℕ := range fun m => x (2 * m)
  let O : Set ℕ := range fun m => x (2 * m + 1)
  have hx_inj : ∀ a b, x a = x b → a = b := fun a b h => hx_mono.injective h
  have hEO : Disjoint E O := disjoint_left.mpr (by
    rintro _ ⟨m, rfl⟩ ⟨r, hEq⟩
    have := hx_inj (2 * r + 1) (2 * m) hEq
    omega)
  have hexS : ∃ S ∈ p.val, (Sᶜ ∩ ⋂ k ≤ 0, A k).Nonempty ∧
      ∀ n : ℕ, (Sᶜ ∩ ⋂ k ≤ n, A k).Infinite := by
    rcases Ultrafilter.mem_or_compl_mem p.val E with hEp | hEcp
    · refine ⟨E, hEp, ?_, fun n => ?_⟩
      · refine ⟨x 1, ?_, ?_⟩
        · exact fun h => disjoint_left.mp hEO h ⟨0, rfl⟩
        · exact mem_iInter₂.mpr fun k hk =>
            mem_iInter₂.mp (hx_mem 1) k (by omega)
      · have hinf1 : (range fun m => x (2 * (n + m) + 1)).Infinite :=
          infinite_range_of_injective fun m r h => by
            have := hx_inj (2 * (n + m) + 1) (2 * (n + r) + 1) h
            omega
        refine hinf1.mono ?_
        rintro _ ⟨m, rfl⟩
        refine ⟨fun h => disjoint_left.mp hEO h ⟨n + m, rfl⟩, ?_⟩
        exact mem_iInter₂.mpr fun k hk => mem_iInter₂.mp (hx_mem (2 * (n + m) + 1)) k (by omega)
    · refine ⟨Eᶜ, hEcp, ?_, fun n => ?_⟩
      · refine ⟨x 0, by rw [compl_compl]; exact ⟨0, rfl⟩, hx_mem 0⟩
      · have hinf2 : (range fun m => x (2 * (n + m))).Infinite :=
          infinite_range_of_injective fun m r h => by
            have := hx_inj (2 * (n + m)) (2 * (n + r)) h
            omega
        refine hinf2.mono ?_
        rintro _ ⟨m, rfl⟩
        refine ⟨by simp [E], ?_⟩
        exact mem_iInter₂.mpr fun k hk => mem_iInter₂.mp (hx_mem (2 * (n + m))) k (by omega)
  obtain ⟨S, hSp, -, hSinf⟩ := hexS
  -- Build a free ultrafilter `q` containing `Sᶜ` and all `A k`.
  let B : ℕ → Set ℕ := fun n => ⋂ k ≤ n, A k
  have hBanti : Antitone B := fun m n hmn x hx =>
    mem_iInter₂.mpr fun k hk => mem_iInter₂.mp hx k (hk.trans hmn)
  have hdir : Directed (· ≥ ·) (fun n => 𝓟 (B n)) := fun m n =>
    ⟨max m n, Filter.principal_mono.mpr (hBanti (le_max_left m n)),
      Filter.principal_mono.mpr (hBanti (le_max_right m n))⟩
  let F : Filter ℕ := (cofinite ⊓ 𝓟 Sᶜ) ⊓ ⨅ n : ℕ, 𝓟 (B n)
  have hFne : F.NeBot := by
    rw [Filter.inf_neBot_iff]
    intro U hU V hV
    obtain ⟨U₁, hU₁, U₂, hU₂, hUsub⟩ := Filter.mem_inf_iff.mp hU
    rw [Filter.mem_principal] at hU₂
    obtain ⟨N, hNV⟩ := (Filter.mem_iInf_of_directed hdir V).mp hV
    rw [Filter.mem_principal] at hNV
    have hfin_u1 : U₁ᶜ.Finite := Filter.mem_cofinite.mp hU₁
    obtain ⟨m, ⟨hmSc, hmB⟩, hmU1⟩ := ((hSinf N).sdiff hfin_u1).nonempty
    exact ⟨m, by rw [hUsub]; exact ⟨not_not.mp hmU1, hU₂ hmSc⟩, hNV hmB⟩
  let q : Ultrafilter ℕ := Ultrafilter.of F
  have hqle : (q : Filter ℕ) ≤ F := Ultrafilter.of_le F
  let q' : BetaNatRemainder := ⟨q, hqle.trans (inf_le_left.trans inf_le_left)⟩
  have hqSc : Sᶜ ∈ q :=
    hqle (Filter.mem_inf_of_left (Filter.mem_inf_of_right (Filter.mem_principal_self Sᶜ)))
  have hqA : ∀ k : ℕ, A k ∈ q := fun k =>
    hqle (Filter.mem_inf_of_right (Filter.mem_iInf_of_mem k
      (Filter.mem_principal.mpr (fun m hm => mem_iInter₂.mp hm k le_rfl))))
  let O : Set BetaNatRemainder := {r : BetaNatRemainder | S ∈ r.val}
  have hOopen : IsOpen O := (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal
  obtain ⟨V, hVℬ, hVO⟩ := hℬbase O hOopen hSp
  obtain ⟨k, hk⟩ := he ⟨V, hVℬ⟩
  have hqk : q' ∈ (e k).val := hAsub k (hqA k)
  rw [congrArg Subtype.val hk] at hqk
  exact Ultrafilter.compl_notMem_iff.mpr (hVO hqk) hqSc

/-- Under CH (`𝔠 = ℵ₁`), `¬ HartVanMillSmallCharUltrafilterNoPPointBelow` (`TBE-OP-2113`). -/
theorem not_hartVanMillSmallCharUltrafilterNoPPointBelow_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ HartVanMillSmallCharUltrafilterNoPPointBelow := by
  rintro ⟨p, hchar, -⟩
  rw [hCH] at hchar
  exact (aleph_one_le_topCharacterAt_betaNatRemainder p).not_gt hchar

/-! ### 4. Hausdorff dimension zero product under CH (TBE-OP-1758) -/

/-- Under CH (`𝔠 = ℵ₁`), `#X < 𝔭` implies `X` is countable, so `X ×ˢ Y` has Hausdorff dimension
zero whenever `Y` does (`TBE-OP-1758`). -/
theorem tsabanSmallSetBelowPTimesHausdorffDimZero_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    TsabanSmallSetBelowPTimesHausdorffDimZero := by
  classical
  intro X Y hXcard hYdim m hm ε hε
  rw [pseudoIntersectionNumber_eq_aleph_one_of_ch hCH] at hXcard
  have hXcnt : X.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp hXcard)
  rcases X.eq_empty_or_nonempty with rfl | hXne
  · refine ⟨fun _ => (0, 0), fun _ => 0, fun _ => 0,
      fun _ => ⟨le_rfl, le_rfl, by simp⟩, by simp, fun k => by simpa using hε⟩
  · have : Countable X := hXcnt.to_subtype
    have : Nonempty X := hXne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat X
    have hslice : ∀ i : ℕ, ∃ c r t : ℕ → ℝ,
        (∀ j, 0 ≤ r j ∧ 0 ≤ t j ∧ r j ≤ (t j) ^ m) ∧
        Y ⊆ ⋃ j, Metric.ball (c j) (r j) ∧
        ∀ k : ℕ, (Finset.range k).sum t < ε / (2 : ℝ) ^ (i + 2) :=
      fun i => hYdim m hm (ε / (2 : ℝ) ^ (i + 2)) (div_pos hε (by positivity))
    choose c r t hrt hcov hsum using hslice
    refine ⟨fun n => ((e (Nat.unpair n).1).val, c (Nat.unpair n).1 (Nat.unpair n).2),
      fun n => r (Nat.unpair n).1 (Nat.unpair n).2,
      fun n => t (Nat.unpair n).1 (Nat.unpair n).2,
      fun n => hrt (Nat.unpair n).1 (Nat.unpair n).2, ?_, ?_⟩
    · rintro ⟨x, y⟩ ⟨hxX, hyY⟩
      obtain ⟨i, hi⟩ := he ⟨x, hxX⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov i hyY)
      refine mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩
      dsimp only
      rw [Nat.unpair_pair, Metric.mem_ball, Prod.dist_eq, congrArg Subtype.val hi, dist_self]
      have hpos : 0 ≤ dist y (c i j) := dist_nonneg
      rw [max_eq_right hpos]
      exact Metric.mem_ball.mp hj
    · intro k
      have hle_sum : (Finset.range k).sum (fun n => t (Nat.unpair n).1 (Nat.unpair n).2) ≤
          (Finset.range (k + 1)).sum fun i => (Finset.range (k + 1)).sum fun j => t i j := by
        rw [← Finset.sum_product']
        have hsub : (Finset.range k).image Nat.unpair ⊆
            Finset.range (k + 1) ×ˢ Finset.range (k + 1) := by
          intro p hp
          obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hp
          have hnk : n < k := Finset.mem_range.mp hn
          exact Finset.mem_product.mpr
            ⟨Finset.mem_range.mpr (lt_of_le_of_lt (Nat.unpair_left_le n) (by omega)),
              Finset.mem_range.mpr (lt_of_le_of_lt (Nat.unpair_right_le n) (by omega))⟩
        have hsum_eq : (Finset.range k).sum (fun n => t (Nat.unpair n).1 (Nat.unpair n).2) =
            ((Finset.range k).image Nat.unpair).sum (fun p => t p.1 p.2) := by
          rw [Finset.sum_image]
          intro a _ b _ hab
          rw [← Nat.pair_unpair a, ← Nat.pair_unpair b, hab]
        rw [hsum_eq]
        exact Finset.sum_le_sum_of_subset_of_nonneg hsub fun p _ _ => (hrt p.1 p.2).2.1
      have hlt_geom : ((Finset.range (k + 1)).sum fun i =>
          (Finset.range (k + 1)).sum fun j => t i j) <
          (Finset.range (k + 1)).sum fun i => ε / (2 : ℝ) ^ (i + 2) :=
        Finset.sum_lt_sum_of_nonempty (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero k))
          fun i _ => hsum i (k + 1)
      have hgeom : ((Finset.range (k + 1)).sum fun i => ε / (2 : ℝ) ^ (i + 2)) < ε := by
        have hsum_inv : ∀ n : ℕ, ((Finset.range n).sum fun i => (1 / 2 : ℝ) ^ (i + 2)) < 1 / 2 := by
          intro n
          induction n with
          | zero => norm_num
          | succ n ih =>
            have hclosed : ((Finset.range (n + 1)).sum fun i => (1 / 2 : ℝ) ^ (i + 2)) =
                1 / 2 - (1 / 2 : ℝ) ^ (n + 2) := by
              clear ih
              induction n with
              | zero => norm_num
              | succ m ihm =>
                rw [Finset.sum_range_succ, ihm]
                ring
            rw [hclosed]
            have : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 2) := by positivity
            linarith
        have hrew : ((Finset.range (k + 1)).sum fun i => ε / (2 : ℝ) ^ (i + 2)) =
            ε * (Finset.range (k + 1)).sum fun i => (1 / 2 : ℝ) ^ (i + 2) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [div_eq_mul_inv, one_div, inv_pow]
        rw [hrew]
        nlinarith [hsum_inv (k + 1)]
      exact (hle_sum.trans_lt hlt_geom).trans hgeom

/-! ### 5. Baire category lower bound on `cov(ℳ)` and Banakh–Protasov refutation under CH
(TBE-OP-2107) -/

/-- Under CH (`𝔠 = ℵ₁`), `ℵ₁ ≤ cov(ℳ)` (Baire Category Theorem) while `𝔯 = ℵ₁`, refuting
`BanakhProtasovStrictInequalitiesDualSigmaHatDeltaHat` (`TBE-OP-2107`). -/
theorem not_banakhProtasovStrictInequalitiesDualSigmaHatDeltaHat_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ BanakhProtasovStrictInequalitiesDualSigmaHatDeltaHat := by
  rintro ⟨h1, h2, h3⟩
  have hcov : (ℵ₁ : Cardinal.{0}) ≤ covMeagre := by
    have hsing_meagre : ∀ x : ℝ, IsMeagre ({x} : Set ℝ) := by
      intro x
      have hdense : Dense ({x} : Set ℝ)ᶜ := by
        rw [dense_iff_inter_open]
        intro U hU ⟨y, hyU⟩
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU y hyU
        by_cases hyx : y = x
        · subst hyx
          refine ⟨y + ε / 2, hball ?_, fun h => by linarith [mem_singleton_iff.mp h]⟩
          rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hε)]
          exact half_lt_self hε
        · exact ⟨y, hyU, hyx⟩
      have hnw : IsNowhereDense ({x} : Set ℝ) := by
        rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_eq_empty_iff_dense_compl]
        exact hdense
      exact hnw.isMeagre
    have hne : {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
        (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}.Nonempty :=
      ⟨#(range (fun x : ℝ => ({x} : Set ℝ))), range (fun x : ℝ => ({x} : Set ℝ)),
        fun _ ⟨x, hx⟩ => by rw [← hx]; exact hsing_meagre x, by ext x; simp, rfl⟩
    refine le_csInf hne ?_
    rintro κ ⟨ℱ, hℱm, hℱcov, rfl⟩
    by_contra hlt
    have hℱcnt : ℱ.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    have huniv : IsMeagre (univ : Set ℝ) := by
      have heq : (univ : Set ℝ) = ⋃ M ∈ ℱ, M := by rw [← sUnion_eq_biUnion, hℱcov]
      rw [heq]
      exact isMeagre_biUnion hℱcnt hℱm
    have hres : (∅ : Set ℝ) ∈ residual ℝ := by simpa [IsMeagre] using huniv
    exact (dense_of_mem_residual hres).nonempty.ne_empty rfl
  have hle_r : deltaHatCoarseCard ≤ ℵ₁ :=
    h3.trans ((min_le_right _ _).trans ((min_le_left _ _).trans
      (reapingNumber_eq_aleph_one_of_ch hCH).le))
  exact (hcov.trans_lt (h1.trans h2)).not_ge hle_r

/-! ### 6. Critical cardinality of `κ`-Fréchet–Urysohn `C_p(X)` under CH (TBE-OP-2163) -/

/-- Piecewise-linear tent function on `ℝ` equal to `1` at `c` and `0` outside `(c - δ, c + δ)`. -/
private def tent (c δ x : ℝ) : ℝ := max 0 (1 - |x - c| / δ)

private theorem continuous_tent (c δ : ℝ) : Continuous (tent c δ) :=
  continuous_const.max (continuous_const.sub ((continuous_id.sub continuous_const).abs.div_const δ))

private theorem tent_self (c δ : ℝ) : tent c δ c = 1 := by
  simp [tent]

private theorem tent_eq_zero_of_le (c : ℝ) {δ : ℝ} (hδ : 0 < δ) {x : ℝ} (h : δ ≤ |x - c|) :
    tent c δ x = 0 := by
  unfold tent
  rw [max_eq_left]
  have : 1 ≤ |x - c| / δ := (one_le_div hδ).mpr h
  linarith

/-- Open subset `U ⊆ C_p([0, 1])` witnessing failure of `κ`-Fréchet–Urysohn at `0`. -/
private def cpUnitOpen : Set (CpSpace (Set.Icc (0 : ℝ) 1)) :=
  let I : Type := Set.Icc (0 : ℝ) 1
  let zeroPt : I := ⟨0, by norm_num⟩
  ⋃ m : ℕ, {g : CpSpace I |
    (1 : ℝ) / (m + 2) < g.val zeroPt ∧ g.val zeroPt < (1 : ℝ) / (m + 1) ∧
    ∀ k < m + 1, ∃ x : I,
      (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x}

private theorem isOpen_cpUnitOpen : IsOpen cpUnitOpen := by
  let I : Type := Set.Icc (0 : ℝ) 1
  let zeroPt : I := ⟨0, by norm_num⟩
  refine isOpen_iUnion fun m => ?_
  have hev : ∀ x : I, Continuous (fun g : CpSpace I => g.val x) := fun x =>
    (continuous_apply x).comp continuous_subtypeVal
  have h1 : IsOpen {g : CpSpace I | (1 : ℝ) / (m + 2) < g.val zeroPt} :=
    isOpen_lt continuous_const (hev zeroPt)
  have h2 : IsOpen {g : CpSpace I | g.val zeroPt < (1 : ℝ) / (m + 1)} :=
    isOpen_lt (hev zeroPt) continuous_const
  have h3 : IsOpen {g : CpSpace I | ∀ k ∈ Finset.range (m + 1),
      ∃ x : I, (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x} := by
    rw [show {g : CpSpace I | ∀ k ∈ Finset.range (m + 1),
        ∃ x : I, (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x} =
        ⋂ k ∈ Finset.range (m + 1),
          ⋃ x ∈ {x : I | (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1)},
            {g : CpSpace I | 1 < g.val x} by ext g; simp [and_assoc]]
    refine isOpen_biInter_finset fun k _ => isOpen_biUnion fun x _ =>
      isOpen_lt continuous_const (hev x)
  have heq : {g : CpSpace I | (1 : ℝ) / (m + 2) < g.val zeroPt ∧
      g.val zeroPt < (1 : ℝ) / (m + 1) ∧
      ∀ k < m + 1, ∃ x : I,
        (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x} =
      {g : CpSpace I | (1 : ℝ) / (m + 2) < g.val zeroPt} ∩
      ({g : CpSpace I | g.val zeroPt < (1 : ℝ) / (m + 1)} ∩
        {g : CpSpace I | ∀ k ∈ Finset.range (m + 1),
          ∃ x : I, (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < g.val x}) := by
    ext g; simp
  rw [heq]
  exact h1.inter (h2.inter h3)

private theorem zero_mem_closure_cpUnitOpen :
    (⟨fun _ => 0, continuous_const⟩ : CpSpace (Set.Icc (0 : ℝ) 1)) ∈ closure cpUnitOpen := by
  classical
  let f0 : CpSpace (Set.Icc (0 : ℝ) 1) := ⟨fun _ => 0, continuous_const⟩
  change f0 ∈ closure cpUnitOpen
  let zeroPt : Set.Icc (0 : ℝ) 1 := ⟨0, by norm_num⟩
  rw [mem_closure_iff]
  intro V hVopen hf0V
  obtain ⟨W, hWopen, hWeq⟩ :=
    isOpen_induced_iff.mp (hVopen : @IsOpen {f : Set.Icc (0 : ℝ) 1 → ℝ // Continuous f}
      instTopologicalSpaceSubtype V)
  have hf0W : f0.val ∈ W := by
    have : f0 ∈ (Subtype.val ⁻¹' W : Set (CpSpace (Set.Icc (0 : ℝ) 1))) := by
      rw [hWeq]; exact hf0V
    exact this
  rw [isOpen_pi_iff] at hWopen
  obtain ⟨F, u, hu, hFW⟩ := hWopen f0.val hf0W
  have hε_exists : ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ F, Metric.ball (0 : ℝ) ε ⊆ u x := by
    have hpick : ∀ x ∈ F, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (0 : ℝ) ε ⊆ u x := fun x hx =>
      Metric.isOpen_iff.mp (hu x hx).1 0 (hu x hx).2
    choose r hrpos hrsub using hpick
    rcases F.eq_empty_or_nonempty with rfl | hFne
    · exact ⟨1, by norm_num, fun _ h => by simp at h⟩
    · let S := F.attach.image fun x => r x.val x.property
      have hSne : S.Nonempty := by
        obtain ⟨x, hx⟩ := hFne
        exact ⟨r x hx, Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩⟩
      refine ⟨S.min' hSne, ?_, fun x hx => ?_⟩
      · obtain ⟨⟨y, hy⟩, -, hymin⟩ := Finset.mem_image.mp (Finset.min'_mem S hSne)
        rw [← hymin]; exact hrpos y hy
      · exact (Metric.ball_subset_ball (Finset.min'_le S _
          (Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩))).trans (hrsub x hx)
  obtain ⟨ε, hεpos, hεsub⟩ := hε_exists
  obtain ⟨m, hm⟩ := exists_nat_gt (1 / ε)
  have hm1 : (1 : ℝ) / (m + 1) < ε := by
    have hmpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    rw [div_lt_iff₀ hmpos]
    have h1 : 1 < (m : ℝ) * ε := (div_lt_iff₀ hεpos).mp hm
    nlinarith
  have hpickx : ∀ k < m + 1, ∃ x : Set.Icc (0 : ℝ) 1,
      (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ x ∉ F ∧ x ≠ zeroPt := by
    intro k hk
    have hlt : (k : ℝ) / (m + 1) < ((k : ℝ) + 1) / (m + 1) := by
      apply div_lt_div_of_pos_right _ (by positivity)
      linarith
    have hinf : (Ioo ((k : ℝ) / (m + 1)) (((k : ℝ) + 1) / (m + 1))).Infinite :=
      Set.Ioo_infinite hlt
    have hbad : (insert (0 : ℝ) (F.image Subtype.val : Set ℝ)).Finite :=
      (Finset.finite_toSet _).insert 0
    obtain ⟨r, ⟨hr1, hr2⟩, hrbad⟩ := (hinf.sdiff hbad).nonempty
    have hr0 : 0 ≤ r := by
      have : (0 : ℝ) ≤ (k : ℝ) / (m + 1) := by positivity
      linarith
    have hrle1 : r ≤ 1 := by
      have hk1 : (k : ℝ) + 1 ≤ (m : ℝ) + 1 := by exact_mod_cast Nat.succ_le_of_lt hk
      have : ((k : ℝ) + 1) / (m + 1) ≤ 1 := (div_le_one (by positivity)).mpr hk1
      linarith
    refine ⟨⟨r, hr0, hrle1⟩, hr1, hr2,
      fun hF => hrbad (Or.inr (Finset.mem_image.mpr ⟨⟨r, hr0, hrle1⟩, hF, rfl⟩)),
      fun h0 => hrbad (Or.inl (congrArg Subtype.val h0))⟩
  choose x hx1 hx2 hxF hx0 using hpickx
  let nodes : Finset ℝ := insert (0 : ℝ)
    ((F.image Subtype.val) ∪ (Finset.range (m + 1)).attach.image fun k =>
      (x k.val (Finset.mem_range.mp k.property)).val)
  let diffs : Finset ℝ :=
    (nodes.product nodes).filter (fun p => p.1 ≠ p.2) |>.image fun p => |p.1 - p.2|
  let δ : ℝ := if h : diffs.Nonempty then diffs.min' h / 2 else 1 / 2
  have hδpos : 0 < δ := by
    dsimp only [δ]
    split_ifs with hne
    · obtain ⟨p, hp, hpmin⟩ := Finset.mem_image.mp (Finset.min'_mem diffs hne)
      rw [← hpmin]
      have hne_p : p.1 ≠ p.2 := (Finset.mem_filter.mp hp).2
      exact half_pos (abs_pos.mpr (sub_ne_zero.mpr hne_p))
    · norm_num
  have hδle : ∀ a ∈ nodes, ∀ b ∈ nodes, a ≠ b → δ ≤ |a - b| := by
    intro a ha b hb hab
    have hmem : |a - b| ∈ diffs := Finset.mem_image.mpr
      ⟨(a, b), Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨ha, hb⟩, hab⟩, rfl⟩
    have hne : diffs.Nonempty := ⟨|a - b|, hmem⟩
    dsimp only [δ]
    rw [dite_eq_left hne]
    have hmin : diffs.min' hne ≤ |a - b| := Finset.min'_le diffs _ hmem
    have hpos : 0 < diffs.min' hne := by
      obtain ⟨p, hp, hpmin⟩ := Finset.mem_image.mp (Finset.min'_mem diffs hne)
      rw [← hpmin]
      exact abs_pos.mpr (sub_ne_zero.mpr (Finset.mem_filter.mp hp).2)
    linarith
  let c0 : ℝ := ((1 : ℝ) / (m + 2) + (1 : ℝ) / (m + 1)) / 2
  let gfun : Set.Icc (0 : ℝ) 1 → ℝ := fun t =>
    c0 * tent 0 δ t.val +
      (Finset.range (m + 1)).attach.sum fun k =>
        2 * tent (x k.val (Finset.mem_range.mp k.property)).val δ t.val
  have hgcont : Continuous gfun := by
    refine (continuous_const.mul ((continuous_tent 0 δ).comp continuous_subtypeVal)).add ?_
    induction (Finset.range (m + 1)).attach using Finset.induction with
    | empty => simpa using continuous_const
    | @insert a s ha ih =>
      simp only [Finset.sum_insert ha]
      exact (continuous_const.mul ((continuous_tent _ δ).comp continuous_subtypeVal)).add ih
  let g : CpSpace (Set.Icc (0 : ℝ) 1) := ⟨gfun, hgcont⟩
  have hx_ne : ∀ {k l : ℕ} (hk : k < m + 1) (hl : l < m + 1), k ≠ l →
      (x k hk).val ≠ (x l hl).val := by
    intro k l hk hl hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : ((k : ℝ) + 1) / (m + 1) ≤ (l : ℝ) / (m + 1) :=
        div_le_div_of_nonneg_right (by exact_mod_cast Nat.succ_le_of_lt hlt) (by positivity)
      linarith [hx2 k hk, hx1 l hl]
    · have h1 : ((l : ℝ) + 1) / (m + 1) ≤ (k : ℝ) / (m + 1) :=
        div_le_div_of_nonneg_right (by exact_mod_cast Nat.succ_le_of_lt hgt) (by positivity)
      linarith [hx2 l hl, hx1 k hk]
  have hx_in_nodes : ∀ (k : ℕ) (hk : k < m + 1), (x k hk).val ∈ nodes := fun k hk =>
    Finset.mem_insert_of_mem (Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨⟨k, Finset.mem_range.mpr hk⟩, Finset.mem_attach _ _, rfl⟩))
  have hg_zero : g.val zeroPt = c0 := by
    change c0 * tent 0 δ 0 + _ = c0
    rw [tent_self 0 δ, mul_one]
    have hsum0 : ((Finset.range (m + 1)).attach.sum fun k =>
        2 * tent (x k.val (Finset.mem_range.mp k.property)).val δ 0) = 0 := by
      refine Finset.sum_eq_zero fun k _ => ?_
      have hne : (0 : ℝ) ≠ (x k.val (Finset.mem_range.mp k.property)).val :=
        fun h => hx0 k.val _ (Subtype.ext h.symm)
      rw [tent_eq_zero_of_le _ hδpos (hδle 0 (Finset.mem_insert_self _ _) _
        (hx_in_nodes _ _) hne), mul_zero]
    rw [hsum0, add_zero]
  have hg_xk : ∀ (k : ℕ) (hk : k < m + 1), g.val (x k hk) = 2 := by
    intro k hk
    change c0 * tent 0 δ (x k hk).val + _ = 2
    have hne0 : (x k hk).val ≠ 0 := fun h => hx0 k hk (Subtype.ext h)
    rw [tent_eq_zero_of_le 0 hδpos (hδle _ (hx_in_nodes k hk) 0
      (Finset.mem_insert_self _ _) hne0), mul_zero, zero_add]
    rw [Finset.sum_eq_single ⟨k, Finset.mem_range.mpr hk⟩]
    · rw [tent_self _ δ, mul_one]
    · intro j _ hjne
      have hjk : j.val ≠ k := fun h => hjne (Subtype.ext h)
      rw [tent_eq_zero_of_le _ hδpos (hδle _ (hx_in_nodes k hk) _
        (hx_in_nodes j.val _) (hx_ne hk _ hjk.symm)), mul_zero]
    · intro h; exact (h (Finset.mem_attach _ _)).elim
  refine ⟨g, ?_, ?_⟩
  · rw [← hWeq]
    refine hFW (fun t htF => hεsub t htF ?_)
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    by_cases ht0 : t = zeroPt
    · subst ht0
      rw [hg_zero]
      have hc0pos : 0 < c0 := by dsimp only [c0]; positivity
      rw [abs_of_pos hc0pos]
      have hlt : (1 : ℝ) / (m + 2) < (1 : ℝ) / (m + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      have : c0 < (1 : ℝ) / (m + 1) := by dsimp only [c0]; linarith
      linarith
    · have ht_nodes : t.val ∈ nodes :=
        Finset.mem_insert_of_mem (Finset.mem_union_left _
          (Finset.mem_image.mpr ⟨t, htF, rfl⟩))
      have hne0 : t.val ≠ 0 := fun h => ht0 (Subtype.ext h)
      have hgt0 : g.val t = 0 := by
        change c0 * tent 0 δ t.val + _ = 0
        rw [tent_eq_zero_of_le 0 hδpos (hδle _ ht_nodes 0 (Finset.mem_insert_self _ _) hne0),
          mul_zero, zero_add]
        refine Finset.sum_eq_zero fun k _ => ?_
        have hnet : t.val ≠ (x k.val (Finset.mem_range.mp k.property)).val :=
          fun h => hxF k.val _ (Subtype.ext h ▸ htF)
        rw [tent_eq_zero_of_le _ hδpos (hδle _ ht_nodes _ (hx_in_nodes _ _) hnet), mul_zero]
      rw [hgt0, abs_zero]
      exact hεpos
  · refine mem_iUnion.mpr ⟨m, ?_, ?_, fun k hk => ?_⟩
    · rw [hg_zero]
      have hlt : (1 : ℝ) / (m + 2) < (1 : ℝ) / (m + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      dsimp only [c0]; linarith
    · rw [hg_zero]
      have hlt : (1 : ℝ) / (m + 2) < (1 : ℝ) / (m + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      dsimp only [c0]; linarith
    · exact ⟨x k hk, hx1 k hk, hx2 k hk, by rw [hg_xk k hk]; norm_num⟩

/-- `C_p([0, 1])` is not `κ`-Fréchet–Urysohn: no sequence in `cpUnitOpen` converges pointwise
to `0`. -/
private theorem not_kappaFrechet_cp_unitInterval :
    ¬ ∀ (f : CpSpace (Set.Icc (0 : ℝ) 1)) (U : Set (CpSpace (Set.Icc (0 : ℝ) 1))),
      IsOpen U → f ∈ closure U \ U →
      ∃ s : ℕ → CpSpace (Set.Icc (0 : ℝ) 1), (∀ n, s n ∈ U) ∧ Tendsto s atTop (𝓝 f) := by
  classical
  intro hkf
  let I : Type := Set.Icc (0 : ℝ) 1
  let zeroPt : I := ⟨0, by norm_num⟩
  let f0 : CpSpace I := ⟨fun _ => 0, continuous_const⟩
  have hf0_notU : f0 ∉ cpUnitOpen := by
    intro hmem
    obtain ⟨m, hm⟩ := mem_iUnion.mp hmem
    have hpos : (0 : ℝ) < (1 : ℝ) / (m + 2) := by positivity
    have : (1 : ℝ) / (m + 2) < 0 := hm.1
    linarith
  obtain ⟨s, hsU, hslin⟩ :=
    hkf f0 cpUnitOpen isOpen_cpUnitOpen ⟨zero_mem_closure_cpUnitOpen, hf0_notU⟩
  have hpickm : ∀ n : ℕ, ∃ m : ℕ, (1 : ℝ) / (m + 2) < (s n).val zeroPt ∧
      (∀ k < m + 1, ∃ x : I,
        (k : ℝ) / (m + 1) < x.val ∧ x.val < ((k : ℝ) + 1) / (m + 1) ∧ 1 < (s n).val x) := by
    intro n
    obtain ⟨m, hm1, -, hm3⟩ := mem_iUnion.mp (hsU n)
    exact ⟨m, hm1, hm3⟩
  choose m hm1 hm3 using hpickm
  have hs0 : Tendsto (fun n => (s n).val zeroPt) atTop (𝓝 0) :=
    ((continuous_apply zeroPt).comp continuous_subtypeVal).continuousAt.tendsto.comp hslin
  have hWopen : ∀ N : ℕ, IsOpen (⋃ n ≥ N, {x : I | 1 < (s n).val x}) := fun N =>
    isOpen_iUnion fun n => isOpen_iUnion fun _ => isOpen_lt continuous_const (s n).property
  have hWdense : ∀ N : ℕ, Dense (⋃ n ≥ N, {x : I | 1 < (s n).val x}) := by
    intro N
    rw [dense_iff_inter_open]
    intro O hOopen hOne
    obtain ⟨y, hyO⟩ := hOne
    rw [isOpen_induced_iff] at hOopen
    obtain ⟨O', hO'open, hO'eq⟩ := hOopen
    have hyO' : y.val ∈ O' := by
      have : y ∈ (Subtype.val ⁻¹' O' : Set I) := by rw [hO'eq]; exact hyO
      exact this
    obtain ⟨r, hrpos, hrball⟩ := Metric.isOpen_iff.mp hO'open y.val hyO'
    let a : ℝ := max 0 (y.val - r / 2)
    let b : ℝ := min 1 (y.val + r / 2)
    have hab : a < b := by
      have h1 : (0 : ℝ) < 1 := by norm_num
      have h2 : y.val - r / 2 < 1 := by linarith [y.property.2]
      have h3 : (0 : ℝ) < y.val + r / 2 := by linarith [y.property.1]
      have h4 : y.val - r / 2 < y.val + r / 2 := by linarith
      exact max_lt (lt_min h1 h3) (lt_min h2 h4)
    have hsubO : ∀ z : I, a < z.val → z.val < b → z ∈ O := by
      intro z hza hzb
      rw [← hO'eq]
      apply hrball
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have h1 : y.val - r / 2 < z.val := (le_max_right _ _).trans_lt hza
      have h2 : z.val < y.val + r / 2 := hzb.trans_le (min_le_right _ _)
      constructor <;> linarith
    have hε' : (0 : ℝ) < (b - a) / 4 := by linarith
    obtain ⟨N', hN'⟩ := Metric.tendsto_atTop.mp hs0 ((b - a) / 4) hε'
    let n := max N N'
    have hsn_small : (s n).val zeroPt < (b - a) / 4 := by
      have hdist := hN' n (le_max_right N N')
      rw [Real.dist_eq, sub_zero] at hdist
      exact (le_abs_self _).trans_lt hdist
    have hstep_small : (1 : ℝ) / (m n + 2) < (b - a) / 4 := (hm1 n).trans hsn_small
    have hinv_small : (2 : ℝ) / (m n + 1) < b - a := by
      have hpos1 : (0 : ℝ) < (m n : ℝ) + 1 := by positivity
      have hpos2 : (0 : ℝ) < (m n : ℝ) + 2 := by positivity
      have h1 : 4 < (b - a) * ((m n : ℝ) + 2) := by
        rw [div_lt_div_iff₀ hpos2 (by norm_num)] at hstep_small; linarith
      rw [div_lt_iff₀ hpos1]
      have hba_le : b - a ≤ 1 := by
        have : 0 ≤ a := le_max_left _ _
        have : b ≤ 1 := min_le_left _ _
        linarith
      nlinarith
    let k : ℕ := Nat.floor (a * ((m n : ℝ) + 1)) + 1
    have ha0 : 0 ≤ a := le_max_left _ _
    have hk_lo : a < (k : ℝ) / (m n + 1) := by
      rw [lt_div_iff₀ (by positivity : (0 : ℝ) < (m n : ℝ) + 1)]
      have : a * ((m n : ℝ) + 1) < (Nat.floor (a * ((m n : ℝ) + 1)) : ℝ) + 1 :=
        Nat.lt_floor_add_one _
      simpa [k] using this
    have hk_hi : ((k : ℝ) + 1) / (m n + 1) < b := by
      have hfl : (Nat.floor (a * ((m n : ℝ) + 1)) : ℝ) ≤ a * ((m n : ℝ) + 1) :=
        Nat.floor_le (mul_nonneg ha0 (by positivity))
      have hk_le : (k : ℝ) + 1 ≤ a * ((m n : ℝ) + 1) + 2 := by
        have : (k : ℝ) = (Nat.floor (a * ((m n : ℝ) + 1)) : ℝ) + 1 := by simp [k]
        linarith
      rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (m n : ℝ) + 1)]
      rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (m n : ℝ) + 1)] at hinv_small
      linarith
    have hk_lt : k < m n + 1 := by
      have hb1 : b ≤ 1 := min_le_left _ _
      have h1 : ((k : ℝ) + 1) / (m n + 1) < 1 := hk_hi.trans_le hb1
      rw [div_lt_one (by positivity : (0 : ℝ) < (m n : ℝ) + 1)] at h1
      exact_mod_cast (show (k : ℝ) < (m n : ℝ) + 1 by linarith)
    obtain ⟨z, hz1, hz2, hgz⟩ := hm3 n k hk_lt
    exact ⟨z, hsubO z (hk_lo.trans hz1) (hz2.trans hk_hi),
      mem_iUnion₂.mpr ⟨n, le_max_left N N', hgz⟩⟩
  have hBaire : Dense (⋂ N : ℕ, ⋃ n ≥ N, {x : I | 1 < (s n).val x}) :=
    dense_iInter_of_isOpen_nat hWopen hWdense
  obtain ⟨z, hz⟩ := hBaire.nonempty
  have hsz : Tendsto (fun n => (s n).val z) atTop (𝓝 0) :=
    ((continuous_apply z).comp continuous_subtypeVal).continuousAt.tendsto.comp hslin
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hsz 1 (by norm_num)
  obtain ⟨n, hnN, hgn⟩ := mem_iUnion₂.mp (mem_iInter.mp hz N)
  have hdist := hN n hnN
  rw [Real.dist_eq, sub_zero] at hdist
  have : (s n).val z < 1 := (le_abs_self _).trans_lt hdist
  have hgn' : 1 < (s n).val z := hgn
  linarith

/-- Under CH (`𝔠 = ℵ₁`), `TsabanCpKappaFrechetCriticalCardinality` holds (`TBE-OP-2163`). -/
theorem tsabanCpKappaFrechetCriticalCardinality_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    TsabanCpKappaFrechetCriticalCardinality := by
  classical
  have hb_eq : OpenProblems.boundingNumber = ℵ₁ := by
    have hall_mem : #(univ : Set (ℕ → ℕ)) ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
        ∀ g : ℕ → ℕ, ∃ f ∈ F, ¬ EventuallyLeNat f g} :=
      ⟨univ, rfl, fun g => ⟨fun n => g n + 1, mem_univ _, fun ⟨N, hN⟩ => by
        have h : g N + 1 ≤ g N := hN N le_rfl; omega⟩⟩
    have hall_card : #(univ : Set (ℕ → ℕ)) = ℵ₁ := by
      rw [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id,
        Cardinal.aleph0_power_aleph0, hCH]
    refine le_antisymm ((csInf_le' hall_mem).trans hall_card.le) (le_csInf ⟨_, hall_mem⟩ ?_)
    rintro κ ⟨F, rfl, hF⟩
    by_contra hlt
    have hFcnt : F.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    rcases F.eq_empty_or_nonempty with rfl | hFne
    · obtain ⟨_, hmem, _⟩ := hF (fun _ => 0); exact hmem
    · have : Countable F := hFcnt.to_subtype
      have : Nonempty F := hFne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => (Finset.range (n + 1)).sum fun k => (e k).val n
      obtain ⟨f, hfF, hnot⟩ := hF g
      obtain ⟨k, hk⟩ := he ⟨f, hfF⟩
      refine hnot ⟨k, fun n hkn => ?_⟩
      have hfeq : (e k).val n = f n := congrFun (congrArg Subtype.val hk) n
      rw [← hfeq]
      exact Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hkn))
  rw [TsabanCpKappaFrechetCriticalCardinality, hb_eq]
  have hmem : (ℵ₁ : Cardinal.{0}) ∈ {κ : Cardinal.{0} | ∃ X : Set ℝ, #X = κ ∧
      ¬ ∀ (f : CpSpace X) (U : Set (CpSpace X)),
        IsOpen U → f ∈ closure U \ U →
        ∃ s : ℕ → CpSpace X, (∀ n, s n ∈ U) ∧ Tendsto s atTop (𝓝 f)} :=
    ⟨Set.Icc (0 : ℝ) 1, by rw [Cardinal.mk_Icc_real (by norm_num), hCH],
      not_kappaFrechet_cp_unitInterval⟩
  refine le_antisymm (csInf_le' hmem) (le_csInf ⟨_, hmem⟩ ?_)
  rintro κ ⟨X, rfl, hnotkf⟩
  by_contra hlt
  have : Countable X :=
    (Cardinal.le_aleph0_iff_set_countable.mp
      (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))).to_subtype
  have hfc_pi : FirstCountableTopology (X → ℝ) := inferInstance
  have hfc : FirstCountableTopology (CpSpace X) :=
    ⟨fun f => by
      let val : CpSpace X → X → ℝ := Subtype.val
      have : 𝓝 f = Filter.comap val (𝓝 (val f)) :=
        @nhds_induced (X → ℝ) (CpSpace X) _ val f
      rw [this]
      obtain ⟨s, hs, hgen⟩ := (hfc_pi.nhds_generated_countable (val f)).out
      refine ⟨(fun t => val ⁻¹' t) '' s, hs.image _, ?_⟩
      rw [hgen]
      refine le_antisymm (Filter.le_generate_iff.mpr ?_) ?_
      · rintro _ ⟨t, ht, rfl⟩
        exact Filter.mem_comap.mpr ⟨t, Filter.mem_generate_of_mem ht, Subset.rfl⟩
      · exact Filter.map_le_iff_le_comap.mp (Filter.le_generate_iff.mpr fun t ht =>
          Filter.mem_map.mpr (Filter.mem_generate_of_mem ⟨t, ht, rfl⟩))⟩
  have hfu : FrechetUrysohnSpace (CpSpace X) := inferInstance
  refine hnotkf fun f U _ hf => ?_
  exact hfu.closure_subset_seqClosure U hf.1

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave6A
