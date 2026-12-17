/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.OpenProblems.Resolved.Helpers.GammaSets
public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.TbeOp1003

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SelectionAndRealsPart02`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2175.lean
section _Consolidated_001

/-!
# TBE-OP-2175: real-valued convergence cardinal equals the tower number `𝔱`

TBE-OP-2175 (`RealConvergenceNumberEqualsTowerNumber`, Blass 2003, Sec. 3, p. 13) asks whether
the least cardinality `realConvNumber` of a family of bounded real sequences `ℕ → ℝ` admitting no
common strictly increasing subsequence along which every member converges equals the tower number
`𝔱`.

This file packages a `SplitByConsistentHypotheses` certificate showing that the equality depends on
set theory:

* **ZFC identification (`realConvNumber_eq_splittingNumber`):** `realConvNumber = 𝔰` (the splitting
  number). Indicator functions of a splitting family give `realConvNumber ≤ 𝔰`; conversely, for any
  family `ℱ` of bounded real sequences with `#ℱ < 𝔰`, the family of rational threshold sets
  `{ {n | f n < q} | f ∈ ℱ, q ∈ ℚ }` has size `< 𝔰` and hence admits an unsplit infinite set
  `A ⊆ ℕ`, along whose increasing enumeration every `f ∈ ℱ` converges to
  `sSup {x | ∀ᶠ k, x ≤ f (s k)}`.
* **ZFC cardinal bound (`two_pow_aleph_one_eq_continuum_of_aleph_one_lt_towerNumber`):**
  Rothberger / van Douwen's tree theorem `ℵ₁ < 𝔱 → 2^{ℵ₁} = 𝔠`, proved by building a binary tree
  of infinite subsets of `ℕ` of height `ω₁` whose limit branches admit infinite pseudo-intersections
  because every initial segment has cardinality at most `ℵ₁ < 𝔱`.
* **Positive under `CH` (`of_ch`, Model 1 `L`):** `ℵ₁ ≤ 𝔰 ≤ 𝔠 = ℵ₁` and `ℵ₁ ≤ 𝔱 ≤ 𝔠 = ℵ₁`, so
  `realConvNumber = 𝔰 = ℵ₁ = 𝔱`.
* **Negative under `𝔰 ≠ ℵ₁ ∧ 2^{ℵ₁} ≠ 𝔠` (`not_of_splittingNeAleph1_and_not_powerAleph1`,
  Model 7b):** `2^{ℵ₁} ≠ 𝔠` forces `𝔱 = ℵ₁`, while `realConvNumber = 𝔰 ≠ ℵ₁`.
* Both hypotheses are certified consistent with ZFC as first-order sentences faithful at the
  ambient universe `ZFSet.{0}` (`split`).

As for every `SplitByConsistentHypotheses` bundle, this certifies Lean-level implications from two
ZFC-consistent hypotheses; it is not a proof that a set-theoretic sentence expressing the statement
is independent of ZFC (see `TopologyByExample.Forcing.Bridge.Basic`).

## Main results

* `realConvNumber_eq_splittingNumber`: `realConvNumber = splittingNumber` in ZFC.
* `two_pow_aleph_one_eq_continuum_of_aleph_one_lt_towerNumber`: `ℵ₁ < 𝔱 → 2^{ℵ₁} = 𝔠` in ZFC.
* `of_ch`: `𝔠 = ℵ₁ → RealConvergenceNumberEqualsTowerNumber`.
* `not_of_splittingNeAleph1_and_not_powerAleph1`:
  `¬ splittingNumber = ℵ₁ ∧ ¬ 2^{ℵ₁} = 𝔠 → ¬ RealConvergenceNumberEqualsTowerNumber`.
* `split`: `SplitByConsistentHypotheses RealConvergenceNumberEqualsTowerNumber`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2175

open Cardinal Filter Ordinal Set Topology
open scoped TopologyByExample
open TopologyByExample.Forcing
open TopologyByExample.OpenProblems.SelectionAndReals

/-! ### Part 1: ZFC identification `realConvNumber = 𝔰` -/

/-- The defining set of cardinalities for `realConvNumber` in `TBE-OP-2175`. -/
def realConvSet : Set Cardinal.{0} :=
  {κ : Cardinal.{0} | ∃ ℱ : Set (ℕ → ℝ),
    (∀ f ∈ ℱ, ∃ M : ℝ, ∀ n, |f n| ≤ M) ∧
    (¬ ∃ s : ℕ → ℕ, StrictMono s ∧ ∀ f ∈ ℱ, ∃ L : ℝ, Tendsto (f ∘ s) atTop (𝓝 L)) ∧
    #ℱ = κ}

/-- The indicator family of a splitting family witnesses `realConvNumber ≤ 𝔰`. -/
private theorem realConvSet_le_splittingNumber :
    ∃ κ ∈ realConvSet, κ ≤ CardinalCharacteristics.splittingNumber := by
  classical
  obtain ⟨𝒮, h𝒮, h𝒮card⟩ := CardinalCharacteristics.splittingNumber_exists_witness
  let ind : Set ℕ → (ℕ → ℝ) := fun S n => if n ∈ S then 1 else 0
  let ℱ : Set (ℕ → ℝ) := ind '' 𝒮
  refine ⟨#ℱ, ⟨ℱ, ?_, ?_, rfl⟩, (Cardinal.mk_image_le (f := ind)).trans_eq h𝒮card⟩
  · rintro _ ⟨S, -, rfl⟩
    refine ⟨1, fun n => ?_⟩
    dsimp only [ind]
    split_ifs <;> norm_num
  · rintro ⟨s, hsMono, hsConv⟩
    have hAinf : (Set.range s).Infinite := Set.infinite_range_of_injective hsMono.injective
    obtain ⟨S, hS, hSinter, hSsdiff⟩ := h𝒮.2 (Set.range s) hAinf
    obtain ⟨L, hL⟩ := hsConv (ind S) ⟨S, hS, rfl⟩
    rw [Metric.tendsto_atTop] at hL
    obtain ⟨N, hN⟩ := hL (1 / 2) (by norm_num)
    have hfin : (s '' Set.Iio N).Finite := (Set.finite_lt_nat N).image s
    obtain ⟨x₁, ⟨⟨k₁, rfl⟩, hk₁S⟩, hk₁not⟩ := (hSinter.sdiff hfin).nonempty
    obtain ⟨x₂, ⟨⟨k₂, rfl⟩, hk₂S⟩, hk₂not⟩ := (hSsdiff.sdiff hfin).nonempty
    have hk₁N : N ≤ k₁ := by
      by_contra hlt
      exact hk₁not ⟨k₁, lt_of_not_ge hlt, rfl⟩
    have hk₂N : N ≤ k₂ := by
      by_contra hlt
      exact hk₂not ⟨k₂, lt_of_not_ge hlt, rfl⟩
    have h1 : |(1 : ℝ) - L| < 1 / 2 := by
      have := hN k₁ hk₁N
      simpa only [Function.comp_apply, ind, hk₁S, ↓reduceIte, Real.dist_eq] using this
    have h0 : |(0 : ℝ) - L| < 1 / 2 := by
      have := hN k₂ hk₂N
      simpa only [Function.comp_apply, ind, hk₂S, ↓reduceIte, Real.dist_eq] using this
    have htri : |(1 : ℝ) - 0| ≤ |1 - L| + |0 - L| := by
      have heq : (1 : ℝ) - 0 = (1 - L) - (0 - L) := by ring
      rw [heq]
      exact abs_sub _ _
    linarith [show |(1 : ℝ) - 0| = 1 by norm_num]

/-- A bounded real sequence whose rational threshold sets do not split `A` converges along the
increasing enumeration of `A`. -/
private theorem tendsto_of_unsplit_rational_cuts {f : ℕ → ℝ} {M : ℝ} (hM : ∀ n, |f n| ≤ M)
    {A : Set ℕ} (hA : A.Infinite)
    (hunsplit : ∀ q : ℚ, ¬ CardinalCharacteristics.Splits {n : ℕ | f n < (q : ℝ)} A) :
    ∃ L : ℝ, Tendsto (f ∘ Nat.nth (· ∈ A)) atTop (𝓝 L) := by
  let s : ℕ → ℕ := Nat.nth (· ∈ A)
  have hsMono : StrictMono s := Nat.nth_strictMono hA
  have hsMem : ∀ k, s k ∈ A := Nat.nth_mem_of_infinite hA
  have hcut : ∀ q : ℚ,
      (∀ᶠ k in atTop, (q : ℝ) ≤ f (s k)) ∨ (∀ᶠ k in atTop, f (s k) < (q : ℝ)) := by
    intro q
    have hnot := hunsplit q
    unfold CardinalCharacteristics.Splits at hnot
    rw [not_and_or, Set.not_infinite, Set.not_infinite] at hnot
    rcases hnot with hfin | hfin
    · left
      have hpre : (s ⁻¹' (A ∩ {n : ℕ | f n < (q : ℝ)})).Finite :=
        hfin.preimage hsMono.injective.injOn
      rcases hpre.bddAbove with ⟨N, hN⟩
      rw [Filter.eventually_atTop]
      refine ⟨N + 1, fun k hk => ?_⟩
      by_contra hlt
      have hkmem : k ∈ s ⁻¹' (A ∩ {n : ℕ | f n < (q : ℝ)}) := ⟨hsMem k, not_le.mp hlt⟩
      exact (Nat.lt_succ_iff.mpr (hN hkmem)).not_ge hk
    · right
      have hpre : (s ⁻¹' (A \ {n : ℕ | f n < (q : ℝ)})).Finite :=
        hfin.preimage hsMono.injective.injOn
      rcases hpre.bddAbove with ⟨N, hN⟩
      rw [Filter.eventually_atTop]
      refine ⟨N + 1, fun k hk => ?_⟩
      by_contra hge
      have hkmem : k ∈ s ⁻¹' (A \ {n : ℕ | f n < (q : ℝ)}) := ⟨hsMem k, hge⟩
      exact (Nat.lt_succ_iff.mpr (hN hkmem)).not_ge hk
  let D : Set ℝ := {x : ℝ | ∀ᶠ k in atTop, x ≤ f (s k)}
  have hDne : D.Nonempty := by
    refine ⟨-M, Filter.Eventually.of_forall fun k => ?_⟩
    exact neg_le_of_abs_le (hM (s k))
  have hDbdd : BddAbove D := by
    refine ⟨M, fun x hx => ?_⟩
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hx
    exact (hN N le_rfl).trans (le_of_abs_le (hM (s N)))
  refine ⟨sSup D, ?_⟩
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨x, hxD, hxGt⟩ := exists_lt_of_lt_csSup hDne (sub_lt_self (sSup D) hε)
  obtain ⟨q, hqGt, hqLt⟩ := exists_rat_btwn (lt_add_of_pos_right (sSup D) hε)
  have hqNotD : (q : ℝ) ∉ D := fun hqD => hqGt.not_ge (le_csSup hDbdd hqD)
  have hqEv : ∀ᶠ k in atTop, f (s k) < (q : ℝ) := (hcut q).resolve_left hqNotD
  obtain ⟨N₁, hN₁⟩ := Filter.eventually_atTop.mp hxD
  obtain ⟨N₂, hN₂⟩ := Filter.eventually_atTop.mp hqEv
  refine ⟨max N₁ N₂, fun k hk => ?_⟩
  rw [Function.comp_apply, Real.dist_eq, abs_lt]
  have hlow : sSup D - ε < f (s k) := hxGt.trans_le (hN₁ k (le_of_max_le_left hk))
  have hhigh : f (s k) < sSup D + ε := (hN₂ k (le_of_max_le_right hk)).trans hqLt
  constructor <;> linarith

/-- **ZFC theorem:** the real-valued convergence cardinal equals the splitting number `𝔰`. -/
theorem realConvNumber_eq_splittingNumber :
    sInf realConvSet = CardinalCharacteristics.splittingNumber := by
  obtain ⟨κ₀, hκ₀mem, hκ₀le⟩ := realConvSet_le_splittingNumber
  refine le_antisymm ((csInf_le' hκ₀mem).trans hκ₀le) ?_
  refine le_csInf ⟨κ₀, hκ₀mem⟩ ?_
  rintro κ ⟨ℱ, hℱbdd, hℱno, rfl⟩
  by_contra hlt
  push Not at hlt
  let 𝒮 : Set (Set ℕ) :=
    Set.range (fun p : ℱ × ℚ => {n : ℕ | p.1.val n < (p.2 : ℝ)})
  have h𝒮lt : #𝒮 < CardinalCharacteristics.splittingNumber := by
    have hcard : #𝒮 ≤ #ℱ * (ℵ₀ : Cardinal.{0}) := by
      refine (Cardinal.mk_range_le
        (f := fun p : ℱ × ℚ => {n : ℕ | p.1.val n < (p.2 : ℝ)})).trans ?_
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      exact mul_le_mul_right (Cardinal.mk_le_aleph0 (α := ℚ)) #ℱ
    exact hcard.trans_lt
      (Cardinal.mul_lt_of_lt CardinalCharacteristics.aleph0_lt_splittingNumber.le hlt
        CardinalCharacteristics.aleph0_lt_splittingNumber)
  obtain ⟨A, hAinf, hAunsplit⟩ := CardinalCharacteristics.exists_unsplit_of_cardinal_lt h𝒮lt
  apply hℱno
  refine ⟨Nat.nth (· ∈ A), Nat.nth_strictMono hAinf, fun f hf => ?_⟩
  obtain ⟨M, hM⟩ := hℱbdd f hf
  refine tendsto_of_unsplit_rational_cuts hM hAinf fun q hs => ?_
  rcases hAunsplit _ ⟨(⟨f, hf⟩, q), rfl⟩ with hsub | hcompl
  · exact hs.2 hsub
  · have hfin : (A ∩ {n : ℕ | f n < (q : ℝ)}).Finite := by
      rw [almostSubset_iff, Set.sdiff_compl] at hcompl
      exact hcompl
    exact hs.1 hfin

/-! ### Part 2: ZFC tree theorem `ℵ₁ < 𝔱 → 2^{ℵ₁} = 𝔠` -/

/-- The well-ordered index type `ω₁ + 1`, realised as `WithTop (Ordinal.omega 1).ToType`. -/
private abbrev OmegaOnePlus : Type := WithTop (Ordinal.omega 1).ToType

/-- Every strict initial segment of `ω₁ + 1` has cardinality at most `ℵ₁`. -/
private theorem mk_Iio_omegaOnePlus_le (α : OmegaOnePlus) :
    #(Set.Iio α) ≤ (Cardinal.aleph 1 : Cardinal.{0}) := by
  have hsub : Set.Iio α ⊆ Set.Iio (⊤ : OmegaOnePlus) := fun _ hx =>
    Set.mem_Iio.mpr (lt_of_lt_of_le (Set.mem_Iio.mp hx) le_top)
  have htop : #(Set.Iio (⊤ : OmegaOnePlus)) = (Cardinal.aleph 1 : Cardinal.{0}) := by
    have heq : Set.Iio (⊤ : OmegaOnePlus) ≃ (Ordinal.omega 1).ToType :=
      { toFun := fun x => WithTop.untop x.val (ne_of_lt (Set.mem_Iio.mp x.property))
        invFun := fun a => ⟨(a : OmegaOnePlus), Set.mem_Iio.mpr (WithTop.coe_lt_top a)⟩
        left_inv := fun x => Subtype.ext (WithTop.coe_untop _ _)
        right_inv := fun _ => rfl }
    rw [Cardinal.mk_congr heq, mk_toType, Ordinal.card_omega]
  exact (Cardinal.mk_le_mk_of_subset hsub).trans_eq htop

/-- The top element `⊤` of `ω₁ + 1` has strict initial segment of size `ℵ₁`, and every smaller
element has an immediate successor strictly below `⊤`. -/
private theorem exists_top_omegaOnePlus :
    ∃ t : OmegaOnePlus,
      (∀ α : OmegaOnePlus, α ≤ t) ∧
      (∀ α : OmegaOnePlus, α < t → ∃ β : OmegaOnePlus, α < β ∧ β < t ∧ ∀ γ < β, γ ≤ α) ∧
      #(Set.Iio t) = (Cardinal.aleph 1 : Cardinal.{0}) := by
  refine ⟨⊤, fun _ => le_top, ?_, ?_⟩
  · intro α hαt
    induction α using WithTop.recTopCoe with
    | top => exact (lt_irrefl _ hαt).elim
    | coe a =>
      have hex : {b : (Ordinal.omega 1).ToType | a < b}.Nonempty := by
        have hnoMax : NoMaxOrder (Ordinal.omega 1).ToType :=
          (Cardinal.ord_aleph 1 ▸ Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)) |> fun h =>
            ⟨fun x => by
              have hlt : Ordinal.typein (· < · : (Ordinal.omega 1).ToType → _ → Prop) x <
                  Ordinal.omega 1 := by
                simpa [Ordinal.type_toType] using
                  Ordinal.typein_lt_type (· < · : (Ordinal.omega 1).ToType → _ → Prop) x
              have hs : Order.succ
                  (Ordinal.typein (· < · : (Ordinal.omega 1).ToType → _ → Prop) x) <
                  Ordinal.omega 1 := h.succ_lt hlt
              let y : (Ordinal.omega 1).ToType :=
                Ordinal.enum (· < · : (Ordinal.omega 1).ToType → _ → Prop)
                  ⟨_, by simpa [Ordinal.type_toType] using hs⟩
              refine ⟨y, ?_⟩
              rw [← Ordinal.typein_lt_typein (· < · : (Ordinal.omega 1).ToType → _ → Prop)]
              have hy : Ordinal.typein (· < · : (Ordinal.omega 1).ToType → _ → Prop) y =
                  Order.succ (Ordinal.typein (· < · : (Ordinal.omega 1).ToType → _ → Prop) x) := by
                simp only [y]
                exact Ordinal.typein_enum _ _
              rw [hy]
              exact Order.lt_succ _⟩
        exact exists_gt a
      let b : (Ordinal.omega 1).ToType := wellFounded_lt.min _ hex
      have hab : a < b := wellFounded_lt.min_mem _ hex
      refine ⟨(b : OmegaOnePlus), WithTop.coe_lt_coe.mpr hab, WithTop.coe_lt_top b, ?_⟩
      intro γ hγb
      induction γ using WithTop.recTopCoe with
      | top => exact (not_lt_of_ge (le_top : (b : OmegaOnePlus) ≤ ⊤) hγb).elim
      | coe c =>
        have hcb : c < b := WithTop.coe_lt_coe.mp hγb
        have hca : c ≤ a := le_of_not_gt fun hac => wellFounded_lt.not_lt_min _ hac hcb
        exact WithTop.coe_le_coe.mpr hca
  · have heq : Set.Iio (⊤ : OmegaOnePlus) ≃ (Ordinal.omega 1).ToType :=
      { toFun := fun x => WithTop.untop x.val (ne_of_lt (Set.mem_Iio.mp x.property))
        invFun := fun a => ⟨(a : OmegaOnePlus), Set.mem_Iio.mpr (WithTop.coe_lt_top a)⟩
        left_inv := fun x => Subtype.ext (WithTop.coe_untop _ _)
        right_inv := fun _ => rfl }
    rw [Cardinal.mk_congr heq, mk_toType, Ordinal.card_omega]

/-- Helper: restrict a branch label `s : Iio α → Bool` to an earlier level `β < α`. -/
private def restrictBranch {α β : OmegaOnePlus} (hβα : β < α) (s : Set.Iio α → Bool) :
    Set.Iio β → Bool :=
  fun γ => s ⟨γ.val, γ.property.trans hβα⟩

/-- **Rothberger / van Douwen tree theorem in ZFC:** if `ℵ₁ < 𝔱`, then `2^{ℵ₁} = 𝔠`. -/
theorem two_pow_aleph_one_eq_continuum_of_aleph_one_lt_towerNumber
    (h : (Cardinal.aleph 1 : Cardinal.{0}) < TopologyByExample.towerNumber) :
    (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0} := by
  classical
  have hge : Cardinal.continuum.{0} ≤ (2 : Cardinal.{0}) ^ Cardinal.aleph 1 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) (Cardinal.aleph0_le_aleph 1)
  refine le_antisymm ?_ hge
  -- Any strictly almost-decreasing family on `Iio α` has an infinite pseudo-intersection since
  -- `#(Iio α) ≤ ℵ₁ < 𝔱`.
  have hexPI : ∀ (α : OmegaOnePlus) (F : Set.Iio α → Set ℕ),
      (∀ i, (F i).Infinite) →
      (∀ i j, i ≤ j → F j ⊆* F i) →
      (∀ i j, i < j → (F i \ F j).Infinite) →
      ∃ A : Set ℕ, A.Infinite ∧ ∀ i : Set.Iio α, A ⊆* F i := by
    intro α F hinf hle hlt
    by_contra hno
    push Not at hno
    have hTow : IsTower F := ⟨hinf, fun _ _ hij => hle _ _ hij, fun _ _ hij => hlt _ _ hij, hno⟩
    exact (h.trans_le (towerNumber_le_mk hTow)).not_ge (mk_Iio_omegaOnePlus_le α)
  -- Construct a binary tree of infinite subsets of `ℕ` of height `ω₁ + 1`.
  let treeStep : ∀ α : OmegaOnePlus, (∀ β < α, (Set.Iio β → Bool) → Set ℕ) →
      (Set.Iio α → Bool) → Set ℕ := fun α rec s =>
      if hpred : ∃ β : OmegaOnePlus, β < α ∧ ∀ γ < α, γ ≤ β then
        let β := Classical.choose hpred
        have hβα : β < α := (Classical.choose_spec hpred).1
        let P := rec β hβα (restrictBranch hβα s)
        if hP : P.Infinite then
          let L := Classical.choose (exists_infinite_subset_infinite_sdiff hP)
          if s ⟨β, hβα⟩ then L else P \ L
        else Set.univ
      else if hne : ∃ β : OmegaOnePlus, β < α then
        let F : Set.Iio α → Set ℕ := fun i => rec i.val i.property (restrictBranch i.property s)
        if hF : (∀ i, (F i).Infinite) ∧ (∀ i j, i ≤ j → F j ⊆* F i) ∧
            (∀ i j, i < j → (F i \ F j).Infinite) then
          Classical.choose (hexPI α F hF.1 hF.2.1 hF.2.2)
        else Set.univ
      else Set.univ
  let tree : ∀ α : OmegaOnePlus, (Set.Iio α → Bool) → Set ℕ :=
    WellFounded.fix wellFounded_lt treeStep
  have htree_eq : ∀ α s, tree α s = treeStep α (fun β _ => tree β) s := fun α s =>
    congrFun (WellFounded.fix_eq wellFounded_lt treeStep α) s
  -- Inductive properties of the tree: every node is infinite and strictly almost-below ancestors.
  have hinv : ∀ α : OmegaOnePlus, ∀ s : Set.Iio α → Bool,
      (tree α s).Infinite ∧
      (∀ (β : OmegaOnePlus) (hβα : β < α),
        tree α s ⊆* tree β (restrictBranch hβα s) ∧
        (tree β (restrictBranch hβα s) \ tree α s).Infinite) := by
    intro α
    refine WellFoundedLT.induction (motive := fun α => ∀ s : Set.Iio α → Bool,
      (tree α s).Infinite ∧
      (∀ (β : OmegaOnePlus) (hβα : β < α),
        tree α s ⊆* tree β (restrictBranch hβα s) ∧
        (tree β (restrictBranch hβα s) \ tree α s).Infinite)) α fun α ih s => ?_
    rw [htree_eq α s]
    dsimp only [treeStep]
    by_cases hpred : ∃ β : OmegaOnePlus, β < α ∧ ∀ γ < α, γ ≤ β
    · simp only [hpred, ↓reduceDIte]
      set β := Classical.choose hpred
      have hβα : β < α := (Classical.choose_spec hpred).1
      have hmax : ∀ γ < α, γ ≤ β := (Classical.choose_spec hpred).2
      have hPinf : (tree β (restrictBranch hβα s)).Infinite := (ih β hβα _).1
      rw [dite_eq_left_of_eq_true (eq_true hPinf)]
      set L := Classical.choose (exists_infinite_subset_infinite_sdiff hPinf)
      have hLspec : L ⊆ tree β (restrictBranch hβα s) ∧ L.Infinite ∧
          (tree β (restrictBranch hβα s) \ L).Infinite :=
        Classical.choose_spec (exists_infinite_subset_infinite_sdiff hPinf)
      have hsub : (if s ⟨β, hβα⟩ then L else tree β (restrictBranch hβα s) \ L) ⊆
          tree β (restrictBranch hβα s) := by
        split_ifs
        · exact hLspec.1
        · exact Set.sdiff_subset
      have hinf : (if s ⟨β, hβα⟩ then L else tree β (restrictBranch hβα s) \ L).Infinite := by
        split_ifs
        · exact hLspec.2.1
        · exact hLspec.2.2
      have hsdiffβ : (tree β (restrictBranch hβα s) \
          (if s ⟨β, hβα⟩ then L else tree β (restrictBranch hβα s) \ L)).Infinite := by
        split_ifs
        · exact hLspec.2.2
        · refine hLspec.2.1.mono fun n hn => ⟨hLspec.1 hn, fun h => h.2 hn⟩
      refine ⟨hinf, fun γ hγα => ?_⟩
      rcases (hmax γ hγα).eq_or_lt with rfl | hγβ
      · exact ⟨almostSubset_of_subset hsub, hsdiffβ⟩
      · have hihγ := (ih β hβα (restrictBranch hβα s)).2 γ hγβ
        have hres : restrictBranch hγβ (restrictBranch hβα s) = restrictBranch hγα s := rfl
        rw [hres] at hihγ
        refine ⟨(almostSubset_of_subset hsub).trans hihγ.1, ?_⟩
        exact hihγ.2.mono (Set.sdiff_subset_sdiff_right hsub)
    · simp only [hpred, ↓reduceDIte]
      by_cases hne : ∃ β : OmegaOnePlus, β < α
      · simp only [hne, ↓reduceDIte]
        let F : Set.Iio α → Set ℕ := fun i => tree i.val (restrictBranch i.property s)
        have hF : (∀ i, (F i).Infinite) ∧ (∀ i j, i ≤ j → F j ⊆* F i) ∧
            (∀ i j, i < j → (F i \ F j).Infinite) := by
          refine ⟨fun i => (ih i.val i.property _).1, fun i j hij => ?_, fun i j hij => ?_⟩
          · rcases hij.eq_or_lt with rfl | hlt
            · exact AlmostSubset.refl _
            · exact ((ih j.val j.property (restrictBranch j.property s)).2 i.val hlt).1
          · exact ((ih j.val j.property (restrictBranch j.property s)).2 i.val hij).2
        rw [dite_eq_left_of_eq_true (eq_true hF)]
        set A := Classical.choose (hexPI α F hF.1 hF.2.1 hF.2.2)
        have hAspec : A.Infinite ∧ ∀ i : Set.Iio α, A ⊆* F i :=
          Classical.choose_spec (hexPI α F hF.1 hF.2.1 hF.2.2)
        refine ⟨hAspec.1, fun β hβα => ⟨hAspec.2 ⟨β, hβα⟩, ?_⟩⟩
        have hlim : ∃ γ : OmegaOnePlus, β < γ ∧ γ < α := by
          by_contra hno
          push Not at hno
          exact hpred ⟨β, hβα, fun γ hγα => not_lt.mp (fun hlt => (hno γ hlt).not_gt hγα)⟩
        obtain ⟨γ, hβγ, hγα⟩ := hlim
        have hAγ : (A \ F ⟨γ, hγα⟩).Finite := hAspec.2 ⟨γ, hγα⟩
        have hβγ_inf : (F ⟨β, hβα⟩ \ F ⟨γ, hγα⟩).Infinite := hF.2.2 ⟨β, hβα⟩ ⟨γ, hγα⟩ hβγ
        by_contra hfin
        rw [Set.not_infinite] at hfin
        refine hβγ_inf ((hfin.union hAγ).subset ?_)
        rintro n ⟨hnβ, hnγ⟩
        by_cases hnA : n ∈ A
        · exact Or.inr ⟨hnA, hnγ⟩
        · exact Or.inl ⟨hnβ, hnA⟩
      · simp only [hne, ↓reduceDIte]
        refine ⟨Set.infinite_univ, fun β hβα => (hne ⟨β, hβα⟩).elim⟩
  -- Evaluate at the top index `t` of `ω₁ + 1` to obtain an injection `(Iio t → Bool) ↪ Set ℕ`.
  obtain ⟨t, _, htSucc, htCard⟩ := exists_top_omegaOnePlus
  have hinj : Function.Injective (tree t) := by
    intro s₁ s₂ heq
    by_contra hne
    have hDne : {i : Set.Iio t | s₁ i ≠ s₂ i}.Nonempty := by
      by_contra hempty
      apply hne
      funext i
      by_contra hneq
      exact hempty ⟨i, hneq⟩
    let β₀ : Set.Iio t := wellFounded_lt.min {i : Set.Iio t | s₁ i ≠ s₂ i} hDne
    have hβ₀ne : s₁ β₀ ≠ s₂ β₀ := wellFounded_lt.min_mem _ hDne
    have hβ₀min : ∀ γ : Set.Iio t, γ < β₀ → s₁ γ = s₂ γ := fun γ hγ => by
      by_contra hneq
      exact wellFounded_lt.not_lt_min _ hneq hγ
    obtain ⟨α₁, hβα₁, hα₁t, hα₁max⟩ := htSucc β₀.val β₀.property
    have hpred : ∃ β : OmegaOnePlus, β < α₁ ∧ ∀ γ < α₁, γ ≤ β := ⟨β₀.val, hβα₁, hα₁max⟩
    have hch : Classical.choose hpred = β₀.val := by
      have h1 := (Classical.choose_spec hpred).1
      have h2 := (Classical.choose_spec hpred).2
      exact le_antisymm (hα₁max _ h1) (h2 _ hβα₁)
    have hdisj : Disjoint (tree α₁ (restrictBranch hα₁t s₁))
        (tree α₁ (restrictBranch hα₁t s₂)) := by
      rw [htree_eq α₁ _, htree_eq α₁ _]
      dsimp only [treeStep]
      simp only [hpred, ↓reduceDIte]
      have hres1 : restrictBranch (Classical.choose_spec hpred).1 (restrictBranch hα₁t s₁) =
          restrictBranch (Classical.choose_spec hpred).1 (restrictBranch hα₁t s₂) := by
        funext γ
        have hγlt : γ.val < β₀.val := hch ▸ γ.property
        exact hβ₀min ⟨γ.val, Set.mem_Iio.mpr (hγlt.trans (Set.mem_Iio.mp β₀.property))⟩ hγlt
      have hPeq : tree (Classical.choose hpred)
          (restrictBranch (Classical.choose_spec hpred).1 (restrictBranch hα₁t s₁)) =
          tree (Classical.choose hpred)
          (restrictBranch (Classical.choose_spec hpred).1 (restrictBranch hα₁t s₂)) :=
        congrArg (tree (Classical.choose hpred)) hres1
      have hP2 : (tree (Classical.choose hpred)
          (restrictBranch (Classical.choose_spec hpred).1 (restrictBranch hα₁t s₂))).Infinite :=
        (hinv _ _).1
      have hbit_ne :
          (restrictBranch hα₁t s₁) ⟨Classical.choose hpred, (Classical.choose_spec hpred).1⟩ ≠
          (restrictBranch hα₁t s₂) ⟨Classical.choose hpred, (Classical.choose_spec hpred).1⟩ := by
        have : (⟨Classical.choose hpred,
            Set.mem_Iio.mpr ((Classical.choose_spec hpred).1.trans hα₁t)⟩ : Set.Iio t) = β₀ :=
          Subtype.ext hch
        simpa only [restrictBranch, this] using hβ₀ne
      simp only [hPeq, hP2, ↓reduceDIte]
      cases hb1 :
          (restrictBranch hα₁t s₁) ⟨Classical.choose hpred, (Classical.choose_spec hpred).1⟩ <;>
        cases hb2 :
          (restrictBranch hα₁t s₂) ⟨Classical.choose hpred, (Classical.choose_spec hpred).1⟩
      · exact (hbit_ne (hb1.trans hb2.symm)).elim
      · simp only [Bool.false_eq_true, ↓reduceIte]
        exact Set.disjoint_sdiff_left
      · simp only [Bool.false_eq_true, ↓reduceIte]
        exact Set.disjoint_sdiff_right
      · exact (hbit_ne (hb1.trans hb2.symm)).elim
    have h1 : (tree t s₁ \ tree α₁ (restrictBranch hα₁t s₁)).Finite :=
      ((hinv t s₁).2 α₁ hα₁t).1
    have h2 : (tree t s₂ \ tree α₁ (restrictBranch hα₁t s₂)).Finite :=
      ((hinv t s₂).2 α₁ hα₁t).1
    have hsub : tree t s₁ ⊆
        (tree t s₁ \ tree α₁ (restrictBranch hα₁t s₁)) ∪
        (tree t s₂ \ tree α₁ (restrictBranch hα₁t s₂)) := by
      intro n hn
      by_cases hn1 : n ∈ tree α₁ (restrictBranch hα₁t s₁)
      · exact Or.inr ⟨heq ▸ hn, Set.disjoint_left.mp hdisj hn1⟩
      · exact Or.inl ⟨hn, hn1⟩
    exact (hinv t s₁).1 ((h1.union h2).subset hsub)
  have hmk := Cardinal.mk_le_of_injective hinj
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, htCard, Cardinal.mk_set, Cardinal.mk_nat,
    Cardinal.two_power_aleph0] at hmk
  simpa only [Cardinal.lift_id] using hmk

/-! ### Part 3: Split certificate for `TBE-OP-2175` -/

/-- Under `CH` (Model 1 `L`), `realConvNumber = 𝔰 = ℵ₁ = 𝔱`. -/
theorem of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    RealConvergenceNumberEqualsTowerNumber := by
  change sInf realConvSet = TopologyByExample.towerNumber
  rw [realConvNumber_eq_splittingNumber, CardinalCharacteristics.splittingNumber_eq_of_ch hCH, hCH,
    towerNumber_eq_aleph_one_of_continuum_eq hCH]

/-- Under `𝔰 ≠ ℵ₁ ∧ 2^{ℵ₁} ≠ 𝔠` (Model 7b), `𝔱 = ℵ₁` while `realConvNumber = 𝔰 ≠ ℵ₁`. -/
theorem not_of_splittingNeAleph1_and_not_powerAleph1
    (h : ¬ CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
      ¬ (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :
    ¬ RealConvergenceNumberEqualsTowerNumber := by
  change sInf realConvSet ≠ TopologyByExample.towerNumber
  rw [realConvNumber_eq_splittingNumber]
  have hT1 : TopologyByExample.towerNumber = Cardinal.aleph 1 := by
    refine le_antisymm ?_ aleph_one_le_towerNumber
    by_contra hlt
    exact h.2 (two_pow_aleph_one_eq_continuum_of_aleph_one_lt_towerNumber (not_le.mp hlt))
  rw [hT1]
  exact h.1

/-- **TBE-OP-2175 split certificate:** `RealConvergenceNumberEqualsTowerNumber` holds under `CH`
(Model 1 `L`) and fails under `𝔰 ≠ ℵ₁ ∧ 2^{ℵ₁} ≠ 𝔠` (Model 7b), where both hypotheses are
certified consistent with ZFC as first-order sentences faithful at `ZFSet.{0}`. -/
def split : SplitByConsistentHypotheses RealConvergenceNumberEqualsTowerNumber where
  pos := Cardinal.continuum.{0} = Cardinal.aleph 1
  neg := ¬ CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    ¬ (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}
  posConsistent := chIndependentOfZFC.toConsistentWithZFC
  negConsistent := model7bNotSplittingAleph1AndNotPowerAleph1ConsistentWithZFC
  of_pos := of_ch
  not_of_neg := not_of_splittingNeAleph1_and_not_powerAleph1

end TopologyByExample.OpenProblems.Solutions.TbeOp2175

end
end _Consolidated_001

-- Source: TbeOp0203.lean
section _Consolidated_002

/-!
# TBE-OP-0203: `cf(cov(ℳ))` cannot be countable (Miller 1982; Bartoszyński–Judah 1995)

This module proves in ZFC that `cov(ℳ)` does not have countable cofinality, refuting
`TopologyByExample.OpenProblems.SelectionAndReals.CofCovMeagreCanBeCountable`.

The proof follows A. W. Miller, *A characterization of the least cardinal for which the Baire
category theorem fails*, Proc. Amer. Math. Soc. 86 (1982), 498–502 (Theorem 1; see also
T. Bartoszyński and H. Judah, Proc. Amer. Math. Soc. 123 (1995), 1879–1885):

1. Transfer `cov(ℳ)` on `ℝ` to `covNdC`, the least cardinality of a cover of the Cantor space
   `2^ℕ` by closed nowhere dense sets, via the binary value map `val : (ℕ → Bool) → ℝ`.
2. Establish Martin's Axiom for countable posets below `covNdC` directly on `2^ℕ`: every
   family of fewer than `covNdC` dense subsets of a countable preorder is met by an antitone
   sequence.
3. Call a nonempty closed subset `Q ⊆ 2^ℕ` *good* if it has no isolated points and every member
   of a fixed minimal cover `{C_i | i ∈ I}` of `2^ℕ` by closed nowhere dense sets is nowhere
   dense in `Q`. Using `MA_{<covNdC}(countable)`, show that no subfamily of size `< covNdC`
   covers any nonempty cylinder trace in a good set `Q`.
4. Assuming `I = ⋃ n, I_n` with `I_0 ⊆ I_1 ⊆ …` and `#(I_n) < covNdC`, use
   `MA_{<covNdC}(countable)` again to refine any good `Q` to a good `P ⊆ Q` disjoint from
   `⋃ i ∈ I_n, C_i`.
5. Iterating this step yields a decreasing sequence of nonempty closed subsets of compact `2^ℕ`
   whose intersection misses every `C_i`, contradicting `⋃ i, C_i = univ`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0203

open Set Filter Topology TopologicalSpace Function PiNat
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.OpenProblems.Solutions.TbeOp1756
open scoped Cardinal

/-- The Cantor space `2^ℕ`. -/
private abbrev Cantor : Type := ℕ → Bool

/-! ### Cylinders and basic topology on Cantor space -/

/-- The cylinder determined by a finite binary word `s : List Bool`. -/
private def cyl (s : List Bool) : Set Cantor :=
  {x | ∀ i (h : i < s.length), x i = s[i]}

/-- The prefix of length `n` of a sequence `x : Cantor`. -/
private def takeSeq (x : Cantor) (n : ℕ) : List Bool :=
  List.ofFn (fun i : Fin n => x i)

private lemma takeSeq_length (x : Cantor) (n : ℕ) : (takeSeq x n).length = n := by
  simp [takeSeq]

private lemma takeSeq_getElem (x : Cantor) (n i : ℕ) (h : i < (takeSeq x n).length) :
    (takeSeq x n)[i] = x i := by
  simp [takeSeq]

private lemma cyl_takeSeq (x : Cantor) (n : ℕ) : cyl (takeSeq x n) = PiNat.cylinder x n := by
  ext y
  simp only [cyl, takeSeq, PiNat.mem_cylinder_iff, mem_ofPred_eq, List.length_ofFn,
    List.getElem_ofFn]

private lemma mem_cyl_takeSeq_iff {x y : Cantor} {n : ℕ} :
    y ∈ cyl (takeSeq x n) ↔ ∀ i < n, y i = x i := by
  rw [cyl_takeSeq, PiNat.mem_cylinder_iff]

private lemma self_mem_cyl_takeSeq (x : Cantor) (n : ℕ) : x ∈ cyl (takeSeq x n) := by
  rw [mem_cyl_takeSeq_iff]
  intro _ _
  rfl

private lemma isOpen_cyl (s : List Bool) : IsOpen (cyl s) := by
  have heq : cyl s = ⋂ i : Fin s.length, (fun x : Cantor => x i.val) ⁻¹' {s[i.val]} := by
    ext x
    simp [cyl, Fin.forall_iff]
  rw [heq]
  exact isOpen_iInter_of_finite fun i => (isOpen_discrete _).preimage (continuous_apply i.val)

private lemma isClosed_cyl (s : List Bool) : IsClosed (cyl s) := by
  have heq : cyl s = ⋂ i : Fin s.length, (fun x : Cantor => x i.val) ⁻¹' {s[i.val]} := by
    ext x
    simp [cyl, Fin.forall_iff]
  rw [heq]
  exact isClosed_iInter fun i => (isClosed_discrete _).preimage (continuous_apply i.val)

private lemma cyl_nil : cyl [] = univ := by
  ext x
  simp [cyl]

private lemma cyl_antitone_prefix {s t : List Bool} (h : s <+: t) : cyl t ⊆ cyl s := by
  obtain ⟨u, rfl⟩ := h
  intro x hx i hi
  have hi' : i < (s ++ u).length := by simp; omega
  simpa [List.getElem_append_left hi] using hx i hi'

private lemma prefix_takeSeq_of_mem_cyl {s : List Bool} {x : Cantor} {n : ℕ}
    (hx : x ∈ cyl s) (hn : s.length ≤ n) : s <+: takeSeq x n := by
  rw [List.prefix_iff_getElem]
  refine ⟨by simpa [takeSeq_length] using hn, fun i hi => ?_⟩
  rw [takeSeq_getElem]
  exact (hx i hi).symm

private lemma mem_closure_iff_cyl {A : Set Cantor} {x : Cantor} :
    x ∈ closure A ↔ ∀ n : ℕ, (cyl (takeSeq x n) ∩ A).Nonempty := by
  rw [mem_closure_iff]
  constructor
  · intro h n
    exact h (cyl (takeSeq x n)) (isOpen_cyl _) (self_mem_cyl_takeSeq x n)
  · intro h U hU hxU
    obtain ⟨_, ⟨y, n, rfl⟩, hxy, hsub⟩ :=
      (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hxU hU
    have heq : cyl (takeSeq x n) = PiNat.cylinder y n := by
      ext z
      rw [mem_cyl_takeSeq_iff, PiNat.mem_cylinder_iff]
      rw [PiNat.mem_cylinder_iff] at hxy
      exact forall₂_congr fun i hi => by rw [hxy i hi]
    obtain ⟨z, hz1, hz2⟩ := h n
    exact ⟨z, hsub (heq ▸ hz1), hz2⟩

private lemma isNowhereDense_singleton_cantor (x : Cantor) :
    IsNowhereDense ({x} : Set Cantor) := by
  refine isNowhereDense_of_cylinder isClosed_singleton fun y L => ?_
  refine ⟨fun i => if i < L then y i else !x i, ?_, ?_⟩
  · rw [PiNat.mem_cylinder_iff]
    intro i hi
    simp [hi]
  · intro hmem
    have hL := congr_fun hmem L
    simp at hL

private lemma not_isMeagre_of_open_nonempty {X : Type*} [TopologicalSpace X] [BaireSpace X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : ¬ IsMeagre U := by
  intro hm
  have hd : Dense Uᶜ := dense_of_mem_residual hm
  obtain ⟨x, hxU, hxc⟩ := hd.inter_open_nonempty U hU hne
  exact hxc hxU

/-! ### Covering number `covNdC` of Cantor space by closed nowhere dense sets -/

/-- The minimum cardinality of a cover of `2^ℕ` by closed nowhere dense sets. -/
private noncomputable def covNdC : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set Cantor),
    (∀ F ∈ ℱ, IsClosed F ∧ IsNowhereDense F) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}

private lemma covNdC_set_nonempty :
    ({κ : Cardinal.{0} | ∃ ℱ : Set (Set Cantor),
      (∀ F ∈ ℱ, IsClosed F ∧ IsNowhereDense F) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}).Nonempty := by
  refine ⟨#(range fun x : Cantor => ({x} : Set Cantor)),
    range fun x : Cantor => ({x} : Set Cantor), ?_, ?_, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨isClosed_singleton, isNowhereDense_singleton_cantor x⟩
  · ext x
    simp

private lemma exists_cover_covNdC :
    ∃ ℱ : Set (Set Cantor),
      (∀ F ∈ ℱ, IsClosed F ∧ IsNowhereDense F) ∧ ⋃₀ ℱ = univ ∧ #ℱ = covNdC :=
  csInf_mem covNdC_set_nonempty

private lemma covNdC_le_of_cover {ℱ : Set (Set Cantor)}
    (hℱ : ∀ F ∈ ℱ, IsClosed F ∧ IsNowhereDense F) (hcov : ⋃₀ ℱ = univ) :
    covNdC ≤ #ℱ :=
  csInf_le (OrderBot.bddBelow _) ⟨ℱ, hℱ, hcov, rfl⟩

private lemma exists_notMem_of_lt_covNdC {ι : Type} (F : ι → Set Cantor)
    (hF : ∀ i, IsClosed (F i) ∧ IsNowhereDense (F i)) (hcard : #ι < covNdC) :
    ∃ x : Cantor, ∀ i, x ∉ F i := by
  by_contra h
  push Not at h
  have hcov : ⋃₀ range F = univ := by
    ext x
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_univ, iff_true]
    exact h x
  have hle : covNdC ≤ #(range F) :=
    covNdC_le_of_cover (by rintro _ ⟨i, rfl⟩; exact hF i) hcov
  have hle' : #(range F) ≤ #ι := Cardinal.mk_range_le
  exact not_lt_of_ge (hle.trans hle') hcard

private lemma aleph0_lt_covNdC : ℵ₀ < covNdC := by
  obtain ⟨ℱ, hℱ, hcov, hcard⟩ := exists_cover_covNdC
  rw [← hcard]
  by_contra hle
  rw [not_lt, Cardinal.le_aleph0_iff_set_countable] at hle
  have hm : IsMeagre (univ : Set Cantor) := by
    rw [← hcov, sUnion_eq_biUnion]
    exact isMeagre_biUnion hle fun F hF => (hℱ F hF).2.isMeagre
  exact not_isMeagre_of_open_nonempty isOpen_univ univ_nonempty hm

private lemma covMeagre_set_nonempty :
    ({κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}).Nonempty := by
  refine ⟨#(range fun r : ℝ => ({r} : Set ℝ)),
    range fun r : ℝ => ({r} : Set ℝ), ?_, ?_, rfl⟩
  · rintro _ ⟨r, rfl⟩
    refine (isClosed_singleton.isNowhereDense_iff.mpr ?_).isMeagre
    rw [eq_empty_iff_forall_notMem]
    intro x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x hx
    have hmem : x + ε / 2 ∈ Metric.ball x ε := by
      rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hε)]
      linarith
    have h1 : x = r := interior_subset hx
    have h2 : x + ε / 2 = r := interior_subset (hball hmem)
    linarith
  · ext r
    simp

private lemma exists_cover_covMeagre :
    ∃ ℱ : Set (Set ℝ), (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = univ ∧ #ℱ = covMeagre :=
  csInf_mem covMeagre_set_nonempty

private lemma aleph0_lt_covMeagre : ℵ₀ < covMeagre := by
  obtain ⟨ℱ, hℱ, hcov, hcard⟩ := exists_cover_covMeagre
  rw [← hcard]
  by_contra hle
  rw [not_lt, Cardinal.le_aleph0_iff_set_countable] at hle
  have hm : IsMeagre (univ : Set ℝ) := by
    rw [← hcov, sUnion_eq_biUnion]
    exact isMeagre_biUnion hle fun M hM => hℱ M hM
  exact not_isMeagre_of_open_nonempty isOpen_univ univ_nonempty hm

/-! ### Step 5: Equality `covMeagre = covNdC` -/

/-- Sequences in Cantor space that are eventually constant. -/
private def eventuallyConst : Set Cantor :=
  {x | (∃ N, ∀ n ≥ N, x n = false) ∨ (∃ N, ∀ n ≥ N, x n = true)}

private lemma countable_eventuallyConst : eventuallyConst.Countable := by
  have hconst : ∀ b : Bool, (⋃ N : ℕ, {x : Cantor | ∀ n ≥ N, x n = b}).Countable := by
    intro b
    refine countable_iUnion fun N => ?_
    have hinj : InjOn (fun x : Cantor => fun i : Fin N => x i.val)
        {x : Cantor | ∀ n ≥ N, x n = b} := by
      intro x hx y hy hxy
      funext n
      by_cases hn : n < N
      · exact congr_fun hxy ⟨n, hn⟩
      · rw [hx n (Nat.le_of_not_lt hn), hy n (Nat.le_of_not_lt hn)]
    exact (mapsTo_univ _ _).countable_of_injOn hinj (to_countable _)
  have heq : eventuallyConst =
      (⋃ N : ℕ, {x : Cantor | ∀ n ≥ N, x n = false}) ∪
      (⋃ N : ℕ, {x : Cantor | ∀ n ≥ N, x n = true}) := by
    ext x
    simp [eventuallyConst]
  rw [heq]
  exact (hconst false).union (hconst true)

private lemma tsum_geom_shift (n : ℕ) :
    ∑' i : ℕ, ((1 : ℝ) / 2) ^ (i + n + 1) = ((1 : ℝ) / 2) ^ n := by
  have hfun : (fun i : ℕ => ((1 : ℝ) / 2) ^ (i + n + 1)) =
      fun i => ((1 : ℝ) / 2) ^ i * ((1 / 2) ^ n * (1 / 2)) := by
    funext i
    ring
  rw [hfun, tsum_mul_right, tsum_geometric_two]
  ring

private lemma eq_of_val_eq_of_notMem_eventuallyConst {x y : Cantor}
    (hx : x ∉ eventuallyConst) (hval : val x = val y) : x = y := by
  by_contra hne
  have hex : ∃ k, x k ≠ y k := by
    by_contra hall
    push Not at hall
    exact hne (funext hall)
  classical
  let n := Nat.find hex
  have hn : x n ≠ y n := Nat.find_spec hex
  have hlt : ∀ i < n, x i = y i := fun i hi =>
    by_contra fun h => Nat.find_min hex hi h
  have hblk : blk x 0 n = blk y 0 n := blk_eq_iff.2 (by simpa using hlt)
  have hsplit := (summable_term x).sum_add_tsum_nat_add (n + 1)
  have hsum : ∑ i ∈ Finset.range (n + 1), term i (x i) =
      (blk x 0 (n + 1) : ℝ) / 2 ^ (n + 1) := partialSum_eq x (n + 1)
  have h2pos : (0 : ℝ) < 2 ^ (n + 1) := by positivity
  cases hxn : x n <;> cases hyn : y n
  · exact hn (hxn.trans hyn.symm)
  · -- x n = false, y n = true: forces x k = true for all k ≥ n + 1
    apply hx
    right
    refine ⟨n + 1, fun k hk => ?_⟩
    by_contra hxk
    have hxk' : x k = false := by cases h : x k <;> simp_all
    have hbx : blk x 0 (n + 1) = 2 * blk x 0 n := by
      rw [blk_succ, zero_add, hxn]; simp [bit]
    have hby : blk y 0 (n + 1) = 2 * blk x 0 n + 1 := by
      rw [blk_succ, zero_add, hyn, ← hblk]; simp [bit]
    have hylb : ((blk x 0 (n + 1) : ℝ) + 1) / 2 ^ (n + 1) ≤ val y := by
      have h1 := (isExp_val y (n + 1)).1
      rw [hby] at h1
      rw [div_le_iff₀ h2pos, mul_comm, hbx]
      push_cast at h1 ⊢
      linarith
    have htail_lt : ∑' i, term (i + (n + 1)) (x (i + (n + 1))) < ((1 : ℝ) / 2) ^ (n + 1) := by
      rw [← tsum_geom_shift (n + 1)]
      refine Summable.tsum_lt_tsum (i := k - (n + 1))
        (fun i => term_le _ _) ?_
        ((summable_nat_add_iff (n + 1)).2 (summable_term x))
        ((summable_nat_add_iff (n + 1)).2 summable_geom_succ)
      have hidx : k - (n + 1) + (n + 1) = k := Nat.sub_add_cancel hk
      rw [hidx, hxk']
      simp only [term, Bool.false_eq_true, ↓reduceIte]
      positivity
    have hvalx : val x = (blk x 0 (n + 1) : ℝ) / 2 ^ (n + 1) +
        ∑' i, term (i + (n + 1)) (x (i + (n + 1))) := by
      rw [← hsum, val, hsplit]
    have hpow : ((1 : ℝ) / 2) ^ (n + 1) = 1 / 2 ^ (n + 1) := by rw [div_pow, one_pow]
    linarith [add_div (blk x 0 (n + 1) : ℝ) 1 (2 ^ (n + 1))]
  · -- x n = true, y n = false: forces x k = false for all k ≥ n + 1
    apply hx
    left
    refine ⟨n + 1, fun k hk => ?_⟩
    by_contra hxk
    have hxk' : x k = true := by cases h : x k <;> simp_all
    have hbx : blk x 0 (n + 1) = 2 * blk x 0 n + 1 := by
      rw [blk_succ, zero_add, hxn]; simp [bit]
    have hby : blk y 0 (n + 1) = 2 * blk x 0 n := by
      rw [blk_succ, zero_add, hyn, ← hblk]; simp [bit]
    have hyub : val y ≤ (blk x 0 (n + 1) : ℝ) / 2 ^ (n + 1) := by
      have h1 := (isExp_val y (n + 1)).2
      rw [hby] at h1
      rw [le_div_iff₀ h2pos, mul_comm, hbx]
      push_cast at h1 ⊢
      linarith
    have htail_pos : 0 < ∑' i, term (i + (n + 1)) (x (i + (n + 1))) := by
      have hle := Summable.le_tsum ((summable_nat_add_iff (n + 1)).2 (summable_term x))
        (k - (n + 1)) (fun i _ => term_nonneg _ _)
      have hidx : k - (n + 1) + (n + 1) = k := Nat.sub_add_cancel hk
      have hterm : term (k - (n + 1) + (n + 1)) (x (k - (n + 1) + (n + 1))) =
          ((1 : ℝ) / 2) ^ (k + 1) := by
        rw [hidx, hxk']; simp [term]
      rw [hterm] at hle
      have hpos : (0 : ℝ) < ((1 : ℝ) / 2) ^ (k + 1) := by positivity
      linarith
    have hvalx : val x = (blk x 0 (n + 1) : ℝ) / 2 ^ (n + 1) +
        ∑' i, term (i + (n + 1)) (x (i + (n + 1))) := by
      rw [← hsum, val, hsplit]
    linarith
  · exact hn (hxn.trans hyn.symm)

private lemma isNowhereDense_val_image {F : Set Cantor} (hFc : IsClosed F)
    (hFn : IsNowhereDense F) : IsNowhereDense (val '' F) := by
  have himg_closed : IsClosed (val '' F) := (hFc.isCompact.image continuous_val).isClosed
  rw [himg_closed.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro r hr
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior r hr
  have hsub : Icc (r - ε / 2) (r + ε / 2) ⊆ val '' F := by
    intro t ht
    refine interior_subset (hball ?_)
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [ht.1, ht.2]
  have ha0 : 0 ≤ r - ε / 2 := by
    obtain ⟨x, -, hx⟩ := hsub ⟨le_rfl, by linarith⟩
    have := (isExp_val x 0).1
    simp [blk] at this
    linarith
  have hb1 : r + ε / 2 ≤ 1 := by
    obtain ⟨x, -, hx⟩ := hsub ⟨by linarith, le_rfl⟩
    have := (isExp_val x 0).2
    simp [blk] at this
    linarith
  have hlen : 0 < (r + ε / 2) - (r - ε / 2) := by linarith
  obtain ⟨L, hL⟩ := pow_unbounded_of_one_lt (2 / ((r + ε / 2) - (r - ε / 2)))
    (by norm_num : (1 : ℝ) < 2)
  have h2pos : (0 : ℝ) < 2 ^ L := by positivity
  have h2L : 2 < (2 : ℝ) ^ L * ((r + ε / 2) - (r - ε / 2)) := by
    rwa [div_lt_iff₀ hlen] at hL
  let k : ℕ := ⌊(2 : ℝ) ^ L * (r - ε / 2)⌋₊ + 1
  have hk_low : (2 : ℝ) ^ L * (r - ε / 2) < k := by
    simp only [k, Nat.cast_add, Nat.cast_one]
    exact Nat.lt_floor_add_one _
  have hk_high : (k : ℝ) + 1 < (2 : ℝ) ^ L * (r + ε / 2) := by
    have hfl : (⌊(2 : ℝ) ^ L * (r - ε / 2)⌋₊ : ℝ) ≤ (2 : ℝ) ^ L * (r - ε / 2) :=
      Nat.floor_le (by positivity)
    simp only [k, Nat.cast_add, Nat.cast_one]
    linarith
  have hk_lt : (k : ℝ) < 2 ^ L := by nlinarith
  let r₀ : ℝ := (k : ℝ) / 2 ^ L
  have hr₀_nonneg : 0 ≤ r₀ := by positivity
  have hr₀_lt : r₀ < 1 := (div_lt_one h2pos).2 hk_lt
  have hblk_r₀ : blk (greedy r₀) 0 L = k := by
    have h1 := blk_greedy hr₀_nonneg hr₀_lt L
    have h2 : (2 : ℝ) ^ L * r₀ = (k : ℝ) := by
      simp only [r₀]; field_simp
    rw [h2, Int.floor_natCast] at h1
    exact_mod_cast h1
  have hcyl_sub : PiNat.cylinder (greedy r₀) L ⊆ F ∪ eventuallyConst := by
    intro x hx
    by_cases hxD : x ∈ eventuallyConst
    · exact Or.inr hxD
    · left
      have hbx : blk x 0 L = k := by
        rw [← hblk_r₀, blk_eq_iff]
        intro i hi
        simpa using (PiNat.mem_cylinder_iff.1 hx) i hi
      have hexp := isExp_val x L
      rw [hbx] at hexp
      have hval_mem : val x ∈ Icc (r - ε / 2) (r + ε / 2) := by
        constructor <;> nlinarith [hexp.1, hexp.2]
      obtain ⟨y, hyF, hyval⟩ := hsub hval_mem
      have hxy : x = y := eq_of_val_eq_of_notMem_eventuallyConst hxD hyval.symm
      rwa [hxy]
  have hm_union : IsMeagre (F ∪ eventuallyConst) := by
    have hD : IsMeagre eventuallyConst := by
      have : eventuallyConst = ⋃ x ∈ eventuallyConst, ({x} : Set Cantor) := by
        ext x; simp
      rw [this]
      exact isMeagre_biUnion countable_eventuallyConst fun x _ =>
        (isNowhereDense_singleton_cantor x).isMeagre
    unfold IsMeagre
    rw [compl_union]
    exact inter_mem hFn.isMeagre hD
  exact not_isMeagre_of_open_nonempty (PiNat.isOpen_cylinder _ _ _)
    ⟨greedy r₀, PiNat.self_mem_cylinder _ _⟩ (hm_union.mono hcyl_sub)

private lemma covNdC_le_covMeagre : covNdC ≤ covMeagre := by
  obtain ⟨ℱ, hℱ, hcov, hcard⟩ := exists_cover_covMeagre
  have hdec : ∀ M : ℱ, ∃ f : ℕ → Set Cantor,
      (∀ n, IsClosed (f n) ∧ IsNowhereDense (f n)) ∧ val ⁻¹' M.val ⊆ ⋃ n, f n := by
    intro M
    have hm : IsMeagre (val ⁻¹' M.val) := isMeagre_preimage_val (hℱ M.val M.property)
    obtain ⟨S, hSn, hSc, hsub⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hm
    rcases S.eq_empty_or_nonempty with rfl | hSne
    · refine ⟨fun _ => ∅, fun _ => ⟨isClosed_empty, isNowhereDense_empty⟩, ?_⟩
      simpa using hsub
    · obtain ⟨g, hg⟩ := hSc.exists_eq_range hSne
      refine ⟨fun n => closure (g n), fun n => ?_, ?_⟩
      · have hgn : g n ∈ S := hg ▸ mem_range_self n
        exact ⟨isClosed_closure, (hSn _ hgn).closure⟩
      · intro x hx
        obtain ⟨t, htS, hxt⟩ := mem_sUnion.1 (hsub hx)
        rw [hg] at htS
        obtain ⟨n, rfl⟩ := htS
        exact mem_iUnion.2 ⟨n, subset_closure hxt⟩
  choose f hf_prop hf_cov using hdec
  let 𝒢 : Set (Set Cantor) := range fun p : ℱ × ℕ => f p.1 p.2
  have h𝒢_prop : ∀ F ∈ 𝒢, IsClosed F ∧ IsNowhereDense F := by
    rintro _ ⟨⟨M, n⟩, rfl⟩
    exact hf_prop M n
  have h𝒢_cov : ⋃₀ 𝒢 = univ := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    have hx : val x ∈ ⋃₀ ℱ := hcov ▸ mem_univ (val x)
    obtain ⟨M, hM, hxM⟩ := mem_sUnion.1 hx
    obtain ⟨n, hxn⟩ := mem_iUnion.1 (hf_cov ⟨M, hM⟩ hxM)
    exact ⟨f ⟨M, hM⟩ n, ⟨⟨⟨M, hM⟩, n⟩, rfl⟩, hxn⟩
  have hle1 : covNdC ≤ #𝒢 := covNdC_le_of_cover h𝒢_prop h𝒢_cov
  have hle2 : #𝒢 ≤ #(ℱ × ℕ) := Cardinal.mk_range_le
  have hmul : #(ℱ × ℕ) = covMeagre := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hcard, Cardinal.mk_nat,
      Cardinal.mul_eq_left (le_of_lt aleph0_lt_covMeagre) (le_of_lt aleph0_lt_covMeagre)
        Cardinal.aleph0_ne_zero]
  exact hle1.trans (hle2.trans hmul.le)

private lemma covMeagre_le_covNdC : covMeagre ≤ covNdC := by
  obtain ⟨𝒢, h𝒢, hcov, hcard⟩ := exists_cover_covNdC
  let shift : 𝒢 × ℤ → Set ℝ := fun p => (fun r => r + (p.2 : ℝ)) '' (val '' p.1.val)
  let ℱ : Set (Set ℝ) := range shift
  have hℱ_meagre : ∀ M ∈ ℱ, IsMeagre M := by
    rintro _ ⟨⟨⟨F, hF⟩, z⟩, rfl⟩
    have hnd : IsNowhereDense (val '' F) := isNowhereDense_val_image (h𝒢 F hF).1 (h𝒢 F hF).2
    let h := Homeomorph.addRight (z : ℝ)
    have hnd' : IsNowhereDense (h '' (val '' F)) := by
      rw [IsNowhereDense, ← h.image_closure, ← h.image_interior, hnd, image_empty]
    exact hnd'.isMeagre
  have hℱ_cov : ⋃₀ ℱ = univ := by
    ext r
    simp only [mem_sUnion, mem_univ, iff_true]
    let z : ℤ := ⌊r⌋
    let r' : ℝ := r - z
    have hr'0 : 0 ≤ r' := sub_nonneg.2 (Int.floor_le r)
    have hr'1 : r' < 1 := by
      simp only [r', z]
      linarith [Int.lt_floor_add_one r]
    have hx : greedy r' ∈ ⋃₀ 𝒢 := hcov ▸ mem_univ _
    obtain ⟨F, hF, hmem⟩ := mem_sUnion.1 hx
    refine ⟨shift ⟨⟨F, hF⟩, z⟩, ⟨⟨⟨F, hF⟩, z⟩, rfl⟩, r', ⟨greedy r', hmem, ?_⟩, by ring⟩
    exact (isExp_greedy hr'0 hr'1).eq_val.symm
  have hle1 : covMeagre ≤ #ℱ := csInf_le (OrderBot.bddBelow _) ⟨ℱ, hℱ_meagre, hℱ_cov, rfl⟩
  have hle2 : #ℱ ≤ #(𝒢 × ℤ) := Cardinal.mk_range_le
  have hmul : #(𝒢 × ℤ) = covNdC := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hcard, Cardinal.mk_int,
      Cardinal.mul_eq_left (le_of_lt aleph0_lt_covNdC) (le_of_lt aleph0_lt_covNdC)
        Cardinal.aleph0_ne_zero]
  exact hle1.trans (hle2.trans hmul.le)

private lemma covMeagre_eq_covNdC : covMeagre = covNdC :=
  le_antisymm covMeagre_le_covNdC covNdC_le_covMeagre

/-! ### Step 2: Martin's Axiom for countable preorders below `covNdC` (Miller Lemma 2) -/

/-- State machine reading runs of `false` separated by `true` from `x : Cantor`, descending in
`P`. -/
private noncomputable def walk {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) (x : Cantor) :
    ℕ → P × ℕ
  | 0 => (p₀, 0)
  | n + 1 =>
    let (p, z) := walk e p₀ x n
    if x n then (if Classical.propDecidable (e z ≤ p) |>.decide then e z else p, 0) else (p, z + 1)

private lemma walk_succ_true {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) (x : Cantor) (n : ℕ)
    (hx : x n = true) :
    walk e p₀ x (n + 1) =
      (if Classical.propDecidable (e (walk e p₀ x n).2 ≤ (walk e p₀ x n).1) |>.decide
        then e (walk e p₀ x n).2 else (walk e p₀ x n).1, 0) := by
  simp [walk, hx]

private lemma walk_succ_false {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) (x : Cantor) (n : ℕ)
    (hx : x n = false) :
    walk e p₀ x (n + 1) = ((walk e p₀ x n).1, (walk e p₀ x n).2 + 1) := by
  simp [walk, hx]

private lemma walk_congr {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) {x y : Cantor} :
    ∀ n, (∀ i < n, x i = y i) → walk e p₀ x n = walk e p₀ y n
  | 0, _ => rfl
  | n + 1, h => by
    simp only [walk]
    rw [walk_congr e p₀ n (fun i hi => h i (Nat.lt_succ_of_lt hi)), h n (Nat.lt_succ_self n)]

private lemma walk_fst_antitone {P : Type} [Preorder P] (e : ℕ → P) (p₀ : P) (x : Cantor) :
    Antitone (fun n => (walk e p₀ x n).1) := by
  refine antitone_nat_of_succ_le fun n => ?_
  cases hx : x n
  · rw [walk_succ_false e p₀ x n hx]
  · rw [walk_succ_true e p₀ x n hx]
    dsimp only
    by_cases hle : e (walk e p₀ x n).2 ≤ (walk e p₀ x n).1
    · rw [@decide_eq_true _ (Classical.propDecidable _) hle]
      simpa using hle
    · rw [@decide_eq_false _ (Classical.propDecidable _) hle]
      simp

/-- Miller's Lemma 2: for any countable nonempty preorder `P` and `< covNdC` dense subsets of `P`,
there is an antitone sequence in `P` meeting every dense subset. -/
private lemma exists_antitone_meets_dense {P : Type} [Preorder P] [Nonempty P] [Countable P]
    {ι : Type} (D : ι → Set P) (hD : ∀ j p, ∃ q ≤ p, q ∈ D j) (hcard : #ι < covNdC) :
    ∃ q : ℕ → P, Antitone q ∧ ∀ j : ι, ∃ n : ℕ, q n ∈ D j := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat P
  let p₀ : P := Classical.arbitrary P
  let E : ι → Set Cantor := fun j => {x | ∃ n, (walk e p₀ x n).1 ∈ D j}
  have hE_open : ∀ j, IsOpen (E j) := by
    intro j
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨n, hn⟩
    refine ⟨PiNat.cylinder x n, fun y hy => ⟨n, ?_⟩, PiNat.isOpen_cylinder _ x n,
      PiNat.self_mem_cylinder x n⟩
    rwa [walk_congr e p₀ n (fun i hi => (PiNat.mem_cylinder_iff.1 hy) i hi)]
  have hE_dense : ∀ j, Dense (E j) := by
    intro j
    rw [dense_iff_inter_open]
    intro U hU hUne
    obtain ⟨x, hxU⟩ := hUne
    obtain ⟨_, ⟨y, L, rfl⟩, hxy, hsub⟩ :=
      (isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hxU hU
    have hcyl_sub : PiNat.cylinder x L ⊆ U := by
      intro z hz
      refine hsub ?_
      rw [PiNat.mem_cylinder_iff] at hxy hz ⊢
      intro i hi
      rw [hz i hi, hxy i hi]
    let p' : P :=
      if (Classical.propDecidable (e (walk e p₀ x L).2 ≤ (walk e p₀ x L).1)).decide
      then e (walk e p₀ x L).2 else (walk e p₀ x L).1
    obtain ⟨q, hqp', hqD⟩ := hD j p'
    obtain ⟨m, rfl⟩ := he q
    let w : Cantor := fun i =>
      if i < L then x i
      else if i = L then true
      else if i < L + 1 + m then false
      else true
    have hw_cyl : w ∈ PiNat.cylinder x L := by
      rw [PiNat.mem_cylinder_iff]
      intro i hi
      simp [w, hi]
    have hwL : walk e p₀ w L = walk e p₀ x L :=
      walk_congr e p₀ L (fun i hi => by simp [w, hi])
    have hwL_true : w L = true := by simp [w]
    have hwL1 : walk e p₀ w (L + 1) = (p', 0) := by
      rw [walk_succ_true e p₀ w L hwL_true, hwL]
    have hw_run : ∀ k ≤ m, walk e p₀ w (L + 1 + k) = (p', k) := by
      intro k hk
      induction k with
      | zero => simpa using hwL1
      | succ k ih =>
        have hstep : L + 1 + (k + 1) = (L + 1 + k) + 1 := by omega
        have hw_false : w (L + 1 + k) = false := by
          simp only [w]
          rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]
        rw [hstep, walk_succ_false e p₀ w (L + 1 + k) hw_false, ih (by omega)]
    have hw_hit : (walk e p₀ w (L + 1 + m + 1)).1 ∈ D j := by
      have hw_true : w (L + 1 + m) = true := by
        simp only [w]
        rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
      rw [walk_succ_true e p₀ w (L + 1 + m) hw_true, hw_run m le_rfl]
      dsimp only
      rw [@decide_eq_true _ (Classical.propDecidable _) hqp']
      simpa using hqD
    exact ⟨w, hcyl_sub hw_cyl, ⟨L + 1 + m + 1, hw_hit⟩⟩
  have hF_prop : ∀ j, IsClosed (E j)ᶜ ∧ IsNowhereDense (E j)ᶜ := by
    intro j
    refine ⟨(hE_open j).isClosed_compl, ?_⟩
    rw [(hE_open j).isClosed_compl.isNowhereDense_iff, interior_compl, (hE_dense j).closure_eq,
      compl_univ]
  obtain ⟨x, hx⟩ := exists_notMem_of_lt_covNdC (fun j => (E j)ᶜ) hF_prop hcard
  refine ⟨fun n => (walk e p₀ x n).1, walk_fst_antitone e p₀ x, fun j => ?_⟩
  have hxE : x ∈ E j := by
    have := hx j
    simpa using this
  exact hxE

/-! ### Step 1 & Step 3: Good closed subsets of Cantor space (Miller Lemma 3) -/

/-- A subset `Q ⊆ 2^ℕ` is *good* for a family `C` if it is closed, nonempty, has no isolated
points, and no cylinder meeting `Q` is contained in any `C i`. -/
private structure IsGood {I : Type} (C : I → Set Cantor) (Q : Set Cantor) : Prop where
  isClosed : IsClosed Q
  nonempty : Q.Nonempty
  noIsolated : ∀ s : List Bool, (cyl s ∩ Q).Nonempty →
    ∃ x ∈ cyl s ∩ Q, ∃ y ∈ cyl s ∩ Q, x ≠ y
  nwd : ∀ i : I, ∀ s : List Bool, (cyl s ∩ Q).Nonempty →
    ∃ x ∈ cyl s ∩ Q, x ∉ C i

/-- Wrapper for the reverse-prefix poset of cylinders meeting `Q` inside `cyl s`. -/
private structure CylPos (Q : Set Cantor) (s : List Bool) : Type where
  word : List Bool
  prefix_le : s <+: word
  nonempty : (cyl word ∩ Q).Nonempty

private instance instPreorderCylPos (Q : Set Cantor) (s : List Bool) :
    Preorder (CylPos Q s) where
  le t₁ t₂ := t₂.word <+: t₁.word
  le_refl t := List.prefix_refl t.word
  le_trans _ _ _ h12 h23 := h23.trans h12

private instance instCountableCylPos (Q : Set Cantor) (s : List Bool) :
    Countable (CylPos Q s) :=
  Function.Injective.countable (f := CylPos.word) fun a b h => by
    cases a; cases b; simp_all

/-- Step 1: fewer than `covNdC` members of `C` cannot cover any nonempty cylinder trace in a
good set `Q`. -/
private lemma exists_mem_cyl_inter_good_notMem {I : Type} {C : I → Set Cantor}
    (hC : ∀ i, IsClosed (C i)) {Q : Set Cantor} (hQ : IsGood C Q)
    {s : List Bool} (hs : (cyl s ∩ Q).Nonempty)
    {J : Set I} (hJ : #J < covNdC) :
    ∃ x ∈ cyl s ∩ Q, ∀ i ∈ J, x ∉ C i := by
  classical
  have : Nonempty (CylPos Q s) := ⟨⟨s, List.prefix_refl s, hs⟩⟩
  let D : J ⊕ ℕ → Set (CylPos Q s) := Sum.elim
    (fun i => {t : CylPos Q s | Disjoint (cyl t.word) (C i.val)})
    (fun n => {t : CylPos Q s | n ≤ t.word.length})
  have hD : ∀ j (t : CylPos Q s), ∃ t' ≤ t, t' ∈ D j := by
    rintro (i | n) t
    · obtain ⟨x, ⟨hxt, hxQ⟩, hxC⟩ := hQ.nwd i.val t.word t.nonempty
      obtain ⟨L, hL⟩ := exists_cylinder_disjoint (hC i.val) hxC
      let N := max t.word.length L
      let t' : List Bool := takeSeq x N
      have hpre : t.word <+: t' := prefix_takeSeq_of_mem_cyl hxt (le_max_left _ _)
      have hxt' : x ∈ cyl t' := self_mem_cyl_takeSeq x N
      refine ⟨⟨t', t.prefix_le.trans hpre, ⟨x, hxt', hxQ⟩⟩, hpre, ?_⟩
      change Disjoint (cyl t') (C i.val)
      rw [Set.disjoint_left]
      intro z hzt'
      refine hL z ?_
      rw [PiNat.mem_cylinder_iff]
      intro k hk
      exact (mem_cyl_takeSeq_iff.1 hzt') k (lt_of_lt_of_le hk (le_max_right _ _))
    · obtain ⟨x, hxt, hxQ⟩ := t.nonempty
      let N := max t.word.length n
      let t' : List Bool := takeSeq x N
      have hpre : t.word <+: t' := prefix_takeSeq_of_mem_cyl hxt (le_max_left _ _)
      refine ⟨⟨t', t.prefix_le.trans hpre, ⟨x, self_mem_cyl_takeSeq x N, hxQ⟩⟩, hpre, ?_⟩
      simp only [D, Sum.elim_inr, mem_ofPred_eq, t', takeSeq_length]
      exact le_max_right _ _
  have hcard : #(J ⊕ ℕ) < covNdC := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    exact Cardinal.add_lt_of_lt (le_of_lt aleph0_lt_covNdC) hJ aleph0_lt_covNdC
  obtain ⟨q, hq_anti, hq_meets⟩ := exists_antitone_meets_dense D hD hcard
  have hlen : ∀ k : ℕ, ∃ r : ℕ, k + 1 ≤ (q r).word.length := fun k => hq_meets (Sum.inr (k + 1))
  choose r_of hr_of using hlen
  let x : Cantor := fun k => (q (r_of k)).word[k]'(by have := hr_of k; omega)
  have hx_cyl : ∀ r : ℕ, x ∈ cyl (q r).word := by
    intro r k hk
    let M := max r (r_of k)
    have h1 : (q r).word <+: (q M).word := hq_anti (le_max_left r (r_of k))
    have h2 : (q (r_of k)).word <+: (q M).word := hq_anti (le_max_right r (r_of k))
    have hM1 := List.IsPrefix.getElem h1 hk
    have hk2 : k < (q (r_of k)).word.length := by have := hr_of k; omega
    have hM2 := List.IsPrefix.getElem h2 hk2
    exact hM2.trans hM1.symm
  refine ⟨x, ⟨cyl_antitone_prefix (q 0).prefix_le (hx_cyl 0), ?_⟩, fun i hi => ?_⟩
  · rw [← hQ.isClosed.closure_eq, mem_closure_iff_cyl]
    intro n
    obtain ⟨r, hr⟩ := hq_meets (Sum.inr n)
    have hr' : n ≤ (q r).word.length := hr
    have hpre : takeSeq x n <+: (q r).word := by
      rw [List.prefix_iff_getElem]
      refine ⟨by simpa [takeSeq_length] using hr', fun k hk => ?_⟩
      rw [takeSeq_getElem]
      exact hx_cyl r k (by rw [takeSeq_length] at hk; exact lt_of_lt_of_le hk hr')
    obtain ⟨y, hy1, hy2⟩ := (q r).nonempty
    exact ⟨y, cyl_antitone_prefix hpre hy1, hy2⟩
  · obtain ⟨r, hr⟩ := hq_meets (Sum.inl ⟨i, hi⟩)
    exact Set.disjoint_left.1 hr (hx_cyl r)

/-- Wrapper for the finite-approximation poset in Miller's Lemma 3. -/
private structure FinPos (x : ℕ → Cantor) : Type where
  elems : Finset ℕ
  depth : ℕ
  nonempty : elems.Nonempty

private instance instPreorderFinPos (x : ℕ → Cantor) : Preorder (FinPos x) where
  le p₁ p₂ :=
    p₂.depth ≤ p₁.depth ∧ p₂.elems ⊆ p₁.elems ∧
    ∀ a ∈ p₁.elems, ∃ b ∈ p₂.elems, ∀ k < p₂.depth, x a k = x b k
  le_refl p := ⟨le_rfl, Subset.rfl, fun a ha => ⟨a, ha, fun _ _ => rfl⟩⟩
  le_trans _ _ _ h12 h23 := by
    refine ⟨h23.1.trans h12.1, h23.2.1.trans h12.2.1, fun a ha => ?_⟩
    obtain ⟨b, hb, hab⟩ := h12.2.2 a ha
    obtain ⟨c, hc, hbc⟩ := h23.2.2 b hb
    exact ⟨c, hc, fun k hk => (hab k (lt_of_lt_of_le hk h23.1)).trans (hbc k hk)⟩

private instance instNonemptyFinPos (x : ℕ → Cantor) : Nonempty (FinPos x) :=
  ⟨⟨{0}, 0, Finset.singleton_nonempty 0⟩⟩

private instance instCountableFinPos (x : ℕ → Cantor) : Countable (FinPos x) :=
  Function.Injective.countable (f := fun p : FinPos x => (p.elems, p.depth)) fun a b h => by
    cases a; cases b; simp_all

/-- Step 3 (Miller Lemma 3): given a monotone countable exhaustion `I = ⋃ n, I n` with each
`#(I n) < covNdC`, any good `Q` contains a good `P ⊆ Q` disjoint from `⋃ i ∈ J, C i` for any
`J` of size `< covNdC`. -/
private lemma exists_good_subset_disjoint {I : Type} {C : I → Set Cantor}
    (hC : ∀ i, IsClosed (C i))
    {I_n : ℕ → Set I} (hI_mono : Monotone I_n) (hI_cov : ∀ i : I, ∃ n, i ∈ I_n n)
    (hI_card : ∀ n, #(I_n n) < covNdC)
    {Q : Set Cantor} (hQ : IsGood C Q)
    {J : Set I} (hJ : #J < covNdC) :
    ∃ P ⊆ Q, IsGood C P ∧ ∀ i ∈ J, Disjoint P (C i) := by
  classical
  -- Substep 3a: build a countable dense subset `H = range x` of `Q`
  let S := {s : List Bool // (cyl s ∩ Q).Nonempty}
  have : Nonempty S := ⟨⟨[], by simpa [cyl_nil] using hQ.nonempty⟩⟩
  obtain ⟨enumS, henumS⟩ := exists_surjective_nat S
  have hpick : ∀ m : ℕ, ∃ y ∈ cyl (enumS m).val ∩ Q, ∀ i ∈ I_n m ∪ J, y ∉ C i := by
    intro m
    have hcard_m : #((I_n m ∪ J : Set I)) < covNdC := by
      refine lt_of_le_of_lt (Cardinal.mk_union_le _ _) ?_
      exact Cardinal.add_lt_of_lt (le_of_lt aleph0_lt_covNdC) (hI_card m) hJ
    exact exists_mem_cyl_inter_good_notMem hC hQ (enumS m).property hcard_m
  choose x hx_mem hx_notC using hpick
  have hxQ : ∀ m, x m ∈ Q := fun m => (hx_mem m).2
  have hx_dense : ∀ s : List Bool, (cyl s ∩ Q).Nonempty → ∃ m : ℕ, x m ∈ cyl s := by
    intro s hs
    obtain ⟨m, hm⟩ := henumS ⟨s, hs⟩
    refine ⟨m, ?_⟩
    have := (hx_mem m).1
    rwa [hm] at this
  have hx_disjJ : ∀ i ∈ J, ∀ m : ℕ, x m ∉ C i := fun i hi m => hx_notC m i (Or.inr hi)
  have hx_fin : ∀ i : I, (range x ∩ C i).Finite := by
    intro i
    obtain ⟨n, hn⟩ := hI_cov i
    refine ((Finset.range n).finite_toSet.image x).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hmC⟩
    refine ⟨m, ?_, rfl⟩
    rw [Finset.mem_coe, Finset.mem_range]
    by_contra hge
    exact hx_notC m i (Or.inl (hI_mono (Nat.le_of_not_lt hge) hn)) hmC
  -- Substep 3b: countable poset of finite approximations `(A, n)`
  let D : J ⊕ ℕ → Set (FinPos x) := Sum.elim
    (fun i => {p : FinPos x | ∀ a ∈ p.elems, Disjoint (cyl (takeSeq (x a) p.depth)) (C i.val)})
    (fun n => {p : FinPos x | n ≤ p.depth ∧
      ∀ a ∈ p.elems, ∃ a' ∈ p.elems, x a' ≠ x a ∧ ∀ k < n, x a' k = x a k})
  have hD : ∀ j (p : FinPos x), ∃ p' ≤ p, p' ∈ D j := by
    rintro (i | n) ⟨A, m, hAne⟩
    · have hL : ∀ a : ℕ, ∃ L : ℕ, ∀ z ∈ PiNat.cylinder (x a) L, z ∉ C i.val :=
        fun a => exists_cylinder_disjoint (hC i.val) (hx_disjJ i.val i.property a)
      choose L hL using hL
      let N := max m (A.sup L)
      refine ⟨⟨A, N, hAne⟩, ⟨le_max_left _ _, Subset.rfl, fun a ha => ⟨a, ha, fun _ _ => rfl⟩⟩,
        fun a ha => ?_⟩
      rw [Set.disjoint_left]
      intro z hz
      refine hL a z ?_
      rw [PiNat.mem_cylinder_iff]
      intro k hk
      exact (mem_cyl_takeSeq_iff.1 hz) k
        (lt_of_lt_of_le hk ((Finset.le_sup ha).trans (le_max_right _ _)))
    · let M := max m n
      have hpart : ∀ a : ℕ, ∃ b : ℕ, x b ≠ x a ∧ ∀ k < M, x b k = x a k := by
        intro a
        have hne : (cyl (takeSeq (x a) M) ∩ Q).Nonempty :=
          ⟨x a, self_mem_cyl_takeSeq (x a) M, hxQ a⟩
        obtain ⟨u, hu, v, hv, huv⟩ := hQ.noIsolated (takeSeq (x a) M) hne
        have ⟨w, hw, hwa⟩ : ∃ w ∈ cyl (takeSeq (x a) M) ∩ Q, w ≠ x a := by
          by_cases hux : u = x a
          · exact ⟨v, hv, fun hvx => huv (hux.trans hvx.symm)⟩
          · exact ⟨u, hu, hux⟩
        have hexk : ∃ k₀, w k₀ ≠ x a k₀ := by
          by_contra hall
          push Not at hall
          exact hwa (funext hall)
        obtain ⟨k₀, hk₀⟩ := hexk
        let L := max M (k₀ + 1)
        obtain ⟨b, hb⟩ := hx_dense (takeSeq w L) ⟨w, self_mem_cyl_takeSeq w L, hw.2⟩
        have hbw := mem_cyl_takeSeq_iff.1 hb
        have hwaM := mem_cyl_takeSeq_iff.1 hw.1
        refine ⟨b, ?_, fun k hk => (hbw k (lt_of_lt_of_le hk (le_max_left _ _))).trans (hwaM k hk)⟩
        intro heq
        have h1 := hbw k₀ (lt_of_lt_of_le (Nat.lt_succ_self k₀) (le_max_right _ _))
        exact hk₀ (h1.symm.trans (congr_fun heq k₀))
      choose b hb_ne hb_eq using hpart
      let B : Finset ℕ := A ∪ A.image b
      have hBne : B.Nonempty := hAne.mono Finset.subset_union_left
      refine ⟨⟨B, M, hBne⟩, ⟨le_max_left _ _, Finset.subset_union_left, ?_⟩,
        le_max_right _ _, ?_⟩
      · intro c hc
        rcases Finset.mem_union.1 hc with hcA | hcI
        · exact ⟨c, hcA, fun _ _ => rfl⟩
        · obtain ⟨a, haA, rfl⟩ := Finset.mem_image.1 hcI
          exact ⟨a, haA, fun k hk => hb_eq a k (lt_of_lt_of_le hk (le_max_left _ _))⟩
      · intro c hc
        rcases Finset.mem_union.1 hc with hcA | hcI
        · exact ⟨b c, Finset.mem_union_right _ (Finset.mem_image_of_mem _ hcA),
            hb_ne c, fun k hk => hb_eq c k (lt_of_lt_of_le hk (le_max_right _ _))⟩
        · obtain ⟨a, haA, rfl⟩ := Finset.mem_image.1 hcI
          exact ⟨a, Finset.mem_union_left _ haA, (hb_ne a).symm,
            fun k hk => (hb_eq a k (lt_of_lt_of_le hk (le_max_right _ _))).symm⟩
  have hcard : #(J ⊕ ℕ) < covNdC := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    exact Cardinal.add_lt_of_lt (le_of_lt aleph0_lt_covNdC) hJ aleph0_lt_covNdC
  obtain ⟨q, hq_anti, hq_meets⟩ := exists_antitone_meets_dense D hD hcard
  -- Substep 3c: take closure of `K = ⋃ r, x '' A r`
  let K : Set Cantor := ⋃ r : ℕ, x '' ((q r).elems : Set ℕ)
  let P : Set Cantor := closure K
  have hK_sub_range : K ⊆ range x := by
    rintro _ ⟨_, ⟨r, rfl⟩, a, -, rfl⟩
    exact ⟨a, rfl⟩
  have hK_sub_Q : K ⊆ Q := by
    rintro _ ⟨_, ⟨r, rfl⟩, a, -, rfl⟩
    exact hxQ a
  have hP_sub_Q : P ⊆ Q := closure_minimal hK_sub_Q hQ.isClosed
  have hP_ne : P.Nonempty := by
    obtain ⟨a, ha⟩ := (q 0).nonempty
    exact ⟨x a, subset_closure (mem_iUnion.2 ⟨0, ⟨a, ha, rfl⟩⟩)⟩
  have hP_sub_union : ∀ r : ℕ, P ⊆ ⋃ b ∈ (q r).elems, cyl (takeSeq (x b) (q r).depth) := by
    intro r
    have hcl : IsClosed (⋃ b ∈ (q r).elems, cyl (takeSeq (x b) (q r).depth)) :=
      (q r).elems.finite_toSet.isClosed_biUnion fun b _ => isClosed_cyl _
    refine closure_minimal ?_ hcl
    intro y hy
    obtain ⟨s, a, ha, rfl⟩ := mem_iUnion.1 hy
    let t := max r s
    have hat : a ∈ (q t).elems := (hq_anti (le_max_right r s)).2.1 ha
    obtain ⟨b, hb, hab⟩ := (hq_anti (le_max_left r s)).2.2 a hat
    exact mem_iUnion₂.2 ⟨b, hb, mem_cyl_takeSeq_iff.2 hab⟩
  have hP_disj : ∀ i ∈ J, Disjoint P (C i) := by
    intro i hi
    obtain ⟨r, hr⟩ := hq_meets (Sum.inl ⟨i, hi⟩)
    rw [Set.disjoint_left]
    intro y hyP
    obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 (hP_sub_union r hyP)
    exact Set.disjoint_left.1 (hr b hb) hyb
  have hP_noIso : ∀ s : List Bool, (cyl s ∩ P).Nonempty →
      ∃ u ∈ cyl s ∩ P, ∃ v ∈ cyl s ∩ P, u ≠ v := by
    intro s ⟨p, hps, hpP⟩
    obtain ⟨y, hycyl, hyK⟩ := mem_closure_iff.1 hpP (cyl s) (isOpen_cyl s) hps
    obtain ⟨r₁, a, ha₁, rfl⟩ := mem_iUnion.1 hyK
    obtain ⟨r₂, hlen, hpair⟩ := hq_meets (Sum.inr s.length)
    let r := max r₁ r₂
    have har : a ∈ (q r).elems := (hq_anti (le_max_left r₁ r₂)).2.1 ha₁
    obtain ⟨b, hb, hab⟩ := (hq_anti (le_max_right r₁ r₂)).2.2 a har
    obtain ⟨b', hb', hne, hbb'⟩ := hpair b hb
    have hxb_cyl : x b ∈ cyl s := by
      intro k hk
      rw [← hab k (lt_of_lt_of_le hk hlen)]
      exact hycyl k hk
    have hxb'_cyl : x b' ∈ cyl s := by
      intro k hk
      rw [hbb' k hk]
      exact hxb_cyl k hk
    exact ⟨x b, ⟨hxb_cyl, subset_closure (mem_iUnion.2 ⟨r₂, ⟨b, hb, rfl⟩⟩)⟩,
      x b', ⟨hxb'_cyl, subset_closure (mem_iUnion.2 ⟨r₂, ⟨b', hb', rfl⟩⟩)⟩, hne.symm⟩
  have hP_nwd : ∀ i : I, ∀ s : List Bool, (cyl s ∩ P).Nonempty →
      ∃ z ∈ cyl s ∩ P, z ∉ C i := by
    intro i s hs
    by_contra hall
    push Not at hall
    have hKfin : (cyl s ∩ K).Finite := by
      refine (hx_fin i).subset ?_
      rintro z ⟨hzs, hzK⟩
      exact ⟨hK_sub_range hzK, hall z ⟨hzs, subset_closure hzK⟩⟩
    have hPsub : cyl s ∩ P ⊆ cyl s ∩ K := by
      have h1 : cyl s ∩ closure K ⊆ closure (cyl s ∩ K) := (isOpen_cyl s).inter_closure
      rwa [hKfin.isClosed.closure_eq] at h1
    have hPfin : (cyl s ∩ P).Finite := hKfin.subset hPsub
    obtain ⟨u, hu⟩ := hs
    let F : Finset Cantor := hPfin.toFinset
    have hdiff : ∀ v : Cantor, ∃ k : ℕ, v ≠ u → v k ≠ u k := by
      intro v
      by_cases hvu : v = u
      · exact ⟨0, fun h => (h hvu).elim⟩
      · have hex : ∃ k, v k ≠ u k := by
          by_contra h
          push Not at h
          exact hvu (funext h)
        obtain ⟨k, hk⟩ := hex
        exact ⟨k, fun _ => hk⟩
    choose k hk using hdiff
    let N := max s.length (F.sup fun v => k v + 1)
    let t := takeSeq u N
    have hts : cyl t ⊆ cyl s :=
      cyl_antitone_prefix (prefix_takeSeq_of_mem_cyl hu.1 (le_max_left _ _))
    have htne : (cyl t ∩ P).Nonempty := ⟨u, self_mem_cyl_takeSeq u N, hu.2⟩
    obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hP_noIso t htne
    have ⟨v, hv, hvu⟩ : ∃ v ∈ cyl t ∩ P, v ≠ u := by
      by_cases h1 : y₁ = u
      · exact ⟨y₂, hy₂, fun h2 => hne (h1.trans h2.symm)⟩
      · exact ⟨y₁, hy₁, h1⟩
    have hvF : v ∈ F := hPfin.mem_toFinset.2 ⟨hts hv.1, hv.2⟩
    have hkvN : k v < N := lt_of_lt_of_le (Nat.lt_succ_self (k v))
      ((Finset.le_sup (f := fun v => k v + 1) hvF).trans (le_max_right _ _))
    exact hk v hvu ((mem_cyl_takeSeq_iff.1 hv.1) (k v) hkvN)
  exact ⟨P, hP_sub_Q, ⟨isClosed_closure, hP_ne, hP_noIso, hP_nwd⟩, hP_disj⟩

/-! ### Step 4: Main theorem (`cf(cov(ℳ))` cannot be countable) -/

/-- Verified resolution of TBE-OP-0203: `cov(ℳ)` cannot have countable cofinality (Miller 1982,
Theorem 1). -/
public theorem disproved : ¬ CofCovMeagreCanBeCountable := by
  rintro ⟨μ, hμ_lt, hμ_sup⟩
  rw [covMeagre_eq_covNdC] at hμ_lt hμ_sup
  obtain ⟨ℱ, hℱ, hcov, hcard⟩ := exists_cover_covNdC
  let I : Type := ℱ
  let C : I → Set Cantor := Subtype.val
  have hC_closed : ∀ i : I, IsClosed (C i) := fun i => (hℱ i.val i.property).1
  have hC_nwd : ∀ i : I, IsNowhereDense (C i) := fun i => (hℱ i.val i.property).2
  -- Decompose `I` as an increasing countable union of sets of cardinality `< covNdC`
  have hle_sigma : covNdC ≤ #(Σ n : ℕ, (μ n).out) := by
    rw [← hμ_sup]
    refine ciSup_le fun n => ?_
    calc μ n = #(μ n).out := (Cardinal.mk_out (μ n)).symm
      _ ≤ #(Σ k : ℕ, (μ k).out) := by
        have hinj : Function.Injective
            (fun y : (μ n).out => (⟨n, y⟩ : Σ k : ℕ, (μ k).out)) := by
          intro a b h
          simpa using h
        exact Cardinal.mk_le_of_injective hinj
  have hI_le : #I ≤ #(Σ n : ℕ, (μ n).out) := by
    change #ℱ ≤ _
    rwa [hcard]
  obtain ⟨f⟩ := (Cardinal.le_def _ _).1 hI_le
  let I_n : ℕ → Set I := fun n => {i : I | (f i).1 ≤ n}
  have hI_mono : Monotone I_n := fun m n hmn i hi => le_trans hi hmn
  have hI_cov : ∀ i : I, ∃ n, i ∈ I_n n := fun i => ⟨(f i).1, show (f i).1 ≤ (f i).1 from le_rfl⟩
  have hlayer_le : ∀ k : ℕ, #({i : I | (f i).1 = k} : Set I) ≤ μ k := by
    intro k
    have hinj : Function.Injective (fun i : {i : I | (f i).1 = k} =>
        cast (congrArg (fun m => (μ m).out) i.property) (f i.val).2) := by
      intro a b hab
      apply Subtype.ext
      apply f.injective
      exact Sigma.ext (a.property.trans b.property.symm) (by
        have h1 : HEq (cast (congrArg (fun m => (μ m).out) a.property) (f a.val).2) (f a.val).2 :=
          cast_heq _ _
        have h2 : HEq (cast (congrArg (fun m => (μ m).out) b.property) (f b.val).2) (f b.val).2 :=
          cast_heq _ _
        exact h1.symm.trans ((heq_of_eq hab).trans h2))
    calc #({i : I | (f i).1 = k} : Set I) ≤ #(μ k).out := Cardinal.mk_le_of_injective hinj
      _ = μ k := Cardinal.mk_out (μ k)
  have hI_card : ∀ n : ℕ, #(I_n n) < covNdC := by
    intro n
    induction n with
    | zero =>
      have heq : I_n 0 = {i : I | (f i).1 = 0} := by
        ext i; simp [I_n]
      rw [heq]
      exact lt_of_le_of_lt (hlayer_le 0) (hμ_lt 0)
    | succ n ih =>
      have heq : I_n (n + 1) = I_n n ∪ {i : I | (f i).1 = n + 1} := by
        ext i
        simp only [I_n, mem_ofPred_eq, mem_union]
        omega
      rw [heq]
      exact lt_of_le_of_lt (Cardinal.mk_union_le _ _)
        (Cardinal.add_lt_of_lt (le_of_lt aleph0_lt_covNdC) ih
          (lt_of_le_of_lt (hlayer_le (n + 1)) (hμ_lt (n + 1))))
  -- Base case: `univ` is good
  have hgood_univ : IsGood C univ := by
    refine ⟨isClosed_univ, univ_nonempty, ?_, ?_⟩
    · intro s _
      let x₀ : Cantor := fun i => if h : i < s.length then s[i] else false
      let x₁ : Cantor := fun i => if h : i < s.length then s[i] else true
      refine ⟨x₀, ⟨fun i hi => by simp [x₀, hi], trivial⟩,
        x₁, ⟨fun i hi => by simp [x₁, hi], trivial⟩, ?_⟩
      intro heq
      have h := congr_fun heq s.length
      simp [x₀, x₁] at h
    · intro i s _
      by_contra hall
      push Not at hall
      have hsub : cyl s ⊆ interior (C i) :=
        interior_maximal (fun x hx => hall x ⟨hx, trivial⟩) (isOpen_cyl s)
      rw [← (hC_closed i).closure_eq, hC_nwd i] at hsub
      let x₀ : Cantor := fun k => if h : k < s.length then s[k] else false
      exact hsub (show x₀ ∈ cyl s from fun k hk => by simp [x₀, hk])
  -- Inductively shrink good sets to avoid `I_n n`
  have hstep : ∀ (n : ℕ) (Q : {Q : Set Cantor // IsGood C Q}),
      ∃ P : {P : Set Cantor // IsGood C P},
        P.val ⊆ Q.val ∧ ∀ i ∈ I_n n, Disjoint P.val (C i) := by
    intro n Q
    obtain ⟨P, hPQ, hPgood, hPdisj⟩ :=
      exists_good_subset_disjoint hC_closed hI_mono hI_cov hI_card Q.property (hI_card n)
    exact ⟨⟨P, hPgood⟩, hPQ, hPdisj⟩
  choose next hnext_sub hnext_disj using hstep
  let P : ℕ → {Q : Set Cantor // IsGood C Q} :=
    Nat.rec ⟨univ, hgood_univ⟩ (fun n Q => next n Q)
  have hP_anti : Antitone (fun n => (P n).val) :=
    antitone_nat_of_succ_le fun n => hnext_sub n (P n)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n => (P n).val)
    (fun n => hP_anti (Nat.le_succ n))
    (fun n => (P n).property.nonempty)
    (P 0).property.isClosed.isCompact
    (fun n => (P n).property.isClosed)
  have hz_cov : z ∈ ⋃₀ ℱ := hcov ▸ mem_univ z
  obtain ⟨F, hF, hzF⟩ := mem_sUnion.1 hz_cov
  let i : I := ⟨F, hF⟩
  obtain ⟨n, hn⟩ := hI_cov i
  have hzP : z ∈ (P (n + 1)).val := mem_iInter.1 hz (n + 1)
  exact Set.disjoint_left.1 (hnext_disj n (P n) i hn) hzP hzF

end TopologyByExample.OpenProblems.Solutions.TbeOp0203

end _Consolidated_002

-- Source: TbeOp1003/NullAdditive.lean
section _Consolidated_003

/-!
# Sets with small covers are null-additive

Machinery towards TBE-OP-1003, the catalogue statement
`TopologyByExample.OpenProblems.SelectionAndReals.NullAdditiveProductClosed`: if `X` and `Y` are
null-additive subsets of the line, is `X ×ˢ Y` null-additive in the plane? This file does not
resolve the problem. It proves the sufficiency direction of the covering characterization of
null-additivity, and that it is preserved by products:

* `isNull2_add_of_hasSmallCovers2`: if `Z` has planar small covers (`HasSmallCovers2 h Z`) then
  `Z + N` is null for every planar null set `N`;
* `nullAdditiveProduct_of_covers`: if `X` and `Y` are countable unions of sets with small covers
  (`HasSmallCovers`), then `X ×ˢ Y` is null-additive in the plane, in exactly the form of the
  conclusion of the catalogue statement.

The converse direction for the line, in the box-counting form `IsBoxNull` of the file
`BoxNull`, is proved in the file `Necessity`; the two together give TBE-OP-1003.

The proof of `isNull2_add_of_hasSmallCovers2` is a direct Borel–Cantelli argument of our own;
O. Zindulka's preprint *Null-additive sets and packing measures* argues through packing measures
instead, and the result corresponds to the sufficiency half of its characterization. From a null set
`N` take one sequence of open rectangles `R j` with summable areas covering every point of `N`
infinitely often. Cut the indices into consecutive finite blocks `J n` whose total area is at most
`2⁻ⁿ / (9 (h n + 1))`, and let `ε n` be at most every side of the nonempty rectangles of `J n`. If
`F n` is an `ε n`-net of `Z` with at most `h n` points, then every `q + t` with `q ∈ Z`, `t ∈ N`
lies, for infinitely many `n`, in a translate `y + R j` (`y ∈ F n`, `j ∈ J n`) enlarged by `ε n` on
each side; these enlarged translates have total area at most `2⁻ⁿ`, so their upper limit is null.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- The catalogue statement of TBE-OP-1003, written with `IsNull1` and `IsNull2`. -/
theorem nullAdditiveProductClosed_iff :
    SelectionAndReals.NullAdditiveProductClosed ↔ ∀ X Y : Set ℝ,
      (∀ N : Set ℝ, IsNull1 N → IsNull1 {z : ℝ | ∃ x ∈ X, ∃ t ∈ N, z = x + t}) →
      (∀ N : Set ℝ, IsNull1 N → IsNull1 {z : ℝ | ∃ y ∈ Y, ∃ t ∈ N, z = y + t}) →
      ∀ N : Set (ℝ × ℝ), IsNull2 N →
        IsNull2 {p : ℝ × ℝ | ∃ q ∈ X ×ˢ Y, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} :=
  Iff.rfl

/-- A set lying, for every `n₀`, in the union of the sets `W n`, `n ≥ n₀`, is null provided each
`W n` has a cover with bound `2⁻ⁿ`. -/
theorem isNull2_of_frequently {S : Set (ℝ × ℝ)} {W : ℕ → Set (ℝ × ℝ)}
    (hW : ∀ n, RectCover (W n) ((1 / 2 : ℝ) ^ n))
    (hS : ∀ z ∈ S, ∀ n₀, ∃ n ≥ n₀, z ∈ W n) : IsNull2 S := by
  refine isNull2_iff_rectCover.2 fun δ hδ => ?_
  obtain ⟨n₀, hn₀⟩ := exists_pow_lt_of_lt_one (half_pos hδ) (by norm_num : (1 / 2 : ℝ) < 1)
  have hsum : Summable fun m : ℕ => (1 / 2 : ℝ) ^ (n₀ + m) := by
    simp_rw [pow_add]
    exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have htsum : ∑' m : ℕ, (1 / 2 : ℝ) ^ (n₀ + m) = 2 * (1 / 2 : ℝ) ^ n₀ := by
    simp_rw [pow_add]
    rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]; ring
  refine (rectCover_iUnion (N := fun m => W (n₀ + m)) (fun m => hW (n₀ + m)) hsum
    (fun m => by positivity)).mono (fun z hz => ?_) (by rw [htsum]; linarith)
  obtain ⟨n, hn, hzn⟩ := hS z hz n₀
  exact mem_iUnion.2 ⟨n - n₀, by rwa [Nat.add_sub_cancel' hn]⟩

/-- A finite set of indices admits a positive lower bound for a positive function on it. -/
theorem exists_pos_le_finset (s : Finset ℕ) (φ : ℕ → ℝ) (hφ : ∀ j, 0 < φ j) :
    ∃ ε > 0, ∀ j ∈ s, ε ≤ φ j := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert j s _ ih =>
    obtain ⟨ε, hε, hle⟩ := ih
    refine ⟨min ε (φ j), lt_min hε (hφ j), fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (hle i hi)

/-- For a strictly increasing `jb : ℕ → ℕ`, every `j ≥ jb M` lies in a block
`[jb n, jb (n + 1))` with `n ≥ M`. -/
theorem exists_block {jb : ℕ → ℕ} (hjb : StrictMono jb) {M j : ℕ} (hj : jb M ≤ j) :
    ∃ n ≥ M, jb n ≤ j ∧ j < jb (n + 1) := by
  classical
  have hex : ∃ p, j < jb p := ⟨j + 1, lt_of_lt_of_le (Nat.lt_succ_self j) (hjb.le_apply)⟩
  have hpj : j < jb (Nat.find hex) := Nat.find_spec hex
  have hMp : M < Nat.find hex := by
    by_contra hcon
    exact absurd (lt_of_lt_of_le hpj (hjb.monotone (not_lt.1 hcon))) (not_lt.2 hj)
  obtain ⟨n, hn⟩ : ∃ n, Nat.find hex = n + 1 := ⟨Nat.find hex - 1, by omega⟩
  refine ⟨n, by omega, not_lt.1 (Nat.find_min hex (by omega)), hn ▸ hpj⟩

/-- **The Borel–Cantelli core.** For a null set `N` and a bound `h` there are scales `ε n > 0`
such that `Z + N` is null whenever every point of `Z` is, for all large `n`, within `ε n` (in
both coordinates) of one of the points `y n i`, `i < h n`. -/
theorem isNull2_add_core (h : ℕ → ℕ) {N : Set (ℝ × ℝ)} (hN : IsNull2 N) :
    ∃ ε : ℕ → ℝ, (∀ n, 0 < ε n) ∧ ∀ (Z : Set (ℝ × ℝ)) (y : ℕ → ℕ → ℝ × ℝ),
      (∀ z ∈ Z, ∀ᶠ n in atTop, ∃ i < h n, |z.1 - (y n i).1| < ε n ∧ |z.2 - (y n i).2| < ε n) →
      IsNull2 {p : ℝ × ℝ | ∃ q ∈ Z, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} := by
  classical
  obtain ⟨a, b, c, d, hab, hsumm, hfreq⟩ := hN.exists_frequently
  set α : ℕ → ℝ := fun j => (b j - a j) * (d j - c j) with hα_def
  have hα0 : ∀ j, 0 ≤ α j := fun j =>
    mul_nonneg (sub_nonneg.2 (hab j).1) (sub_nonneg.2 (hab j).2)
  -- block boundaries
  set cn : ℕ → ℝ := fun n => (1 / 2 : ℝ) ^ n / (9 * ((h n : ℝ) + 1)) with hcn_def
  have hcn : ∀ n, 0 < cn n := fun n => by positivity
  have htail : ∀ n, ∃ g : ℕ, ∀ m ≥ g, ∑' k, α (k + m) ≤ cn n := fun n =>
    eventually_atTop.1 ((tendsto_sum_nat_add α).eventually (ge_mem_nhds (hcn n)))
  choose g hg using htail
  set jb : ℕ → ℕ := fun n => n + ∑ i ∈ range (n + 1), g i with hjb_def
  have hjb : StrictMono jb := strictMono_nat_of_lt_succ fun n => by
    simp only [jb, Finset.sum_range_succ _ (n + 1)]; omega
  have hjbg : ∀ n, g n ≤ jb n := fun n => by
    have := Finset.single_le_sum (f := g) (fun i _ => Nat.zero_le _)
      (Finset.self_mem_range_succ n)
    simp only [jb]; omega
  set L : ℕ → ℕ := fun n => jb (n + 1) - jb n with hL_def
  have hblock : ∀ n, ∑ k ∈ range (L n), α (jb n + k) ≤ cn n := by
    intro n
    calc ∑ k ∈ range (L n), α (jb n + k) = ∑ k ∈ range (L n), α (k + jb n) := by
          simp_rw [add_comm (jb n)]
      _ ≤ ∑' k, α (k + jb n) :=
          ((summable_nat_add_iff (jb n)).2 hsumm).sum_le_tsum _ fun k _ => hα0 _
      _ ≤ cn n := hg n (jb n) (hjbg n)
  -- the scales `ε n`
  set nd : ℕ → Prop := fun j => a j < b j ∧ c j < d j with hnd_def
  set φ : ℕ → ℝ := fun j => if nd j then min (b j - a j) (d j - c j) else 1 with hφ_def
  have hφ : ∀ j, 0 < φ j := fun j => by
    simp only [φ]; split_ifs with hj
    · exact lt_min (sub_pos.2 hj.1) (sub_pos.2 hj.2)
    · exact one_pos
  have hε := fun n => exists_pos_le_finset (range (L n)) (fun k => φ (jb n + k)) fun k => hφ _
  choose ε hεpos hεle using hε
  refine ⟨ε, hεpos, fun Z y hy => ?_⟩
  -- the enlarged translated rectangles
  let A : ℕ → ℕ → ℕ → ℝ := fun n i k =>
    if nd (jb n + k) then (y n i).1 + a (jb n + k) - ε n else 0
  let B : ℕ → ℕ → ℕ → ℝ := fun n i k =>
    if nd (jb n + k) then (y n i).1 + b (jb n + k) + ε n else 0
  let C : ℕ → ℕ → ℕ → ℝ := fun n i k =>
    if nd (jb n + k) then (y n i).2 + c (jb n + k) - ε n else 0
  let D : ℕ → ℕ → ℕ → ℝ := fun n i k =>
    if nd (jb n + k) then (y n i).2 + d (jb n + k) + ε n else 0
  let W : ℕ → Set (ℝ × ℝ) := fun n => {z | ∃ i < h n, ∃ k < L n,
    z ∈ Ioo (A n i k) (B n i k) ×ˢ Ioo (C n i k) (D n i k)}
  have hW : ∀ n, RectCover (W n) ((1 / 2 : ℝ) ^ n) := by
    intro n
    have hterm : ∀ i, ∀ k < L n,
        (B n i k - A n i k) * (D n i k - C n i k) ≤ 9 * α (jb n + k) := by
      intro i k hkL
      by_cases hk : nd (jb n + k)
      · simp only [A, B, C, D, hk, ↓reduceIte, α]
        have h1 := hεle n k (Finset.mem_range.2 hkL)
        simp only [φ, hk, ↓reduceIte, le_min_iff] at h1
        have e1 : (y n i).1 + b (jb n + k) + ε n - ((y n i).1 + a (jb n + k) - ε n)
            ≤ 3 * (b (jb n + k) - a (jb n + k)) := by linarith
        have e2 : (y n i).2 + d (jb n + k) + ε n - ((y n i).2 + c (jb n + k) - ε n)
            ≤ 3 * (d (jb n + k) - c (jb n + k)) := by linarith
        have := mul_le_mul e1 e2 (by linarith [hεpos n, hk.2]) (by linarith [hk.1])
        linarith
      · simp only [A, B, C, D, hk, ↓reduceIte, sub_self, mul_zero]
        exact mul_nonneg (by norm_num) (hα0 _)
    refine rectCover_of_finite (H := h n) (L := L n) (fun i k => ?_) (fun z hz => hz) ?_
    · by_cases hk : nd (jb n + k)
      · simp only [A, B, C, D, hk, ↓reduceIte]
        constructor <;> linarith [hεpos n, hk.1, hk.2]
      · simp only [A, B, C, D, hk, ↓reduceIte]; exact ⟨le_rfl, le_rfl⟩
    · calc ∑ i ∈ range (h n), ∑ k ∈ range (L n), (B n i k - A n i k) * (D n i k - C n i k)
          ≤ ∑ i ∈ range (h n), ∑ k ∈ range (L n), 9 * α (jb n + k) :=
            Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun k hk =>
              hterm i k (Finset.mem_range.1 hk)
        _ = (h n : ℝ) * 9 * ∑ k ∈ range (L n), α (jb n + k) := by
            rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← Finset.mul_sum]; ring
        _ ≤ (h n : ℝ) * 9 * cn n := by gcongr; exact hblock n
        _ = (1 / 2 : ℝ) ^ n * ((h n : ℝ) / ((h n : ℝ) + 1)) := by
            simp only [cn]; field_simp
        _ ≤ (1 / 2 : ℝ) ^ n :=
            mul_le_of_le_one_right (by positivity) (div_le_one_of_le₀ (by linarith)
              (by positivity))
  refine isNull2_of_frequently hW ?_
  rintro _ ⟨q, hq, t, ht, rfl⟩ n₀
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 (hy q hq)
  obtain ⟨j, hj, htj⟩ := hfreq t ht (jb (max n₀ N₁))
  obtain ⟨n, hn, hjn₁, hjn₂⟩ := exists_block hjb hj
  obtain ⟨i, hi, h₁, h₂⟩ := hN₁ n ((le_max_right _ _).trans hn)
  obtain ⟨⟨ha, hb⟩, hc, hd⟩ := htj
  have hjk : jb n + (j - jb n) = j := Nat.add_sub_cancel' hjn₁
  have hnd : nd j := ⟨ha.trans hb, hc.trans hd⟩
  refine ⟨n, (le_max_left _ _).trans hn, i, hi, j - jb n, by simp only [L]; omega, ?_⟩
  simp only [A, B, C, D, hjk, hnd, ↓reduceIte, Set.mem_prod, Set.mem_Ioo]
  rw [abs_lt] at h₁ h₂
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [h₁.1, h₁.2, h₂.1, h₂.2]

/-- **Sets with small covers are null-additive.** If `Z` has planar small covers with some bound
`h`, then `Z + N` is null for every null set `N`. -/
theorem isNull2_add_of_hasSmallCovers2 {h : ℕ → ℕ} {Z N : Set (ℝ × ℝ)}
    (hZ : HasSmallCovers2 h Z) (hN : IsNull2 N) :
    IsNull2 {p : ℝ × ℝ | ∃ q ∈ Z, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} := by
  obtain ⟨ε, hεpos, hcore⟩ := isNull2_add_core h hN
  obtain ⟨y, hy⟩ := hZ.exists_seq ε hεpos
  exact hcore Z y hy

/-- **Countable unions of sets with small covers have null-additive products.** If `X` and `Y`
are each covered by countably many sets with small covers, then `X ×ˢ Y + N` is null for every
planar null set `N`. This is the conclusion of the catalogue statement of TBE-OP-1003 for such
`X` and `Y`. -/
theorem nullAdditiveProduct_of_covers {X Y : Set ℝ} {S T : ℕ → Set ℝ}
    (hX : X ⊆ ⋃ m, S m) (hY : Y ⊆ ⋃ m, T m)
    (hS : ∀ m, ∃ h, HasSmallCovers h (S m)) (hT : ∀ m, ∃ h, HasSmallCovers h (T m))
    {N : Set (ℝ × ℝ)} (hN : IsNull2 N) :
    IsNull2 {p : ℝ × ℝ | ∃ q ∈ X ×ˢ Y, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)} := by
  choose hS hS' using hS
  choose hT hT' using hT
  refine (isNull2_iUnion (S := fun j => {p : ℝ × ℝ | ∃ q ∈ S (Nat.unpair j).1 ×ˢ
      T (Nat.unpair j).2, ∃ t ∈ N, p = (q.1 + t.1, q.2 + t.2)}) fun j =>
      isNull2_add_of_hasSmallCovers2 ((hS' _).prod (hT' _)) hN).mono ?_
  rintro _ ⟨q, ⟨hq₁, hq₂⟩, t, ht, rfl⟩
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hX hq₁)
  obtain ⟨m', hm'⟩ := mem_iUnion.1 (hY hq₂)
  exact mem_iUnion.2 ⟨Nat.pair m m', q, by simpa [Nat.unpair_pair] using And.intro hm hm',
    t, ht, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1003

end
end _Consolidated_003

-- Source: TbeOp3028.lean
section _Consolidated_004

/-!
# TBE-OP-3028: under CH there is a `γ`-subgroup of `ℤ^ℕ` of cardinality `𝔠`

TBE-OP-3028 (Tsaban, *Selection principles and special sets of reals*, Problem 10.7) asks whether
CH implies that some additive subgroup of `ℤ^ℕ` of cardinality `𝔠` is a `γ`-space (`S₁(Ω, Γ)`).
Orenshtein and Tsaban answered yes (Section 5, from Theorem 3.6 and Theorem 5.2; `𝔭 = 𝔟` suffices),
and Update 17 of the arXiv version of Tsaban's survey records this.

The construction is in `TopologyByExample.SelectionPrinciples.exists_omegaGamma_addSubgroup_of_ch`:
under CH, `T ∪ [ℕ]^{<ω}` for a sparse tower `T` of length `ω₁` is an `Ω_Γ` subset of the Cantor
space (the case of Orenshtein–Tsaban's Theorem 3.6 needed here), its copy in `ℤ^ℕ` generates an
`Ω_Γ` subgroup (after their Theorem 5.2), and `Ω_Γ` coincides with `S₁(Ω, Γ)` in `T₁` spaces.

Problem 10.7 also asks, more strongly, for a subgroup with the Borel property `S₁(B_Ω, B_Γ)`;
the catalogued statement is the `S₁(Ω, Γ)` part, which is what is proved here.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Sections 3 and 5.
* B. Tsaban, *Selection principles and special sets of reals*, in Open Problems in Topology II
  (2007); arXiv math/0609601v5, Problem 10.7 and Update 17.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3028

/-- **TBE-OP-3028** (Orenshtein–Tsaban): CH implies that there is an additive subgroup of `ℤ^ℕ`
of cardinality `𝔠` which is a `γ`-space. -/
theorem proved : SelectionAndReals.CHImpliesGammaSubgroupOfIntPowNatOfCardC := by
  intro hCH
  obtain ⟨G, hcard, hG⟩ := exists_omegaGamma_addSubgroup_of_ch hCH
  exact ⟨G, ⟨G.zero_mem, fun _ ha _ hb => G.add_mem ha hb, fun _ ha => G.neg_mem ha⟩, hcard,
    omegaGamma_iff_isGammaSpace.1 hG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3028

end
end _Consolidated_004
