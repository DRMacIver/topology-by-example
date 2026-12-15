/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.SetTheory.Cardinal.Regular
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.ParacompactRealcompactness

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
  simp [succ, toOrd]

theorem succ_le_of_lt {x y : OmegaTwo} (h : x < y) : succ x ≤ y := by
  rw [← toOrd_le_iff]
  have h' : toOrd x < toOrd y := toOrd_lt_iff.mpr h
  simpa [succ, toOrd] using Order.succ_le_of_lt h'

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
    simpa [Ordinal.lift_id] using h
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
  · simp [negBasis, zero]
  · simp [negBasis, zero, Finsupp.single_eq_of_ne (ne_of_gt hβ)]

/-- Immediate predecessor `m - e_⊥` in `AntiLex`. -/
noncomputable def pred (m : AntiLex) : AntiLex := ⟨m.val - Finsupp.single (⊥ : OmegaOne) 1⟩

/-- Immediate successor `m + e_⊥` in `AntiLex`. -/
noncomputable def succ (m : AntiLex) : AntiLex := ⟨m.val + Finsupp.single (⊥ : OmegaOne) 1⟩

theorem pred_lt (m : AntiLex) : pred m < m := by
  refine ⟨⊥, ?_, fun β hβ ↦ ?_⟩
  · simp [pred]
  · simp [pred, Finsupp.single_eq_of_ne (ne_of_gt hβ)]

theorem lt_succ (m : AntiLex) : m < succ m := by
  refine ⟨⊥, ?_, fun β hβ ↦ ?_⟩
  · simp [succ]
  · simp [succ, Finsupp.single_eq_of_ne (ne_of_gt hβ)]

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
    simp [negBasis, h0]
  · have hnot : β ∉ (u n).val.support := fun hmem ↦
      not_lt_of_ge (hδ₀ (mem_iUnion.mpr ⟨n, hmem⟩)) ((Order.lt_succ δ₀).trans hβ)
    have h0 : (u n).val β = 0 := Finsupp.notMem_support_iff.mp hnot
    simp [negBasis, h0, Finsupp.single_eq_of_ne (ne_of_gt hβ)]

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
  simp [Prod.Lex.lt_iff]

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
