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
# `TBE-OP-2175` (extracted from `SelectionAndRealsPart02`)

Extracted so `SelectionAndRealsPart02` does not wait on
`Axioms.Independence.CardinalCharacteristics`.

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
