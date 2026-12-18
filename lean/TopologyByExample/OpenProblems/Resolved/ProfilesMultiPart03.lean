/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Order.FixedPoints
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.PolishProfiles
public import TopologyByExample.Theorems.ParacompactRealcompactness
import TopologyByExample.Spaces.HighDimDispersionPolishSpace

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.ProfilesMultiPart03`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyProfilesPLots.lean
section _Consolidated_001

/-!
# A non-realcompact, non-metacompact linearly ordered P-space (`PLots`)

We construct a linearly ordered topological space `PLots` in ZFC that is simultaneously a P-space,
anticompact, sequentially discrete, completely normal, non-realcompact, and non-metacompact:

- Let `AntiLex` be the finitely supported functions `OmegaOne →₀ ℤ` ordered anti-lexicographically
  (comparing at the maximum coordinate where two functions differ). Every point of `AntiLex` has
  an immediate predecessor (`m - e₀`) and immediate successor (`m + e₀`), yet `AntiLex` has
  coinitiality `> ℵ₀` (bounded below by `-e_α` for `α` above all supports).
- Let `OmegaTwo := (Ordinal.omega 2).ToType`, and define `PLots` as the subspace of
  `OmegaTwo ×ₗ WithBot AntiLex` consisting of all `(α, ↑m)` together with `(α, ⊥)` for those
  `α : OmegaTwo` that are limits of uncountable cofinality (`IsOmegaOneLimit α`), equipped with
  its intrinsic order topology.
- Every `(α, ↑m)` is isolated, while every `(α, ⊥)` has a neighborhood basis of open intervals
  `Ioo (γ, ↑0) (α, ↑(-e_δ))` (`γ < α`, `δ : OmegaOne`), giving `PSpace`, `AnticompactSpace`,
  `SequentiallyDiscreteSpace`, and `CompletelyNormalSpace`.
- A direct pressing-down lemma on `IsOmegaOneLimit` in `OmegaTwo` shows that every continuous
  function `PLots → ℝ` is eventually constant on a tail `Ioi (γ₀, ↑0)` (yielding
  `¬ RealcompactSpace PLots`), and that the open cover `{Iio (α, ↑0) | α : OmegaTwo}` admits no
  point-finite open refinement (yielding `¬ MetacompactSpace PLots`).

This resolves five open problems in ZFC:
`TBE-OP-7500`, `TBE-OP-7509`, `TBE-OP-7635`, `TBE-OP-7902`, and `TBE-OP-8872`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Cardinal Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesPLots

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: The ordinal `ω₂` as a small type -/

/-- The ordinal `ω₂` as `(Order.succ ℵ₁).ord`. -/
noncomputable abbrev ordTwo : Ordinal.{0} := (Order.succ (Cardinal.aleph 1)).ord

/-- The ordinals strictly below `ω₂` as a type in `Type`. -/
def OmegaTwo : Type := ordTwo.ToType

namespace OmegaTwo

noncomputable instance instLinearOrder : LinearOrder OmegaTwo :=
  inferInstanceAs (LinearOrder ordTwo.ToType)

instance instWellFoundedLT : WellFoundedLT OmegaTwo :=
  inferInstanceAs (WellFoundedLT ordTwo.ToType)

/-- Order isomorphism between `Set.Iio ordTwo` and `OmegaTwo`. -/
noncomputable def mkIso : Set.Iio ordTwo ≃o OmegaTwo :=
  Ordinal.ToType.mk

/-- Underlying ordinal of an element of `OmegaTwo`. -/
noncomputable def toOrd (x : OmegaTwo) : Ordinal.{0} := (mkIso.symm x).val

theorem toOrd_lt (x : OmegaTwo) : toOrd x < ordTwo := (mkIso.symm x).property

theorem toOrd_lt_iff {x y : OmegaTwo} : toOrd x < toOrd y ↔ x < y := by
  change (mkIso.symm x) < (mkIso.symm y) ↔ x < y
  exact mkIso.symm.lt_iff_lt

theorem toOrd_le_iff {x y : OmegaTwo} : toOrd x ≤ toOrd y ↔ x ≤ y := by
  change (mkIso.symm x) ≤ (mkIso.symm y) ↔ x ≤ y
  exact mkIso.symm.le_iff_le

noncomputable instance instOrderBot : OrderBot OmegaTwo where
  bot := mkIso ⟨0, Cardinal.ord_pos.mpr (by
    exact lt_of_lt_of_le (Cardinal.aleph_pos 1) (Order.le_succ _))⟩
  bot_le x := mkIso.le_symm_apply.1 (show (0 : Ordinal.{0}) ≤ toOrd x from zero_le)

noncomputable instance instConditionallyCompleteLinearOrderBot :
    ConditionallyCompleteLinearOrderBot OmegaTwo :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot OmegaTwo

/-- Strict successor in `OmegaTwo`. -/
noncomputable def succ (x : OmegaTwo) : OmegaTwo :=
  mkIso ⟨Order.succ (toOrd x), by
    rw [mem_Iio, ordTwo, Cardinal.lt_ord]
    have hx : (toOrd x).card < Order.succ (Cardinal.aleph 1) :=
      Cardinal.lt_ord.mp (toOrd_lt x)
    have hle : (toOrd x).card ≤ Cardinal.aleph 1 := Order.le_of_lt_succ hx
    have hsc : (Order.succ (toOrd x)).card = (toOrd x).card + 1 := by
      rw [Order.succ_eq_add_one, Ordinal.card_add, Ordinal.card_one]
    rw [hsc]
    have h1 : (toOrd x).card + 1 ≤ Cardinal.aleph 1 + 1 := add_le_add hle le_rfl
    have h2 : Cardinal.aleph 1 + 1 = Cardinal.aleph 1 :=
      Cardinal.add_eq_left (Cardinal.aleph0_le_aleph 1)
        (Cardinal.one_le_aleph0.trans (Cardinal.aleph0_le_aleph 1))
    rw [h2] at h1
    exact lt_of_le_of_lt h1 (Order.lt_succ _)⟩

theorem lt_succ (x : OmegaTwo) : x < succ x := by
  rw [← toOrd_lt_iff]
  simp only [toOrd, succ, Order.succ_eq_add_one, OrderIso.symm_apply_apply, lt_add_iff_pos_right,
      Order.lt_one_iff]

theorem succ_le_of_lt {x y : OmegaTwo} (h : x < y) : succ x ≤ y := by
  rw [← toOrd_le_iff]
  have h' : toOrd x < toOrd y := toOrd_lt_iff.mpr h
  simpa only [toOrd, succ, Order.succ_eq_add_one, OrderIso.symm_apply_apply, Order.add_one_le_iff,
      Subtype.coe_lt_coe, OrderIso.lt_iff_lt, gt_iff_lt] using Order.succ_le_of_lt h'

/-- Every `OmegaOne`-indexed family in `OmegaTwo` is strictly bounded above. -/
theorem exists_gt_of_omegaOne (f : OmegaOne → OmegaTwo) :
    ∃ b : OmegaTwo, ∀ i : OmegaOne, f i < b := by
  have hreg : (Order.succ (Cardinal.aleph 1)).IsRegular :=
    Cardinal.isRegular_succ (Cardinal.aleph0_le_aleph 1)
  have hmk : #OmegaOne < ordTwo.cof := by
    rw [ordTwo, hreg.cof_ord]
    have h1 : #OmegaOne = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [h1]
    exact Order.lt_succ _
  have hlt : ⨆ i : OmegaOne, toOrd (f i) < ordTwo := by
    have h := Ordinal.lift_iSup_lt_of_lt_cof (by simpa using hmk) (fun i ↦ toOrd_lt (f i))
    simpa only [gt_iff_lt] using h
  let s : OmegaTwo := mkIso ⟨⨆ i : OmegaOne, toOrd (f i), hlt⟩
  refine ⟨succ s, fun i ↦ lt_of_le_of_lt ?_ (lt_succ s)⟩
  rw [← toOrd_le_iff]
  have hbdd : BddAbove (range fun j : OmegaOne ↦ toOrd (f j)) :=
    ⟨ordTwo, by rintro _ ⟨j, rfl⟩; exact (toOrd_lt (f j)).le⟩
  simpa [s, toOrd] using le_ciSup hbdd i

/-- Every finite set in `OmegaTwo` is strictly bounded above. -/
theorem exists_gt_of_finite {S : Set OmegaTwo} (hS : S.Finite) :
    ∃ b : OmegaTwo, ∀ x ∈ S, x < b := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨⊥, fun _ h ↦ False.elim h⟩
  · obtain ⟨m, _, hm⟩ := hS.exists_maximal hne
    refine ⟨succ m, fun x hx ↦ lt_of_le_of_lt ?_ (lt_succ m)⟩
    by_contra hlt
    exact not_le_of_gt (not_le.mp hlt) (hm hx (not_le.mp hlt).le)

/-- An element `α : OmegaTwo` is an `ω₁`-limit if it has no immediate predecessor and every
countable sequence strictly below `α` is strictly bounded below `α`. -/
def IsOmegaOneLimit (α : OmegaTwo) : Prop :=
  (∃ β, β < α) ∧ (∀ β < α, ∃ γ < α, β < γ) ∧
    (∀ u : ℕ → OmegaTwo, (∀ n, u n < α) → ∃ γ < α, ∀ n, u n < γ)

/-- Pressing-down lemma on `IsOmegaOneLimit` in `OmegaTwo`: any regressive function on
`ω₁`-limits is bounded by some `γ₀ : OmegaTwo` on an unbounded set of `ω₁`-limits. -/
theorem pressing_down (f : ∀ α : OmegaTwo, IsOmegaOneLimit α → OmegaTwo)
    (hreg : ∀ α (hα : IsOmegaOneLimit α), f α hα < α) :
    ∃ γ₀ : OmegaTwo, ∀ β : OmegaTwo, ∃ (α : OmegaTwo) (hα : IsOmegaOneLimit α),
      β < α ∧ f α hα ≤ γ₀ := by
  classical
  by_contra h
  push Not at h
  choose bound hbound using h
  let wf1 : WellFounded (fun a b : OmegaOne ↦ a < b) := wellFounded_lt
  let δ : OmegaOne → OmegaTwo := wf1.fix fun ξ rec ↦
    if hbot : ξ = ⊥ then
      ⊥
    else if hsucc : ∃ η : OmegaOne, η < ξ ∧ ∀ ζ, η < ζ → ξ ≤ ζ then
      let prev := rec hsucc.choose hsucc.choose_spec.1
      succ prev ⊔ succ (bound prev)
    else
      sSup {x : OmegaTwo | ∃ η : OmegaOne, ∃ hη : η < ξ, x = rec η hη}
  have hδ_lt_of_lt : ∀ {η ξ : OmegaOne}, η < ξ → δ η < δ ξ := by
    intro η ξ
    induction ξ using wf1.induction with
    | h ξ ih =>
      intro hηξ
      have hne_bot : ξ ≠ ⊥ := ne_of_gt (bot_le.trans_lt hηξ)
      have hfix : δ ξ =
          if hbot : ξ = ⊥ then ⊥
          else if hsucc : ∃ η' : OmegaOne, η' < ξ ∧ ∀ ζ, η' < ζ → ξ ≤ ζ then
            let prev := δ hsucc.choose
            succ prev ⊔ succ (bound prev)
          else
            sSup {x : OmegaTwo | ∃ η' : OmegaOne, ∃ _ : η' < ξ, x = δ η'} := by
        dsimp only [δ]
        rw [WellFounded.fix_eq]
      rw [hfix, dite_eq_right hne_bot]
      by_cases hsucc : ∃ η' : OmegaOne, η' < ξ ∧ ∀ ζ, η' < ζ → ξ ≤ ζ
      · rw [dite_eq_left hsucc]
        have hle : η ≤ hsucc.choose := by
          by_contra hgt
          have h1 : ξ ≤ η := hsucc.choose_spec.2 η (not_le.mp hgt)
          exact not_lt_of_ge h1 hηξ
        have hδle : δ η ≤ δ hsucc.choose := by
          rcases eq_or_lt_of_le hle with rfl | hlt
          · exact le_rfl
          · exact (ih hsucc.choose hsucc.choose_spec.1 hlt).le
        exact lt_of_le_of_lt hδle ((lt_succ _).trans_le le_sup_left)
      · rw [dite_eq_right hsucc]
        have hex_mid : ∃ ζ : OmegaOne, η < ζ ∧ ζ < ξ := by
          by_contra hno
          push Not at hno
          exact hsucc ⟨η, hηξ, hno⟩
        obtain ⟨ζ, hηζ, hζξ⟩ := hex_mid
        have hbdd : BddAbove {x : OmegaTwo | ∃ η' : OmegaOne, ∃ _ : η' < ξ, x = δ η'} := by
          obtain ⟨B, hB⟩ := exists_gt_of_omegaOne δ
          exact ⟨B, by rintro _ ⟨η', _, rfl⟩; exact (hB η').le⟩
        have h1 : δ η < δ ζ := ih ζ hζξ hηζ
        have h2 : δ ζ ≤ sSup {x : OmegaTwo | ∃ η' : OmegaOne, ∃ _ : η' < ξ, x = δ η'} :=
          le_csSup hbdd ⟨ζ, hζξ, rfl⟩
        exact lt_of_lt_of_le h1 h2
  have hδ_succ : ∀ η : OmegaOne, bound (δ η) < δ (Order.succ η) := by
    intro η
    have hη_lt : η < Order.succ η := Order.lt_succ η
    have hne_bot : Order.succ η ≠ ⊥ := ne_of_gt (bot_le.trans_lt hη_lt)
    have hsucc : ∃ η' : OmegaOne, η' < Order.succ η ∧ ∀ ζ, η' < ζ → Order.succ η ≤ ζ :=
      ⟨η, hη_lt, fun _ hζ ↦ Order.succ_le_of_lt hζ⟩
    have hfix : δ (Order.succ η) =
        succ (δ hsucc.choose) ⊔ succ (bound (δ hsucc.choose)) := by
      dsimp only [δ]
      rw [WellFounded.fix_eq, dite_eq_right hne_bot, dite_eq_left hsucc]
    have hch : hsucc.choose = η := by
      rcases lt_trichotomy hsucc.choose η with hlt | heq | hgt
      · exfalso
        exact not_lt_of_ge (hsucc.choose_spec.2 η hlt) hη_lt
      · exact heq
      · exfalso
        exact not_lt_of_ge (Order.succ_le_of_lt hgt) hsucc.choose_spec.1
    rw [hfix, hch]
    exact (lt_succ _).trans_le le_sup_right
  obtain ⟨B, hB⟩ := exists_gt_of_omegaOne δ
  have hbdd_range : BddAbove (range δ) := ⟨B, by rintro _ ⟨ξ, rfl⟩; exact (hB ξ).le⟩
  let α : OmegaTwo := sSup (range δ)
  have hδ_lt_α : ∀ ξ : OmegaOne, δ ξ < α := fun ξ ↦
    lt_of_lt_of_le (hδ_lt_of_lt (Order.lt_succ ξ)) (le_csSup hbdd_range ⟨Order.succ ξ, rfl⟩)
  have hα_lim : IsOmegaOneLimit α := by
    refine ⟨⟨δ ⊥, hδ_lt_α ⊥⟩, ?_, ?_⟩
    · intro β hβα
      have hex : ∃ ξ : OmegaOne, β < δ ξ := by
        by_contra hno
        push Not at hno
        have hle : α ≤ β :=
          csSup_le (range_nonempty δ) (by rintro _ ⟨ξ, rfl⟩; exact hno ξ)
        exact not_lt_of_ge hle hβα
      obtain ⟨ξ, hβξ⟩ := hex
      exact ⟨δ ξ, hδ_lt_α ξ, hβξ⟩
    · intro u hu
      have hex : ∀ n : ℕ, ∃ ξ : OmegaOne, u n < δ ξ := fun n ↦ by
        by_contra hno
        push Not at hno
        have hle : α ≤ u n :=
          csSup_le (range_nonempty δ) (by rintro _ ⟨ξ, rfl⟩; exact hno ξ)
        exact not_lt_of_ge hle (hu n)
      choose ξ hξ using hex
      obtain ⟨ξs, hξs⟩ := OmegaOne.bddAbove_of_countable (countable_range ξ)
      refine ⟨δ (Order.succ ξs), hδ_lt_α (Order.succ ξs), fun n ↦ ?_⟩
      exact lt_trans (hξ n) (hδ_lt_of_lt (lt_of_le_of_lt (hξs ⟨n, rfl⟩) (Order.lt_succ ξs)))
  have hf_lt : f α hα_lim < α := hreg α hα_lim
  have hex_ξ : ∃ ξ : OmegaOne, f α hα_lim < δ ξ := by
    by_contra hno
    push Not at hno
    have hle : α ≤ f α hα_lim :=
      csSup_le (range_nonempty δ) (by rintro _ ⟨ξ, rfl⟩; exact hno ξ)
    exact not_lt_of_ge hle hf_lt
  obtain ⟨ξ, hfξ⟩ := hex_ξ
  have hbad := hbound (δ ξ) α hα_lim (lt_trans (hδ_succ ξ) (hδ_lt_α (Order.succ ξ)))
  exact lt_asymm hfξ hbad

end OmegaTwo

/-! ### Part 2: Anti-lexicographic `OmegaOne →₀ ℤ` -/

/-- Finitely supported functions `OmegaOne →₀ ℤ`, equipped with the anti-lexicographic order
(comparing at the maximum coordinate where two functions differ). -/
structure AntiLex where
  /-- Underlying finitely supported function `OmegaOne →₀ ℤ`. -/
  val : OmegaOne →₀ ℤ

namespace AntiLex

/-- Strict anti-lexicographic order on `AntiLex`. -/
def lt (f g : AntiLex) : Prop :=
  ∃ α : OmegaOne, f.val α < g.val α ∧ ∀ β : OmegaOne, α < β → f.val β = g.val β

instance instLT : LT AntiLex := ⟨lt⟩

instance instLE : LE AntiLex := ⟨fun f g ↦ f = g ∨ lt f g⟩

private theorem lt_irrefl' (f : AntiLex) : ¬ lt f f := by
  rintro ⟨α, hlt, _⟩
  exact lt_irrefl _ hlt

private theorem lt_trans' {f g h : AntiLex} (h1 : lt f g) (h2 : lt g h) : lt f h := by
  obtain ⟨α, hα1, hα2⟩ := h1
  obtain ⟨β, hβ1, hβ2⟩ := h2
  rcases lt_trichotomy α β with hlt | rfl | hgt
  · refine ⟨β, ?_, fun γ hγ ↦ (hα2 γ (hlt.trans hγ)).trans (hβ2 γ hγ)⟩
    rw [hα2 β hlt]
    exact hβ1
  · exact ⟨α, hα1.trans hβ1, fun γ hγ ↦ (hα2 γ hγ).trans (hβ2 γ hγ)⟩
  · refine ⟨α, ?_, fun γ hγ ↦ (hα2 γ hγ).trans (hβ2 γ (hgt.trans hγ))⟩
    rw [← hβ2 α hgt]
    exact hα1

private theorem lt_trichotomy' (f g : AntiLex) : lt f g ∨ f = g ∨ lt g f := by
  classical
  by_cases h : f = g
  · exact Or.inr (Or.inl h)
  · have hne : (f.val - g.val).support.Nonempty := by
      refine Finset.ne_empty_iff_nonempty.mp fun hemp ↦ h ?_
      have hsub : f.val = g.val := sub_eq_zero.mp (Finsupp.support_eq_empty.mp hemp)
      cases f
      cases g
      exact congrArg AntiLex.mk hsub
    let α := (f.val - g.val).support.max' hne
    have hα_mem : α ∈ (f.val - g.val).support := Finset.max'_mem _ hne
    have hα_ne : f.val α ≠ g.val α := by
      rw [Finsupp.mem_support_iff, Finsupp.sub_apply, sub_ne_zero] at hα_mem
      exact hα_mem
    have hgt : ∀ β : OmegaOne, α < β → f.val β = g.val β := fun β hβ ↦ by
      by_contra hne'
      have hβ_mem : β ∈ (f.val - g.val).support := by
        rw [Finsupp.mem_support_iff, Finsupp.sub_apply, sub_ne_zero]
        exact hne'
      exact not_lt_of_ge (Finset.le_max' _ β hβ_mem) hβ
    rcases lt_or_gt_of_ne hα_ne with hlt | hgt'
    · exact Or.inl ⟨α, hlt, hgt⟩
    · exact Or.inr (Or.inr ⟨α, hgt', fun β hβ ↦ (hgt β hβ).symm⟩)

noncomputable instance instLinearOrder : LinearOrder AntiLex := by
  classical
  refine
    { le := (· ≤ ·)
      lt := (· < ·)
      le_refl := fun _ ↦ Or.inl rfl
      le_trans := fun a b c h1 h2 ↦ by
        rcases h1 with rfl | h1
        · exact h2
        · rcases h2 with rfl | h2
          · exact Or.inr h1
          · exact Or.inr (lt_trans' h1 h2)
      le_antisymm := fun a b h1 h2 ↦ by
        rcases h1 with rfl | h1
        · rfl
        · rcases h2 with rfl | h2
          · rfl
          · exact False.elim (lt_irrefl' a (lt_trans' h1 h2))
      le_total := fun a b ↦ by
        rcases lt_trichotomy' a b with h | rfl | h
        · exact Or.inl (Or.inr h)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inr (Or.inr h)
      lt_iff_le_not_ge := fun a b ↦ by
        constructor
        · intro h
          refine ⟨Or.inr h, ?_⟩
          rintro (heq | h2)
          · cases heq
            exact lt_irrefl' a h
          · exact lt_irrefl' a (lt_trans' h h2)
        · rintro ⟨heq | h, hnot⟩
          · cases heq
            exact False.elim (hnot (Or.inl rfl))
          · exact h
      toDecidableLE := Classical.decRel _ }

/-- Zero element of `AntiLex`. -/
def zero : AntiLex := ⟨0⟩

/-- Negated basis element `-e_α` (`-1` at coordinate `α`, `0` elsewhere). -/
noncomputable def negBasis (α : OmegaOne) : AntiLex := ⟨Finsupp.single α (-1 : ℤ)⟩

theorem negBasis_lt_zero (α : OmegaOne) : negBasis α < zero := by
  refine ⟨α, ?_, fun β hβ ↦ ?_⟩
  · simp only [negBasis, Int.reduceNeg, Finsupp.single_neg, Finsupp.coe_neg, Pi.neg_apply,
      Finsupp.single_eq_same, zero, Finsupp.coe_zero, Pi.zero_apply, Int.neg_neg_iff_pos,
      zero_lt_one]
  · simp only [negBasis, Int.reduceNeg, Finsupp.single_neg, Finsupp.coe_neg, Pi.neg_apply,
      Finsupp.single_eq_of_ne (ne_of_gt hβ), neg_zero, zero, Finsupp.coe_zero, Pi.zero_apply]

/-- Immediate predecessor `m - e_⊥` in `AntiLex`. -/
noncomputable def pred (m : AntiLex) : AntiLex := ⟨m.val - Finsupp.single (⊥ : OmegaOne) 1⟩

/-- Immediate successor `m + e_⊥` in `AntiLex`. -/
noncomputable def succ (m : AntiLex) : AntiLex := ⟨m.val + Finsupp.single (⊥ : OmegaOne) 1⟩

theorem pred_lt (m : AntiLex) : pred m < m := by
  refine ⟨⊥, ?_, fun β hβ ↦ ?_⟩
  · simp only [pred, Finsupp.coe_sub, Pi.sub_apply, Finsupp.single_eq_same, sub_lt_self_iff,
      zero_lt_one]
  · simp only [pred, Finsupp.coe_sub, Pi.sub_apply, Finsupp.single_eq_of_ne (ne_of_gt hβ), sub_zero]

theorem lt_succ (m : AntiLex) : m < succ m := by
  refine ⟨⊥, ?_, fun β hβ ↦ ?_⟩
  · simp only [succ, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same, lt_add_iff_pos_right,
      zero_lt_one]
  · simp only [succ, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_of_ne (ne_of_gt hβ), add_zero]

theorem eq_of_pred_lt_of_lt_succ {m x : AntiLex} (h1 : pred m < x) (h2 : x < succ m) : x = m := by
  by_contra hne
  rcases lt_trichotomy' x m with hxm | rfl | hmx
  · obtain ⟨α, hα1, hα2⟩ := hxm
    obtain ⟨γ, hγ1, hγ2⟩ := h1
    by_cases hα0 : α = ⊥
    · subst hα0
      have hxm0 : x.val ⊥ ≤ m.val ⊥ - 1 := by omega
      rcases lt_trichotomy γ ⊥ with hlt | rfl | hgt
      · exact not_lt_of_ge bot_le hlt
      · simp only [pred, Finsupp.sub_apply, Finsupp.single_eq_same] at hγ1
        omega
      · have h1' := hα2 γ hgt
        simp only [pred, Finsupp.sub_apply, Finsupp.single_eq_of_ne (ne_of_gt hgt), sub_zero] at hγ1
        omega
    · have hα_pos : (⊥ : OmegaOne) < α := lt_of_le_of_ne bot_le (Ne.symm hα0)
      rcases lt_trichotomy γ α with hlt | rfl | hgt
      · have := hγ2 α hlt
        simp only [pred, Finsupp.sub_apply, Finsupp.single_eq_of_ne (ne_of_gt hα_pos),
          sub_zero] at this
        omega
      · simp only [pred, Finsupp.sub_apply, Finsupp.single_eq_of_ne (ne_of_gt hα_pos),
          sub_zero] at hγ1
        omega
      · have := hα2 γ hgt
        simp only [pred, Finsupp.sub_apply,
          Finsupp.single_eq_of_ne (ne_of_gt (hα_pos.trans hgt)), sub_zero] at hγ1
        omega
  · exact hne rfl
  · obtain ⟨α, hα1, hα2⟩ := hmx
    obtain ⟨γ, hγ1, hγ2⟩ := h2
    by_cases hα0 : α = ⊥
    · subst hα0
      have hmx0 : m.val ⊥ + 1 ≤ x.val ⊥ := by omega
      rcases lt_trichotomy γ ⊥ with hlt | rfl | hgt
      · exact not_lt_of_ge bot_le hlt
      · simp only [succ, Finsupp.add_apply, Finsupp.single_eq_same] at hγ1
        omega
      · have h1' := hα2 γ hgt
        simp only [succ, Finsupp.add_apply, Finsupp.single_eq_of_ne (ne_of_gt hgt), add_zero] at hγ1
        omega
    · have hα_pos : (⊥ : OmegaOne) < α := lt_of_le_of_ne bot_le (Ne.symm hα0)
      rcases lt_trichotomy γ α with hlt | rfl | hgt
      · have := hγ2 α hlt
        simp only [succ, Finsupp.add_apply, Finsupp.single_eq_of_ne (ne_of_gt hα_pos),
          add_zero] at this
        omega
      · simp only [succ, Finsupp.add_apply, Finsupp.single_eq_of_ne (ne_of_gt hα_pos),
          add_zero] at hγ1
        omega
      · have := hα2 γ hgt
        simp only [succ, Finsupp.add_apply,
          Finsupp.single_eq_of_ne (ne_of_gt (hα_pos.trans hgt)), add_zero] at hγ1
        omega

/-- Every countable family in `AntiLex` is strictly bounded below by `-e_δ` for some
`δ : OmegaOne`. -/
theorem exists_negBasis_lt (u : ℕ → AntiLex) :
    ∃ δ : OmegaOne, ∀ n : ℕ, negBasis δ < u n := by
  let S : Set OmegaOne := ⋃ n : ℕ, ((u n).val.support : Set OmegaOne)
  have hSc : S.Countable := countable_iUnion fun n ↦ (u n).val.support.countable_toSet
  obtain ⟨δ₀, hδ₀⟩ := OmegaOne.bddAbove_of_countable hSc
  refine ⟨Order.succ δ₀, fun n ↦ ?_⟩
  refine ⟨Order.succ δ₀, ?_, fun β hβ ↦ ?_⟩
  · have hnot : Order.succ δ₀ ∉ (u n).val.support := fun hmem ↦
      not_lt_of_ge (hδ₀ (mem_iUnion.mpr ⟨n, hmem⟩)) (Order.lt_succ δ₀)
    have h0 : (u n).val (Order.succ δ₀) = 0 := Finsupp.notMem_support_iff.mp hnot
    simp only [negBasis, Int.reduceNeg, Finsupp.single_neg, Finsupp.coe_neg, Pi.neg_apply,
        Finsupp.single_eq_same, h0, Int.neg_neg_iff_pos, zero_lt_one]
  · have hnot : β ∉ (u n).val.support := fun hmem ↦
      not_lt_of_ge (hδ₀ (mem_iUnion.mpr ⟨n, hmem⟩)) ((Order.lt_succ δ₀).trans hβ)
    have h0 : (u n).val β = 0 := Finsupp.notMem_support_iff.mp hnot
    simp only [negBasis, Int.reduceNeg, Finsupp.single_neg, Finsupp.coe_neg, Pi.neg_apply,
        Finsupp.single_eq_of_ne (ne_of_gt hβ), neg_zero, h0]

end AntiLex

/-! ### Part 3: The linearly ordered P-space `PLots` -/

/-- The underlying type of `PLots`: pairs `(α, x)` with `α : OmegaTwo` and `x : WithBot AntiLex`,
where `x = ⊥` is allowed only when `α` is an `ω₁`-limit. -/
structure PLots where
  /-- First coordinate in `ω₂`. -/
  fst : OmegaTwo
  /-- Second coordinate in `WithBot AntiLex`. -/
  snd : WithBot AntiLex
  /-- Limit points (`snd = ⊥`) occur only at `ω₁`-limit coordinates. -/
  isLimit_of_bot : snd = ⊥ → OmegaTwo.IsOmegaOneLimit fst

namespace PLots

/-- Map `PLots` into the lexicographic product `OmegaTwo ×ₗ WithBot AntiLex`. -/
def toLexPair (p : PLots) : OmegaTwo ×ₗ WithBot AntiLex := toLex (p.fst, p.snd)

/-- `toLexPair` is injective. -/
theorem toLexPair_injective : Function.Injective toLexPair := fun p q h ↦ by
  cases p
  cases q
  simp only [toLexPair, EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq] at h
  rcases h with ⟨rfl, rfl⟩
  rfl

noncomputable instance instLinearOrder : LinearOrder PLots :=
  LinearOrder.lift' toLexPair toLexPair_injective

/-- Equip `PLots` with its intrinsic order topology. -/
noncomputable instance instTopologicalSpace : TopologicalSpace PLots :=
  Preorder.topology PLots

instance instOrderTopology : OrderTopology PLots := ⟨rfl⟩

theorem lt_iff {p q : PLots} :
    p < q ↔ p.fst < q.fst ∨ p.fst = q.fst ∧ p.snd < q.snd := by
  change toLex (p.fst, p.snd) < toLex (q.fst, q.snd) ↔ _
  simp only [Prod.Lex.lt_iff, ofLex_toLex]

/-- Construct an isolated point `(α, ↑m)` of `PLots`. -/
def mkPt (α : OmegaTwo) (m : AntiLex) : PLots :=
  ⟨α, (m : WithBot AntiLex), fun h ↦ by cases h⟩

/-- Construct a limit point `(α, ⊥)` of `PLots` for an `ω₁`-limit `α`. -/
def mkLim (α : OmegaTwo) (hα : OmegaTwo.IsOmegaOneLimit α) : PLots :=
  ⟨α, ⊥, fun _ ↦ hα⟩

theorem mkPt_lt_mkPt_of_fst {α β : OmegaTwo} (h : α < β) (m₁ m₂ : AntiLex) :
    mkPt α m₁ < mkPt β m₂ :=
  lt_iff.mpr (Or.inl h)

theorem mkPt_lt_mkPt_of_snd (α : OmegaTwo) {m₁ m₂ : AntiLex} (h : m₁ < m₂) :
    mkPt α m₁ < mkPt α m₂ :=
  lt_iff.mpr (Or.inr ⟨rfl, WithBot.coe_lt_coe.mpr h⟩)

theorem mkPt_lt_mkLim {α β : OmegaTwo} (h : α < β) (m : AntiLex)
    (hβ : OmegaTwo.IsOmegaOneLimit β) : mkPt α m < mkLim β hβ :=
  lt_iff.mpr (Or.inl h)

theorem mkLim_lt_mkPt_self {α : OmegaTwo} (hα : OmegaTwo.IsOmegaOneLimit α) (m : AntiLex) :
    mkLim α hα < mkPt α m :=
  lt_iff.mpr (Or.inr ⟨rfl, WithBot.bot_lt_coe m⟩)

/-- Every point of the form `mkPt α m` is isolated in `PLots`. -/
theorem isOpen_singleton_mkPt (α : OmegaTwo) (m : AntiLex) : IsOpen ({mkPt α m} : Set PLots) := by
  have heq : ({mkPt α m} : Set PLots) = Ioo (mkPt α m.pred) (mkPt α m.succ) := by
    ext q
    rcases q with ⟨β, y, hy⟩
    simp only [mem_singleton_iff, mem_Ioo, lt_iff, mkPt]
    constructor
    · intro hq
      cases hq
      exact ⟨Or.inr ⟨rfl, WithBot.coe_lt_coe.mpr m.pred_lt⟩,
        Or.inr ⟨rfl, WithBot.coe_lt_coe.mpr m.lt_succ⟩⟩
    · rintro ⟨h1, h2⟩
      have hβα : β = α := by
        rcases h1 with hlt | ⟨rfl, _⟩
        · rcases h2 with hlt2 | ⟨rfl, _⟩
          · exact False.elim (lt_asymm hlt hlt2)
          · exact False.elim (lt_irrefl _ hlt)
        · rfl
      subst hβα
      have hy1 : (m.pred : WithBot AntiLex) < y := by
        rcases h1 with hlt | ⟨_, h⟩
        · exact False.elim (lt_irrefl _ hlt)
        · exact h
      have hy2 : y < (m.succ : WithBot AntiLex) := by
        rcases h2 with hlt | ⟨_, h⟩
        · exact False.elim (lt_irrefl _ hlt)
        · exact h
      rcases y with _ | y
      · exact False.elim (not_lt_of_ge bot_le hy1)
      · have hym : y = m := AntiLex.eq_of_pred_lt_of_lt_succ
          (WithBot.coe_lt_coe.mp hy1) (WithBot.coe_lt_coe.mp hy2)
        subst hym
        rfl
  rw [heq]
  exact isOpen_Ioo

/-- Every open neighborhood of a limit point `mkLim α hα` contains an open interval of the form
`Ioo (mkPt γ zero) (mkPt α (negBasis δ))` with `γ < α` and `δ : OmegaOne`. -/
theorem exists_basic_nhd_mkLim {α : OmegaTwo} (hα : OmegaTwo.IsOmegaOneLimit α)
    {U : Set PLots} (hUo : IsOpen U) (hmem : mkLim α hα ∈ U) :
    ∃ (γ : OmegaTwo) (δ : OmegaOne),
      γ < α ∧ Ioo (mkPt γ AntiLex.zero) (mkPt α (AntiLex.negBasis δ)) ⊆ U := by
  obtain ⟨β₀, hβ₀⟩ := hα.1
  have hlt_ex : ∃ a : PLots, a < mkLim α hα := ⟨mkPt β₀ AntiLex.zero, mkPt_lt_mkLim hβ₀ _ hα⟩
  have hgt_ex : ∃ b : PLots, mkLim α hα < b := ⟨mkPt α AntiLex.zero, mkLim_lt_mkPt_self hα _⟩
  obtain ⟨a, b, hab, hsub⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' hlt_ex hgt_ex).mp (hUo.mem_nhds hmem)
  have hγ_ex : ∃ γ < α, a < mkPt γ AntiLex.zero := by
    have ha : a.fst < α := by
      rcases lt_iff.mp hab.1 with hlt | ⟨_, hbot⟩
      · exact hlt
      · exact False.elim (not_lt_of_ge bot_le hbot)
    obtain ⟨γ, hγα, haγ⟩ := hα.2.1 a.fst ha
    exact ⟨γ, hγα, lt_iff.mpr (Or.inl haγ)⟩
  have hδ_ex : ∃ δ : OmegaOne, mkPt α (AntiLex.negBasis δ) < b := by
    rcases lt_iff.mp hab.2 with hαb | ⟨hαeq, hbotb⟩
    · exact ⟨⊥, lt_iff.mpr (Or.inl hαb)⟩
    · rcases hy : b.snd with _ | m
      · rw [hy] at hbotb
        exact False.elim (lt_irrefl _ hbotb)
      · obtain ⟨δ, hδ⟩ := AntiLex.exists_negBasis_lt (fun _ : ℕ ↦ m)
        exact ⟨δ, lt_iff.mpr (Or.inr ⟨hαeq, by rw [hy]; exact WithBot.coe_lt_coe.mpr (hδ 0)⟩)⟩
  obtain ⟨γ, hγα, haγ⟩ := hγ_ex
  obtain ⟨δ, hδb⟩ := hδ_ex
  exact ⟨γ, δ, hγα, fun z hz ↦ hsub ⟨haγ.trans hz.1, hz.2.trans hδb⟩⟩

/-- `PLots` is a P-space: every countable intersection of open sets is open. -/
theorem pSpace : PSpace PLots := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  rcases p with ⟨α, y, hq⟩
  rcases y with _ | m
  · have hα : OmegaTwo.IsOmegaOneLimit α := hq rfl
    have hmem : ∀ n : ℕ, mkLim α hα ∈ u n := fun n ↦ mem_iInter.mp hp n
    choose γ δ hγα hsub using fun n ↦ exists_basic_nhd_mkLim hα (hu n) (hmem n)
    obtain ⟨γs, hγsα, hγs⟩ := hα.2.2 γ hγα
    obtain ⟨δs, hδs⟩ := AntiLex.exists_negBasis_lt (fun n ↦ AntiLex.negBasis (δ n))
    refine ⟨Ioo (mkPt γs AntiLex.zero) (mkPt α (AntiLex.negBasis δs)), ?_, isOpen_Ioo,
      ⟨mkPt_lt_mkLim hγsα _ hα, mkLim_lt_mkPt_self hα _⟩⟩
    intro z hz
    refine mem_iInter.mpr fun n ↦ hsub n ⟨?_, ?_⟩
    · exact (mkPt_lt_mkPt_of_fst (hγs n) _ _).trans hz.1
    · exact hz.2.trans (mkPt_lt_mkPt_of_snd α (hδs n))
  · exact ⟨{mkPt α m}, singleton_subset_iff.mpr hp, isOpen_singleton_mkPt α m, rfl⟩

/-- `PLots` is anticompact (every compact subset is finite). -/
theorem anticompactSpace : AnticompactSpace PLots := by
  have : PSpace PLots := pSpace
  refine ⟨fun K hK ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : CountablyCompactSpace K := inferInstance
  have : Finite K := PSpace.finite_of_countablyCompactSpace
  exact Set.toFinite K

/-- `PLots` is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace PLots := by
  have : PSpace PLots := pSpace
  exact PSpace.sequentiallyDiscreteSpace

/-- `PLots` is completely normal (`T₅`). -/
theorem completelyNormalSpace : CompletelyNormalSpace PLots := by
  classical
  refine ⟨fun s t hst hts ↦ ?_⟩
  have hU_ex : ∀ p ∈ s, ∃ U : Set PLots, IsOpen U ∧ p ∈ U ∧ Disjoint U t ∧
      (∀ (α : OmegaTwo) (hα : OmegaTwo.IsOmegaOneLimit α), p = mkLim α hα →
        ∃ (γ : OmegaTwo) (δ : OmegaOne), γ < α ∧
          U = Ioo (mkPt γ AntiLex.zero) (mkPt α (AntiLex.negBasis δ))) ∧
      (∀ (α : OmegaTwo) (m : AntiLex), p = mkPt α m → U = {mkPt α m}) := by
    intro p hp
    rcases p with ⟨α, y, hq⟩
    rcases y with _ | m
    · have hα : OmegaTwo.IsOmegaOneLimit α := hq rfl
      have hnot : mkLim α hα ∉ closure t := fun hc ↦ Set.disjoint_left.mp hts hp hc
      obtain ⟨γ, δ, hγα, hsub⟩ :=
        exists_basic_nhd_mkLim hα isClosed_closure.isOpen_compl hnot
      refine ⟨Ioo (mkPt γ AntiLex.zero) (mkPt α (AntiLex.negBasis δ)), isOpen_Ioo,
        ⟨mkPt_lt_mkLim hγα _ hα, mkLim_lt_mkPt_self hα _⟩, ?_, ?_, ?_⟩
      · exact Set.disjoint_left.mpr fun z hz hzt ↦ hsub hz (subset_closure hzt)
      · intro α' hα' heq
        cases heq
        exact ⟨γ, δ, hγα, rfl⟩
      · intro α' m' heq
        cases heq
    · have hnot : mkPt α m ∉ t := fun hmt ↦ Set.disjoint_left.mp hts hp (subset_closure hmt)
      refine ⟨{mkPt α m}, isOpen_singleton_mkPt α m, rfl,
        Set.disjoint_singleton_left.mpr hnot, ?_, ?_⟩
      · intro α' hα' heq
        cases heq
      · intro α' m' heq
        cases heq
        rfl
  have hV_ex : ∀ q ∈ t, ∃ V : Set PLots, IsOpen V ∧ q ∈ V ∧ Disjoint V s ∧
      (∀ (β : OmegaTwo) (hβ : OmegaTwo.IsOmegaOneLimit β), q = mkLim β hβ →
        ∃ (γ : OmegaTwo) (δ : OmegaOne), γ < β ∧
          V = Ioo (mkPt γ AntiLex.zero) (mkPt β (AntiLex.negBasis δ))) ∧
      (∀ (β : OmegaTwo) (m : AntiLex), q = mkPt β m → V = {mkPt β m}) := by
    intro q hq
    rcases q with ⟨β, y, hp⟩
    rcases y with _ | m
    · have hβ : OmegaTwo.IsOmegaOneLimit β := hp rfl
      have hnot : mkLim β hβ ∉ closure s := fun hc ↦ Set.disjoint_left.mp hst hc hq
      obtain ⟨γ, δ, hγβ, hsub⟩ :=
        exists_basic_nhd_mkLim hβ isClosed_closure.isOpen_compl hnot
      refine ⟨Ioo (mkPt γ AntiLex.zero) (mkPt β (AntiLex.negBasis δ)), isOpen_Ioo,
        ⟨mkPt_lt_mkLim hγβ _ hβ, mkLim_lt_mkPt_self hβ _⟩, ?_, ?_, ?_⟩
      · exact Set.disjoint_left.mpr fun z hz hzs ↦ hsub hz (subset_closure hzs)
      · intro β' hβ' heq
        cases heq
        exact ⟨γ, δ, hγβ, rfl⟩
      · intro β' m' heq
        cases heq
    · have hnot : mkPt β m ∉ s := fun hms ↦ Set.disjoint_left.mp hst (subset_closure hms) hq
      refine ⟨{mkPt β m}, isOpen_singleton_mkPt β m, rfl,
        Set.disjoint_singleton_left.mpr hnot, ?_, ?_⟩
      · intro β' hβ' heq
        cases heq
      · intro β' m' heq
        cases heq
        rfl
  choose U hUo hpU hUt hUlim hUpt using fun p : s ↦ hU_ex p.val p.property
  choose V hVo hqV hVs hVlim hVpt using fun q : t ↦ hV_ex q.val q.property
  refine Filter.disjoint_iff.mpr ⟨⋃ p : s, U p,
    (isOpen_iUnion hUo).mem_nhdsSet.mpr (fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, hpU ⟨p, hp⟩⟩),
    ⋃ q : t, V q,
    (isOpen_iUnion hVo).mem_nhdsSet.mpr (fun q hq ↦ mem_iUnion.mpr ⟨⟨q, hq⟩, hqV ⟨q, hq⟩⟩), ?_⟩
  rw [Set.disjoint_left]
  intro z hzU hzV
  obtain ⟨p, hzp⟩ := mem_iUnion.mp hzU
  obtain ⟨q, hzq⟩ := mem_iUnion.mp hzV
  rcases hp_eq : p.val with ⟨α, y₁, hp'⟩
  rcases y₁ with _ | m₁
  · have hα : OmegaTwo.IsOmegaOneLimit α := hp' rfl
    obtain ⟨γ₁, δ₁, hγ₁α, hUeq⟩ := hUlim p α hα hp_eq
    rcases hq_eq : q.val with ⟨β, y₂, hq'⟩
    rcases y₂ with _ | m₂
    · have hβ : OmegaTwo.IsOmegaOneLimit β := hq' rfl
      obtain ⟨γ₂, δ₂, hγ₂β, hVeq⟩ := hVlim q β hβ hq_eq
      rw [hUeq] at hzp
      rw [hVeq] at hzq
      rcases lt_trichotomy α β with hαβ | rfl | hβα
      · have hlt : mkPt γ₂ AntiLex.zero < mkPt α AntiLex.zero :=
          (hzq.1.trans hzp.2).trans (mkPt_lt_mkPt_of_snd α (AntiLex.negBasis_lt_zero δ₁))
        have hγ₂α : γ₂ < α := by
          rcases lt_iff.mp hlt with h | ⟨_, h⟩
          · exact h
          · exact False.elim (lt_irrefl _ h)
        have hpV : p.val ∈ V q := by
          rw [hp_eq, hVeq]
          exact ⟨mkPt_lt_mkLim hγ₂α _ hα,
            (mkLim_lt_mkPt_self hα AntiLex.zero).trans
              (mkPt_lt_mkPt_of_fst hαβ AntiLex.zero _)⟩
        exact Set.disjoint_left.mp (hVs q) hpV p.property
      · have hpq : p.val = q.val := by rw [hp_eq, hq_eq]
        exact Set.disjoint_left.mp hts p.property (subset_closure (hpq ▸ q.property))
      · have hlt : mkPt γ₁ AntiLex.zero < mkPt β AntiLex.zero :=
          (hzp.1.trans hzq.2).trans (mkPt_lt_mkPt_of_snd β (AntiLex.negBasis_lt_zero δ₂))
        have hγ₁β : γ₁ < β := by
          rcases lt_iff.mp hlt with h | ⟨_, h⟩
          · exact h
          · exact False.elim (lt_irrefl _ h)
        have hqU : q.val ∈ U p := by
          rw [hq_eq, hUeq]
          exact ⟨mkPt_lt_mkLim hγ₁β _ hβ,
            (mkLim_lt_mkPt_self hβ AntiLex.zero).trans
              (mkPt_lt_mkPt_of_fst hβα AntiLex.zero _)⟩
        exact Set.disjoint_left.mp (hUt p) hqU q.property
    · have hVeq := hVpt q β m₂ hq_eq
      rw [hVeq, mem_singleton_iff] at hzq
      rw [hzq] at hzp
      have hq_in : q.val ∈ U p := by
        rw [hq_eq]
        exact hzp
      exact Set.disjoint_left.mp (hUt p) hq_in q.property
  · have hUeq := hUpt p α m₁ hp_eq
    rw [hUeq, mem_singleton_iff] at hzp
    rw [hzp] at hzq
    have hp_in : p.val ∈ V q := by
      rw [hp_eq]
      exact hzq
    exact Set.disjoint_left.mp (hVs q) hp_in p.property

/-- Every continuous real-valued function on `PLots` is constant on a tail `Ioi (mkPt γ₀ zero)`. -/
theorem eventually_const_of_continuous (f : C(PLots, ℝ)) :
    ∃ (γ₀ : OmegaTwo) (c : ℝ), ∀ p : PLots, mkPt γ₀ AntiLex.zero < p → f p = c := by
  have : PSpace PLots := pSpace
  have hloc : ∀ (α : OmegaTwo) (hα : OmegaTwo.IsOmegaOneLimit α),
      ∃ γ < α, ∀ p : PLots, mkPt γ AntiLex.zero < p → p ≤ mkLim α hα → f p = f (mkLim α hα) := by
    intro α hα
    have hopen : IsOpen (f ⁻¹' {f (mkLim α hα)}) :=
      PSpace.isOpen_fiber f.continuous (f (mkLim α hα))
    obtain ⟨γ, δ, hγα, hsub⟩ := exists_basic_nhd_mkLim hα hopen rfl
    refine ⟨γ, hγα, fun p hp1 hp2 ↦ ?_⟩
    exact hsub ⟨hp1, lt_of_le_of_lt hp2 (mkLim_lt_mkPt_self hα _)⟩
  choose g hg_lt hg_const using hloc
  obtain ⟨γ₀, hγ₀⟩ := OmegaTwo.pressing_down g hg_lt
  obtain ⟨α₀, hα₀, hγ₀α₀, hgα₀⟩ := hγ₀ (OmegaTwo.succ γ₀)
  refine ⟨γ₀, f (mkLim α₀ hα₀), fun p hp ↦ ?_⟩
  obtain ⟨α, hα, hβ_lt, hgα⟩ := hγ₀ (p.fst ⊔ (α₀ ⊔ OmegaTwo.succ γ₀))
  have hα_gt_p : p.fst < α := le_sup_left.trans_lt hβ_lt
  have hα_gt_s : OmegaTwo.succ γ₀ < α := (le_sup_right.trans le_sup_right).trans_lt hβ_lt
  have hp_le : p ≤ mkLim α hα := (lt_iff.mpr (Or.inl hα_gt_p)).le
  have hmid_le_α₀ : mkPt (OmegaTwo.succ γ₀) AntiLex.zero ≤ mkLim α₀ hα₀ :=
    (mkPt_lt_mkLim hγ₀α₀ _ hα₀).le
  have hmid_le_α : mkPt (OmegaTwo.succ γ₀) AntiLex.zero ≤ mkLim α hα :=
    (mkPt_lt_mkLim hα_gt_s _ hα).le
  have hmid_gt_g0 : mkPt (g α₀ hα₀) AntiLex.zero < mkPt (OmegaTwo.succ γ₀) AntiLex.zero :=
    mkPt_lt_mkPt_of_fst (lt_of_le_of_lt hgα₀ (OmegaTwo.lt_succ γ₀)) _ _
  have hmid_gt_g : mkPt (g α hα) AntiLex.zero < mkPt (OmegaTwo.succ γ₀) AntiLex.zero :=
    mkPt_lt_mkPt_of_fst (lt_of_le_of_lt hgα (OmegaTwo.lt_succ γ₀)) _ _
  have hp_gt_g : mkPt (g α hα) AntiLex.zero < p := by
    rcases eq_or_lt_of_le hgα with hEq | hLt
    · rwa [hEq]
    · exact (mkPt_lt_mkPt_of_fst hLt _ _).trans hp
  have hfp : f p = f (mkLim α hα) := hg_const α hα p hp_gt_g hp_le
  have h1 : f (mkPt (OmegaTwo.succ γ₀) AntiLex.zero) = f (mkLim α₀ hα₀) :=
    hg_const α₀ hα₀ _ hmid_gt_g0 hmid_le_α₀
  have h2 : f (mkPt (OmegaTwo.succ γ₀) AntiLex.zero) = f (mkLim α hα) :=
    hg_const α hα _ hmid_gt_g hmid_le_α
  linarith

/-- `PLots` is not realcompact. -/
theorem not_realcompactSpace : ¬ RealcompactSpace PLots := by
  intro hrc
  let T : Filter PLots := ⨅ γ : OmegaTwo, 𝓟 (Ioi (mkPt γ AntiLex.zero))
  have hT_ne : T.NeBot := by
    refine iInf_neBot_of_directed' (fun γ₁ γ₂ ↦ ⟨γ₁ ⊔ γ₂, ?_, ?_⟩) fun γ ↦ ?_
    · refine principal_mono.mpr fun p (hp : mkPt (γ₁ ⊔ γ₂) AntiLex.zero < p) ↦ ?_
      change mkPt γ₁ AntiLex.zero < p
      rcases eq_or_lt_of_le (le_sup_left (a := γ₁) (b := γ₂)) with hEq | hLt
      · exact lt_of_le_of_lt (le_of_eq (congrArg (fun γ ↦ mkPt γ AntiLex.zero) hEq)) hp
      · exact (mkPt_lt_mkPt_of_fst hLt _ _).trans hp
    · refine principal_mono.mpr fun p (hp : mkPt (γ₁ ⊔ γ₂) AntiLex.zero < p) ↦ ?_
      change mkPt γ₂ AntiLex.zero < p
      rcases eq_or_lt_of_le (le_sup_right (a := γ₁) (b := γ₂)) with hEq | hLt
      · exact lt_of_le_of_lt (le_of_eq (congrArg (fun γ ↦ mkPt γ AntiLex.zero) hEq)) hp
      · exact (mkPt_lt_mkPt_of_fst hLt _ _).trans hp
    · exact principal_neBot_iff.mpr ⟨mkPt (OmegaTwo.succ γ) AntiLex.zero,
        mkPt_lt_mkPt_of_fst (OmegaTwo.lt_succ γ) _ _⟩
  have hT_rc : RealConvergent T := by
    intro f
    obtain ⟨γ₀, c, hc⟩ := eventually_const_of_continuous f
    refine ⟨c, tendsto_nhds_of_eventually_eq ?_⟩
    have hmem : Ioi (mkPt γ₀ AntiLex.zero) ∈ T :=
      Filter.mem_iInf_of_mem γ₀ (Filter.mem_principal_self _)
    exact Filter.mem_of_superset hmem hc
  obtain ⟨x, hx⟩ := hT_rc.exists_tendsto_of_realcompactSpace continuous_id
  let β := OmegaTwo.succ x.fst
  have hx_lt : x < mkPt β AntiLex.zero := lt_iff.mpr (Or.inl (OmegaTwo.lt_succ _))
  have h1 : Iio (mkPt β AntiLex.zero) ∈ T := hx (isOpen_Iio.mem_nhds hx_lt)
  have h2 : Ioi (mkPt β AntiLex.zero) ∈ T :=
    Filter.mem_iInf_of_mem β (Filter.mem_principal_self _)
  obtain ⟨z, hz1, hz2⟩ := hT_ne.nonempty_of_mem (Filter.inter_mem h1 h2)
  exact lt_asymm (show z < mkPt β AntiLex.zero from hz1) (show mkPt β AntiLex.zero < z from hz2)

/-- `PLots` is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace PLots := by
  intro hmc
  let U : Set (Set PLots) := {u | ∃ α : OmegaTwo, u = Iio (mkPt α AntiLex.zero)}
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro _ ⟨α, rfl⟩
    exact isOpen_Iio
  have hUcov : ⋃₀ U = Set.univ := by
    ext p
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨Iio (mkPt (OmegaTwo.succ p.fst) AntiLex.zero),
      ⟨OmegaTwo.succ p.fst, rfl⟩, lt_iff.mpr (Or.inl (OmegaTwo.lt_succ _))⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hmc.pointFinite_refinement U hUo hUcov
  have hpick : ∀ (α : OmegaTwo) (hα : OmegaTwo.IsOmegaOneLimit α),
      ∃ (v : Set PLots) (γ : OmegaTwo),
        v ∈ V ∧ γ < α ∧ Ioo (mkPt γ AntiLex.zero) (mkLim α hα) ⊆ v := by
    intro α hα
    have hmem : mkLim α hα ∈ ⋃₀ V := hVcov ▸ mem_univ _
    obtain ⟨v, hvV, hαv⟩ := mem_sUnion.mp hmem
    obtain ⟨γ, δ, hγα, hsub⟩ := exists_basic_nhd_mkLim hα (hVo v hvV) hαv
    exact ⟨v, γ, hvV, hγα, fun z hz ↦ hsub ⟨hz.1, hz.2.trans (mkLim_lt_mkPt_self hα _)⟩⟩
  choose vFun g hvMem hg_lt hg_sub using hpick
  obtain ⟨γ₀, hγ₀⟩ := OmegaTwo.pressing_down g hg_lt
  let p₀ : PLots := mkPt (OmegaTwo.succ γ₀) AntiLex.zero
  have hfin : {v : V | p₀ ∈ (v : Set PLots)}.Finite := hVpf p₀
  have hvbdd : ∀ v ∈ V, ∃ β : OmegaTwo, v ⊆ Iio (mkPt β AntiLex.zero) := by
    intro v hv
    obtain ⟨u, ⟨β, rfl⟩, huv⟩ := hVref v hv
    exact ⟨β, huv⟩
  choose vBound hvBound using hvbdd
  let S : Set OmegaTwo := (fun v : V ↦ vBound v.val v.property) '' {v : V | p₀ ∈ (v : Set PLots)}
  have hSfin : S.Finite := hfin.image _
  obtain ⟨B, hB⟩ := OmegaTwo.exists_gt_of_finite hSfin
  let M : OmegaTwo := B ⊔ OmegaTwo.succ γ₀
  obtain ⟨α, hα, hα_gt, hgα⟩ := hγ₀ M
  have hα_gt_s : OmegaTwo.succ γ₀ < α := le_sup_right.trans_lt hα_gt
  have hp₀_in : p₀ ∈ vFun α hα :=
    hg_sub α hα ⟨mkPt_lt_mkPt_of_fst (lt_of_le_of_lt hgα (OmegaTwo.lt_succ γ₀)) _ _,
      mkPt_lt_mkLim hα_gt_s _ hα⟩
  have hmemS : vBound (vFun α hα) (hvMem α hα) ∈ S :=
    ⟨⟨vFun α hα, hvMem α hα⟩, hp₀_in, rfl⟩
  have hbound_lt : vBound (vFun α hα) (hvMem α hα) < B := hB _ hmemS
  have hq_in : mkPt M AntiLex.zero ∈ vFun α hα := by
    have hgM : g α hα < M :=
      lt_of_le_of_lt hgα (lt_of_lt_of_le (OmegaTwo.lt_succ γ₀) le_sup_right)
    exact hg_sub α hα ⟨mkPt_lt_mkPt_of_fst hgM _ _, mkPt_lt_mkLim hα_gt _ hα⟩
  have hq_lt : mkPt M AntiLex.zero < mkPt (vBound (vFun α hα) (hvMem α hα)) AntiLex.zero :=
    hvBound (vFun α hα) (hvMem α hα) hq_in
  have hM_lt : M < vBound (vFun α hα) (hvMem α hα) := by
    rcases lt_iff.mp hq_lt with h | ⟨_, h⟩
    · exact h
    · exact False.elim (lt_irrefl _ h)
  exact lt_asymm hbound_lt (lt_of_le_of_lt le_sup_left hM_lt)

end PLots

/-! ### Part 4: Resolution of five `Curated100` open problems -/

/-- `TBE-OP-7500`: anticompact, linearly orderable, not realcompact. -/
theorem op7500 : Curated100Frontier7500 :=
  ⟨PLots, inferInstance, PLots.anticompactSpace, ⟨inferInstance, inferInstance⟩,
    PLots.not_realcompactSpace⟩

/-- `TBE-OP-7509`: linearly orderable, P-space, not realcompact. -/
theorem op7509 : Curated100Frontier7509 :=
  ⟨PLots, inferInstance, ⟨inferInstance, inferInstance⟩, PLots.pSpace,
    PLots.not_realcompactSpace⟩

/-- `TBE-OP-7635`: linearly orderable, sequentially discrete, not realcompact. -/
theorem op7635 : Curated100Frontier7635 :=
  ⟨PLots, inferInstance, ⟨inferInstance, inferInstance⟩, PLots.sequentiallyDiscreteSpace,
    PLots.not_realcompactSpace⟩

/-- `TBE-OP-7902`: completely normal, sequentially discrete, not realcompact. -/
theorem op7902 : Curated100Frontier7902 :=
  ⟨PLots, inferInstance, PLots.completelyNormalSpace, PLots.sequentiallyDiscreteSpace,
    PLots.not_realcompactSpace⟩

/-- `TBE-OP-8872`: completely normal, sequentially discrete, not metacompact. -/
theorem op8872 : Curated100Frontier8872 :=
  ⟨PLots, inferInstance, PLots.completelyNormalSpace, PLots.sequentiallyDiscreteSpace,
    PLots.not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesPLots

end
end _Consolidated_001

-- Source: AgyProfilesPolishEquiv.lean
section _Consolidated_002

/-!
# Polish-profile equivalences (`TBE-OP-4947` ↔ `TBE-OP-6547`, `TBE-OP-5395` ↔ `TBE-OP-0169`)

This file proves two ZFC equivalences linking Polish frontier problems:

1. **`TBE-OP-4947` ↔ `TBE-OP-6547`**:
   `PolishSpacesFrontierDispersionPointNotFpp` ↔ `PolishProfile1001110000011000001000000000000`.
   Given any Polish space `X` with dispersion point `p` and fixed-point-free continuous self-map
   `f : X → X`, wedging `X` at `p` with the double `H₂ = H ∨_q H` of
   `HighDimDispersionPolishSpace.Space` at its dispersion point `q` produces a Polish, connected,
   biconnected, punctiform space with dispersion point `glue`, a countable dispersion set, no
   fixed-point property (retract `H₂` to `f p` and apply `f` on `X`), non-rigidity (swap the two
   copies of `H` while fixing `X`), failure of homogeneity/bihomogeneity/CDH/group structure
   (every autohomeomorphism must fix the unique dispersion point `glue`), and strong infinite
   dimensionality (via the closed embedding of `RSWSpace` into `H ↪ H₂ ↪ W`).

2. **`TBE-OP-5395` ↔ `TBE-OP-0169`**:
   `PolishSpacesRowMUA3x042NotPathConnectedAndBiconnectedAndNotHasDispersionPoint` ↔
   `LiphamPolishBiconnectedNoDispersion`.
   Every nontrivial Hausdorff biconnected space is totally path-disconnected and hence not
   path-connected, while any non-path-connected space is nontrivial.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesPolishEquiv

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.PolishProfiles
open TopologyByExample.Spaces

private theorem wedgeAt_separableSpace {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeparableSpace X] [SeparableSpace Y] {x₀ : X} {y₀ : Y} :
    SeparableSpace (WedgeAt X Y x₀ y₀) := by
  obtain ⟨DX, hDXc, hDXd⟩ := exists_countable_dense X
  obtain ⟨DY, hDYc, hDYd⟩ := exists_countable_dense Y
  refine ⟨⟨WedgeAt.inl '' DX ∪ WedgeAt.inr '' DY,
    (hDXc.image _).union (hDYc.image _), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨z, hzU⟩
  cases z with
  | glue =>
    have hx₀ : x₀ ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' U := by simpa only [mem_preimage,
        WedgeAt.inl_base] using hzU
    obtain ⟨x, hxU, hxD⟩ :=
      hDXd.inter_open_nonempty _ (hUo.preimage WedgeAt.continuous_inl) ⟨x₀, hx₀⟩
    exact ⟨WedgeAt.inl x, hxU, Or.inl ⟨x, hxD, rfl⟩⟩
  | left x =>
    have hx : x.val ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' U := by
      simpa only [ne_eq, mem_preimage, WedgeAt.inl_of_ne x.property, Subtype.coe_eta] using hzU
    obtain ⟨a, haU, haD⟩ :=
      hDXd.inter_open_nonempty _ (hUo.preimage WedgeAt.continuous_inl) ⟨x.val, hx⟩
    exact ⟨WedgeAt.inl a, haU, Or.inl ⟨a, haD, rfl⟩⟩
  | right y =>
    have hy : y.val ∈ WedgeAt.inr (x₀ := x₀) (y₀ := y₀) ⁻¹' U := by
      simpa only [ne_eq, mem_preimage, WedgeAt.inr_of_ne y.property, Subtype.coe_eta] using hzU
    obtain ⟨b, hbU, hbD⟩ :=
      hDYd.inter_open_nonempty _ (hUo.preimage WedgeAt.continuous_inr) ⟨y.val, hy⟩
    exact ⟨WedgeAt.inr b, hbU, Or.inr ⟨b, hbD, rfl⟩⟩

private theorem punctiformSpace_of_t2_biconnected {X : Type*} [TopologicalSpace X]
    [T2Space X] [BiconnectedSpace X] : PunctiformSpace X := by
  refine ⟨fun K hKcmp hKconn ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKcmp
  have : BiconnectedSpace K := biconnectedSpace_of_isPreconnected hKconn
  have hsub : Subsingleton K := subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
  intro x hx y hy
  exact congrArg Subtype.val (hsub.elim ⟨x, hx⟩ ⟨y, hy⟩)

private theorem exists_ne_of_rsw :
    ∃ a b : HighDimDispersionPolishSpace.Space, a ≠ b := by
  have : Nontrivial RSWSpace := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact rswSpace_not_weaklyInfiniteDimensional ⟨fun A B hAB ↦
      ⟨fun _ ↦ ∅, fun n ↦ ⟨isClosed_empty, A n, (A n)ᶜ,
        by
          by_cases hAne : (A n).Nonempty
          · obtain ⟨x, hx⟩ := hAne
            have hAeq : A n = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim x y ▸ hx
            rw [hAeq]; exact isOpen_univ
          · rw [not_nonempty_iff_eq_empty.mp hAne]; exact isOpen_empty,
        by
          by_cases hAne : (A n).Nonempty
          · obtain ⟨x, hx⟩ := hAne
            have hAeq : A n = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim x y ▸ hx
            rw [hAeq, compl_univ]; exact isOpen_empty
          · rw [not_nonempty_iff_eq_empty.mp hAne, compl_empty]; exact isOpen_univ,
        disjoint_compl_right, Subset.rfl, (hAB n).2.2.subset_compl_left, by simp⟩,
        iInter_const ∅⟩⟩
  obtain ⟨u, v, huv⟩ := exists_pair_ne RSWSpace
  exact ⟨HighDimDispersionPolishSpace.rswEmbedding u,
    HighDimDispersionPolishSpace.rswEmbedding v,
    fun h ↦ huv (HighDimDispersionPolishSpace.isClosedEmbedding_rswEmbedding.injective h)⟩

private theorem autohomeo_fixes_glue_of_wedge_dispersion
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {x₀ : X} {y₀ : Y} [PreconnectedSpace X] [PreconnectedSpace Y]
    (hXn : Nontrivial X) (hYn : Nontrivial Y)
    (hdx : IsTotallyDisconnected ({x₀}ᶜ : Set X))
    (hdy : IsTotallyDisconnected ({y₀}ᶜ : Set Y))
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y))
    (h : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀) :
    h WedgeAt.glue = WedgeAt.glue := by
  have hdisp : HasDispersionPoint (WedgeAt X Y x₀ y₀) :=
    WedgeAt.hasDispersionPoint_of_dispersion hx₀ hy₀ hdx hdy
  have htd_glue : IsTotallyDisconnected ({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
    obtain ⟨p, hp⟩ := hdisp.exists_point
    cases p with
    | glue => exact hp
    | left x =>
      have hsub : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ ⊆
          ({WedgeAt.left x}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
        rintro _ ⟨y, _, rfl⟩ heq
        by_cases hy : y = y₀
        · subst hy; simp only [WedgeAt.inr_base, mem_singleton_iff, reduceCtorEq] at heq
        · rw [WedgeAt.inr_of_ne hy] at heq; cases heq
      have hconn : IsPreconnected (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ) :=
        isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn
      have hsing := hp _ hsub hconn
      obtain ⟨y₁, y₂, hy₁₂⟩ := hYn
      exact False.elim (hy₁₂ (WedgeAt.inr_injective (hsing ⟨y₁, trivial, rfl⟩ ⟨y₂, trivial, rfl⟩)))
    | right y =>
      have hsub : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ ⊆
          ({WedgeAt.right y}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
        rintro _ ⟨x, _, rfl⟩ heq
        by_cases hx : x = x₀
        · subst hx; simp only [WedgeAt.inl_base, mem_singleton_iff, reduceCtorEq] at heq
        · rw [WedgeAt.inl_of_ne hx] at heq; cases heq
      have hconn : IsPreconnected (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ) :=
        isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn
      have hsing := hp _ hsub hconn
      obtain ⟨x₁, x₂, hx₁₂⟩ := hXn
      exact False.elim (hx₁₂ (WedgeAt.inl_injective (hsing ⟨x₁, trivial, rfl⟩ ⟨x₂, trivial, rfl⟩)))
  have htd_img : IsTotallyDisconnected ({h WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
    have heq : h '' ({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) = {h WedgeAt.glue}ᶜ := by
      ext z
      simp only [h.image_eq_preimage_symm, preimage_compl, mem_compl_iff, mem_preimage,
          mem_singleton_iff, h.symm_apply_eq, ne_eq]
    rw [← heq]
    exact h.isEmbedding.isTotallyDisconnected_image.mpr htd_glue
  cases hEq : h WedgeAt.glue with
  | glue => rfl
  | left x =>
    rw [hEq] at htd_img
    have hsub : WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ ⊆
        ({WedgeAt.left x}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
      rintro _ ⟨y, _, rfl⟩ heq
      by_cases hy : y = y₀
      · subst hy; simp only [WedgeAt.inr_base, mem_singleton_iff, reduceCtorEq] at heq
      · rw [WedgeAt.inr_of_ne hy] at heq; cases heq
    have hconn : IsPreconnected (WedgeAt.inr (x₀ := x₀) (y₀ := y₀) '' univ) :=
      isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn
    have hsing := htd_img _ hsub hconn
    obtain ⟨y₁, y₂, hy₁₂⟩ := hYn
    exact False.elim (hy₁₂ (WedgeAt.inr_injective (hsing ⟨y₁, trivial, rfl⟩ ⟨y₂, trivial, rfl⟩)))
  | right y =>
    rw [hEq] at htd_img
    have hsub : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ ⊆
        ({WedgeAt.right y}ᶜ : Set (WedgeAt X Y x₀ y₀)) := by
      rintro _ ⟨x, _, rfl⟩ heq
      by_cases hx : x = x₀
      · subst hx; simp only [WedgeAt.inl_base, mem_singleton_iff, reduceCtorEq] at heq
      · rw [WedgeAt.inl_of_ne hx] at heq; cases heq
    have hconn : IsPreconnected (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' univ) :=
      isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn
    have hsing := htd_img _ hsub hconn
    obtain ⟨x₁, x₂, hx₁₂⟩ := hXn
    exact False.elim (hx₁₂ (WedgeAt.inl_injective (hsing ⟨x₁, trivial, rfl⟩ ⟨x₂, trivial, rfl⟩)))

/-- `TBE-OP-4947` ↔ `TBE-OP-6547`: a Polish space with a dispersion point failing the fixed-point
property exists iff a strongly infinite-dimensional nonhomogeneous nonrigid one exists. -/
theorem op4947_iff_op6547 :
    PolishSpacesFrontierDispersionPointNotFpp ↔
      PolishProfile1001110000011000001000000000000 := by
  constructor
  · rintro ⟨X, tX, hXcm, hXsep, hXdisp, hXnfpp⟩
    let : TopologicalSpace X := tX
    have : IsCompletelyMetrizableSpace X := hXcm
    have : SeparableSpace X := hXsep
    have : PreconnectedSpace X := hXdisp.toPreconnectedSpace
    let := upgradeIsCompletelyMetrizable X
    obtain ⟨p, hp⟩ := hXdisp.exists_point
    have hXnfpp' : ∃ f : X → X, Continuous f ∧ ∀ x : X, f x ≠ x := by
      by_contra hall
      push Not at hall
      exact hXnfpp ⟨hall⟩
    obtain ⟨f, hfcont, hfnfix⟩ := hXnfpp'
    have hXn : Nontrivial X := ⟨⟨p, f p, (hfnfix p).symm⟩⟩
    -- Build the double of `HighDimDispersionPolishSpace.Space` at its dispersion point.
    let H := HighDimDispersionPolishSpace.Space
    have : IsCompletelyMetrizableSpace H :=
      HighDimDispersionPolishSpace.isCompletelyMetrizableSpace
    have : SeparableSpace H := HighDimDispersionPolishSpace.separableSpace
    have hHdisp : HasDispersionPoint H := HighDimDispersionPolishSpace.hasDispersionPoint
    have : PreconnectedSpace H := hHdisp.toPreconnectedSpace
    let := upgradeIsCompletelyMetrizable H
    obtain ⟨q, hq⟩ := hHdisp.exists_point
    obtain ⟨ha, hb, hab⟩ := exists_ne_of_rsw
    have hHn : Nontrivial H := ⟨⟨ha, hb, hab⟩⟩
    let H2 := WedgeAt H H q q
    have : IsCompletelyMetrizableSpace H2 :=
      (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
        ⟨inferInstance, inferInstance⟩
    have : SeparableSpace H2 := wedgeAt_separableSpace
    have : T2Space H2 :=
      (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
    have hH2disp : HasDispersionPoint H2 :=
      WedgeAt.hasDispersionPoint_of_dispersion isClosed_singleton isClosed_singleton hq hq
    have : PreconnectedSpace H2 := hH2disp.toPreconnectedSpace
    have hH2td : IsTotallyDisconnected ({WedgeAt.glue}ᶜ : Set H2) := by
      obtain ⟨r, hr⟩ := hH2disp.exists_point
      have hfix : r = WedgeAt.glue := by
        cases r with
        | glue => rfl
        | left u =>
          have hsub : WedgeAt.inr (x₀ := q) (y₀ := q) '' univ ⊆ ({WedgeAt.left u}ᶜ : Set H2) := by
            rintro _ ⟨y, _, rfl⟩ heq
            by_cases hy : y = q
            · subst hy; simp only [WedgeAt.inr_base, mem_singleton_iff, reduceCtorEq] at heq
            · rw [WedgeAt.inr_of_ne hy] at heq; cases heq
          have hsing := hr _ hsub (isPreconnected_univ.image _ WedgeAt.continuous_inr.continuousOn)
          exact False.elim
            (hab (WedgeAt.inr_injective (hsing ⟨ha, trivial, rfl⟩ ⟨hb, trivial, rfl⟩)))
        | right u =>
          have hsub : WedgeAt.inl (x₀ := q) (y₀ := q) '' univ ⊆ ({WedgeAt.right u}ᶜ : Set H2) := by
            rintro _ ⟨y, _, rfl⟩ heq
            by_cases hy : y = q
            · subst hy; simp only [WedgeAt.inl_base, mem_singleton_iff, reduceCtorEq] at heq
            · rw [WedgeAt.inl_of_ne hy] at heq; cases heq
          have hsing := hr _ hsub (isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn)
          exact False.elim
            (hab (WedgeAt.inl_injective (hsing ⟨ha, trivial, rfl⟩ ⟨hb, trivial, rfl⟩)))
      exact hfix ▸ hr
    have hH2n : Nontrivial H2 :=
      ⟨⟨WedgeAt.inl ha, WedgeAt.inl hb, fun h ↦ hab (WedgeAt.inl_injective h)⟩⟩
    -- Wedge `X` with `H2` at their dispersion points.
    let W := WedgeAt X H2 p WedgeAt.glue
    have : IsCompletelyMetrizableSpace W :=
      (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
        ⟨inferInstance, inferInstance⟩
    have : SeparableSpace W := wedgeAt_separableSpace
    have : T2Space W :=
      (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
    have hWdisp : HasDispersionPoint W :=
      WedgeAt.hasDispersionPoint_of_dispersion isClosed_singleton isClosed_singleton hp hH2td
    have : PreconnectedSpace W := hWdisp.toPreconnectedSpace
    have : BiconnectedSpace W := HasDispersionPoint.biconnectedSpace
    have : PunctiformSpace W := punctiformSpace_of_t2_biconnected
    have : HasCountableDispersionSet W := HasDispersionPoint.hasCountableDispersionSet
    have hWfix : ∀ h : W ≃ₜ W, h WedgeAt.glue = WedgeAt.glue := fun h ↦
      autohomeo_fixes_glue_of_wedge_dispersion hXn hH2n hp hH2td
        isClosed_singleton isClosed_singleton h
    have hWnfpp : ¬ FixedPointProperty W := by
      intro hFPP
      let g : W → W := WedgeAt.paste (WedgeAt.inl ∘ f) (fun _ ↦ WedgeAt.inl (f p))
      have hgcont : Continuous g :=
        WedgeAt.continuous_paste (WedgeAt.continuous_inl.comp hfcont) continuous_const rfl
      obtain ⟨w, hw⟩ := hFPP.out g hgcont
      cases w with
      | glue =>
        change WedgeAt.inl (f p) = WedgeAt.glue at hw
        rw [← WedgeAt.inl_base (x₀ := p) (y₀ := (WedgeAt.glue : H2))] at hw
        exact hfnfix p (WedgeAt.inl_injective hw)
      | left x =>
        change WedgeAt.inl (f x.val) = WedgeAt.left x at hw
        rw [← WedgeAt.inl_of_ne x.property] at hw
        exact hfnfix x.val (WedgeAt.inl_injective hw)
      | right y =>
        change WedgeAt.inl (f p) = WedgeAt.right y at hw
        rw [← WedgeAt.inr_of_ne y.property] at hw
        exact y.property (WedgeAt.inl_eq_inr_iff.mp hw).2
    have hWnHom : ¬ HomogeneousSpace W := by
      intro hHom
      obtain ⟨h, hh⟩ := hHom.out WedgeAt.glue (WedgeAt.inl (f p))
      have hEq : WedgeAt.inl (f p) = (WedgeAt.glue : W) := hh.symm.trans (hWfix h)
      rw [← WedgeAt.inl_base (x₀ := p) (y₀ := (WedgeAt.glue : H2))] at hEq
      exact hfnfix p (WedgeAt.inl_injective hEq)
    have hWnBiH : ¬ BihomogeneousSpace W := fun hBiH ↦
      hWnHom ⟨fun x y ↦ let ⟨h, hh, _⟩ := hBiH.out x y; ⟨h, hh⟩⟩
    have hWnGrp : ¬ AdmitsTopologicalGroupStructure W := by
      rintro ⟨_, _⟩
      refine hWnHom ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩
    have hWnCdh : ¬ CountableDenseHomogeneousSpace W := by
      intro hCdh
      obtain ⟨D, hDc, hDd⟩ := exists_countable_dense W
      let D₁ : Set W := insert WedgeAt.glue D
      let D₂ : Set W := D \ {WedgeAt.glue}
      have hD₁c : D₁.Countable := hDc.insert _
      have hD₁d : Dense D₁ := hDd.mono (subset_insert _ _)
      have hD₂c : D₂.Countable := hDc.mono sdiff_subset
      have hD₂d : Dense D₂ := by
        rw [dense_iff_inter_open]
        intro U hUo ⟨w, hwU⟩
        have hnotiso : ¬ IsOpen ({WedgeAt.glue} : Set W) := fun hopen ↦ by
          have hmem : WedgeAt.inl (f p) ∈ ({WedgeAt.glue} : Set W) :=
            (IsClopen.eq_univ ⟨isClosed_singleton, hopen⟩ ⟨WedgeAt.glue, rfl⟩) ▸ mem_univ _
          rw [mem_singleton_iff, ← WedgeAt.inl_base (x₀ := p) (y₀ := (WedgeAt.glue : H2))] at hmem
          exact hfnfix p (WedgeAt.inl_injective hmem)
        have hne : (U \ {WedgeAt.glue}).Nonempty := by
          by_contra hem
          rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hem
          exact hnotiso ((Subset.antisymm hem fun _ h ↦ h ▸ hem hwU ▸ hwU) ▸ hUo)
        obtain ⟨z, ⟨hzU, hzng⟩, hzD⟩ :=
          hDd.inter_open_nonempty _ (hUo.sdiff isClosed_singleton) hne
        exact ⟨z, hzU, hzD, hzng⟩
      obtain ⟨h, hh⟩ := hCdh.out D₁ D₂ hD₁c hD₁d hD₂c hD₂d
      have hmem : h WedgeAt.glue ∈ D₂ := hh ▸ mem_image_of_mem h (mem_insert _ _)
      rw [hWfix h] at hmem
      exact hmem.2 rfl
    have hWnRig : ¬ RigidSpace W := by
      intro hRig
      let sH2 : H2 ≃ₜ H2 := WedgeAt.swapHomeomorph
      have hsglue : sH2 WedgeAt.glue = WedgeAt.glue := rfl
      let fwd : W → W := WedgeAt.paste WedgeAt.inl (fun y ↦ WedgeAt.inr (sH2 y))
      have hfwd_cont : Continuous fwd :=
        WedgeAt.continuous_paste WedgeAt.continuous_inl
          (WedgeAt.continuous_inr.comp sH2.continuous) (by simp [hsglue])
      have hinv : ∀ w : W, fwd (fwd w) = w := by
        intro w
        cases w with
        | glue =>
          dsimp only [fwd]
          rw [← WedgeAt.inl_base (x₀ := p) (y₀ := (WedgeAt.glue : H2)),
            WedgeAt.paste_inl, WedgeAt.paste_inl, WedgeAt.inl_base]
        | left x =>
          change fwd (WedgeAt.inl x.val) = WedgeAt.left x
          dsimp only [fwd]
          rw [WedgeAt.paste_inl, WedgeAt.inl_of_ne x.property]
        | right y =>
          change fwd (WedgeAt.inr (sH2 y.val)) = WedgeAt.right y
          dsimp only [fwd]
          rw [WedgeAt.paste_inr _ _ (by simp only [WedgeAt.inl_base, hsglue, WedgeAt.inr_base])]
          have hss : sH2 (sH2 y.val) = y.val := by
            change sH2 (sH2.symm y.val) = y.val
            exact sH2.apply_symm_apply y.val
          rw [hss]
          exact WedgeAt.inr_of_ne y.property
      let eW : W ≃ₜ W :=
        { toFun := fwd, invFun := fwd, left_inv := hinv, right_inv := hinv,
          continuous_toFun := hfwd_cont, continuous_invFun := hfwd_cont }
      have heq := hRig.out eW
      have hpt : ∃ u : H, u ≠ q := by
        by_cases h1 : ha = q
        · exact ⟨hb, h1 ▸ hab.symm⟩
        · exact ⟨ha, h1⟩
      obtain ⟨u, hu⟩ := hpt
      have hne : (WedgeAt.left ⟨u, hu⟩ : H2) ≠ WedgeAt.glue := by intro h; cases h
      have hval := congrArg (fun k : W ≃ₜ W ↦ k (WedgeAt.right ⟨WedgeAt.left ⟨u, hu⟩, hne⟩)) heq
      change WedgeAt.inr (WedgeAt.right ⟨u, hu⟩) =
        WedgeAt.right ⟨WedgeAt.left ⟨u, hu⟩, hne⟩ at hval
      have hne2 : (WedgeAt.right ⟨u, hu⟩ : H2) ≠ WedgeAt.glue := by intro h; cases h
      rw [WedgeAt.inr_of_ne hne2] at hval
      cases hval
    have hWnWid : ¬ WeaklyInfiniteDimensionalSpace W := by
      intro _
      have hemb1 : IsClosedEmbedding HighDimDispersionPolishSpace.rswEmbedding :=
        HighDimDispersionPolishSpace.isClosedEmbedding_rswEmbedding
      have hemb2 : IsClosedEmbedding (WedgeAt.inl (X := H) (Y := H) (x₀ := q) (y₀ := q)) :=
        WedgeAt.isClosedEmbedding_inl isClosed_singleton
      have hemb3 : IsClosedEmbedding
          (WedgeAt.inr (X := X) (Y := H2) (x₀ := p) (y₀ := WedgeAt.glue)) :=
        WedgeAt.isClosedEmbedding_inr isClosed_singleton
      exact rswSpace_not_weaklyInfiniteDimensional
        (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
          (hemb3.comp (hemb2.comp hemb1)))
    exact ⟨W, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
      hWdisp, inferInstance, inferInstance, hWnfpp, hWnHom, hWnBiH, hWnCdh, hWnGrp, hWnRig, hWnWid⟩
  · rintro ⟨X, tX, hcm, hsep, _, _, hdisp, _, _, hnfpp, _, _, _, _, _, _⟩
    exact ⟨X, tX, hcm, hsep, hdisp, hnfpp⟩

/-- `TBE-OP-5395` ↔ `TBE-OP-0169`: a Polish biconnected space without a dispersion point is
automatically totally path-disconnected (hence not path-connected when nontrivial), and any
non-path-connected space is nontrivial. -/
theorem op5395_iff_op0169 :
    PolishSpacesRowMUA3x042NotPathConnectedAndBiconnectedAndNotHasDispersionPoint ↔
      LiphamPolishBiconnectedNoDispersion := by
  constructor
  · rintro ⟨X, tX, hbic, hcm, hndisp, hnpc, hsep⟩
    let : TopologicalSpace X := tX
    have hnt : Nontrivial X := by
      by_contra h
      rw [not_nontrivial_iff_subsingleton] at h
      exact hnpc ⟨fun x y ↦ Subsingleton.elim x y ▸ Joined.refl x⟩
    exact ⟨X, tX, hnt, hsep, hcm, hbic, hndisp⟩
  · rintro ⟨X, tX, hnt, hsep, hcm, hbic, hndisp⟩
    let : TopologicalSpace X := tX
    have : IsCompletelyMetrizableSpace X := hcm
    let := upgradeIsCompletelyMetrizable X
    have : BiconnectedSpace X := hbic
    have hnpc : ¬ PathPreconnectedSpace X := by
      intro hpc
      have htpd : TotallyPathDisconnectedSpace X := BiconnectedSpace.totallyPathDisconnectedSpace
      obtain ⟨x, y, hxy⟩ := hnt
      exact hxy (htpd.eq_of_joined x y (hpc.joined x y))
    exact ⟨X, tX, hbic, hcm, hndisp, hnpc, hsep⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesPolishEquiv

end
end _Consolidated_002

-- Source: AgyProfilesWave10B.lean
section _Consolidated_003

/-!
# Wave 10 P10-B & Wave 8B: `Curated100` ZFC Obstructions & Constructions (`19` IDs = `+260` FULL)

Resolves `19` open problems in `Curated100` (`+260` full points, all pure ZFC):

1. **Extremally disconnected sequential spaces are locally connected (`5` IDs = `+90` FULL):**
   Proves `ExtremallyDisconnected X ∧ SequentialSpace X → LocallyConnectedSpace X` without any
   separation axioms (via the quasicomponent `Q` inside an open neighborhood `U₀` and alternating
   disjoint open sets converging to `z ∈ Q`), disproving `TBE-OP-9172`, `9187`, `9188`, `9396`,
   `9687`.
2. **Zero-dimensional spaces have trivial homotopy groups (`3` IDs = `+60` FULL):**
   Proves that in any `ZeroDimensionalSpace X` (without `T₀`), every continuous map from a
   connected space lands in an indiscrete clopen-equivalence class, giving a 2-piece homotopy
   showing `Subsingleton (FundamentalGroup X x)` and `Subsingleton (HomotopyGroup.Pi n X x)` for
   all `n ≥ 1`, disproving `TBE-OP-10905`, `10908`, `10909`.
3. **Alexandrov-discrete spaces (`4` IDs = `+40` FULL):**
   - `AlexandrovDiscrete X ∧ FixedPointProperty X → BaireSpace X` (and `¬IsMeagre univ`),
     disproving `TBE-OP-9547` and `TBE-OP-9511`.
   - `AdmitsTopologicalGroupStructure X ∧ AlexandrovDiscrete X → ExtremallyDisconnected X`
     (`minOpen 1` is a clopen subgroup), disproving `TBE-OP-9508`.
   - `I` with the upset topology is Alexandrov-discrete, has the fixed-point property (via
     Knaster–Tarski), and is not scattered (`Ico 0 1` is preperfect), proving `TBE-OP-9778`.
4. **Large-cardinality obstructions & constructions (`7` IDs = `+70` FULL):**
   - de Groot's theorem (`T2Space ∧ HereditarilyLindelofSpace → #X ≤ 𝔠 ≤ 2^𝔠`) via Hodel's
     `ω₁`-closure argument, disproving `TBE-OP-7947`, `8294`, `8396`, `8426`, `8462`.
   - `GenericCofinite (Set (Set ℝ))` is hereditarily separable with the fixed-point property and
     cardinality `> 2^𝔠`, proving `TBE-OP-8581`.
   - `FreeUltrafilterSpace` (`Set (Set ℝ)` with `{∅} ∪ 𝒰` for a free ultrafilter `𝒰`) is
     biconnected, non-sober (`T₁` irreducible without a generic point), and of cardinality `> 2^𝔠`,
     proving `TBE-OP-10940`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesWave10B

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: `ExtremallyDisconnected X ∧ SequentialSpace X → LocallyConnectedSpace X` (`+90`) -/

/-- A space with a `σ`-locally-finite basis is first-countable. -/
private theorem firstCountableTopology_of_sigmaLocallyFiniteBase {X : Type*} [TopologicalSpace X]
    [hB : SigmaLocallyFiniteBase X] : FirstCountableTopology X := by
  obtain ⟨B, hBbase, hBlf⟩ := hB.exists_basis
  refine ⟨fun x ↦ ?_⟩
  have hfin : ∀ n : ℕ, {b : B n | x ∈ (b : Set X)}.Finite := fun n ↦ by
    obtain ⟨U, hUx, hUfin⟩ := hBlf n x
    exact hUfin.subset fun b hbx ↦ ⟨x, hbx, mem_of_mem_nhds hUx⟩
  let ℬx : Set (Set X) := ⋃ n : ℕ, Subtype.val '' {b : B n | x ∈ (b : Set X)}
  have hℬx_cnt : ℬx.Countable :=
    countable_iUnion fun n ↦ (hfin n).countable.image _
  have _ : Countable ℬx := hℬx_cnt.to_subtype
  have hbasis : (𝓝 x).HasBasis (fun _ : ℬx ↦ True) Subtype.val := by
    refine ⟨fun S ↦ ⟨fun hS ↦ ?_, fun ⟨U, _, hUS⟩ ↦ ?_⟩⟩
    · obtain ⟨W, hWS, hWo, hxW⟩ := mem_nhds_iff.mp hS
      obtain ⟨U, hUB, hxU, hUW⟩ := hBbase.exists_subset_of_mem_open hxW hWo
      obtain ⟨n, hUn⟩ := mem_iUnion.mp hUB
      exact ⟨⟨U, mem_iUnion.mpr ⟨n, ⟨⟨U, hUn⟩, hxU, rfl⟩⟩⟩, trivial, hUW.trans hWS⟩
    · obtain ⟨n, b, hbx, hbU⟩ := mem_iUnion.mp U.property
      have hbo : IsOpen (b : Set X) := hBbase.isOpen (mem_iUnion.mpr ⟨n, b.property⟩)
      exact Filter.mem_of_superset (hbo.mem_nhds hbx) (hbU ▸ hUS)
  exact hbasis.isCountablyGenerated

/-- Every extremally disconnected sequential space is locally connected (no separation axioms
needed). -/
private theorem locallyConnectedSpace_of_extremallyDisconnected_sequential {X : Type*}
    [TopologicalSpace X] [ExtremallyDisconnected X] [SequentialSpace X] :
    LocallyConnectedSpace X := by
  classical
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x S hSx ↦ ?_
  obtain ⟨U₀, hU₀S, hU₀o, hxU₀⟩ := mem_nhds_iff.mp hSx
  -- Family of relatively clopen subsets of `U₀` containing `x`.
  let 𝒞 : Set (Set X) := {W : Set X | W ⊆ U₀ ∧ IsOpen W ∧ IsClosed ((Subtype.val : U₀ → X) ⁻¹' W) ∧
    x ∈ W}
  let Q : Set X := ⋂₀ 𝒞
  have hU₀𝒞 : U₀ ∈ 𝒞 := ⟨subset_rfl, hU₀o, by simp, hxU₀⟩
  have hxQ : x ∈ Q := fun _ hW ↦ hW.2.2.2
  have hQU₀ : Q ⊆ U₀ := sInter_subset_of_mem hU₀𝒞
  -- Claim 1: `Q` is open in `X` (if not, `SequentialSpace` + `ExtremallyDisconnected` yield a
  -- contradiction via alternating disjoint open sets converging to `z ∈ Q`).
  have hQo : IsOpen Q := by
    by_contra hQ_not_open
    have hQc_not_closed : ¬IsClosed Qᶜ := fun hcl ↦ hQ_not_open (isClosed_compl_iff.mp hcl)
    have hnot_seqClosed : ¬IsSeqClosed Qᶜ := fun hsc ↦ hQc_not_closed hsc.isClosed
    unfold IsSeqClosed at hnot_seqClosed
    push Not at hnot_seqClosed
    obtain ⟨u, z, huQc, huz, hzQ⟩ := hnot_seqClosed
    rw [mem_compl_iff, not_not] at hzQ
    have hstep : ∀ (W : Set X) (_ : W ∈ 𝒞) (N : ℕ),
        ∃ (n : ℕ) (W' : Set X), N ≤ n ∧ u n ∈ W ∧ W' ∈ 𝒞 ∧ W' ⊆ W ∧ u n ∉ W' := by
      intro W hW𝒞 N
      have hzW : z ∈ W := sInter_subset_of_mem hW𝒞 hzQ
      obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp (huz.eventually (hW𝒞.2.1.mem_nhds hzW))
      let n : ℕ := max N M
      have hunW : u n ∈ W := hM n (le_max_right N M)
      have hunNotQ : u n ∉ Q := huQc n
      have hexC : ∃ C ∈ 𝒞, u n ∉ C := by
        by_contra hall; push Not at hall; exact hunNotQ (mem_sInter.mpr hall)
      obtain ⟨C, hC𝒞, hunNotC⟩ := hexC
      refine ⟨n, W ∩ C, le_max_left N M, hunW, ?_, inter_subset_left, fun h ↦ hunNotC h.2⟩
      exact ⟨inter_subset_left.trans hW𝒞.1, hW𝒞.2.1.inter hC𝒞.2.1,
        (by simpa only [preimage_inter] using hW𝒞.2.2.1.inter hC𝒞.2.2.1), ⟨hW𝒞.2.2.2, hC𝒞.2.2.2⟩⟩
    choose stepN stepW hstep_ge hstep_mem hstep_𝒞 hstep_sub hstep_not using hstep
    let build : ℕ → {p : ℕ × Set X // p.2 ∈ 𝒞} :=
      Nat.rec ⟨(0, U₀), hU₀𝒞⟩ fun _ prev ↦
        ⟨(stepN prev.val.2 prev.property (prev.val.1 + 1),
          stepW prev.val.2 prev.property (prev.val.1 + 1)),
         hstep_𝒞 prev.val.2 prev.property (prev.val.1 + 1)⟩
    let W : ℕ → Set X := fun k ↦ (build k).val.2
    let n : ℕ → ℕ := fun k ↦ (build (k + 1)).val.1
    let V : ℕ → Set X := fun k ↦ W k \ W (k + 1)
    have hW𝒞 : ∀ k, W k ∈ 𝒞 := fun k ↦ (build k).property
    have hWsub : ∀ k, W (k + 1) ⊆ W k := fun k ↦
      hstep_sub (build k).val.2 (build k).property ((build k).val.1 + 1)
    have hWanti : Antitone W := antitone_nat_of_succ_le hWsub
    have hun_mem : ∀ k, u (n k) ∈ V k := fun k ↦
      ⟨hstep_mem (build k).val.2 (build k).property ((build k).val.1 + 1),
       hstep_not (build k).val.2 (build k).property ((build k).val.1 + 1)⟩
    have hn_strict : StrictMono n := strictMono_nat_of_lt_succ fun k ↦ by
      have hge := hstep_ge (build (k + 1)).val.2 (build (k + 1)).property
        ((build (k + 1)).val.1 + 1)
      exact Nat.lt_of_succ_le hge
    have hVo : ∀ k, IsOpen (V k) := fun k ↦ by
      have hcl : IsClosed ((Subtype.val : U₀ → X) ⁻¹' W (k + 1)) := (hW𝒞 (k + 1)).2.2.1
      obtain ⟨G, hGo, hGeq⟩ := isOpen_induced_iff.mp (isOpen_compl_iff.mpr hcl)
      have hVeq : V k = W k ∩ G := by
        ext y
        constructor
        · rintro ⟨hyWk, hyNot⟩
          have hyU₀ : y ∈ U₀ := (hW𝒞 k).1 hyWk
          have hmem : (⟨y, hyU₀⟩ : U₀) ∈ (Subtype.val ⁻¹' W (k + 1))ᶜ := hyNot
          rw [← hGeq] at hmem
          exact ⟨hyWk, hmem⟩
        · rintro ⟨hyWk, hyG⟩
          have hyU₀ : y ∈ U₀ := (hW𝒞 k).1 hyWk
          have hmem : (⟨y, hyU₀⟩ : U₀) ∈ Subtype.val ⁻¹' G := hyG
          rw [hGeq] at hmem
          exact ⟨hyWk, hmem⟩
      rw [hVeq]
      exact (hW𝒞 k).2.1.inter hGo
    have hVdisj : Pairwise (Disjoint on V) := fun i j hij ↦ by
      rw [Function.onFun, Set.disjoint_left]
      intro y hyi hyj
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact hyi.2 (hWanti (Nat.succ_le_of_lt hlt) hyj.1)
      · exact hyj.2 (hWanti (Nat.succ_le_of_lt hgt) hyi.1)
    let E : Set X := ⋃ j : ℕ, V (2 * j)
    let O : Set X := ⋃ j : ℕ, V (2 * j + 1)
    have hEo : IsOpen E := isOpen_iUnion fun j ↦ hVo (2 * j)
    have hOo : IsOpen O := isOpen_iUnion fun j ↦ hVo (2 * j + 1)
    have hEOdisj : Disjoint E O := by
      rw [Set.disjoint_left]
      intro y hyE hyO
      obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp hyE
      obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp hyO
      have hne : 2 * j₁ ≠ 2 * j₂ + 1 := by omega
      exact Set.disjoint_left.mp (hVdisj hne) hj₁ hj₂
    have hzE : z ∈ closure E := by
      have hsub : Tendsto (fun j ↦ u (n (2 * j))) atTop (𝓝 z) :=
        huz.comp (hn_strict.tendsto_atTop.comp
          (StrictMono.tendsto_atTop (show StrictMono (fun j : ℕ ↦ 2 * j) from
            fun _ _ h ↦ by dsimp only; omega)))
      exact mem_closure_of_tendsto hsub (Eventually.of_forall fun j ↦
        mem_iUnion.mpr ⟨j, hun_mem (2 * j)⟩)
    have hzO : z ∈ closure O := by
      have hsub : Tendsto (fun j ↦ u (n (2 * j + 1))) atTop (𝓝 z) :=
        huz.comp (hn_strict.tendsto_atTop.comp
          (StrictMono.tendsto_atTop (show StrictMono (fun j : ℕ ↦ 2 * j + 1) from
            fun _ _ h ↦ by dsimp only; omega)))
      exact mem_closure_of_tendsto hsub (Eventually.of_forall fun j ↦
        mem_iUnion.mpr ⟨j, hun_mem (2 * j + 1)⟩)
    have hclEo : IsOpen (closure E) := ExtremallyDisconnected.open_closure E hEo
    obtain ⟨y, hyclE, hyO⟩ := mem_closure_iff.mp hzO (closure E) hclEo hzE
    obtain ⟨w, hwO, hwE⟩ := mem_closure_iff.mp hyclE O hOo hyO
    exact Set.disjoint_left.mp hEOdisj hwE hwO
  -- Claim 2: Since `Q` is open, `Q` is preconnected (any clopen split gives a smaller `C ∈ 𝒞`).
  have hQpre : IsPreconnected Q := by
    by_contra hnotPre
    rw [IsPreconnected] at hnotPre
    push Not at hnotPre
    obtain ⟨A, B, hAo, hBo, hQAB, ⟨a, haQ, haA⟩, ⟨b, hbQ, hbB⟩, hdisj⟩ := hnotPre
    have hdisj' : Disjoint (Q ∩ A) (Q ∩ B) := by
      rw [Set.disjoint_left]
      intro y ⟨hyQ, hyA⟩ ⟨_, hyB⟩
      have hmem : y ∈ Q ∩ (A ∩ B) := ⟨hyQ, hyA, hyB⟩
      rw [hdisj] at hmem
      exact hmem
    have hsep : ∃ (A' B' : Set X), IsOpen A' ∧ IsOpen B' ∧ x ∈ A' ∧ B'.Nonempty ∧
        A' ⊆ Q ∧ B' ⊆ Q ∧ Disjoint A' B' := by
      rcases hQAB hxQ with hxA | hxB
      · exact ⟨Q ∩ A, Q ∩ B, hQo.inter hAo, hQo.inter hBo, ⟨hxQ, hxA⟩, ⟨b, hbQ, hbB⟩,
          inter_subset_left, inter_subset_left, hdisj'⟩
      · exact ⟨Q ∩ B, Q ∩ A, hQo.inter hBo, hQo.inter hAo, ⟨hxQ, hxB⟩, ⟨a, haQ, haA⟩,
          inter_subset_left, inter_subset_left, hdisj'.symm⟩
    obtain ⟨A', B', hA'o, hB'o, hxA', ⟨y, hyB'⟩, _, hB'Q, hA'B'⟩ := hsep
    let W : Set X := U₀ ∩ closure A'
    have hW𝒞 : W ∈ 𝒞 := by
      refine ⟨inter_subset_left, hU₀o.inter (ExtremallyDisconnected.open_closure A' hA'o), ?_,
        ⟨hxU₀, subset_closure hxA'⟩⟩
      have heq : (Subtype.val : U₀ → X) ⁻¹' W = Subtype.val ⁻¹' closure A' := by
        ext ⟨w, _⟩; simp only [preimage_inter, Subtype.coe_preimage_self, subset_univ,
            inf_of_le_right, mem_preimage, W]
      rw [heq]
      exact isClosed_closure.preimage continuous_subtypeVal
    have hyW : y ∈ W := sInter_subset_of_mem hW𝒞 (hB'Q hyB')
    obtain ⟨w, hwB', hwA'⟩ := mem_closure_iff.mp hyW.2 B' hB'o hyB'
    exact Set.disjoint_left.mp hA'B' hwA' hwB'
  exact ⟨Q, hQo.mem_nhds hxQ, hQpre, hQU₀.trans hU₀S⟩

/-- `TBE-OP-9172` (disproved): extremally disconnected with `σ`-locally-finite basis implies
first-countable hence sequential hence locally connected. -/
theorem not_op9172 : ¬Curated100Frontier9172 := by
  rintro ⟨X, _, _, hB, hnotLC⟩
  have _ : FirstCountableTopology X := firstCountableTopology_of_sigmaLocallyFiniteBase
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-- `TBE-OP-9187` (disproved): extremally disconnected first-countable spaces are locally
connected. -/
theorem not_op9187 : ¬Curated100Frontier9187 := by
  rintro ⟨X, _, _, _, hnotLC⟩
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-- `TBE-OP-9188` (disproved): extremally disconnected Fréchet–Urysohn spaces are locally
connected. -/
theorem not_op9188 : ¬Curated100Frontier9188 := by
  rintro ⟨X, _, _, _, hnotLC⟩
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-- `TBE-OP-9396` (disproved): extremally disconnected second-countable spaces are locally
connected. -/
theorem not_op9396 : ¬Curated100Frontier9396 := by
  rintro ⟨X, _, _, _, hnotLC⟩
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-- `TBE-OP-9687` (disproved): extremally disconnected sequential spaces are locally connected. -/
theorem not_op9687 : ¬Curated100Frontier9687 := by
  rintro ⟨X, _, _, _, hnotLC⟩
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-! ### Part 2: `ZeroDimensionalSpace X` has trivial homotopy groups (`+60`) -/

/-- In a zero-dimensional space, any two points in the same clopen-equivalence class belong to the
exact same open sets. -/
private lemma zeroDim_same_open_of_same_clopen {X : Type*} [TopologicalSpace X]
    [ZeroDimensionalSpace X] {x y : X} (heq : ∀ C : Set X, IsClopen C → (y ∈ C ↔ x ∈ C))
    {U : Set X} (hUo : IsOpen U) : y ∈ U ↔ x ∈ U := by
  constructor
  · intro hyU
    obtain ⟨C, hCc, hyC, hCU⟩ := exists_isClopen_mem_of_isOpen hUo hyU
    exact hCU ((heq C hCc).mp hyC)
  · intro hxU
    obtain ⟨C, hCc, hxC, hCU⟩ := exists_isClopen_mem_of_isOpen hUo hxU
    exact hCU ((heq C hCc).mpr hxC)

/-- A continuous map from a preconnected space maps every point into the same clopen-equivalence
class as any fixed point. -/
private lemma preconnected_same_clopen {S X : Type*} [TopologicalSpace S] [TopologicalSpace X]
    [PreconnectedSpace S] {f : S → X} (hf : Continuous f) (s₀ s : S) :
    ∀ C : Set X, IsClopen C → (f s ∈ C ↔ f s₀ ∈ C) := fun C hCc ↦ by
  have hpre : IsClopen (f ⁻¹' C) := hCc.preimage hf
  rcases isClopen_iff.mp hpre with h0 | h1
  · have hns : s ∉ f ⁻¹' C := by rw [h0]; exact notMem_empty s
    have hns0 : s₀ ∉ f ⁻¹' C := by rw [h0]; exact notMem_empty s₀
    exact ⟨fun h ↦ absurd h hns, fun h ↦ absurd h hns0⟩
  · have hs : s ∈ f ⁻¹' C := by rw [h1]; trivial
    have hs0 : s₀ ∈ f ⁻¹' C := by rw [h1]; trivial
    exact ⟨fun _ ↦ hs0, fun _ ↦ hs⟩

/-- Two-piece homotopy `if t < 1/2 then f s else g s` is continuous whenever `f, g` map into the
clopen-equivalence class of `x` in a zero-dimensional space. -/
private lemma zeroDim_continuous_twoPiece {S X : Type*} [TopologicalSpace S] [TopologicalSpace X]
    [ZeroDimensionalSpace X] {x : X} {f g : S → X}
    (hf : ∀ s C, IsClopen C → (f s ∈ C ↔ x ∈ C))
    (hg : ∀ s C, IsClopen C → (g s ∈ C ↔ x ∈ C)) :
    Continuous (fun p : I × S ↦ if (p.1 : ℝ) < 1 / 2 then f p.2 else g p.2) := by
  rw [continuous_def]
  intro U hUo
  by_cases hxU : x ∈ U
  · have huniv : (fun p : I × S ↦ if (p.1 : ℝ) < 1 / 2 then f p.2 else g p.2) ⁻¹' U = Set.univ := by
      ext ⟨t, s⟩
      simp only [mem_preimage, mem_univ, iff_true]
      split_ifs
      · exact (zeroDim_same_open_of_same_clopen (hf s) hUo).mpr hxU
      · exact (zeroDim_same_open_of_same_clopen (hg s) hUo).mpr hxU
    rw [huniv]; exact isOpen_univ
  · have hempty : (fun p : I × S ↦ if (p.1 : ℝ) < 1 / 2 then f p.2 else g p.2) ⁻¹' U = ∅ := by
      ext ⟨t, s⟩
      simp only [mem_preimage, mem_empty_iff_false, iff_false]
      split_ifs
      · intro h; exact hxU ((zeroDim_same_open_of_same_clopen (hf s) hUo).mp h)
      · intro h; exact hxU ((zeroDim_same_open_of_same_clopen (hg s) hUo).mp h)
    rw [hempty]; exact isOpen_empty

private theorem zeroDim_subsingleton_homotopyGroup {X : Type*} [TopologicalSpace X]
    [ZeroDimensionalSpace X] (n : ℕ) (hn : 1 ≤ n) (x : X) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  refine ⟨fun a b ↦ ?_⟩
  refine Quotient.inductionOn₂ a b fun f g ↦ Quotient.sound ⟨?_⟩
  let s₀ : Fin n → I := fun _ ↦ 0
  have hs₀_bd : s₀ ∈ Cube.boundary (Fin n) := ⟨⟨0, hn⟩, Or.inl rfl⟩
  have hf : ∀ s C, IsClopen C → (f.val s ∈ C ↔ x ∈ C) := fun s C hCc ↦ by
    simpa only [GenLoop.coe_coe,
        f.property s₀ hs₀_bd] using preconnected_same_clopen f.val.continuous s₀ s C hCc
  have hg : ∀ s C, IsClopen C → (g.val s ∈ C ↔ x ∈ C) := fun s C hCc ↦ by
    simpa only [GenLoop.coe_coe,
        g.property s₀ hs₀_bd] using preconnected_same_clopen g.val.continuous s₀ s C hCc
  exact
    { toFun := fun p ↦ if (p.1 : ℝ) < 1 / 2 then f.val p.2 else g.val p.2
      continuous_toFun := zeroDim_continuous_twoPiece hf hg
      map_zero_left := fun s ↦ by
        change (if ((0 : I) : ℝ) < 1 / 2 then f.val s else g.val s) = f.val s
        have h : ((0 : I) : ℝ) < 1 / 2 := by norm_num
        simp only [h, ↓reduceIte]
      map_one_left := fun s ↦ by
        change (if ((1 : I) : ℝ) < 1 / 2 then f.val s else g.val s) = g.val s
        have h : ¬((1 : I) : ℝ) < 1 / 2 := by
          change ¬((1 : ℝ) < 1 / 2)
          norm_num
        simp only [h, ↓reduceIte]
      prop' := fun t s hs ↦ by
        change (if (t : ℝ) < 1 / 2 then f.val s else g.val s) = f.val s
        split_ifs
        · rfl
        · exact (g.property s hs).trans (f.property s hs).symm }

private theorem zeroDim_subsingleton_fundamentalGroup {X : Type*} [TopologicalSpace X]
    [ZeroDimensionalSpace X] (x : X) : Subsingleton (FundamentalGroup X x) := by
  have _ : Subsingleton (HomotopyGroup.Pi 1 X x) := zeroDim_subsingleton_homotopyGroup 1 le_rfl x
  exact (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton

/-- `TBE-OP-10905` (disproved): every zero-dimensional space has trivial (hence abelian)
fundamental group. -/
theorem not_op10905 : ¬Curated100Frontier10905 := by
  rintro ⟨X, _, _, hnotAb⟩
  refine hnotAb ⟨fun x a b ↦ ?_⟩
  have _ := zeroDim_subsingleton_fundamentalGroup x
  exact Subsingleton.elim _ _

/-- `TBE-OP-10908` (disproved): every zero-dimensional space is aspherical (`π_n = 1` for `n ≥ 2`).
-/
theorem not_op10908 : ¬Curated100Frontier10908 := by
  rintro ⟨X, _, _, hnotAsph⟩
  exact hnotAsph ⟨fun x n hn ↦ zeroDim_subsingleton_homotopyGroup n (by omega) x⟩

/-- `TBE-OP-10909` (disproved): every zero-dimensional space has trivial (hence torsion-free)
fundamental group. -/
theorem not_op10909 : ¬Curated100Frontier10909 := by
  rintro ⟨X, _, _, hnotTF⟩
  refine hnotTF ⟨fun x g _ _ _ ↦ ?_⟩
  have _ := zeroDim_subsingleton_fundamentalGroup x
  exact Subsingleton.elim _ _

/-! ### Part 3: Alexandrov-discrete spaces (`+40`) -/

/-- The minimal open neighborhood `minOpen x = ⋂ {G | IsOpen G ∧ x ∈ G}` in an Alexandrov-discrete
space. -/
private def minOpen {X : Type*} [TopologicalSpace X] (x : X) : Set X :=
  ⋂₀ {G : Set X | IsOpen G ∧ x ∈ G}

private lemma isOpen_minOpen {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X] (x : X) :
    IsOpen (minOpen x) :=
  AlexandrovDiscrete.isOpen_sInter _ fun _ h ↦ h.1

private lemma mem_minOpen_self {X : Type*} [TopologicalSpace X] (x : X) : x ∈ minOpen x :=
  fun _ h ↦ h.2

private lemma minOpen_subset_of_isOpen {X : Type*} [TopologicalSpace X] {x : X} {G : Set X}
    (hGo : IsOpen G) (hxG : x ∈ G) : minOpen x ⊆ G :=
  sInter_subset_of_mem ⟨hGo, hxG⟩

private lemma minOpen_subset_of_mem {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X]
    {x y : X} (hy : y ∈ minOpen x) : minOpen y ⊆ minOpen x :=
  minOpen_subset_of_isOpen (isOpen_minOpen x) hy

/-- Every Alexandrov-discrete space with the fixed-point property is a Baire space. -/
private theorem baireSpace_of_alexandrovDiscrete_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [hFPP : FixedPointProperty X] : BaireSpace X := by
  classical
  refine ⟨fun U hUo hUd ↦ dense_iff_inter_open.mpr fun V hVo hVne ↦ ?_⟩
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  let W : ℕ → Set X := fun n ↦ ⋂ k ≤ n, U k
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    isOpen_biInter_finset (s := Finset.range (n + 1)) (fun k _ ↦ hUo k) |> fun h ↦ by
      have heq : W n = ⋂ k ∈ Finset.range (n + 1), U k := by
        ext y; simp only [mem_iInter, Finset.mem_range, Order.lt_add_one_iff, W]
      rwa [heq]
  have hWd : ∀ n, Dense (W n) := fun n ↦ by
    induction n with
    | zero =>
      have heq : W 0 = U 0 := by ext y; simp only [nonpos_iff_eq_zero, iInter_iInter_eq_left, W]
      rw [heq]; exact hUd 0
    | succ k ih =>
      have heq : W (k + 1) = W k ∩ U (k + 1) := by
        ext y
        simp only [W, mem_iInter, mem_inter_iff]
        refine ⟨fun h ↦ ⟨fun j hj ↦ h j (Nat.le_succ_of_le hj), h (k + 1) le_rfl⟩,
          fun ⟨h1, h2⟩ j hj ↦ ?_⟩
        rcases eq_or_lt_of_le hj with rfl | hlt
        · exact h2
        · exact h1 j (Nat.lt_succ_iff.mp hlt)
      rw [heq, dense_iff_inter_open]
      intro G hGo hGne
      obtain ⟨y, hyG, hyW⟩ := dense_iff_inter_open.mp ih G hGo hGne
      obtain ⟨z, ⟨hzG, hzW⟩, hzU⟩ := dense_iff_inter_open.mp (hUd (k + 1)) (G ∩ W k)
        (hGo.inter (hWo k)) ⟨y, hyG, hyW⟩
      exact ⟨z, hzG, hzW, hzU⟩
  have hmiss : ∀ y ∈ V, ∃ n, y ∉ W n := fun y hyV ↦ by
    by_contra hall
    push Not at hall
    have hyU : y ∈ ⋂ n, U n :=
      mem_iInter.mpr fun n ↦ mem_iInter.mp (mem_iInter.mp (hall n) n) le_rfl
    have hmem : y ∈ V ∩ ⋂ n, U n := ⟨hyV, hyU⟩
    rw [hdisj] at hmem
    exact hmem
  have hpick0 : (V ∩ W 0).Nonempty := dense_iff_inter_open.mp (hWd 0) V hVo hVne
  have hstep : ∀ (n : ℕ) (y : X), y ∈ V → ∃ z, z ∈ minOpen y ∩ V ∧ z ∈ W (n + 1) :=
    fun n y hyV ↦ by
      have hopen : IsOpen (minOpen y ∩ V) := (isOpen_minOpen y).inter hVo
      obtain ⟨z, hzOV, hzW⟩ := dense_iff_inter_open.mp (hWd (n + 1)) (minOpen y ∩ V) hopen
        ⟨y, mem_minOpen_self y, hyV⟩
      exact ⟨z, hzOV, hzW⟩
  let seq : ℕ → {y : X // y ∈ V} :=
    Nat.rec ⟨hpick0.some, hpick0.some_mem.1⟩ fun n prev ↦
      ⟨(hstep n prev.val prev.property).choose, (hstep n prev.val prev.property).choose_spec.1.2⟩
  let x : ℕ → X := fun n ↦ (seq n).val
  have hxV : ∀ n, x n ∈ V := fun n ↦ (seq n).property
  have hxW : ∀ n, x n ∈ W n := fun n ↦ by
    cases n with
    | zero => exact hpick0.some_mem.2
    | succ k => exact (hstep k (seq k).val (seq k).property).choose_spec.2
  have hx_step : ∀ n, x (n + 1) ∈ minOpen (x n) := fun n ↦
    (hstep n (seq n).val (seq n).property).choose_spec.1.1
  have hx_anti : ∀ {k₁ k₂ : ℕ}, k₁ ≤ k₂ → x k₂ ∈ minOpen (x k₁) := by
    intro k₁ k₂ hle
    induction hle with
    | refl => exact mem_minOpen_self _
    | @step m _ ih => exact minOpen_subset_of_mem ih (hx_step m)
  let h : X → ℕ := fun y ↦ if hy : y ∈ V then Nat.find (hmiss y hy) else 0
  let f : X → X := fun y ↦ x (h y)
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro G hGo
    rw [isOpen_iff_forall_mem_open]
    intro y hyG
    refine ⟨minOpen y, fun z hz ↦ ?_, isOpen_minOpen y, mem_minOpen_self y⟩
    have hle : h y ≤ h z := by
      by_cases hyV : y ∈ V
      · have hzV : z ∈ V := minOpen_subset_of_isOpen hVo hyV hz
        simp only [h, hyV, hzV, ↓reduceDIte]
        by_contra hlt
        push Not at hlt
        have hyWk : y ∈ W (Nat.find (hmiss z hzV)) := of_not_not (Nat.find_min (hmiss y hyV) hlt)
        have hzWk : z ∈ W (Nat.find (hmiss z hzV)) :=
          minOpen_subset_of_isOpen (hWo _) hyWk hz
        exact Nat.find_spec (hmiss z hzV) hzWk
      · simp only [h, hyV, ↓reduceDIte]
        exact Nat.zero_le _
    exact minOpen_subset_of_isOpen hGo hyG (hx_anti hle)
  obtain ⟨y, hyfix⟩ := hFPP.out f hf_cont
  have hyV : y ∈ V := hyfix ▸ hxV (h y)
  have hnotW : y ∉ W (h y) := by
    have hsp := Nat.find_spec (hmiss y hyV)
    simpa [h, hyV] using hsp
  have hyW : y ∈ W (h y) := by
    have h1 : f y ∈ W (h y) := hxW (h y)
    rwa [hyfix] at h1
  exact hnotW hyW

/-- `TBE-OP-9547` (disproved): Alexandrov-discrete spaces with FPP are Baire spaces. -/
theorem not_op9547 : ¬Curated100Frontier9547 := by
  rintro ⟨X, _, _, _, hnotBaire⟩
  exact hnotBaire baireSpace_of_alexandrovDiscrete_fixedPointProperty

/-- `TBE-OP-9511` (disproved): Alexandrov-discrete spaces with FPP are non-meagre. -/
theorem not_op9511 : ¬Curated100Frontier9511 := by
  rintro ⟨X, _, _, hFPP, hmeagre⟩
  rw [not_not] at hmeagre
  have _ : BaireSpace X := baireSpace_of_alexandrovDiscrete_fixedPointProperty
  obtain ⟨x, _⟩ := hFPP.out id continuous_id
  have hdense : Dense (Set.univᶜ : Set X) := dense_of_mem_residual hmeagre
  obtain ⟨y, hy⟩ := hdense.nonempty_iff.mpr ⟨x⟩
  exact hy trivial

/-- `TBE-OP-9508` (disproved): every Alexandrov-discrete topological group is extremally
disconnected (every open set is closed). -/
theorem not_op9508 : ¬Curated100Frontier9508 := by
  rintro ⟨X, _, hGrp, _, hnotED⟩
  obtain ⟨hG, htg⟩ := hGrp.out
  let H : Set X := minOpen (1 : X)
  have hHo : IsOpen H := isOpen_minOpen 1
  have h1H : (1 : X) ∈ H := mem_minOpen_self 1
  have hHinv : ∀ h ∈ H, h⁻¹ ∈ H := by
    have hinv_o : IsOpen (Inv.inv ⁻¹' H) := hHo.preimage continuous_inv
    have h1inv : (1 : X) ∈ Inv.inv ⁻¹' H := by simpa using h1H
    exact fun h hh ↦ minOpen_subset_of_isOpen hinv_o h1inv hh
  have hmin_eq : ∀ x : X, minOpen x = (fun y ↦ x * y) '' H := fun x ↦ by
    refine Subset.antisymm ?_ ?_
    · have ho : IsOpen ((fun y ↦ x * y) '' H) := by
        have heq : (fun y ↦ x * y) '' H = (fun y ↦ x⁻¹ * y) ⁻¹' H := by
          ext y
          exact ⟨fun ⟨h, hh, hxy⟩ ↦ by simpa [← hxy] using hh,
            fun hy ↦ ⟨x⁻¹ * y, hy, mul_inv_cancel_left x y⟩⟩
        rw [heq]
        exact hHo.preimage (continuous_const_mul x⁻¹)
      exact minOpen_subset_of_isOpen ho ⟨1, h1H, mul_one x⟩
    · rintro _ ⟨h, hhH, rfl⟩
      have ho : IsOpen ((fun y ↦ x * y) ⁻¹' minOpen x) :=
        (isOpen_minOpen x).preimage (continuous_const_mul x)
      have h1 : (1 : X) ∈ (fun y ↦ x * y) ⁻¹' minOpen x := by simpa using mem_minOpen_self x
      exact minOpen_subset_of_isOpen ho h1 hhH
  refine hnotED ⟨fun U hUo ↦ ?_⟩
  have hcl_eq : closure U = U := by
    refine Subset.antisymm (fun x hxcl ↦ ?_) subset_closure
    obtain ⟨u, huMin, huU⟩ := mem_closure_iff.mp hxcl (minOpen x) (isOpen_minOpen x)
      (mem_minOpen_self x)
    rw [hmin_eq x] at huMin
    obtain ⟨h, hhH, rfl⟩ := huMin
    have hxMinU : x ∈ minOpen (x * h) := by
      rw [hmin_eq (x * h)]
      exact ⟨h⁻¹, hHinv h hhH, by simp only [mul_inv_cancel_right]⟩
    exact minOpen_subset_of_isOpen hUo huU hxMinU
  rw [hcl_eq]
  exact hUo

/-- `TBE-OP-9778` (proved): `I` with the Alexandrov upset topology is Alexandrov-discrete, has the
fixed-point property (via Knaster–Tarski), and is not scattered (`Ico 0 1` is preperfect). -/
theorem op9778 : Curated100Frontier9778 := by
  let t : TopologicalSpace I :=
    { IsOpen := fun U ↦ ∀ x ∈ U, ∀ y : I, x ≤ y → y ∈ U
      isOpen_univ := fun _ _ _ _ ↦ trivial
      isOpen_inter := fun _ _ hU hV x hx y hxy ↦ ⟨hU x hx.1 y hxy, hV x hx.2 y hxy⟩
      isOpen_sUnion := fun _ hS x ⟨U, hUS, hxU⟩ y hxy ↦ ⟨U, hUS, hS U hUS x hxU y hxy⟩ }
  refine ⟨I, t, ?_, ?_, ?_⟩
  · exact ⟨fun S hS x hx y hxy U hUS ↦ hS U hUS x (hx U hUS) y hxy⟩
  · refine ⟨fun f hf ↦ ?_⟩
    have hmono : Monotone f := fun x y hxy ↦ by
      have ho : @IsOpen I t (Ici (f x)) := fun a ha b hab ↦ le_trans ha hab
      have hpre : @IsOpen I t (f ⁻¹' Ici (f x)) := ho.preimage hf
      exact hpre x le_rfl y hxy
    let F : I →o I := ⟨f, hmono⟩
    exact ⟨OrderHom.lfp F, OrderHom.isFixedPt_lfp F⟩
  · intro hSc
    let S : Set I := {x : I | x < 1}
    have hpre : @Preperfect I t S := fun x hxS ↦ by
      rw [@accPt_iff_nhds I t]
      intro U hU
      obtain ⟨V, hVU, hVo, hxV⟩ := (@mem_nhds_iff I t _ _).mp hU
      let mid : I := ⟨((x : ℝ) + 1) / 2, by
        have hx0 := x.property.1; have hx1 := x.property.2
        constructor <;> linarith⟩
      have hx_lt_mid : x < mid := by
        change (x : ℝ) < ((x : ℝ) + 1) / 2
        have hlt : (x : ℝ) < 1 := hxS
        linarith
      have hmid_lt_one : mid < (1 : I) := by
        change ((x : ℝ) + 1) / 2 < 1
        have hlt : (x : ℝ) < 1 := hxS
        linarith
      exact ⟨mid, ⟨hVU (hVo x hxV mid (le_of_lt hx_lt_mid)), hmid_lt_one⟩, ne_of_gt hx_lt_mid⟩
    have hempty := hSc.eq_empty_of_preperfect S hpre
    have h0S : (0 : I) ∈ S := show (0 : ℝ) < 1 by norm_num
    rw [hempty] at h0S
    exact h0S

/-! ### Part 4: Large-cardinality obstructions & constructions (`+70`) -/

/-- A type of cardinality strictly greater than `2 ^ 𝔠`. -/
private abbrev SuperCont : Type := Set (Set ℝ)

private theorem not_superCont_le_two_pow_continuum : ¬(#SuperCont ≤ 2 ^ 𝔠) := by
  intro hle
  have hcard : #SuperCont = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
    simp only [SuperCont, Cardinal.mk_set, Cardinal.mk_real]
  rw [hcard] at hle
  exact not_le_of_gt (Cardinal.cantor ((2 : Cardinal) ^ 𝔠)) hle

/-- de Groot's theorem: every Hausdorff hereditarily Lindelöf space has cardinality `≤ 𝔠`
(proved via Hodel's `ω₁`-closure construction). -/
private theorem card_le_continuum_of_t2_hereditarilyLindelof {X : Type} [TopologicalSpace X]
    [T2Space X] [hHL : HereditarilyLindelofSpace X] : #X ≤ 𝔠 := by
  classical
  by_cases hneX : Nonempty X
  · obtain ⟨x₀⟩ := hneX
    -- Step 1: Every point `x : X` is a countable intersection of open neighborhoods.
    have hgdelta : ∀ x : X, ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ x ∈ V n) ∧ ⋂ n, V n = {x} := by
      intro x
      by_cases hne : ({x}ᶜ : Set X).Nonempty
      · have hsep : ∀ y : ({x}ᶜ : Set X), ∃ U V : Set X,
            IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y.val ∈ V ∧ Disjoint U V := fun y ↦
          t2_separation (Ne.symm y.property)
        choose U V hUo hVo hxU hyV hUV using hsep
        have hL : IsLindelof ({x}ᶜ : Set X) := hHL.isLindelof _
        have hcov : ({x}ᶜ : Set X) ⊆ ⋃ y : ({x}ᶜ : Set X), V y := fun y hy ↦
          mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
        obtain ⟨t, htcnt, htcov⟩ := hL.elim_countable_subcover V hVo hcov
        have htne : t.Nonempty := by
          obtain ⟨y, hy⟩ := hne
          obtain ⟨z, hzt, _⟩ := mem_iUnion₂.mp (htcov hy)
          exact ⟨z, hzt⟩
        obtain ⟨e, hesurj⟩ := htcnt.exists_eq_range htne
        refine ⟨fun n ↦ U (e n), fun n ↦ ⟨hUo (e n), hxU (e n)⟩, ?_⟩
        ext y
        simp only [mem_iInter, mem_singleton_iff]
        constructor
        · intro hyU
          by_contra hne'
          obtain ⟨z, hzt, hyVz⟩ := mem_iUnion₂.mp (htcov hne')
          rw [hesurj] at hzt
          obtain ⟨n, rfl⟩ := hzt
          exact Set.disjoint_left.mp (hUV (e n)) (hyU n) hyVz
        · rintro rfl n; exact hxU (e n)
      · rw [Set.not_nonempty_iff_eq_empty, compl_empty_iff] at hne
        exact ⟨fun _ ↦ Set.univ, fun _ ↦ ⟨isOpen_univ, trivial⟩, by simp only [iInter_univ, hne]⟩
    choose V hVo hVeq using hgdelta
    -- Step 2: Hodel's `ω₁`-closure `A : OmegaOne → Set X` seeded with `x₀` and `#(A α) ≤ 𝔠`.
    let step : Set X → Set X := fun S ↦
      insert x₀ S ∪ range (fun f : ℕ → S × ℕ ↦
        if h : (Set.univ \ ⋃ n, V (f n).1.val (f n).2).Nonempty then h.choose else x₀)
    have hstep_card : ∀ S : Set X, #S ≤ 𝔠 → #(step S) ≤ 𝔠 := fun S hS ↦ by
      have hins : #(insert x₀ S : Set X) ≤ 𝔠 := by
        refine (Cardinal.mk_union_le ({x₀} : Set X) S).trans ?_
        exact Cardinal.add_le_of_le Cardinal.aleph0_le_continuum
          ((Cardinal.mk_singleton x₀).le.trans (Cardinal.one_lt_aleph0.le.trans
            Cardinal.aleph0_le_continuum)) hS
      refine (Cardinal.mk_union_le _ _).trans
        (Cardinal.add_le_of_le Cardinal.aleph0_le_continuum hins ?_)
      refine Cardinal.mk_range_le.trans ?_
      have hprod : #(S × ℕ) ≤ 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
        exact (mul_le_mul' hS le_rfl).trans (by
          rw [Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
            Cardinal.aleph0_ne_zero])
      calc #(ℕ → S × ℕ) = #(S × ℕ) ^ Cardinal.aleph0 := by
              rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 ^ Cardinal.aleph0 := Cardinal.power_le_power_right hprod
        _ = 𝔠 := by
            rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]
    let A : OmegaOne → Set X := WellFounded.fix wellFounded_lt fun α f ↦
      step (⋃ (β : {β : OmegaOne // β < α}), f β.val β.property)
    have hA_eq : ∀ α : OmegaOne, A α = step (⋃ (β : {β : OmegaOne // β < α}), A β.val) :=
      fun α ↦ WellFounded.fix_eq wellFounded_lt _ α
    have hA_card : ∀ α : OmegaOne, #(A α) ≤ 𝔠 := by
      intro α
      induction α using WellFoundedLT.induction with
      | ind α ih =>
        rw [hA_eq α]
        apply hstep_card
        have h1 : #(⋃ (β : {β : OmegaOne // β < α}), A β.val) ≤
            Cardinal.sum fun β : {β : OmegaOne // β < α} ↦ #(A β.val) :=
          Cardinal.mk_iUnion_le_sum_mk
        have h2 : (Cardinal.sum fun β : {β : OmegaOne // β < α} ↦ #(A β.val)) ≤
            Cardinal.sum fun _ : {β : OmegaOne // β < α} ↦ 𝔠 :=
          Cardinal.sum_le_sum _ _ fun β ↦ ih β.val β.property
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id] at h2
        have hcnt : #{β : OmegaOne // β < α} ≤ Cardinal.aleph0 :=
          (OmegaOne.countable_Iio α).le_aleph0
        exact (h1.trans h2).trans ((mul_le_mul' hcnt le_rfl).trans (by
          rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
            Cardinal.aleph0_ne_zero]))
    let Aall : Set X := ⋃ α : OmegaOne, A α
    have hx₀_Aall : x₀ ∈ Aall := by
      refine mem_iUnion.mpr ⟨⊥, ?_⟩
      rw [hA_eq ⊥]
      exact Or.inl (mem_insert x₀ _)
    have hAall_card : #Aall ≤ 𝔠 := by
      have hO_card : #OmegaOne = Cardinal.aleph 1 := by
        change #(Ordinal.omega 1).ToType = Cardinal.aleph 1
        rw [Cardinal.mk_toType, Ordinal.card_omega]
      have h1 : #Aall ≤ Cardinal.sum fun α : OmegaOne ↦ #(A α) := Cardinal.mk_iUnion_le_sum_mk
      have h2 : (Cardinal.sum fun α : OmegaOne ↦ #(A α)) ≤ Cardinal.sum fun _ : OmegaOne ↦ 𝔠 :=
        Cardinal.sum_le_sum _ _ hA_card
      rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, hO_card] at h2
      exact (h1.trans h2).trans (by
        rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph_one_le_continuum
          (Cardinal.aleph_pos 1).ne'])
    -- Step 3: Show `Aall = univ`.
    have hAall_univ : Aall = Set.univ := by
      by_contra hne
      have hex : ∃ z : X, z ∉ Aall := by
        by_contra hall; push Not at hall; exact hne (eq_univ_iff_forall.mpr hall)
      obtain ⟨z, hz⟩ := hex
      have hpick : ∀ y : Aall, ∃ k : ℕ, z ∉ V y.val k := fun y ↦ by
        by_contra hall; push Not at hall
        have hzV : z ∈ ⋂ k, V y.val k := mem_iInter.mpr hall
        rw [hVeq y.val] at hzV
        exact hz (mem_singleton_iff.mp hzV ▸ y.property)
      choose k hk using hpick
      have hL : IsLindelof Aall := hHL.isLindelof Aall
      have hcov : Aall ⊆ ⋃ y : Aall, V y.val (k y) := fun y hy ↦
        mem_iUnion.mpr ⟨⟨y, hy⟩, (hVo y (k ⟨y, hy⟩)).2⟩
      obtain ⟨t, htcnt, htcov⟩ := hL.elim_countable_subcover (fun y : Aall ↦ V y.val (k y))
        (fun y ↦ (hVo y.val (k y)).1) hcov
      have htne : t.Nonempty := by
        obtain ⟨y, hyt, _⟩ := mem_iUnion₂.mp (htcov hx₀_Aall)
        exact ⟨y, hyt⟩
      obtain ⟨e, hesurj⟩ := htcnt.exists_eq_range htne
      have hα_ex : ∀ n : ℕ, ∃ α : OmegaOne, (e n).val ∈ A α := fun n ↦ mem_iUnion.mp (e n).property
      choose α hα using hα_ex
      obtain ⟨μ, hμ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
      obtain ⟨μ', hμ'⟩ := exists_gt μ
      have hμ_lt : ∀ n : ℕ, α n < μ' := fun n ↦ lt_of_le_of_lt (hμ ⟨n, rfl⟩) hμ'
      have he_mem : ∀ n : ℕ, (e n).val ∈ ⋃ (β : {β : OmegaOne // β < μ'}), A β.val := fun n ↦
        mem_iUnion.mpr ⟨⟨α n, hμ_lt n⟩, hα n⟩
      let S' : Set X := ⋃ (β : {β : OmegaOne // β < μ'}), A β.val
      let f : ℕ → S' × ℕ := fun n ↦ (⟨(e n).val, he_mem n⟩, k (e n))
      have hmiss : (Set.univ \ ⋃ n, V (f n).1.val (f n).2).Nonempty := by
        refine ⟨z, trivial, ?_⟩
        intro hzU
        obtain ⟨n, hzn⟩ := mem_iUnion.mp hzU
        exact hk (e n) hzn
      have hp_mem : hmiss.choose ∈ A μ' := by
        rw [hA_eq μ']
        refine Or.inr ⟨f, ?_⟩
        simp only [hmiss, ↓reduceDIte]
      have hp_in_Aall : hmiss.choose ∈ Aall := mem_iUnion.mpr ⟨μ', hp_mem⟩
      obtain ⟨y, hyt, hpy⟩ := mem_iUnion₂.mp (htcov hp_in_Aall)
      rw [hesurj] at hyt
      obtain ⟨n, rfl⟩ := hyt
      exact hmiss.choose_spec.2 (mem_iUnion.mpr ⟨n, hpy⟩)
    have hXeq : #X = #Aall := by rw [hAall_univ, Cardinal.mk_univ]
    exact hXeq ▸ hAall_card
  · have _ : IsEmpty X := not_nonempty_iff.mp hneX
    simp only [mk_eq_zero, zero_le]

private theorem t2Space_of_fullyT4_t1 {X : Type*} [TopologicalSpace X]
    [hF : FullyT4Space X] [T1Space X] : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let U : Set (Set X) := {{x}ᶜ, {y}ᶜ}
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | rfl) <;> exact isClosed_singleton.isOpen_compl
  have hUcov : ⋃₀ U = Set.univ := by
    ext z
    simp only [mem_sUnion, mem_insert_iff, mem_singleton_iff, mem_univ, iff_true, U]
    by_cases hzx : z = x
    · exact ⟨{y}ᶜ, Or.inr rfl, hzx ▸ hxy⟩
    · exact ⟨{x}ᶜ, Or.inl rfl, hzx⟩
  obtain ⟨V, hVo, hVcov, hVstar⟩ := hF.pointStar_refinement U hUo hUcov
  obtain ⟨vx, hvxV, hxvx⟩ := mem_sUnion.mp (hVcov ▸ mem_univ x)
  obtain ⟨vy, hvyV, hyvy⟩ := mem_sUnion.mp (hVcov ▸ mem_univ y)
  refine ⟨vx, vy, hVo vx hvxV, hVo vy hvyV, hxvx, hyvy, ?_⟩
  rw [Set.disjoint_left]
  intro z hzvx hzvy
  obtain ⟨u, huU, hstar⟩ := hVstar z
  rcases huU with rfl | rfl
  · exact hstar vx hvxV hzvx hxvx rfl
  · exact hstar vy hvyV hzvy hyvy rfl

/-- `TBE-OP-7947` (disproved): fully normal (`FullyT4 ∧ T1`) hereditarily Lindelöf implies
`#X ≤ 𝔠 ≤ 2^𝔠`. -/
theorem not_op7947 : ¬Curated100Frontier7947 := by
  rintro ⟨X, _, ⟨_, _⟩, _, hnotCard⟩
  have _ : T2Space X := t2Space_of_fullyT4_t1
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `TBE-OP-8294` (disproved): totally separated (`⇒ T2`) hereditarily Lindelöf implies `#X ≤ 2^𝔠`.
-/
theorem not_op8294 : ¬Curated100Frontier8294 := by
  rintro ⟨X, _, _, _, hnotCard⟩
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `TBE-OP-8396` (disproved): functionally Hausdorff (`⇒ T2`) hereditarily Lindelöf implies
`#X ≤ 2^𝔠`. -/
theorem not_op8396 : ¬Curated100Frontier8396 := by
  rintro ⟨X, _, hFH, _, hnotCard⟩
  have _ : T2Space X := ⟨fun x y hxy ↦ by
    obtain ⟨f, hfx, hfy⟩ := hFH.exists_continuousMap x y hxy
    have hfxy : f x ≠ f y := by rw [hfx, hfy]; exact zero_ne_one
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hfxy
    exact ⟨f ⁻¹' U, f ⁻¹' V, hUo.preimage f.continuous, hVo.preimage f.continuous, hxU, hyV,
      hUV.preimage f⟩⟩
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `TBE-OP-8426` (disproved): `T_{2.5}` (`⇒ T2`) hereditarily Lindelöf implies `#X ≤ 2^𝔠`. -/
theorem not_op8426 : ¬Curated100Frontier8426 := by
  rintro ⟨X, _, _, _, hnotCard⟩
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `TBE-OP-8462` (disproved): Hausdorff hereditarily Lindelöf implies `#X ≤ 2^𝔠`. -/
theorem not_op8462 : ¬Curated100Frontier8462 := by
  rintro ⟨X, _, _, _, hnotCard⟩
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `GenericCofinite`: `Option SuperCont` with opens `∅` and `{none} ∪ (some '' Fᶜ)` for finite `F`.
-/
private def GenericCofinite : Type := Option SuperCont

private instance : TopologicalSpace GenericCofinite where
  IsOpen U := U = ∅ ∨ (none ∈ U ∧ Uᶜ.Finite)
  isOpen_univ := Or.inr ⟨trivial, by simp only [compl_univ, finite_empty]⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hU0, hUf⟩
    · exact Or.inl (empty_inter _)
    · rcases hV with rfl | ⟨hV0, hVf⟩
      · exact Or.inl (inter_empty _)
      · exact Or.inr ⟨⟨hU0, hV0⟩, by rw [compl_inter]; exact hUf.union hVf⟩
  isOpen_sUnion S hS := by
    by_cases hempty : ⋃₀ S = ∅
    · exact Or.inl hempty
    · obtain ⟨_, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hempty
      rcases hS U hUS with rfl | ⟨hU0, hUf⟩
      · exact False.elim hxU
      · refine Or.inr ⟨⟨U, hUS, hU0⟩, hUf.subset ?_⟩
        exact compl_subset_compl.mpr (subset_sUnion_of_mem hUS)

/-- `TBE-OP-8581` (proved): `GenericCofinite` has the fixed-point property, is hereditarily
separable, and has cardinality `> 2^𝔠`. -/
theorem op8581 : Curated100Frontier8581 := by
  refine ⟨GenericCofinite, inferInstance, ?_, ?_, ?_⟩
  · -- Fixed-point property: if `f none = some x₀`, then `f` must be constant `= some x₀`.
    refine ⟨fun f hf ↦ ?_⟩
    cases h0 : f none with
    | none => exact ⟨none, h0⟩
    | some x₀ =>
      have hUo : @IsOpen GenericCofinite _ (({Option.some x₀} : Set GenericCofinite)ᶜ) :=
        Or.inr ⟨fun h ↦ Option.some_ne_none x₀ (mem_singleton_iff.mp h).symm,
          by rw [compl_compl]; exact finite_singleton _⟩
      have hpre : @IsOpen GenericCofinite _ (f ⁻¹' ({Option.some x₀} : Set GenericCofinite)ᶜ) :=
        hUo.preimage hf
      rcases hpre with hempty | ⟨hnone, _⟩
      · refine ⟨Option.some x₀, ?_⟩
        by_contra hne
        have hmem : Option.some x₀ ∈ f ⁻¹' ({Option.some x₀} : Set GenericCofinite)ᶜ := hne
        rw [hempty] at hmem
        exact hmem
      · exact False.elim (hnone h0)
  · -- Hereditarily separable: if `none ∈ S`, `{none}` is dense; else `S` has cofinite topology.
    refine ⟨fun S ↦ ?_⟩
    by_cases h0 : (none : GenericCofinite) ∈ S
    · refine ⟨{⟨none, h0⟩}, countable_singleton _, dense_iff_inter_open.mpr fun U hUo hUne ↦ ?_⟩
      obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
      rcases hWo with rfl | ⟨hW0, _⟩
      · obtain ⟨y, hy⟩ := hUne; exact False.elim hy
      · exact ⟨⟨none, h0⟩, hW0, mem_singleton _⟩
    · by_cases hfin : S.Finite
      · exact ⟨Set.univ, (Set.countable_univ_iff.mpr hfin.countable.to_subtype), dense_univ⟩
      · have hinf : Infinite S := Set.infinite_coe_iff.mpr hfin
        let emb : ℕ ↪ S := Infinite.natEmbedding S
        refine ⟨range emb, countable_range emb, dense_iff_inter_open.mpr fun U hUo hUne ↦ ?_⟩
        obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
        rcases hWo with rfl | ⟨_, hWf⟩
        · obtain ⟨y, hy⟩ := hUne; exact False.elim hy
        · have hpre_fin : (Subtype.val ⁻¹' Wᶜ : Set S).Finite :=
            hWf.preimage Subtype.val_injective.injOn
          have hnat_fin : {n : ℕ | emb n ∉ Subtype.val ⁻¹' W}.Finite :=
            hpre_fin.preimage emb.injective.injOn
          obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hnat_fin).nonempty
          exact ⟨emb n, of_not_not hn.2, ⟨n, rfl⟩⟩
  · intro hle
    exact not_superCont_le_two_pow_continuum
      ((Cardinal.mk_le_of_injective (f := (Option.some : SuperCont → GenericCofinite))
        (Option.some_injective _)).trans hle)

/-- `FreeUltrafilterSpace`: `SuperCont` equipped with the free ultrafilter topology `{∅} ∪ 𝒰`
for a nonprincipal ultrafilter `𝒰` on `SuperCont`. -/
private def FreeUltrafilterSpace : Type := SuperCont

private lemma superCont_infinite : Infinite SuperCont := by
  by_contra hfin
  have _ : Finite SuperCont := not_infinite_iff_finite.mp hfin
  exact not_superCont_le_two_pow_continuum
    (Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_le_continuum.trans
      (le_of_lt (Cardinal.cantor 𝔠))))

private def freeUltra : Ultrafilter SuperCont :=
  have _ : Infinite SuperCont := superCont_infinite
  Ultrafilter.of (Filter.cofinite : Filter SuperCont)

private lemma freeUltra_compl_singleton (x : SuperCont) : ({x}ᶜ : Set SuperCont) ∈ freeUltra :=
  Ultrafilter.of_le Filter.cofinite (by simp only [mem_cofinite, compl_compl, finite_singleton])

private instance : TopologicalSpace FreeUltrafilterSpace where
  IsOpen U := U = ∅ ∨ U ∈ freeUltra
  isOpen_univ := Or.inr freeUltra.univ_mem
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter _)
    · rcases hV with rfl | hV
      · exact Or.inl (inter_empty _)
      · exact Or.inr (freeUltra.inter_mem hU hV)
  isOpen_sUnion S hS := by
    by_cases hempty : ⋃₀ S = ∅
    · exact Or.inl hempty
    · obtain ⟨_, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hempty
      rcases hS U hUS with rfl | hU
      · exact False.elim hxU
      · exact Or.inr (freeUltra.sets_of_superset hU (subset_sUnion_of_mem hUS))

/-- `TBE-OP-10940` (proved): `FreeUltrafilterSpace` is biconnected, non-sober (`T₁` irreducible
without a generic point), and has cardinality `> 2^𝔠`. -/
theorem op10940 : Curated100Frontier10940 := by
  have hpre : PreconnectedSpace FreeUltrafilterSpace := by
    refine ⟨isPreconnected_iff_subset_of_disjoint_closed.mpr fun A B hAc hBc hAB _ ↦ ?_⟩
    by_contra hnot
    push Not at hnot
    obtain ⟨a, _, haA⟩ := Set.not_subset.mp hnot.1
    obtain ⟨b, _, hbB⟩ := Set.not_subset.mp hnot.2
    rcases hAc.isOpen_compl with h0 | hA'
    · exact (Set.eq_empty_iff_forall_notMem.mp h0 a) haA
    · rcases hBc.isOpen_compl with h0' | hB'
      · exact (Set.eq_empty_iff_forall_notMem.mp h0' b) hbB
      · have hinter : (Aᶜ ∩ Bᶜ : Set FreeUltrafilterSpace) ∈ freeUltra :=
          freeUltra.inter_mem hA' hB'
        obtain ⟨z, hzA, hzB⟩ := freeUltra.nonempty_of_mem hinter
        rcases hAB (mem_univ z) with h | h
        · exact hzA h
        · exact hzB h
  have hT1 : T1Space FreeUltrafilterSpace :=
    ⟨fun x ↦ isOpen_compl_iff.mp (Or.inr (freeUltra_compl_singleton x))⟩
  refine ⟨FreeUltrafilterSpace, inferInstance, ?_, not_superCont_le_two_pow_continuum, ?_⟩
  · -- Biconnected: for any partition `univ = s ∪ t`, one side lies in `freeUltra`, making the
    -- other side discrete (hence preconnected ⇒ subsingleton).
    refine ⟨fun s t hs ht hdisj huniv ↦ ?_⟩
    have hdisc_of_compl_mem : ∀ {A B : Set FreeUltrafilterSpace},
        Disjoint A B → A ∪ B = Set.univ → A ∈ freeUltra → IsPreconnected B → B.Subsingleton := by
      intro A B hAB hABu hAU hB x hxB y hyB
      by_contra hne
      let U : Set FreeUltrafilterSpace := insert x A
      let V : Set FreeUltrafilterSpace := A ∪ (B \ {x})
      have hUo : IsOpen U := Or.inr (freeUltra.sets_of_superset hAU (subset_insert x A))
      have hVo : IsOpen V := Or.inr (freeUltra.sets_of_superset hAU subset_union_left)
      have hBcov : B ⊆ U ∪ V := fun z hzB ↦ by
        by_cases hzx : z = x
        · exact Or.inl (hzx ▸ mem_insert x A)
        · exact Or.inr (Or.inr ⟨hzB, hzx⟩)
      have hBU : (B ∩ U).Nonempty := ⟨x, hxB, mem_insert x A⟩
      have hBV : (B ∩ V).Nonempty := ⟨y, hyB, Or.inr ⟨hyB, Ne.symm hne⟩⟩
      obtain ⟨z, hzB, hzU, hzV⟩ := hB U V hUo hVo hBcov hBU hBV
      rcases hzU with rfl | hzA
      · rcases hzV with hzA' | ⟨_, hne'⟩
        · exact Set.disjoint_left.mp hAB hzA' hzB
        · exact hne' rfl
      · exact Set.disjoint_left.mp hAB hzA hzB
    rcases Ultrafilter.mem_or_compl_mem freeUltra s with hsU | hscU
    · exact Or.inr (hdisc_of_compl_mem hdisj huniv hsU ht)
    · have htU : t ∈ freeUltra := freeUltra.sets_of_superset hscU fun z hz ↦ by
        rcases huniv ▸ mem_univ z with h | h
        · exact False.elim (hz h)
        · exact h
      exact Or.inl (hdisc_of_compl_mem hdisj.symm (union_comm s t ▸ huniv) htU hs)
  · -- Not sober: `univ` is irreducible closed with no generic point (since `T₁` and nontrivial).
    intro hSober
    have hirr : IsIrreducible (Set.univ : Set FreeUltrafilterSpace) := by
      have _ : Infinite FreeUltrafilterSpace := superCont_infinite
      refine ⟨univ_nonempty, fun U V hUo hVo ⟨_, _, haU⟩ ⟨_, _, hbV⟩ ↦ ?_⟩
      rcases hUo with rfl | hU'
      · exact False.elim haU
      · rcases hVo with rfl | hV'
        · exact False.elim hbV
        · obtain ⟨z, hzU, hzV⟩ := freeUltra.nonempty_of_mem (freeUltra.inter_mem hU' hV')
          exact ⟨z, trivial, hzU, hzV⟩
    obtain ⟨g, hg⟩ := hSober.sober hirr isClosed_univ
    have _ : Infinite FreeUltrafilterSpace := superCont_infinite
    obtain ⟨y, hy⟩ := exists_ne g
    have hmem : y ∈ closure ({g} : Set FreeUltrafilterSpace) := hg.symm ▸ mem_univ y
    rw [isClosed_singleton.closure_eq] at hmem
    exact hy (mem_singleton_iff.mp hmem)

end TopologyByExample.OpenProblems.Solutions.AgyProfilesWave10B

end
end _Consolidated_003

-- Source: AgyProfilesWave13C.lean
section _Consolidated_004

/-!
# Locally path-connected and simply connected non-Hausdorff US spaces (`TBE-OP-7686`, `TBE-OP-9092`)

This module resolves two `Curated100` frontier problems on spaces with unique sequential limits
(`UniqueSequentialLimitsSpace`, US) in ZFC:

1. **`TBE-OP-7686` (`TwoApexStar`)**: a locally path-connected, non-Hausdorff US space.
   Take two apices `apex false`, `apex true`, a middle layer `mid r` (`r : ℝ`), and open unit
   intervals `arm b r t` (`t ∈ (0, 1)`) joining `apex b` to `mid r`. Open neighbourhoods of
   `apex b` omit at most countably many `mid r` and full `b`-arms, while meeting every `b`-arm in
   some initial segment `(0, δ)`. Any two neighbourhoods of `apex false` and `apex true` intersect
   at some `mid r` (so `¬T2Space`), yet any sequence touches only countably many `r : ℝ`, allowing
   open neighbourhoods of `apex false` and `apex true` that are disjoint on the sequence's range
   (giving `UniqueSequentialLimitsSpace`). Local path-connectedness holds via explicit star-shaped
   path-connected open neighbourhoods around every point.

2. **`TBE-OP-9092` (`DoubledOmegaOneCone`)**: a simply connected, non-KC US space.
   Double the top point of `ω₁ + 1` to obtain `DoubledOmegaOne := Iio ω₁ ⊕ Bool` with the standard
   order topology on `Iio ω₁` and co-bounded tail neighbourhoods at both top points `inr false`,
   `inr true`. Since `ω₁` has uncountable cofinality, no sequence in `Iio ω₁` converges to either
   top point, giving `UniqueSequentialLimitsSpace`. Taking the topological cone
   `Cone DoubledOmegaOne = (DoubledOmegaOne × I) / (DoubledOmegaOne × {0})` yields a contractible
   (hence `SimplyConnectedSpace`) space that preserves `UniqueSequentialLimitsSpace` via its
   continuous height map to `I` and horizontal projection away from the apex, while the top slice
   of `Iio ω₁ ∪ {inr false}` is compact (continuous image of `Iic ω₁`) yet not closed (having
   `(inr true, 1)` in its closure), giving `¬KCSpace`.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesWave13C

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ## Part 1: `TwoApexStar` (`TBE-OP-7686`) -/

section TwoApexStar

/-- Points of `TwoApexStar`: two apices `apex b`, middle points `mid r`, and open-interval arms
`arm b r t` (`t ∈ (0, 1)`) joining `apex b` at `0` to `mid r` at `1`. -/
inductive TwoApexStar : Type
  | apex (b : Bool)
  | mid (r : ℝ)
  | arm (b : Bool) (r : ℝ) (t : Ioo (0 : ℝ) 1)

namespace TwoApexStar

/-- Topology on `TwoApexStar`: open on each arm, star-neighbourhoods at `mid r`, and cocountable
full-arm + initial-segment neighbourhoods at `apex b`. -/
@[instance_reducible]
def instTop : TopologicalSpace TwoApexStar where
  IsOpen U :=
    (∀ b r, IsOpen {t : Ioo (0 : ℝ) 1 | arm b r t ∈ U}) ∧
    (∀ r, mid r ∈ U → ∃ δ : ℝ, 0 < δ ∧
      ∀ b (t : Ioo (0 : ℝ) 1), 1 - δ < (t : ℝ) → arm b r t ∈ U) ∧
    (∀ b, apex b ∈ U →
      {r : ℝ | mid r ∉ U}.Countable ∧
      {r : ℝ | ∃ t : Ioo (0 : ℝ) 1, arm b r t ∉ U}.Countable ∧
      ∀ r, ∃ δ : ℝ, 0 < δ ∧ ∀ t : Ioo (0 : ℝ) 1, (t : ℝ) < δ → arm b r t ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ _ ↦ ⟨1 / 2, by norm_num, fun _ _ _ ↦ trivial⟩,
    fun _ _ ↦ ⟨by simp, by simp, fun _ ↦ ⟨1 / 2, by norm_num, fun _ _ ↦ trivial⟩⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun b r ↦ (hU.1 b r).inter (hV.1 b r), fun r hr ↦ ?_, fun b hb ↦ ?_⟩
    · obtain ⟨δ₁, hδ₁, h1⟩ := hU.2.1 r hr.1
      obtain ⟨δ₂, hδ₂, h2⟩ := hV.2.1 r hr.2
      exact ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun b t ht ↦
        ⟨h1 b t (by linarith [min_le_left δ₁ δ₂]), h2 b t (by linarith [min_le_right δ₁ δ₂])⟩⟩
    · obtain ⟨hUm, hUa, hUδ⟩ := hU.2.2 b hb.1
      obtain ⟨hVm, hVa, hVδ⟩ := hV.2.2 b hb.2
      refine ⟨(hUm.union hVm).mono (fun r hr ↦ by
        change mid r ∈ U ∧ mid r ∈ V → False at hr
        by_contra h
        rw [mem_union, not_or] at h
        exact hr ⟨by tauto, by tauto⟩),
        (hUa.union hVa).mono (fun r ⟨t, ht⟩ ↦ by
          by_contra h
          rw [mem_union, not_or] at h
          exact ht ⟨by by_contra hn; exact h.1 ⟨t, hn⟩, by by_contra hn; exact h.2 ⟨t, hn⟩⟩),
        fun r ↦ ?_⟩
      obtain ⟨δ₁, hδ₁, h1⟩ := hUδ r
      obtain ⟨δ₂, hδ₂, h2⟩ := hVδ r
      exact ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun t ht ↦
        ⟨h1 t (lt_of_lt_of_le ht (min_le_left _ _)),
         h2 t (lt_of_lt_of_le ht (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun b r ↦ ?_, fun r hr ↦ ?_, fun b hb ↦ ?_⟩
    · have heq : {t : Ioo (0 : ℝ) 1 | arm b r t ∈ ⋃₀ S} =
          ⋃ U ∈ S, {t : Ioo (0 : ℝ) 1 | arm b r t ∈ U} := by
        ext t; simp only [mem_sUnion, mem_ofPred_eq, mem_iUnion, exists_prop]
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1 b r
    · rcases mem_sUnion.mp hr with ⟨U, hUS, hrU⟩
      obtain ⟨δ, hδ, h1⟩ := (hS U hUS).2.1 r hrU
      exact ⟨δ, hδ, fun b t ht ↦ mem_sUnion.mpr ⟨U, hUS, h1 b t ht⟩⟩
    · rcases mem_sUnion.mp hb with ⟨U, hUS, hbU⟩
      obtain ⟨hUm, hUa, hUδ⟩ := (hS U hUS).2.2 b hbU
      refine ⟨hUm.mono (fun r hr ↦ by
          change mid r ∉ ⋃₀ S at hr
          exact fun hmem ↦ hr (mem_sUnion.mpr ⟨U, hUS, hmem⟩)),
        hUa.mono (fun r hr ↦ by
          rcases hr with ⟨t, ht⟩
          exact ⟨t, fun hmem ↦ ht (mem_sUnion.mpr ⟨U, hUS, hmem⟩)⟩),
        fun r ↦ ?_⟩
      obtain ⟨δ, hδ, h1⟩ := hUδ r
      exact ⟨δ, hδ, fun t ht ↦ mem_sUnion.mpr ⟨U, hUS, h1 t ht⟩⟩

attribute [local instance] instTop

/-- The radial ray `I → TwoApexStar` from `apex b` (at `0`) to `mid r` (at `1`) along `arm b r`. -/
noncomputable def ray (b : Bool) (r : ℝ) (s : I) : TwoApexStar :=
  if h0 : (s : ℝ) = 0 then apex b
  else if h1 : (s : ℝ) = 1 then mid r
  else arm b r ⟨s, lt_of_le_of_ne s.prop.1 (Ne.symm h0), lt_of_le_of_ne s.prop.2 h1⟩

lemma ray_zero (b : Bool) (r : ℝ) : ray b r 0 = apex b := by
  simp only [ray, Icc.coe_zero, ↓reduceDIte]

lemma ray_one (b : Bool) (r : ℝ) : ray b r 1 = mid r := by
  simp only [ray, Icc.coe_one, one_ne_zero, ↓reduceDIte]

lemma ray_of_mem_Ioo (b : Bool) (r : ℝ) (t : Ioo (0 : ℝ) 1) :
    ray b r ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩ = arm b r t := by
  have h0 : t.val ≠ 0 := ne_of_gt t.prop.1
  have h1 : t.val ≠ 1 := ne_of_lt t.prop.2
  simp only [ray, h0, ↓reduceDIte, h1, Subtype.coe_eta]

lemma continuous_ray (b : Bool) (r : ℝ) : Continuous (ray b r) := by
  rw [continuous_iff_continuousAt]
  intro s
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hsU
  by_cases h0 : (s : ℝ) = 0
  · have hEq : ray b r s = apex b := by simp only [ray, h0, ↓reduceDIte]
    rw [hEq] at hsU
    obtain ⟨_, _, hδall⟩ := hUo.2.2 b hsU
    obtain ⟨δ, hδ, hδU⟩ := hδall r
    refine Filter.mem_of_superset
      (((isOpen_Iio (a := min δ 1)).preimage continuous_subtypeVal).mem_nhds
        (show (s : ℝ) < min δ 1 by rw [h0]; exact lt_min hδ zero_lt_one)) ?_
    intro t ht
    have htlt : (t : ℝ) < min δ 1 := ht
    by_cases ht0 : (t : ℝ) = 0
    · simp only [mem_preimage, ray, ht0, ↓reduceDIte]
      exact hsU
    · have ht1 : (t : ℝ) ≠ 1 := ne_of_lt (lt_of_lt_of_le htlt (min_le_right _ _))
      simp only [mem_preimage, ray, ht0, ht1, ↓reduceDIte]
      exact hδU _ (lt_of_lt_of_le htlt (min_le_left _ _))
  · by_cases h1 : (s : ℝ) = 1
    · have hEq : ray b r s = mid r := by simp only [ray, h1, one_ne_zero, ↓reduceDIte]
      rw [hEq] at hsU
      obtain ⟨δ, hδ, hδU⟩ := hUo.2.1 r hsU
      refine Filter.mem_of_superset
        (((isOpen_Ioi (a := max (1 - δ) 0)).preimage continuous_subtypeVal).mem_nhds
          (show max (1 - δ) 0 < (s : ℝ) by rw [h1]; exact max_lt (by linarith) zero_lt_one)) ?_
      intro t ht
      have htgt : max (1 - δ) 0 < (t : ℝ) := ht
      have ht0 : (t : ℝ) ≠ 0 := ne_of_gt (lt_of_le_of_lt (le_max_right _ _) htgt)
      by_cases ht1 : (t : ℝ) = 1
      · have hEq' : ray b r t = mid r := by simp only [ray, ht1, one_ne_zero, ↓reduceDIte]
        change ray b r t ∈ U
        rw [hEq']
        exact hsU
      · have htIoo : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
          ⟨lt_of_le_of_ne t.prop.1 (Ne.symm ht0), lt_of_le_of_ne t.prop.2 ht1⟩
        have hEq' : ray b r t = arm b r ⟨t, htIoo⟩ := by simp only [ray, ht0, ↓reduceDIte, ht1]
        change ray b r t ∈ U
        rw [hEq']
        exact hδU b _ (lt_of_le_of_lt (le_max_left _ _) htgt)
    · have hsIoo : (s : ℝ) ∈ Ioo (0 : ℝ) 1 :=
        ⟨lt_of_le_of_ne s.prop.1 (Ne.symm h0), lt_of_le_of_ne s.prop.2 h1⟩
      have hEq : ray b r s = arm b r ⟨s, hsIoo⟩ := by simp only [ray, h0, ↓reduceDIte, h1]
      rw [hEq] at hsU
      have hopen : IsOpen {t : Ioo (0 : ℝ) 1 | arm b r t ∈ U} := hUo.1 b r
      obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hopen
      have hsW : (s : ℝ) ∈ W := by
        have : (⟨s, hsIoo⟩ : Ioo (0 : ℝ) 1) ∈ (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' W := by
          rw [hWeq]; exact hsU
        exact this
      let V : Set I := (Subtype.val : I → ℝ) ⁻¹' (W ∩ Ioo (0 : ℝ) 1)
      have hVo : IsOpen V := (hWo.inter isOpen_Ioo).preimage continuous_subtypeVal
      refine Filter.mem_of_superset (hVo.mem_nhds ⟨hsW, hsIoo⟩) ?_
      intro t ⟨htW, ht0, ht1⟩
      have ht0' : (t : ℝ) ≠ 0 := ne_of_gt ht0
      have ht1' : (t : ℝ) ≠ 1 := ne_of_lt ht1
      simp only [mem_preimage, ray, ht0', ht1', ↓reduceDIte]
      have : (⟨t, ht0, ht1⟩ : Ioo (0 : ℝ) 1) ∈ (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' W := htW
      rwa [hWeq] at this

/-- Restricting a continuous path `γ : Path x y` to stay inside an open set `V` gives `JoinedIn`. -/
private lemma joinedIn_of_ray_segment (b : Bool) (r : ℝ) {V : Set TwoApexStar}
    {s₁ s₂ : I} (hseg : ∀ s : I, s ∈ uIcc s₁ s₂ → ray b r s ∈ V) :
    JoinedIn V (ray b r s₁) (ray b r s₂) := by
  let f : I → I := fun u ↦
    ⟨(1 - (u : ℝ)) * (s₁ : ℝ) + (u : ℝ) * (s₂ : ℝ),
      ⟨by nlinarith [u.prop.1, u.prop.2, s₁.prop.1, s₂.prop.1],
       by nlinarith [u.prop.1, u.prop.2, s₁.prop.2, s₂.prop.2]⟩⟩
  have hf_cont : Continuous f :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  have hf_mem : ∀ u : I, f u ∈ uIcc s₁ s₂ := fun u ↦ by
    change min s₁ s₂ ≤ f u ∧ f u ≤ max s₁ s₂
    constructor
    · change (min s₁ s₂ : ℝ) ≤ (1 - (u : ℝ)) * (s₁ : ℝ) + (u : ℝ) * (s₂ : ℝ)
      have hmin1 : (min s₁ s₂ : ℝ) ≤ (s₁ : ℝ) := min_le_left s₁ s₂
      have hmin2 : (min s₁ s₂ : ℝ) ≤ (s₂ : ℝ) := min_le_right s₁ s₂
      nlinarith [u.prop.1, u.prop.2]
    · change (1 - (u : ℝ)) * (s₁ : ℝ) + (u : ℝ) * (s₂ : ℝ) ≤ (max s₁ s₂ : ℝ)
      have hmax1 : (s₁ : ℝ) ≤ (max s₁ s₂ : ℝ) := le_max_left s₁ s₂
      have hmax2 : (s₂ : ℝ) ≤ (max s₁ s₂ : ℝ) := le_max_right s₁ s₂
      nlinarith [u.prop.1, u.prop.2]
  refine ⟨{
    toFun := fun u ↦ ray b r (f u)
    continuous_toFun := (continuous_ray b r).comp hf_cont
    source' := by
      have : f 0 = s₁ := Subtype.ext (by simp [f])
      rw [this]
    target' := by
      have : f 1 = s₂ := Subtype.ext (by simp [f])
      rw [this] }, fun u ↦ hseg (f u) (hf_mem u)⟩

/-- `TwoApexStar` is not Hausdorff: every pair of open neighbourhoods of `apex false` and
`apex true` meets at some `mid r`. -/
lemma not_t2Space : ¬T2Space TwoApexStar := by
  intro hT2
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdisj⟩ := t2_separation (show apex false ≠ apex true by simp)
  have hUm : {r : ℝ | mid r ∉ U}.Countable := (hUo.2.2 false h0U).1
  have hVm : {r : ℝ | mid r ∉ V}.Countable := (hVo.2.2 true h1V).1
  have hcnt : ({r : ℝ | mid r ∉ U} ∪ {r : ℝ | mid r ∉ V}).Countable := hUm.union hVm
  have hne : ({r : ℝ | mid r ∉ U} ∪ {r : ℝ | mid r ∉ V}) ≠ univ := fun h ↦
    Cardinal.not_countable_real (h ▸ hcnt)
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ {r : ℝ | mid r ∉ U} ∪ {r : ℝ | mid r ∉ V} := by
    by_contra hall
    push Not at hall
    exact hne (eq_univ_iff_forall.mpr hall)
  rw [mem_union, not_or] at hr
  exact Set.disjoint_left.mp hdisj (not_not.mp hr.1) (not_not.mp hr.2)

/-- Open neighbourhood of `apex b` excluding all `mid r` and full arms for `r ∈ C`, with collar
width `δ` on the remaining arms. -/
def apexNbhd (b : Bool) (C : Set ℝ) (δ : ℝ) : Set TwoApexStar :=
  {x | match x with
    | apex b' => b' = b
    | mid r => r ∉ C
    | arm b' r t => (b' = b ∧ (r ∉ C ∨ (t : ℝ) < δ)) ∨ (b' = !b ∧ r ∉ C ∧ 1 - δ < (t : ℝ))}

lemma isOpen_apexNbhd (b : Bool) {C : Set ℝ} (hC : C.Countable) {δ : ℝ} (hδ : 0 < δ) :
    IsOpen (apexNbhd b C δ) := by
  refine ⟨fun b' r ↦ ?_, fun r hr ↦ ?_, fun b' hb' ↦ ?_⟩
  · by_cases hbb : b' = b
    · subst hbb
      by_cases hrC : r ∈ C
      · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ apexNbhd b' C δ} =
            (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Iio δ := by
          ext t; simp only [apexNbhd, mem_ofPred_eq, hrC, not_true_eq_false, false_or, true_and,
              Bool.eq_not_self, false_and, and_self, or_false, mem_preimage, mem_Iio]
        rw [heq]
        exact isOpen_Iio.preimage continuous_subtypeVal
      · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ apexNbhd b' C δ} = univ := by
          ext t; simp only [apexNbhd, mem_ofPred_eq, hrC, not_false_eq_true, true_or, and_self,
              Bool.eq_not_self, true_and, false_and, or_false, ofPred_true, mem_univ]
        rw [heq]
        exact isOpen_univ
    · have hbn : b' = !b := by cases b <;> cases b' <;> simp_all
      by_cases hrC : r ∈ C
      · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ apexNbhd b C δ} = ∅ := by
          ext t; simp only [apexNbhd, mem_ofPred_eq, hbb, hrC, not_true_eq_false, false_or,
              false_and, and_false, or_self, ofPred_false, mem_empty_iff_false]
        rw [heq]
        exact isOpen_empty
      · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ apexNbhd b C δ} =
            (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Ioi (1 - δ) := by
          ext t; simp only [apexNbhd, hbn, mem_ofPred_eq, Bool.not_eq_eq_eq_not, Bool.eq_not_self,
              hrC, not_false_eq_true, true_or, and_true, true_and, false_or, mem_preimage, mem_Ioi]
        rw [heq]
        exact isOpen_Ioi.preimage continuous_subtypeVal
  · change r ∉ C at hr
    refine ⟨δ, hδ, fun b' t ht ↦ ?_⟩
    by_cases hbb : b' = b
    · exact Or.inl ⟨hbb, Or.inl hr⟩
    · have hbn : b' = !b := by cases b <;> cases b' <;> simp_all
      exact Or.inr ⟨hbn, hr, ht⟩
  · change b' = b at hb'
    subst hb'
    refine ⟨hC.mono (fun r hr ↦ not_not.mp hr),
      hC.mono (fun r ⟨t, ht⟩ ↦ by
        by_contra hrC
        exact ht (Or.inl ⟨rfl, Or.inl hrC⟩)),
      fun r ↦ ⟨δ, hδ, fun t ht ↦ Or.inl ⟨rfl, Or.inr ht⟩⟩⟩

/-- Open neighbourhood of `mid r` of radius `δ`. -/
def midNbhd (r : ℝ) (δ : ℝ) : Set TwoApexStar :=
  {x | match x with
    | apex _ => False
    | mid r' => r' = r
    | arm _ r' t => r' = r ∧ 1 - δ < (t : ℝ)}

lemma isOpen_midNbhd (r : ℝ) {δ : ℝ} (hδ : 0 < δ) : IsOpen (midNbhd r δ) := by
  refine ⟨fun b r' ↦ ?_, fun r' hr' ↦ ?_, fun _ hb ↦ hb.elim⟩
  · by_cases hrr : r' = r
    · subst hrr
      have heq : {t : Ioo (0 : ℝ) 1 | arm b r' t ∈ midNbhd r' δ} =
          (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Ioi (1 - δ) := by
        ext t; simp only [midNbhd, mem_ofPred_eq, true_and, mem_preimage, mem_Ioi]
      rw [heq]
      exact isOpen_Ioi.preimage continuous_subtypeVal
    · have heq : {t : Ioo (0 : ℝ) 1 | arm b r' t ∈ midNbhd r δ} = ∅ := by
        ext t; simp only [midNbhd, mem_ofPred_eq, hrr, false_and, ofPred_false, mem_empty_iff_false]
      rw [heq]
      exact isOpen_empty
  · change r' = r at hr'
    subst hr'
    exact ⟨δ, hδ, fun _ _ ht ↦ ⟨rfl, ht⟩⟩

/-- Open interval neighbourhood of `arm b r t` inside `arm b r`. -/
def armNbhd (b : Bool) (r : ℝ) (a c : ℝ) : Set TwoApexStar :=
  {x | match x with
    | arm b' r' t => b' = b ∧ r' = r ∧ a < (t : ℝ) ∧ (t : ℝ) < c
    | _ => False}

lemma isOpen_armNbhd (b : Bool) (r a c : ℝ) : IsOpen (armNbhd b r a c) := by
  refine ⟨fun b' r' ↦ ?_, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩
  by_cases h : b' = b ∧ r' = r
  · rcases h with ⟨rfl, rfl⟩
    have heq : {t : Ioo (0 : ℝ) 1 | arm b' r' t ∈ armNbhd b' r' a c} =
        (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Ioo a c := by
      ext t; simp only [armNbhd, mem_ofPred_eq, true_and, mem_preimage, mem_Ioo]
    rw [heq]
    exact isOpen_Ioo.preimage continuous_subtypeVal
  · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r' t ∈ armNbhd b r a c} = ∅ := by
      ext t
      simp only [mem_ofPred_eq, armNbhd, mem_empty_iff_false, iff_false]
      rintro ⟨hb, hr, -⟩
      exact h ⟨hb, hr⟩
    rw [heq]
    exact isOpen_empty

/-- `TwoApexStar` has unique sequential limits (`US`). -/
lemma uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace TwoApexStar := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hne
  -- Helper: if `a` and `b` have disjoint open neighbourhoods, we get an immediate contradiction.
  have hsep : ∀ U V : Set TwoApexStar, IsOpen U → IsOpen V → a ∈ U → b ∈ V →
      Disjoint U V → False := fun U V hUo hVo haU hbV hdisj ↦ by
    have h1 : ∀ᶠ n in atTop, u n ∈ U := ha (hUo.mem_nhds haU)
    have h2 : ∀ᶠ n in atTop, u n ∈ V := hb (hVo.mem_nhds hbV)
    obtain ⟨n, hnU, hnV⟩ := (h1.and h2).exists
    exact Set.disjoint_left.mp hdisj hnU hnV
  cases a with
  | apex b₁ =>
    cases b with
    | apex b₂ =>
      have hbb : b₁ ≠ b₂ := fun h ↦ hne (congrArg apex h)
      have hb₂ : b₂ = !b₁ := by cases b₁ <;> cases b₂ <;> simp_all
      subst hb₂
      let coord : TwoApexStar → ℝ
        | apex _ => 0
        | mid r => r
        | arm _ r _ => r
      let C : Set ℝ := range (coord ∘ u)
      have hC : C.Countable := countable_range _
      have hev1 : ∀ᶠ n in atTop, u n ∈ apexNbhd b₁ C (1 / 2) :=
        ha ((isOpen_apexNbhd b₁ hC (by norm_num)).mem_nhds rfl)
      have hev2 : ∀ᶠ n in atTop, u n ∈ apexNbhd (!b₁) C (1 / 2) :=
        hb ((isOpen_apexNbhd (!b₁) hC (by norm_num)).mem_nhds rfl)
      obtain ⟨n, h1, h2⟩ := (hev1.and hev2).exists
      cases hu : u n with
      | apex b' =>
        rw [hu] at h1 h2
        change b' = b₁ at h1
        change b' = !b₁ at h2
        exact hbb (h1.symm.trans h2)
      | mid r =>
        rw [hu] at h1
        exact h1 ⟨n, by simp only [Function.comp_apply, hu, coord]⟩
      | arm b' r t =>
        have hrC : r ∈ C := ⟨n, by simp only [Function.comp_apply, hu, coord]⟩
        rw [hu] at h1 h2
        rcases h1 with ⟨hb'1, hrn | _⟩ | ⟨_, hrn, _⟩
        · exact hrn hrC
        · rcases h2 with ⟨hb'2, hrn | _⟩ | ⟨_, hrn, _⟩
          · exact hrn hrC
          · exact hbb (hb'1.symm.trans hb'2)
          · exact hrn hrC
        · exact hrn hrC
    | mid r =>
      refine hsep (apexNbhd b₁ {r} (1 / 4)) (midNbhd r (1 / 4))
        (isOpen_apexNbhd b₁ (countable_singleton r) (by norm_num))
        (isOpen_midNbhd r (by norm_num)) rfl rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx2
      | mid r' => exact hx1 hx2
      | arm b' r' t =>
        rcases hx2 with ⟨rfl, ht⟩
        rcases hx1 with ⟨_, hrn | ht'⟩ | ⟨_, hrn, _⟩
        · exact hrn rfl
        · linarith
        · exact hrn rfl
    | arm b₂ r t =>
      let δ : ℝ := min ((t : ℝ) / 2) ((1 - (t : ℝ)) / 2)
      have hδ : 0 < δ := lt_min (half_pos t.prop.1) (half_pos (by linarith [t.prop.2]))
      refine hsep (apexNbhd b₁ {r} δ) (armNbhd b₂ r ((t : ℝ) - δ) ((t : ℝ) + δ))
        (isOpen_apexNbhd b₁ (countable_singleton r) hδ) (isOpen_armNbhd b₂ r _ _) rfl
        ⟨rfl, rfl, by linarith, by linarith⟩ ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx2
      | mid _ => exact hx2
      | arm b' r' s =>
        rcases hx2 with ⟨rfl, rfl, hs1, _⟩
        rcases hx1 with ⟨_, hrn | hs2⟩ | ⟨_, hrn, _⟩
        · exact hrn rfl
        · have hle : δ ≤ (t : ℝ) / 2 := min_le_left _ _
          linarith
        · exact hrn rfl
  | mid r₁ =>
    cases b with
    | apex b₂ =>
      refine hsep (midNbhd r₁ (1 / 4)) (apexNbhd b₂ {r₁} (1 / 4))
        (isOpen_midNbhd r₁ (by norm_num))
        (isOpen_apexNbhd b₂ (countable_singleton r₁) (by norm_num)) rfl rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx1
      | mid r' => exact hx2 hx1
      | arm b' r' t =>
        rcases hx1 with ⟨rfl, ht⟩
        rcases hx2 with ⟨_, hrn | ht'⟩ | ⟨_, hrn, _⟩
        · exact hrn rfl
        · linarith
        · exact hrn rfl
    | mid r₂ =>
      have hrr : r₁ ≠ r₂ := fun h ↦ hne (congrArg mid h)
      refine hsep (midNbhd r₁ (1 / 4)) (midNbhd r₂ (1 / 4))
        (isOpen_midNbhd r₁ (by norm_num)) (isOpen_midNbhd r₂ (by norm_num)) rfl rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx1
      | mid r' => exact hrr (hx1.symm.trans hx2)
      | arm _ r' _ => exact hrr (hx1.1.symm.trans hx2.1)
    | arm b₂ r₂ t =>
      let δ : ℝ := (1 - (t : ℝ)) / 2
      have hδ : 0 < δ := half_pos (by linarith [t.prop.2])
      refine hsep (midNbhd r₁ δ) (armNbhd b₂ r₂ 0 ((t : ℝ) + δ))
        (isOpen_midNbhd r₁ hδ) (isOpen_armNbhd b₂ r₂ _ _) rfl
        ⟨rfl, rfl, t.prop.1, by linarith⟩ ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx1
      | mid _ => exact hx2
      | arm _ _ s =>
        have h1 : 1 - δ < (s : ℝ) := hx1.2
        have h2 : (s : ℝ) < (t : ℝ) + δ := hx2.2.2.2
        dsimp only [δ] at h1 h2
        linarith
  | arm b₁ r₁ t₁ =>
    cases b with
    | apex b₂ =>
      let δ : ℝ := min ((t₁ : ℝ) / 2) ((1 - (t₁ : ℝ)) / 2)
      have hδ : 0 < δ := lt_min (half_pos t₁.prop.1) (half_pos (by linarith [t₁.prop.2]))
      refine hsep (armNbhd b₁ r₁ ((t₁ : ℝ) - δ) ((t₁ : ℝ) + δ)) (apexNbhd b₂ {r₁} δ)
        (isOpen_armNbhd b₁ r₁ _ _) (isOpen_apexNbhd b₂ (countable_singleton r₁) hδ)
        ⟨rfl, rfl, by linarith, by linarith⟩ rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx1
      | mid _ => exact hx1
      | arm b' r' s =>
        rcases hx1 with ⟨rfl, rfl, hs1, _⟩
        rcases hx2 with ⟨_, hrn | hs2⟩ | ⟨_, hrn, _⟩
        · exact hrn rfl
        · have hle : δ ≤ (t₁ : ℝ) / 2 := min_le_left _ _
          linarith
        · exact hrn rfl
    | mid r₂ =>
      let δ : ℝ := (1 - (t₁ : ℝ)) / 2
      have hδ : 0 < δ := half_pos (by linarith [t₁.prop.2])
      refine hsep (armNbhd b₁ r₁ 0 ((t₁ : ℝ) + δ)) (midNbhd r₂ δ)
        (isOpen_armNbhd b₁ r₁ _ _) (isOpen_midNbhd r₂ hδ)
        ⟨rfl, rfl, t₁.prop.1, by linarith⟩ rfl ?_
      rw [Set.disjoint_left]
      rintro x hx1 hx2
      cases x with
      | apex _ => exact hx2
      | mid _ => exact hx1
      | arm _ _ s =>
        have h1 : (s : ℝ) < (t₁ : ℝ) + δ := hx1.2.2.2
        have h2 : 1 - δ < (s : ℝ) := hx2.2
        dsimp only [δ] at h1 h2
        linarith
    | arm b₂ r₂ t₂ =>
      by_cases hbr : b₁ = b₂ ∧ r₁ = r₂
      · rcases hbr with ⟨rfl, rfl⟩
        have htt : (t₁ : ℝ) ≠ (t₂ : ℝ) := fun h ↦ hne (congrArg (arm b₁ r₁) (Subtype.ext h))
        let δ : ℝ := |(t₁ : ℝ) - (t₂ : ℝ)| / 2
        have hδ : 0 < δ := half_pos (abs_pos.mpr (sub_ne_zero.mpr htt))
        refine hsep (armNbhd b₁ r₁ ((t₁ : ℝ) - δ) ((t₁ : ℝ) + δ))
          (armNbhd b₁ r₁ ((t₂ : ℝ) - δ) ((t₂ : ℝ) + δ))
          (isOpen_armNbhd b₁ r₁ _ _) (isOpen_armNbhd b₁ r₁ _ _)
          ⟨rfl, rfl, by linarith, by linarith⟩ ⟨rfl, rfl, by linarith, by linarith⟩ ?_
        rw [Set.disjoint_left]
        rintro x hx1 hx2
        cases x with
        | apex _ => exact hx1
        | mid _ => exact hx1
        | arm _ _ s =>
          have hlt : |(t₁ : ℝ) - (t₂ : ℝ)| < 2 * δ := by
            rw [abs_lt]
            constructor <;> linarith [hx1.2.2.1, hx1.2.2.2, hx2.2.2.1, hx2.2.2.2]
          dsimp only [δ] at hlt
          linarith
      · refine hsep (armNbhd b₁ r₁ 0 1) (armNbhd b₂ r₂ 0 1)
          (isOpen_armNbhd b₁ r₁ 0 1) (isOpen_armNbhd b₂ r₂ 0 1)
          ⟨rfl, rfl, t₁.prop.1, t₁.prop.2⟩ ⟨rfl, rfl, t₂.prop.1, t₂.prop.2⟩ ?_
        rw [Set.disjoint_left]
        rintro x hx1 hx2
        cases x with
        | apex _ => exact hx1
        | mid _ => exact hx1
        | arm _ _ _ => exact hbr ⟨hx1.1.symm.trans hx2.1, hx1.2.1.symm.trans hx2.2.1⟩

/-- Open path-connected neighbourhood inside `U` around `arm b r t` or `mid r`. -/
private lemma exists_open_pathConnected_nhds_nonApex (x : TwoApexStar) {U : Set TwoApexStar}
    (hUo : IsOpen U) (hxU : x ∈ U) (hn : ∀ b, x ≠ apex b) :
    ∃ V : Set TwoApexStar, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsPathConnected V := by
  cases x with
  | arm b r t =>
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp (hUo.1 b r)
    have htW : (t : ℝ) ∈ W := by
      have : t ∈ (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' W := by rw [hWeq]; exact hxU
      exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hWo.inter isOpen_Ioo) (t : ℝ) ⟨htW, t.prop⟩
    let V : Set TwoApexStar := armNbhd b r ((t : ℝ) - ε) ((t : ℝ) + ε)
    refine ⟨V, isOpen_armNbhd b r _ _, ⟨rfl, rfl, by linarith, by linarith⟩, ?_, ?_⟩
    · rintro y hy
      cases y with
      | apex _ => exact hy.elim
      | mid _ => exact hy.elim
      | arm b' r' s =>
        rcases hy with ⟨rfl, rfl, hs1, hs2⟩
        have hsW : (s : ℝ) ∈ W := (hball (by
          rw [Metric.mem_ball, Real.dist_eq, abs_lt]
          constructor <;> linarith)).1
        have : s ∈ (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' W := hsW
        rwa [hWeq] at this
    · refine ⟨arm b r t, ⟨rfl, rfl, by linarith, by linarith⟩, fun y hy ↦ ?_⟩
      cases y with
      | apex _ => exact hy.elim
      | mid _ => exact hy.elim
      | arm b' r' s =>
        rcases hy with ⟨rfl, rfl, hs1, hs2⟩
        have hjoin := joinedIn_of_ray_segment b' r' (V := V)
          (s₁ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩)
          (s₂ := ⟨s.val, le_of_lt s.prop.1, le_of_lt s.prop.2⟩) ?_
        · rwa [ray_of_mem_Ioo, ray_of_mem_Ioo] at hjoin
        · intro u ⟨hu1, hu2⟩
          have hu_lo : min (t : ℝ) (s : ℝ) ≤ (u : ℝ) := hu1
          have hu_hi : (u : ℝ) ≤ max (t : ℝ) (s : ℝ) := hu2
          have hu_pos : 0 < (u : ℝ) := lt_of_lt_of_le (lt_min t.prop.1 s.prop.1) hu_lo
          have hu_lt1 : (u : ℝ) < 1 := lt_of_le_of_lt hu_hi (max_lt t.prop.2 s.prop.2)
          have hray := ray_of_mem_Ioo b' r' ⟨u.val, hu_pos, hu_lt1⟩
          change ray b' r' u ∈ V
          have : (⟨(⟨u.val, hu_pos, hu_lt1⟩ : Ioo (0 : ℝ) 1).val,
              le_of_lt hu_pos, le_of_lt hu_lt1⟩ : I) = u := Subtype.ext rfl
          rw [← this, hray]
          exact ⟨rfl, rfl, lt_of_lt_of_le (lt_min (by linarith) hs1) hu_lo,
            lt_of_le_of_lt hu_hi (max_lt (by linarith) hs2)⟩
  | mid r =>
    obtain ⟨δ, hδ, hδU⟩ := hUo.2.1 r hxU
    let δ' : ℝ := min δ (1 / 2)
    have hδ' : 0 < δ' := lt_min hδ (by norm_num)
    let V : Set TwoApexStar := midNbhd r δ'
    refine ⟨V, isOpen_midNbhd r hδ', rfl, ?_, ?_⟩
    · rintro y hy
      cases y with
      | apex _ => exact hy.elim
      | mid r' =>
        change r' = r at hy
        exact hy ▸ hxU
      | arm b r' t =>
        rcases hy with ⟨rfl, ht⟩
        exact hδU b t (by linarith [min_le_left δ (1 / 2)])
    · refine ⟨mid r, rfl, fun y hy ↦ ?_⟩
      cases y with
      | apex _ => exact hy.elim
      | mid r' =>
        change r' = r at hy
        rw [hy]
        exact JoinedIn.refl rfl
      | arm b r' t =>
        rcases hy with ⟨rfl, ht⟩
        have hjoin := joinedIn_of_ray_segment b r' (V := V) (s₁ := 1)
          (s₂ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩) ?_
        · rwa [ray_one, ray_of_mem_Ioo] at hjoin
        · intro u ⟨hu1, hu2⟩
          have hu_lo : (t : ℝ) ≤ (u : ℝ) := by
            have : min (1 : ℝ) (t : ℝ) ≤ (u : ℝ) := hu1
            rwa [min_eq_right (le_of_lt t.prop.2)] at this
          by_cases hu1eq : (u : ℝ) = 1
          · have : u = 1 := Subtype.ext hu1eq
            rw [this, ray_one]; rfl
          · have hu_pos : 0 < (u : ℝ) := lt_of_lt_of_le t.prop.1 hu_lo
            have hu_lt1 : (u : ℝ) < 1 := lt_of_le_of_ne u.prop.2 hu1eq
            have hray := ray_of_mem_Ioo b r' ⟨u.val, hu_pos, hu_lt1⟩
            have : (⟨(⟨u.val, hu_pos, hu_lt1⟩ : Ioo (0 : ℝ) 1).val,
                le_of_lt hu_pos, le_of_lt hu_lt1⟩ : I) = u := Subtype.ext rfl
            rw [← this, hray]
            exact ⟨rfl, lt_of_lt_of_le ht hu_lo⟩
  | apex b => exact absurd rfl (hn b)

/-- Open path-connected neighbourhood inside `U` around `apex b`. -/
private lemma exists_open_pathConnected_nhds_apex (b : Bool) {U : Set TwoApexStar}
    (hUo : IsOpen U) (hxU : apex b ∈ U) :
    ∃ V : Set TwoApexStar, IsOpen V ∧ apex b ∈ V ∧ V ⊆ U ∧ IsPathConnected V := by
    obtain ⟨hUm, hUa, hUδ⟩ := hUo.2.2 b hxU
    let C : Set ℝ := {r : ℝ | mid r ∉ U} ∪ {r : ℝ | ∃ t : Ioo (0 : ℝ) 1, arm b r t ∉ U}
    have hC : C.Countable := hUm.union hUa
    choose δ hδpos hδU using hUδ
    have hη_ex : ∀ r : ℝ, ∃ η : ℝ, 0 < η ∧
        (r ∉ C → ∀ t : Ioo (0 : ℝ) 1, 1 - η < (t : ℝ) → arm (!b) r t ∈ U) := fun r ↦ by
      by_cases hrC : r ∈ C
      · exact ⟨1 / 2, by norm_num, fun h ↦ (h hrC).elim⟩
      · have hmidU : mid r ∈ U := by
          by_contra hm; exact hrC (Or.inl hm)
        obtain ⟨η, hη, hηU⟩ := hUo.2.1 r hmidU
        exact ⟨η, hη, fun _ t ht ↦ hηU (!b) t ht⟩
    choose η hηpos hηU using hη_ex
    let V : Set TwoApexStar :=
      {y | match y with
        | apex b' => b' = b
        | mid r => r ∉ C
        | arm b' r t =>
          (b' = b ∧ (r ∉ C ∨ (t : ℝ) < δ r)) ∨ (b' = !b ∧ r ∉ C ∧ 1 - η r < (t : ℝ))}
    have hVo : IsOpen V := by
      refine ⟨fun b' r ↦ ?_, fun r hr ↦ ?_, fun b' hb' ↦ ?_⟩
      · by_cases hbb : b' = b
        · subst hbb
          by_cases hrC : r ∈ C
          · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ V} =
                (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Iio (δ r) := by
              ext t; simp only [mem_ofPred_eq, hrC, not_true_eq_false, false_or, true_and,
                  Bool.eq_not_self, false_and, and_self, or_false, mem_preimage, mem_Iio, V]
            rw [heq]; exact isOpen_Iio.preimage continuous_subtypeVal
          · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ V} = univ := by
              ext t; simp only [mem_ofPred_eq, hrC, not_false_eq_true, true_or, and_self,
                  Bool.eq_not_self, true_and, false_and, or_false, ofPred_true, mem_univ, V]
            rw [heq]; exact isOpen_univ
        · have hbn : b' = !b := by cases b <;> cases b' <;> simp_all
          by_cases hrC : r ∈ C
          · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ V} = ∅ := by
              ext t; simp only [mem_ofPred_eq, hbb, hrC, not_true_eq_false, false_or, false_and,
                  and_false, or_self, ofPred_false, mem_empty_iff_false, V]
            rw [heq]; exact isOpen_empty
          · have heq : {t : Ioo (0 : ℝ) 1 | arm b' r t ∈ V} =
                (Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Ioi (1 - η r) := by
              ext t; simp only [hbn, mem_ofPred_eq, Bool.not_eq_eq_eq_not, Bool.eq_not_self, hrC,
                  not_false_eq_true, true_or, and_true, true_and, false_or, mem_preimage, mem_Ioi,
                  V]
            rw [heq]; exact isOpen_Ioi.preimage continuous_subtypeVal
      · change r ∉ C at hr
        refine ⟨η r, hηpos r, fun b' t ht ↦ ?_⟩
        by_cases hbb : b' = b
        · exact Or.inl ⟨hbb, Or.inl hr⟩
        · have hbn : b' = !b := by cases b <;> cases b' <;> simp_all
          exact Or.inr ⟨hbn, hr, ht⟩
      · change b' = b at hb'
        subst hb'
        refine ⟨hC.mono (fun r hr ↦ not_not.mp hr),
          hC.mono (fun r ⟨t, ht⟩ ↦ by
            by_contra hrC
            exact ht (Or.inl ⟨rfl, Or.inl hrC⟩)),
          fun r ↦ ⟨δ r, hδpos r, fun t ht ↦ Or.inl ⟨rfl, Or.inr ht⟩⟩⟩
    have hVU : V ⊆ U := by
      rintro y hy
      cases y with
      | apex b' =>
        change b' = b at hy
        exact hy ▸ hxU
      | mid r =>
        change r ∉ C at hy
        by_contra hm; exact hy (Or.inl hm)
      | arm b' r t =>
        rcases hy with ⟨rfl, hrn | ht⟩ | ⟨rfl, hrn, ht⟩
        · by_contra ha; exact hrn (Or.inr ⟨t, ha⟩)
        · exact hδU r t ht
        · exact hηU r hrn t ht
    refine ⟨V, hVo, rfl, hVU, apex b, rfl, fun y hy ↦ ?_⟩
    cases y with
    | apex b' =>
      change b' = b at hy
      rw [hy]
      exact JoinedIn.refl rfl
    | mid r =>
      change r ∉ C at hy
      have hjoin := joinedIn_of_ray_segment b r (V := V) (s₁ := 0) (s₂ := 1) fun u _ ↦ by
        by_cases hu0 : (u : ℝ) = 0
        · have : u = 0 := Subtype.ext hu0
          rw [this, ray_zero]; rfl
        · by_cases hu1 : (u : ℝ) = 1
          · have : u = 1 := Subtype.ext hu1
            rw [this, ray_one]; exact hy
          · have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 :=
              ⟨lt_of_le_of_ne u.prop.1 (Ne.symm hu0), lt_of_le_of_ne u.prop.2 hu1⟩
            have hray := ray_of_mem_Ioo b r ⟨u.val, huI⟩
            have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
            rw [← this, hray]
            exact Or.inl ⟨rfl, Or.inl hy⟩
      rwa [ray_zero, ray_one] at hjoin
    | arm b' r t =>
      rcases hy with ⟨rfl, hrn | ht⟩ | ⟨rfl, hrn, ht⟩
      · have hjoin := joinedIn_of_ray_segment b' r (V := V) (s₁ := 0)
          (s₂ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩) fun u ⟨_, hu2⟩ ↦ by
          by_cases hu0 : (u : ℝ) = 0
          · have : u = 0 := Subtype.ext hu0
            rw [this, ray_zero]; rfl
          · have hu_lt1 : (u : ℝ) < 1 := by
              have : (u : ℝ) ≤ max (0 : ℝ) (t : ℝ) := hu2
              rw [max_eq_right (le_of_lt t.prop.1)] at this
              exact lt_of_le_of_lt this t.prop.2
            have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne u.prop.1 (Ne.symm hu0), hu_lt1⟩
            have hray := ray_of_mem_Ioo b' r ⟨u.val, huI⟩
            have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
            rw [← this, hray]
            exact Or.inl ⟨rfl, Or.inl hrn⟩
        rwa [ray_zero, ray_of_mem_Ioo] at hjoin
      · have hjoin := joinedIn_of_ray_segment b' r (V := V) (s₁ := 0)
          (s₂ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩) fun u ⟨_, hu2⟩ ↦ by
          have hu_le : (u : ℝ) ≤ (t : ℝ) := by
            have : (u : ℝ) ≤ max (0 : ℝ) (t : ℝ) := hu2
            rwa [max_eq_right (le_of_lt t.prop.1)] at this
          by_cases hu0 : (u : ℝ) = 0
          · have : u = 0 := Subtype.ext hu0
            rw [this, ray_zero]; rfl
          · have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 :=
              ⟨lt_of_le_of_ne u.prop.1 (Ne.symm hu0), lt_of_le_of_lt hu_le t.prop.2⟩
            have hray := ray_of_mem_Ioo b' r ⟨u.val, huI⟩
            have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
            rw [← this, hray]
            exact Or.inl ⟨rfl, Or.inr (lt_of_le_of_lt hu_le ht)⟩
        rwa [ray_zero, ray_of_mem_Ioo] at hjoin
      · -- Two-piece path: `apex b → mid r` along `arm b r`, then `mid r → arm (!b) r t`.
        have hjoin1 : JoinedIn V (apex b) (mid r) := by
          have hj := joinedIn_of_ray_segment b r (V := V) (s₁ := 0) (s₂ := 1) fun u _ ↦ by
            by_cases hu0 : (u : ℝ) = 0
            · have : u = 0 := Subtype.ext hu0
              rw [this, ray_zero]; rfl
            · by_cases hu1 : (u : ℝ) = 1
              · have : u = 1 := Subtype.ext hu1
                rw [this, ray_one]; exact hrn
              · have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 :=
                  ⟨lt_of_le_of_ne u.prop.1 (Ne.symm hu0), lt_of_le_of_ne u.prop.2 hu1⟩
                have hray := ray_of_mem_Ioo b r ⟨u.val, huI⟩
                have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                    le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
                rw [← this, hray]
                exact Or.inl ⟨rfl, Or.inl hrn⟩
          rwa [ray_zero, ray_one] at hj
        have hjoin2 : JoinedIn V (mid r) (arm (!b) r t) := by
          have hj := joinedIn_of_ray_segment (!b) r (V := V) (s₁ := 1)
            (s₂ := ⟨t.val, le_of_lt t.prop.1, le_of_lt t.prop.2⟩) fun u ⟨hu1, _⟩ ↦ by
            have hu_lo : (t : ℝ) ≤ (u : ℝ) := by
              have : min (1 : ℝ) (t : ℝ) ≤ (u : ℝ) := hu1
              rwa [min_eq_right (le_of_lt t.prop.2)] at this
            by_cases hu1eq : (u : ℝ) = 1
            · have : u = 1 := Subtype.ext hu1eq
              rw [this, ray_one]; exact hrn
            · have huI : (u : ℝ) ∈ Ioo (0 : ℝ) 1 :=
                ⟨lt_of_lt_of_le t.prop.1 hu_lo, lt_of_le_of_ne u.prop.2 hu1eq⟩
              have hray := ray_of_mem_Ioo (!b) r ⟨u.val, huI⟩
              have : (⟨(⟨u.val, huI⟩ : Ioo (0 : ℝ) 1).val,
                  le_of_lt huI.1, le_of_lt huI.2⟩ : I) = u := Subtype.ext rfl
              rw [← this, hray]
              exact Or.inr ⟨rfl, hrn, lt_of_lt_of_le ht hu_lo⟩
          rwa [ray_one, ray_of_mem_Ioo] at hj
        exact hjoin1.trans hjoin2

/-- `TwoApexStar` is locally path-connected. -/
lemma locallyPathConnectedSpace : LocallyPathConnectedSpace TwoApexStar := by
  refine ⟨fun x ↦ ?_⟩
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.mp hU
    have hVex : ∃ V : Set TwoApexStar, IsOpen V ∧ x ∈ V ∧ V ⊆ W ∧ IsPathConnected V := by
      cases x with
      | apex b => exact exists_open_pathConnected_nhds_apex b hWo hxW
      | mid r => exact exists_open_pathConnected_nhds_nonApex (mid r) hWo hxW (fun _ h ↦ by cases h)
      | arm b r t =>
        exact exists_open_pathConnected_nhds_nonApex (arm b r t) hWo hxW (fun _ h ↦ by cases h)
    obtain ⟨V, hVo, hxV, hVW, hVpc⟩ := hVex
    exact ⟨V, ⟨hVo.mem_nhds hxV, hVpc⟩, hVW.trans hWU⟩
  · rintro ⟨V, ⟨hV, _⟩, hVU⟩
    exact Filter.mem_of_superset hV hVU

end TwoApexStar

/-- Proof of `TBE-OP-7686`: there exists a locally path-connected non-Hausdorff US space. -/
theorem op7686 : Curated100Frontier7686 :=
  ⟨TwoApexStar, TwoApexStar.instTop, TwoApexStar.locallyPathConnectedSpace,
    TwoApexStar.uniqueSequentialLimitsSpace, TwoApexStar.not_t2Space⟩

end TwoApexStar

/-! ## Part 2: `Cone DoubledOmegaOne` (`TBE-OP-9092`) -/

section DoubledOmegaOneCone

/-- `DoubledOmegaOne` is `OmegaOne ⊕ Bool`: the countable ordinals with two co-bounded top
points. -/
abbrev DoubledOmegaOne : Type := OmegaOne ⊕ Bool

/-- Topology on `DoubledOmegaOne`: standard order topology on `OmegaOne`, and co-bounded tail
neighbourhoods at both top points `Sum.inr false` and `Sum.inr true`. -/
@[instance_reducible]
def instTopDoubledOmegaOne : TopologicalSpace DoubledOmegaOne where
  IsOpen U :=
    IsOpen (Sum.inl ⁻¹' U) ∧
    ∀ b : Bool, Sum.inr b ∈ U → ∃ β : OmegaOne, ∀ α : OmegaOne, β < α → Sum.inl α ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨⊥, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun b hb ↦ ?_⟩
    obtain ⟨β₁, h1⟩ := hU.2 b hb.1
    obtain ⟨β₂, h2⟩ := hV.2 b hb.2
    exact ⟨max β₁ β₂, fun α hα ↦
      ⟨h1 α (lt_of_le_of_lt (le_max_left _ _) hα), h2 α (lt_of_le_of_lt (le_max_right _ _) hα)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun b hb ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · rcases mem_sUnion.mp hb with ⟨U, hUS, hbU⟩
      obtain ⟨β, hβ⟩ := (hS U hUS).2 b hbU
      exact ⟨β, fun α hα ↦ mem_sUnion.mpr ⟨U, hUS, hβ α hα⟩⟩

attribute [local instance] instTopDoubledOmegaOne

/-- Every countable family in `OmegaOne` is strictly bounded above. -/
private lemma exists_gt_omegaOne (f : ℕ → OmegaOne) : ∃ β : OmegaOne, ∀ n : ℕ, f n < β := by
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨β, hβ⟩ := exists_gt γ
  exact ⟨β, fun n ↦ lt_of_le_of_lt (hγ ⟨n, rfl⟩) hβ⟩

/-- `DoubledOmegaOne` has unique sequential limits (`US`). -/
lemma uniqueSequentialLimits_doubledOmegaOne : UniqueSequentialLimitsSpace DoubledOmegaOne := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hne
  have hsep : ∀ U V : Set DoubledOmegaOne, IsOpen U → IsOpen V → a ∈ U → b ∈ V →
      Disjoint U V → False := fun U V hUo hVo haU hbV hdisj ↦ by
    have h1 : ∀ᶠ n in atTop, u n ∈ U := ha (hUo.mem_nhds haU)
    have h2 : ∀ᶠ n in atTop, u n ∈ V := hb (hVo.mem_nhds hbV)
    obtain ⟨n, hnU, hnV⟩ := (h1.and h2).exists
    exact Set.disjoint_left.mp hdisj hnU hnV
  have htail_open : ∀ (c : Bool) (β : OmegaOne),
      IsOpen ({Sum.inr c} ∪ Sum.inl '' Ioi β : Set DoubledOmegaOne) := fun c β ↦ by
    refine ⟨?_, fun c' hc' ↦ ?_⟩
    · have heq : Sum.inl ⁻¹' ({Sum.inr c} ∪ Sum.inl '' Ioi β : Set DoubledOmegaOne) = Ioi β := by
        ext α; simp only [singleton_union, mem_preimage, mem_insert_iff, reduceCtorEq, mem_image,
            mem_Ioi, Sum.inl.injEq, exists_eq_right, false_or]
      rw [heq]; exact isOpen_Ioi
    · exact ⟨β, fun α hα ↦ Or.inr ⟨α, hα, rfl⟩⟩
  have hinit_open : ∀ β : OmegaOne, IsOpen (Sum.inl '' Iio β : Set DoubledOmegaOne) := fun β ↦
    ⟨by
      have heq : Sum.inl ⁻¹' (Sum.inl '' Iio β : Set DoubledOmegaOne) = Iio β := by
        ext α; simp only [mem_preimage, mem_image, mem_Iio, Sum.inl.injEq, exists_eq_right]
      rw [heq]; exact isOpen_Iio,
     fun _ h ↦ by rcases h with ⟨_, _, h⟩; exact absurd h (by simp)⟩
  cases a with
  | inr c₁ =>
    cases b with
    | inr c₂ =>
      have hcc : c₁ ≠ c₂ := fun h ↦ hne (congrArg Sum.inr h)
      let pick : ℕ → OmegaOne := fun n ↦ match u n with | Sum.inl α => α | Sum.inr _ => ⊥
      obtain ⟨β, hβ⟩ := exists_gt_omegaOne pick
      have hev1 : ∀ᶠ n in atTop, u n ∈ ({Sum.inr c₁} ∪ Sum.inl '' Ioi β : Set DoubledOmegaOne) :=
        ha ((htail_open c₁ β).mem_nhds (Or.inl rfl))
      have hev2 : ∀ᶠ n in atTop, u n ∈ ({Sum.inr c₂} ∪ Sum.inl '' Ioi β : Set DoubledOmegaOne) :=
        hb ((htail_open c₂ β).mem_nhds (Or.inl rfl))
      obtain ⟨n, h1, h2⟩ := (hev1.and hev2).exists
      cases hu : u n with
      | inr c' =>
        rw [hu] at h1 h2
        have h1' : c' = c₁ := by
          rcases h1 with h | ⟨_, _, h⟩
          · exact Sum.inr_injective h
          · exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
        have h2' : c' = c₂ := by
          rcases h2 with h | ⟨_, _, h⟩
          · exact Sum.inr_injective h
          · exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])
        exact hcc (h1'.symm.trans h2')
      | inl α =>
        rw [hu] at h1
        rcases h1 with h | ⟨α', hα', hEq⟩
        · exact absurd h (by simp only [mem_singleton_iff, reduceCtorEq, not_false_eq_true])
        · have hαeq : α' = α := Sum.inl_injective hEq
          have hlt : α < β := by simpa only [hu, pick] using hβ n
          exact lt_asymm (hαeq ▸ hα') hlt
    | inl α =>
      obtain ⟨β, hαβ⟩ := exists_gt α
      refine hsep ({Sum.inr c₁} ∪ Sum.inl '' Ioi β) (Sum.inl '' Iio β)
        (htail_open c₁ β) (hinit_open β) (Or.inl rfl) ⟨α, hαβ, rfl⟩ ?_
      rw [Set.disjoint_left]
      rintro x hx1 ⟨γ, hγ, rfl⟩
      rcases hx1 with h | ⟨γ', hγ', hEq⟩
      · exact absurd h (by simp only [mem_singleton_iff, reduceCtorEq, not_false_eq_true])
      · have hγeq : γ' = γ := Sum.inl_injective hEq
        have hlt : β < γ := hγeq ▸ hγ'
        exact lt_asymm hlt hγ
  | inl α =>
    cases b with
    | inr c₂ =>
      obtain ⟨β, hαβ⟩ := exists_gt α
      refine hsep (Sum.inl '' Iio β) ({Sum.inr c₂} ∪ Sum.inl '' Ioi β)
        (hinit_open β) (htail_open c₂ β) ⟨α, hαβ, rfl⟩ (Or.inl rfl) ?_
      rw [Set.disjoint_left]
      rintro x ⟨γ, hγ, rfl⟩ hx2
      rcases hx2 with h | ⟨γ', hγ', hEq⟩
      · exact absurd h (by simp only [mem_singleton_iff, reduceCtorEq, not_false_eq_true])
      · have hγeq : γ' = γ := Sum.inl_injective hEq
        have hlt : β < γ := hγeq ▸ hγ'
        exact lt_asymm hlt hγ
    | inl γ =>
      have hαγ : α ≠ γ := fun h ↦ hne (congrArg Sum.inl h)
      obtain ⟨U, V, hUo, hVo, hαU, hγV, hUV⟩ := t2_separation hαγ
      have hUo' : IsOpen (Sum.inl '' U : Set DoubledOmegaOne) :=
        ⟨by
          have : Sum.inl ⁻¹' (Sum.inl '' U : Set DoubledOmegaOne) = U := by ext x; simp only [
              mem_preimage, mem_image, Sum.inl.injEq, exists_eq_right]
          rw [this]; exact hUo,
         fun _ h ↦ by rcases h with ⟨_, _, h⟩; exact absurd h (by simp)⟩
      have hVo' : IsOpen (Sum.inl '' V : Set DoubledOmegaOne) :=
        ⟨by
          have : Sum.inl ⁻¹' (Sum.inl '' V : Set DoubledOmegaOne) = V := by ext x; simp only [
              mem_preimage, mem_image, Sum.inl.injEq, exists_eq_right]
          rw [this]; exact hVo,
         fun _ h ↦ by rcases h with ⟨_, _, h⟩; exact absurd h (by simp)⟩
      refine hsep (Sum.inl '' U) (Sum.inl '' V) hUo' hVo' ⟨α, hαU, rfl⟩ ⟨γ, hγV, rfl⟩
        (hUV.image Sum.inl_injective.injOn (subset_univ _) (subset_univ _))

/-- The subspace `OmegaOne ∪ {Sum.inr false}` is compact in `DoubledOmegaOne`. -/
lemma isCompact_omegaOneFalse :
    IsCompact (range (Sum.inl : OmegaOne → DoubledOmegaOne) ∪ {Sum.inr false}) := by
  let emb : OnePoint OmegaOne → DoubledOmegaOne
    | OnePoint.infty => Sum.inr false
    | OnePoint.some α => Sum.inl α
  have hcont : Continuous emb := by
    rw [continuous_def]
    intro U hUo
    by_cases hmem : (OnePoint.infty : OnePoint OmegaOne) ∈ emb ⁻¹' U
    · rw [OnePoint.isOpen_iff_of_mem hmem]
      have hpre : OnePoint.some ⁻¹' (emb ⁻¹' U) = Sum.inl ⁻¹' U := rfl
      rw [hpre]
      obtain ⟨β, hβ⟩ := hUo.2 false hmem
      have hsub : (Sum.inl ⁻¹' U)ᶜ ⊆ Iic β := fun α hα ↦ by
        by_contra hnot
        exact hα (hβ α (lt_of_not_ge hnot))
      exact ⟨hUo.1.isClosed_compl,
        (OmegaOne.isCompact_Iic β).of_isClosed_subset hUo.1.isClosed_compl hsub⟩
    · rw [OnePoint.isOpen_iff_of_notMem hmem]
      exact hUo.1
  have hrange : range emb = range (Sum.inl : OmegaOne → DoubledOmegaOne) ∪ {Sum.inr false} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      cases x with
      | infty => exact Or.inr rfl
      | coe α => exact Or.inl ⟨α, rfl⟩
    · rintro (⟨α, rfl⟩ | h)
      · exact ⟨OnePoint.some α, rfl⟩
      · rw [mem_singleton_iff.mp h]
        exact ⟨OnePoint.infty, rfl⟩
  rw [← hrange]
  exact isCompact_range hcont

/-- `DoubledOmegaOne` is compact (union of `OmegaOne ∪ {false}` and `{true}`). -/
lemma compactSpace_doubledOmegaOne : CompactSpace DoubledOmegaOne := by
  rw [← isCompact_univ_iff]
  have huniv : (univ : Set DoubledOmegaOne) =
      (range (Sum.inl : OmegaOne → DoubledOmegaOne) ∪ {Sum.inr false}) ∪ {Sum.inr true} := by
    ext x
    cases x with
    | inl α => simp only [mem_univ, union_singleton, mem_insert_iff, reduceCtorEq, mem_range,
        Sum.inl.injEq, exists_eq, or_true]
    | inr b => cases b <;> simp
  rw [huniv]
  exact isCompact_omegaOneFalse.union isCompact_singleton

/-- Equivalence relation on `DoubledOmegaOne × I` collapsing `DoubledOmegaOne × {0}` to an apex. -/
def dConeSetoid : Setoid (DoubledOmegaOne × I) where
  r p q := p = q ∨ (p.2 = 0 ∧ q.2 = 0)
  iseqv := ⟨fun _ ↦ Or.inl rfl,
    fun h ↦ h.elim (fun e ↦ Or.inl e.symm) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩),
    fun h1 h2 ↦ by
      rcases h1 with rfl | ⟨hp, hq⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hr⟩
        · exact Or.inr ⟨hp, hq⟩
        · exact Or.inr ⟨hp, hr⟩⟩

/-- The topological cone over `DoubledOmegaOne`. -/
def DoubledOmegaOneCone : Type := Quotient dConeSetoid

/-- Quotient topology on `DoubledOmegaOneCone`. -/
@[instance_reducible]
def instTopDoubledOmegaOneCone : TopologicalSpace DoubledOmegaOneCone :=
  inferInstanceAs (TopologicalSpace (Quotient dConeSetoid))

attribute [local instance] instTopDoubledOmegaOneCone

/-- Quotient projection `DoubledOmegaOne × I → DoubledOmegaOneCone`. -/
def dConeMk (p : DoubledOmegaOne × I) : DoubledOmegaOneCone := Quotient.mk dConeSetoid p

/-- Apex of `DoubledOmegaOneCone`. -/
def dConeApex : DoubledOmegaOneCone := dConeMk (Sum.inr false, 0)

lemma continuous_dConeMk : Continuous dConeMk := continuous_quot_mk

lemma dConeMk_eq_iff {p q : DoubledOmegaOne × I} :
    dConeMk p = dConeMk q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) :=
  Quotient.eq (r := dConeSetoid)

/-- Continuous height map `DoubledOmegaOneCone → I`. -/
def dConeHeight : DoubledOmegaOneCone → I :=
  Quotient.lift Prod.snd fun p q h ↦ by
    rcases h with rfl | ⟨h1, h2⟩
    · rfl
    · exact h1.trans h2.symm

lemma continuous_dConeHeight : Continuous dConeHeight :=
  continuous_quot_lift _ continuous_snd

/-- Tube lemma at the apex: every open neighbourhood of `dConeApex` contains a uniform collar
`{dConeMk (y, t) | (t : ℝ) < ε}`. -/
private lemma exists_collar_dConeApex {U : Set DoubledOmegaOneCone}
    (hUo : IsOpen U) (hmem : dConeApex ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ (y : DoubledOmegaOne) (t : I), (t : ℝ) < ε → dConeMk (y, t) ∈ U := by
  have : CompactSpace DoubledOmegaOne := compactSpace_doubledOmegaOne
  have hpre_open : IsOpen (dConeMk ⁻¹' U) := hUo.preimage continuous_dConeMk
  have hsub : (univ : Set DoubledOmegaOne) ×ˢ ({(0 : I)} : Set I) ⊆ dConeMk ⁻¹' U := by
    rintro ⟨y, t⟩ ⟨_, ht⟩
    have ht0 : t = 0 := mem_singleton_iff.mp ht
    subst ht0
    have heq : dConeMk (y, 0) = dConeApex := dConeMk_eq_iff.mpr (Or.inr ⟨rfl, rfl⟩)
    change dConeMk (y, 0) ∈ U
    rwa [heq]
  obtain ⟨G, H, _, hHo, hG, hH, hGH⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton hpre_open hsub
  obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hHo
  have h0W : (0 : ℝ) ∈ W := by
    have : (0 : I) ∈ (Subtype.val : I → ℝ) ⁻¹' W := by rw [hWeq]; exact hH rfl
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo 0 h0W
  refine ⟨ε, hε, fun y t ht ↦ hGH ⟨hG trivial, ?_⟩⟩
  have htW : (t : ℝ) ∈ W := hball (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg t.prop.1]
    exact ht)
  have : t ∈ (Subtype.val : I → ℝ) ⁻¹' W := htW
  rwa [hWeq] at this

/-- Away from height `0`, `dConeMk '' (G ×ˢ T)` is open in `DoubledOmegaOneCone` whenever
`G` is open in `DoubledOmegaOne` and `T ⊆ {0}ᶜ` is open in `I`. -/
private lemma isOpen_dConeMk_prod {G : Set DoubledOmegaOne} {T : Set I}
    (hGo : IsOpen G) (hTo : IsOpen T) (hT0 : (0 : I) ∉ T) :
    IsOpen (dConeMk '' (G ×ˢ T)) := by
  have hpre : dConeMk ⁻¹' (dConeMk '' (G ×ˢ T)) = G ×ˢ T := by
    ext ⟨y, t⟩
    constructor
    · rintro ⟨⟨y', t'⟩, ⟨hy', ht'⟩, hEq⟩
      rcases dConeMk_eq_iff.mp hEq with h | ⟨ht'0, _⟩
      · cases h; exact ⟨hy', ht'⟩
      · exact absurd (ht'0 ▸ ht') hT0
    · intro h; exact ⟨(y, t), h, rfl⟩
  change IsOpen (dConeMk ⁻¹' (dConeMk '' (G ×ˢ T)))
  rw [hpre]
  exact hGo.prod hTo

/-- `DoubledOmegaOneCone` is contractible, hence simply connected. -/
lemma simplyConnected_dCone : SimplyConnectedSpace DoubledOmegaOneCone := by
  let scale : I → I → I := fun s t ↦
    ⟨(1 - (s : ℝ)) * (t : ℝ),
      ⟨mul_nonneg (sub_nonneg.mpr s.prop.2) t.prop.1,
       (mul_le_of_le_one_left t.prop.1 (sub_le_self 1 s.prop.1)).trans t.prop.2⟩⟩
  have hscale_cont : Continuous (fun p : I × I ↦ scale p.1 p.2) :=
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  let Hfun : I × DoubledOmegaOneCone → DoubledOmegaOneCone := fun ⟨s, z⟩ ↦
    Quotient.liftOn z (fun p ↦ dConeMk (p.1, scale s p.2)) fun p q h ↦ by
      rcases h with rfl | ⟨h1, h2⟩
      · rfl
      · apply dConeMk_eq_iff.mpr
        refine Or.inr ⟨Subtype.ext ?_, Subtype.ext ?_⟩
        · simp only [h1, Icc.coe_zero, mul_zero, scale]
        · simp only [h2, Icc.coe_zero, mul_zero, scale]
  have hHcont : Continuous Hfun := by
    rw [continuous_iff_continuousAt]
    rintro ⟨s, z⟩
    obtain ⟨⟨y, t⟩, rfl⟩ := Quotient.mk_surjective z
    rw [ContinuousAt, tendsto_nhds]
    intro U hUo hUmem
    by_cases h0 : scale s t = 0
    · have hapex : dConeApex ∈ U := by
        have heq : dConeMk (y, scale s t) = dConeApex := dConeMk_eq_iff.mpr (Or.inr ⟨h0, rfl⟩)
        rwa [← heq]
      obtain ⟨ε, hε, hcol⟩ := exists_collar_dConeApex hUo hapex
      let W : Set (I × DoubledOmegaOneCone) :=
        {p | (1 - (p.1 : ℝ)) * (dConeHeight p.2 : ℝ) < ε}
      have hWo : IsOpen W := isOpen_Iio.preimage
        ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
          (continuous_subtypeVal.comp (continuous_dConeHeight.comp continuous_snd)))
      have hWmem : (s, dConeMk (y, t)) ∈ W := by
        change (1 - (s : ℝ)) * (t : ℝ) < ε
        have hval : (1 - (s : ℝ)) * (t : ℝ) = 0 := congrArg Subtype.val h0
        linarith
      refine Filter.mem_of_superset (hWo.mem_nhds hWmem) ?_
      rintro ⟨s', z'⟩ hz'
      obtain ⟨⟨y', t'⟩, rfl⟩ := Quotient.mk_surjective z'
      exact hcol y' (scale s' t') hz'
    · have ht0 : t ≠ 0 := fun ht ↦ h0 (Subtype.ext (by simp [scale, ht]))
      have hpre_open : IsOpen (dConeMk ⁻¹' U) := hUo.preimage continuous_dConeMk
      obtain ⟨G, H, hGo, hHo, hyG, hstH, hGH⟩ := isOpen_prod_iff.mp hpre_open y (scale s t) hUmem
      have hsc_open : IsOpen ((fun p : I × I ↦ scale p.1 p.2) ⁻¹' H) :=
        hHo.preimage hscale_cont
      obtain ⟨S, T, hSo, hTo, hsS, htT, hST⟩ := isOpen_prod_iff.mp hsc_open s t hstH
      let T' : Set I := T ∩ {(0 : I)}ᶜ
      have hT'o : IsOpen T' := hTo.inter isClosed_singleton.isOpen_compl
      have hT'0 : (0 : I) ∉ T' := fun h ↦ h.2 rfl
      have hWo : IsOpen (S ×ˢ (dConeMk '' (G ×ˢ T'))) :=
        hSo.prod (isOpen_dConeMk_prod hGo hT'o hT'0)
      refine Filter.mem_of_superset
        (hWo.mem_nhds ⟨hsS, (y, t), ⟨hyG, htT, ht0⟩, rfl⟩) ?_
      rintro ⟨s', z'⟩ ⟨hs'S, ⟨y', t'⟩, ⟨hy'G, ht'T, _⟩, rfl⟩
      have hsc : scale s' t' ∈ H := hST (show (s', t') ∈ S ×ˢ T from ⟨hs'S, ht'T⟩)
      exact hGH (show (y', scale s' t') ∈ G ×ˢ H from ⟨hy'G, hsc⟩)
  have : ContractibleSpace DoubledOmegaOneCone := by
    rw [contractible_iff_id_nullhomotopic]
    refine ⟨dConeApex, ⟨{
      toContinuousMap := ⟨Hfun, hHcont⟩
      map_zero_left := fun z ↦ by
        obtain ⟨⟨y, t⟩, rfl⟩ := Quotient.mk_surjective z
        change dConeMk (y, scale 0 t) = dConeMk (y, t)
        have : scale 0 t = t := Subtype.ext (by simp only [Icc.coe_zero, sub_zero, one_mul, scale])
        rw [this]
      map_one_left := fun z ↦ by
        obtain ⟨⟨y, t⟩, rfl⟩ := Quotient.mk_surjective z
        change dConeMk (y, scale 1 t) = dConeApex
        exact dConeMk_eq_iff.mpr (Or.inr ⟨Subtype.ext (by simp [scale]), rfl⟩) }⟩⟩
  exact SimplyConnectedSpace.ofContractible DoubledOmegaOneCone

/-- `DoubledOmegaOneCone` has unique sequential limits (`US`). -/
lemma uniqueSequentialLimits_dCone : UniqueSequentialLimitsSpace DoubledOmegaOneCone := by
  have hUS : UniqueSequentialLimitsSpace DoubledOmegaOne := uniqueSequentialLimits_doubledOmegaOne
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  have hheq : dConeHeight a = dConeHeight b :=
    tendsto_nhds_unique ((continuous_dConeHeight.tendsto a).comp ha)
      ((continuous_dConeHeight.tendsto b).comp hb)
  obtain ⟨⟨y₁, t₁⟩, rfl⟩ := Quotient.mk_surjective a
  obtain ⟨⟨y₂, t₂⟩, rfl⟩ := Quotient.mk_surjective b
  change t₁ = t₂ at hheq
  subst hheq
  by_cases ht0 : t₁ = 0
  · exact dConeMk_eq_iff.mpr (Or.inr ⟨ht0, ht0⟩)
  · have hUopen : ∀ W : Set DoubledOmegaOne, IsOpen W →
        IsOpen (dConeMk '' (W ×ˢ ({(0 : I)}ᶜ : Set I))) := fun W hWo ↦
      isOpen_dConeMk_prod hWo isClosed_singleton.isOpen_compl (fun h ↦ h rfl)
    choose p hp using fun n ↦ Quotient.mk_surjective (u n)
    have hp_eq : ∀ n, u n = dConeMk (p n) := fun n ↦ (hp n).symm
    let v : ℕ → DoubledOmegaOne := fun n ↦ (p n).1
    have hv1 : Tendsto v atTop (𝓝 y₁) := by
      rw [tendsto_nhds]
      intro W hWo hy₁W
      have hev : ∀ᶠ n in atTop, u n ∈ dConeMk '' (W ×ˢ ({(0 : I)}ᶜ : Set I)) :=
        ha ((hUopen W hWo).mem_nhds ⟨(y₁, t₁), ⟨hy₁W, ht0⟩, rfl⟩)
      refine hev.mono fun n hn ↦ ?_
      rw [hp_eq n] at hn
      rcases hn with ⟨⟨y', t'⟩, ⟨hy'W, ht'0⟩, hEq⟩
      rcases dConeMk_eq_iff.mp hEq with h | ⟨ht'0', _⟩
      · have hy'eq : y' = v n := congrArg Prod.fst h
        exact hy'eq ▸ hy'W
      · exact absurd ht'0' ht'0
    have hv2 : Tendsto v atTop (𝓝 y₂) := by
      rw [tendsto_nhds]
      intro W hWo hy₂W
      have hev : ∀ᶠ n in atTop, u n ∈ dConeMk '' (W ×ˢ ({(0 : I)}ᶜ : Set I)) :=
        hb ((hUopen W hWo).mem_nhds ⟨(y₂, t₁), ⟨hy₂W, ht0⟩, rfl⟩)
      refine hev.mono fun n hn ↦ ?_
      rw [hp_eq n] at hn
      rcases hn with ⟨⟨y', t'⟩, ⟨hy'W, ht'0⟩, hEq⟩
      rcases dConeMk_eq_iff.mp hEq with h | ⟨ht'0', _⟩
      · have hy'eq : y' = v n := congrArg Prod.fst h
        exact hy'eq ▸ hy'W
      · exact absurd ht'0' ht'0
    have hy : y₁ = y₂ := hUS.eq_of_tendsto hv1 hv2
    subst hy
    rfl

/-- `DoubledOmegaOneCone` is not KC: the top slice of `OmegaOne ∪ {Sum.inr false}` is compact
yet omits its closure point `dConeMk (Sum.inr true, 1)`. -/
lemma not_kc_dCone : ¬KCSpace DoubledOmegaOneCone := by
  intro hKC
  let top : DoubledOmegaOne → DoubledOmegaOneCone := fun y ↦ dConeMk (y, 1)
  have htop_cont : Continuous top := continuous_dConeMk.comp (continuous_id.prodMk continuous_const)
  let K : Set DoubledOmegaOneCone :=
    top '' (range (Sum.inl : OmegaOne → DoubledOmegaOne) ∪ {Sum.inr false})
  have hKcomp : IsCompact K := isCompact_omegaOneFalse.image htop_cont
  have hKclosed : IsClosed K := hKC.isClosed_of_isCompact K hKcomp
  have hnotmem : dConeMk (Sum.inr true, 1) ∉ K := by
    rintro ⟨y, hy, hEq⟩
    rcases dConeMk_eq_iff.mp hEq with h | ⟨h10, _⟩
    · have hy_eq : y = Sum.inr true := congrArg Prod.fst h
      subst hy_eq
      rcases hy with ⟨_, h'⟩ | h'
      · exact absurd h' (by simp only [reduceCtorEq, not_false_eq_true])
      · exact absurd (Sum.inr_injective (mem_singleton_iff.mp h')) (by decide)
    · exact absurd h10 one_ne_zero
  have hmem_cl : dConeMk (Sum.inr true, 1) ∈ closure K := by
    rw [mem_closure_iff]
    intro U hUo hUmem
    have hWo : IsOpen (dConeMk ⁻¹' U) := hUo.preimage continuous_dConeMk
    obtain ⟨G, H, hGo, _, htrG, h1H, hGH⟩ := isOpen_prod_iff.mp hWo (Sum.inr true) 1 hUmem
    obtain ⟨β, hβ⟩ := hGo.2 true htrG
    obtain ⟨α, hβα⟩ := exists_gt β
    have hαG : Sum.inl α ∈ G := hβ α hβα
    exact ⟨dConeMk (Sum.inl α, 1), hGH ⟨hαG, h1H⟩, Sum.inl α, Or.inl ⟨α, rfl⟩, rfl⟩
  rw [hKclosed.closure_eq] at hmem_cl
  exact hnotmem hmem_cl

/-- Proof of `TBE-OP-9092`: there exists a simply connected non-KC US space. -/
theorem op9092 : Curated100Frontier9092 :=
  ⟨DoubledOmegaOneCone, instTopDoubledOmegaOneCone, simplyConnected_dCone,
    uniqueSequentialLimits_dCone, not_kc_dCone⟩

end DoubledOmegaOneCone

end TopologyByExample.OpenProblems.Solutions.AgyProfilesWave13C

end
end _Consolidated_004
