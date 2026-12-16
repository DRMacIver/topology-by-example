/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.ModelTheory.Skolem
public import TopologyByExample.Forcing.ConsolidatedPart01
public import TopologyByExample.Forcing.ConsolidatedPart03

/-!
# `TopologyByExample.Forcing.ConsolidatedPart04`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.Internal.SouslinTree
section _Consolidated_001

/-!
# Hessenberg's Theorem and Jensen's Souslin Tree from `♢` inside a Transitive Model

This file proves two internal combinatorial theorems inside any `[TransitiveModel M]`:

1. **Hessenberg's theorem** (`hasInjectionIn_card_prod_self`): for every infinite cardinal `κ` in
   `M`, `|κ × κ| = κ` inside `M` (constructed via Gödel's canonical pairing well-order on `κ × κ`).
2. **Jensen's theorem** (`diamondIn_implies_existsBinarySouslinTreeIn`): `DiamondIn M` implies
   `ExistsBinarySouslinTreeIn M` (a normal binary Souslin tree of height `ω₁^M` in `M`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Hessenberg's Theorem: `|κ × κ| = κ` for Every Infinite Cardinal `κ` -/

/-- Gödel's canonical well-ordering on pairs of ordinals: `(α₁, β₁) <_G (α₂, β₂)` iff
`max α₁ β₁ < max α₂ β₂`, or ties are broken lexicographically. -/
private def godelLt (p q : ZFSet.{u}) : Prop :=
  ∃ α₁ β₁ α₂ β₂, p = ZFSet.pair α₁ β₁ ∧ q = ZFSet.pair α₂ β₂ ∧
    let m₁ := α₁ ∪ β₁
    let m₂ := α₂ ∪ β₂
    (m₁ ∈ m₂) ∨ (m₁ = m₂ ∧ (α₁ ∈ α₂ ∨ (α₁ = α₂ ∧ β₁ ∈ β₂)))

/-- For ordinals `α, β`, `α ∪ β` is their maximum (an ordinal equal to `α` or `β`). -/
private theorem ord_union_eq_left_or_right {α β : ZFSet.{u}}
    (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) :
    (α ∪ β = α ∧ β ⊆ α) ∨ (α ∪ β = β ∧ α ⊆ β) := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hα hβ with hlt | rfl | hgt
  · right
    have hsub : α ⊆ β := hβ.isTransitive _ hlt
    refine ⟨?_, hsub⟩
    ext z; rw [ZFSet.mem_union]; exact ⟨fun h => h.elim (fun hz => hsub hz) id, Or.inr⟩
  · left
    exact ⟨by ext z; rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩, fun _ h => h⟩
  · left
    have hsub : β ⊆ α := hα.isTransitive _ hgt
    refine ⟨?_, hsub⟩
    ext z; rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id (fun hz => hsub hz), Or.inl⟩

private theorem isOrdinal_union {α β : ZFSet.{u}}
    (hα : ZFSet.IsOrdinal α) (hβ : ZFSet.IsOrdinal β) : ZFSet.IsOrdinal (α ∪ β) := by
  rcases ord_union_eq_left_or_right hα hβ with ⟨heq, _⟩ | ⟨heq, _⟩
  · rw [heq]; exact hα
  · rw [heq]; exact hβ

private theorem godelLt_asymm {α₁ β₁ α₂ β₂ : ZFSet.{u}}
    (h12 : godelLt (ZFSet.pair α₁ β₁) (ZFSet.pair α₂ β₂))
    (h21 : godelLt (ZFSet.pair α₂ β₂) (ZFSet.pair α₁ β₁)) : False := by
  obtain ⟨a1, b1, a2, b2, hp1, hp2, hlt1⟩ := h12
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  obtain ⟨a2', b2', a1', b1', hq1, hq2, hlt2⟩ := h21
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq2
  rcases hlt1 with hm1 | ⟨hmEq, ha1 | ⟨rfl, hb1⟩⟩
  · rcases hlt2 with hm2 | ⟨hmEq, _⟩
    · exact ZFSet.mem_asymm hm1 hm2
    · exact ZFSet.mem_irrefl _ (hmEq ▸ hm1)
  · rcases hlt2 with hm2 | ⟨_, ha2 | ⟨rfl, _⟩⟩
    · exact ZFSet.mem_irrefl _ (hmEq ▸ hm2)
    · exact ZFSet.mem_asymm ha1 ha2
    · exact ZFSet.mem_irrefl _ ha1
  · rcases hlt2 with hm2 | ⟨_, ha2 | ⟨_, hb2⟩⟩
    · exact ZFSet.mem_irrefl _ (hmEq ▸ hm2)
    · exact ZFSet.mem_irrefl _ ha2
    · exact ZFSet.mem_asymm hb1 hb2

private theorem godelLt_trichotomous {κ α₁ β₁ α₂ β₂ : ZFSet.{u}} (hκOrd : ZFSet.IsOrdinal κ)
    (hα₁ : α₁ ∈ κ) (hβ₁ : β₁ ∈ κ) (hα₂ : α₂ ∈ κ) (hβ₂ : β₂ ∈ κ) :
    godelLt (ZFSet.pair α₁ β₁) (ZFSet.pair α₂ β₂) ∨
      ZFSet.pair α₁ β₁ = ZFSet.pair α₂ β₂ ∨
      godelLt (ZFSet.pair α₂ β₂) (ZFSet.pair α₁ β₁) := by
  have hm1 := isOrdinal_union (hκOrd.mem hα₁) (hκOrd.mem hβ₁)
  have hm2 := isOrdinal_union (hκOrd.mem hα₂) (hκOrd.mem hβ₂)
  rcases ZFSet.IsOrdinal.mem_trichotomous hm1 hm2 with hm | hm | hm
  · exact Or.inl ⟨α₁, β₁, α₂, β₂, rfl, rfl, Or.inl hm⟩
  · rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hα₁) (hκOrd.mem hα₂) with ha | rfl | ha
    · exact Or.inl ⟨α₁, β₁, α₂, β₂, rfl, rfl, Or.inr ⟨hm, Or.inl ha⟩⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hβ₁) (hκOrd.mem hβ₂) with hb | rfl | hb
      · exact Or.inl ⟨α₁, β₁, α₁, β₂, rfl, rfl, Or.inr ⟨hm, Or.inr ⟨rfl, hb⟩⟩⟩
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr ⟨α₁, β₂, α₁, β₁, rfl, rfl, Or.inr ⟨hm.symm, Or.inr ⟨rfl, hb⟩⟩⟩)
    · exact Or.inr (Or.inr ⟨α₂, β₂, α₁, β₁, rfl, rfl, Or.inr ⟨hm.symm, Or.inl ha⟩⟩)
  · exact Or.inr (Or.inr ⟨α₂, β₂, α₁, β₁, rfl, rfl, Or.inl hm⟩)

/-- Every nonempty subset of `κ × κ` has a `godelLt`-least element. -/
private theorem exists_godelLt_min {κ : ZFSet.{u}}
    {P : ZFSet.{u} → Prop} (hex : ∃ p ∈ ZFSet.prod κ κ, P p) :
    ∃ p₀ ∈ ZFSet.prod κ κ, P p₀ ∧ ∀ q ∈ ZFSet.prod κ κ, P q → ¬ godelLt q p₀ := by
  -- Minimize `m = α ∪ β` first, then `α`, then `β`!
  let MSet : Set Ordinal.{u} :=
    { γ | ∃ α ∈ κ, ∃ β ∈ κ, P (ZFSet.pair α β) ∧ γ = (α ∪ β).rank }
  have hMne : MSet.Nonempty := by
    obtain ⟨p, hp, hPp⟩ := hex
    obtain ⟨α, hα, β, hβ, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨(α ∪ β).rank, α, hα, β, hβ, hPp, rfl⟩
  let mOrd := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) MSet hMne
  obtain ⟨αm, hαm, βm, hβm, hPm, hmEq⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) MSet hMne
  let m₀ := αm ∪ βm
  let ASet : Set Ordinal.{u} :=
    { γ | ∃ α ∈ κ, ∃ β ∈ κ, α ∪ β = m₀ ∧ P (ZFSet.pair α β) ∧ γ = α.rank }
  have hAne : ASet.Nonempty := ⟨αm.rank, αm, hαm, βm, hβm, rfl, hPm, rfl⟩
  obtain ⟨α₀, hα₀, βa, hβa, hm₀a, hPa, hα₀Eq⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) ASet hAne
  let BSet : Set Ordinal.{u} :=
    { γ | ∃ β ∈ κ, α₀ ∪ β = m₀ ∧ P (ZFSet.pair α₀ β) ∧ γ = β.rank }
  have hBne : BSet.Nonempty := ⟨βa.rank, βa, hβa, hm₀a, hPa, rfl⟩
  obtain ⟨β₀, hβ₀, hm₀b, hP₀, hβ₀Eq⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) BSet hBne
  refine ⟨ZFSet.pair α₀ β₀, ZFSet.pair_mem_prod.mpr ⟨hα₀, hβ₀⟩, hP₀, fun q hq hPq hlt => ?_⟩
  obtain ⟨α, hα, β, hβ, rfl⟩ := ZFSet.mem_prod.mp hq
  obtain ⟨a1, b1, a2, b2, hp1, hp2, hc⟩ := hlt
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  rw [hm₀b] at hc
  rcases hc with hm | ⟨hm', ha | ⟨rfl, hb⟩⟩
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) MSet
      ⟨α, hα, β, hβ, hPq, rfl⟩ (hmEq ▸ ZFSet.rank_lt_of_mem hm)
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) ASet
      ⟨α, hα, β, hβ, hm', hPq, rfl⟩ (hα₀Eq ▸ ZFSet.rank_lt_of_mem ha)
  · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) BSet
      ⟨β, hβ, hm', hPq, rfl⟩ (hβ₀Eq ▸ ZFSet.rank_lt_of_mem hb)

private theorem delta0Pred_godelLt {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) :
    Delta0Pred M (fun ρ => ρ 0 ∈ ZFSet.prod κ κ ∧ ρ 1 ∈ ZFSet.prod κ κ ∧
      godelLt (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `m = α ∪ β` for ordinals `α, β ∈ κ` is equivalent to `m ∈ κ ∧ α ⊆ m ∧ β ⊆ m ∧ (m = α ∨ m = β)`.
  have hMax : ∀ i j k, Delta0Pred M (fun ρ =>
      ρ k ∈ κ ∧ (∀ x ∈ ρ i, x ∈ ρ k) ∧ (∀ x ∈ ρ j, x ∈ ρ k) ∧
        (ρ k = ρ i ∨ ρ k = ρ j)) := fun i j k =>
    (Delta0Pred.mem_const hκM k).and
      ((Delta0Pred.ball hTrans i (Delta0Pred.mem hNe 0 (k + 1))).and
        ((Delta0Pred.ball hTrans j (Delta0Pred.mem hNe 0 (k + 1))).and
          ((Delta0Pred.eq hNe k i).or (Delta0Pred.eq hNe k j))))
  have hMain : Delta0Pred M (fun ρ =>
      ∃ α₁ ∈ κ, ∃ β₁ ∈ κ, ∃ α₂ ∈ κ, ∃ β₂ ∈ κ,
        ρ 0 = ZFSet.pair α₁ β₁ ∧ ρ 1 = ZFSet.pair α₂ β₂ ∧
        ∃ m₁ ∈ κ, (∀ x ∈ α₁, x ∈ m₁) ∧ (∀ x ∈ β₁, x ∈ m₁) ∧ (m₁ = α₁ ∨ m₁ = β₁) ∧
          ∃ m₂ ∈ κ, (∀ x ∈ α₂, x ∈ m₂) ∧ (∀ x ∈ β₂, x ∈ m₂) ∧ (m₂ = α₂ ∨ m₂ = β₂) ∧
            (m₁ ∈ m₂ ∨ (m₁ = m₂ ∧ (α₁ ∈ α₂ ∨ (α₁ = α₂ ∧ β₁ ∈ β₂))))) :=
    Delta0Pred.bex_const hTrans hκM (Delta0Pred.bex_const hTrans hκM
      (Delta0Pred.bex_const hTrans hκM (Delta0Pred.bex_const hTrans hκM
        ((Delta0Pred.isPair hTrans hNe 3 2 4).and
          ((Delta0Pred.isPair hTrans hNe 1 0 5).and
            (Delta0Pred.bex_const hTrans hκM
              ((Delta0Pred.ball hTrans 4 (Delta0Pred.mem hNe 0 1)).and
                ((Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 1)).and
                  (((Delta0Pred.eq hNe 0 4).or (Delta0Pred.eq hNe 0 3)).and
                    (Delta0Pred.bex_const hTrans hκM
                      ((Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 1)).and
                        ((Delta0Pred.ball hTrans 2 (Delta0Pred.mem hNe 0 1)).and
                          (((Delta0Pred.eq hNe 0 3).or (Delta0Pred.eq hNe 0 2)).and
                            ((Delta0Pred.mem hNe 1 0).or
                              ((Delta0Pred.eq hNe 1 0).and
                                ((Delta0Pred.mem hNe 5 3).or
                                  ((Delta0Pred.eq hNe 5 3).and
                                    (Delta0Pred.mem hNe 4 2))))))))))))))))))
  have hUnionEq : ∀ (α β m : ZFSet.{u}), α ∈ κ → β ∈ κ →
      (((∀ x ∈ α, x ∈ m) ∧ (∀ x ∈ β, x ∈ m) ∧ (m = α ∨ m = β)) ↔ m = α ∪ β) := by
    intro α β m hα hβ
    rcases ord_union_eq_left_or_right (hκOrd.mem hα) (hκOrd.mem hβ) with ⟨heq, hsub⟩ | ⟨heq, hsub⟩
    · rw [heq]; constructor
      · rintro ⟨ha, _, rfl | rfl⟩
        · rfl
        · exact ZFSet.ext fun z => ⟨fun hz => hsub hz, fun hz => ha z hz⟩
      · rintro rfl; exact ⟨fun _ h => h, fun _ h => hsub h, Or.inl rfl⟩
    · rw [heq]; constructor
      · rintro ⟨_, hb, rfl | rfl⟩
        · exact ZFSet.ext fun z => ⟨fun hz => hsub hz, fun hz => hb z hz⟩
        · rfl
      · rintro rfl; exact ⟨fun _ h => hsub h, fun _ h => h, Or.inr rfl⟩
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨α₁, hα₁, β₁, hβ₁, α₂, hα₂, β₂, hβ₂, hp0, hp1,
      m₁, _, ha1, hb1, hm1, m₂, _, ha2, hb2, hm2, hcmp⟩
    have hm1Eq : m₁ = α₁ ∪ β₁ := (hUnionEq α₁ β₁ m₁ hα₁ hβ₁).mp ⟨ha1, hb1, hm1⟩
    have hm2Eq : m₂ = α₂ ∪ β₂ := (hUnionEq α₂ β₂ m₂ hα₂ hβ₂).mp ⟨ha2, hb2, hm2⟩
    refine ⟨hp0 ▸ ZFSet.pair_mem_prod.mpr ⟨hα₁, hβ₁⟩,
      hp1 ▸ ZFSet.pair_mem_prod.mpr ⟨hα₂, hβ₂⟩,
      α₁, β₁, α₂, β₂, hp0, hp1, hm1Eq ▸ hm2Eq ▸ hcmp⟩
  · rintro ⟨hp0, hp1, α₁, β₁, α₂, β₂, h0, h1, hcmp⟩
    obtain ⟨hα₁, hβ₁⟩ := ZFSet.pair_mem_prod.mp (h0 ▸ hp0)
    obtain ⟨hα₂, hβ₂⟩ := ZFSet.pair_mem_prod.mp (h1 ▸ hp1)
    have hm1κ : α₁ ∪ β₁ ∈ κ := by
      rcases ord_union_eq_left_or_right (hκOrd.mem hα₁) (hκOrd.mem hβ₁) with ⟨heq, _⟩ | ⟨heq, _⟩
      · rw [heq]; exact hα₁
      · rw [heq]; exact hβ₁
    have hm2κ : α₂ ∪ β₂ ∈ κ := by
      rcases ord_union_eq_left_or_right (hκOrd.mem hα₂) (hκOrd.mem hβ₂) with ⟨heq, _⟩ | ⟨heq, _⟩
      · rw [heq]; exact hα₂
      · rw [heq]; exact hβ₂
    obtain ⟨ha1, hb1, hm1⟩ := (hUnionEq α₁ β₁ (α₁ ∪ β₁) hα₁ hβ₁).mpr rfl
    obtain ⟨ha2, hb2, hm2⟩ := (hUnionEq α₂ β₂ (α₂ ∪ β₂) hα₂ hβ₂).mpr rfl
    exact ⟨α₁, hα₁, β₁, hβ₁, α₂, hα₂, β₂, hβ₂, h0, h1,
      α₁ ∪ β₁, hm1κ, ha1, hb1, hm1, α₂ ∪ β₂, hm2κ, ha2, hb2, hm2, hcmp⟩

/-- Step function enumerating `κ × κ` in `godelLt`-order. -/
private def godelEnumStep (κ _ξ r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ p ∈ ZFSet.prod κ κ,
      (∀ η ∈ κ, ZFSet.pair η p ∉ r) ∧
      (∀ q ∈ ZFSet.prod κ κ, (∀ η ∈ κ, ZFSet.pair η q ∉ r) → ¬ godelLt q p) then
    h.choose
  else ∅

private theorem godelEnumStep_mem {κ ξ r : ZFSet.{u}} (hκM : κ ∈ M) :
    godelEnumStep κ ξ r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  dsimp only [godelEnumStep]
  split_ifs with h
  · exact hTrans (TransitiveModel.prod_mem hκM hκM) h.choose_spec.1
  · exact TransitiveModel.empty_mem M

private theorem definable3_godelEnumStep {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) :
    Definable3 M (fun ξ r y => y = godelEnumStep κ ξ r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hKK : ZFSet.prod κ κ ∈ M := TransitiveModel.prod_mem hκM hκM
  have hLt := delta0Pred_godelLt hκM hκOrd
  -- `NotInR (p, r)`: `∀ η ∈ κ, (η, p) ∉ r`
  have hNotIn : ∀ i j, Delta0Pred M (fun ρ => ∀ η ∈ κ, ZFSet.pair η (ρ i) ∉ ρ j) := fun i j =>
    Delta0Pred.ball_const hTrans hκM (Delta0Pred.pair_mem hTrans hNe 0 (i + 1) (j + 1)).not
  -- `IsMin (p, r)`: `p ∈ κ × κ ∧ NotInR(p, r) ∧ ∀ q ∈ κ × κ, NotInR(q, r) → ¬ godelLt q p`
  have hIsMin : Delta0Pred M (fun ρ =>
      ρ 0 ∈ ZFSet.prod κ κ ∧ (∀ η ∈ κ, ZFSet.pair η (ρ 0) ∉ ρ 1) ∧
      ∀ q ∈ ZFSet.prod κ κ, (∀ η ∈ κ, ZFSet.pair η q ∉ ρ 1) → ¬ godelLt q (ρ 0)) :=
    ((Delta0Pred.mem_const hKK 0).and
      ((hNotIn 0 1).and
        (Delta0Pred.ball_const hTrans hKK
          ((hNotIn 0 2).imp
            ((hLt.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not))))).of_iff fun ρ _ =>
      and_congr_right fun hp => and_congr_right fun _ =>
        forall_congr' fun q => imp_congr_right fun hq => imp_congr_right fun _ =>
          not_congr ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨hq, hp, h⟩⟩
  -- `ρ 0 = ξ, ρ 1 = r, ρ 2 = y`:
  have hC1 : Delta0Pred M (fun ρ =>
      ρ 2 ∈ ZFSet.prod κ κ ∧ (∀ η ∈ κ, ZFSet.pair η (ρ 2) ∉ ρ 1) ∧
      ∀ q ∈ ZFSet.prod κ κ, (∀ η ∈ κ, ZFSet.pair η q ∉ ρ 1) → ¬ godelLt q (ρ 2)) :=
    hIsMin.reindex (fun | 0 => 2 | 1 => 1 | n => n)
  have hC2 : Delta0Pred M (fun ρ =>
      (∀ p ∈ ZFSet.prod κ κ, ¬ ((∀ η ∈ κ, ZFSet.pair η p ∉ ρ 1) ∧
        ∀ q ∈ ZFSet.prod κ κ, (∀ η ∈ κ, ZFSet.pair η q ∉ ρ 1) → ¬ godelLt q p)) ∧ ρ 2 = ∅) :=
    ((Delta0Pred.ball_const hTrans hKK
      ((hIsMin.reindex (fun | 0 => 0 | 1 => 2 | n => n)).not)).and
      (Delta0Pred.isEmpty hTrans hNe 2)).of_iff fun ρ _ =>
      and_congr_left fun _ => forall_congr' fun p => imp_congr_right fun hp =>
        not_congr ⟨fun ⟨_, h⟩ => h, fun h => ⟨hp, h⟩⟩
  refine (hC1.or hC2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [godelEnumStep]
  split_ifs with h
  · obtain ⟨hp₀, hnot₀, hmin₀⟩ := h.choose_spec
    constructor
    · rintro (⟨hp2, hnot2, hmin2⟩ | ⟨hno, _⟩)
      · obtain ⟨α₁, hα₁, β₁, hβ₁, heq1⟩ := ZFSet.mem_prod.mp hp2
        obtain ⟨α₂, hα₂, β₂, hβ₂, heq2⟩ := ZFSet.mem_prod.mp hp₀
        have hp2' : ZFSet.pair α₁ β₁ ∈ ZFSet.prod κ κ := heq1 ▸ hp2
        have hp₀' : ZFSet.pair α₂ β₂ ∈ ZFSet.prod κ κ := heq2 ▸ hp₀
        rcases godelLt_trichotomous hκOrd hα₁ hβ₁ hα₂ hβ₂ with hlt | heq | hgt
        · exact (hmin₀ (ρ 2) hp2 hnot2 (heq1 ▸ heq2 ▸ hlt)).elim
        · exact heq1.trans (heq.trans heq2.symm)
        · exact (hmin2 h.choose hp₀ hnot₀ (heq1 ▸ heq2 ▸ hgt)).elim
      · exact (hno _ hp₀ ⟨hnot₀, hmin₀⟩).elim
    · intro heq; rw [heq]; exact Or.inl ⟨hp₀, hnot₀, hmin₀⟩
  · constructor
    · rintro (⟨hp2, hnot2, hmin2⟩ | ⟨_, heq⟩)
      · exact (h ⟨ρ 2, hp2, hnot2, hmin2⟩).elim
      · exact heq
    · intro heq; right
      exact ⟨fun p hp ⟨hnot, hmin⟩ => h ⟨p, hp, hnot, hmin⟩, heq⟩

private theorem godelEnumStep_spec {κ ξ r : ZFSet.{u}}
    (hex : ∃ p ∈ ZFSet.prod κ κ, (∀ η ∈ κ, ZFSet.pair η p ∉ r) ∧
      ∀ q ∈ ZFSet.prod κ κ, (∀ η ∈ κ, ZFSet.pair η q ∉ r) → ¬ godelLt q p) :
    let p := godelEnumStep κ ξ r
    p ∈ ZFSet.prod κ κ ∧ (∀ η ∈ κ, ZFSet.pair η p ∉ r) ∧
      ∀ q ∈ ZFSet.prod κ κ, (∀ η ∈ κ, ZFSet.pair η q ∉ r) → ¬ godelLt q p := by
  dsimp only [godelEnumStep]; split_ifs; exact hex.choose_spec

/-- Cartesian product of two injections in `M`: `a ↪ c` and `b ↪ d` give `a × b ↪ c × d`. -/
theorem hasInjectionIn_prod_map {a b c d : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hd : d ∈ M)
    (hac : HasInjectionIn M a c) (hbd : HasInjectionIn M b d) :
    HasInjectionIn M (ZFSet.prod a b) (ZFSet.prod c d) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨e₁, he₁M, he₁Inj⟩ := hac
  obtain ⟨e₂, he₂M, he₂Inj⟩ := hbd
  have hAB := TransitiveModel.prod_mem ha hb
  have hCD := TransitiveModel.prod_mem hc hd
  let f := ZFSet.sep (fun pr => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ c, ∃ v ∈ d,
      ZFSet.pair x u ∈ e₁ ∧ ZFSet.pair y v ∈ e₂ ∧
      pr = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v))
    (ZFSet.prod (ZFSet.prod a b) (ZFSet.prod c d))
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun pr => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ c, ∃ v ∈ d,
        ZFSet.pair x u ∈ e₁ ∧ ZFSet.pair y v ∈ e₂ ∧
        ∃ xy ∈ ZFSet.prod a b, xy = ZFSet.pair x y ∧
          ∃ uv ∈ ZFSet.prod c d, uv = ZFSet.pair u v ∧ pr = ZFSet.pair xy uv) :=
      (Delta0Pred.bex_const hTrans ha (Delta0Pred.bex_const hTrans hb
        (Delta0Pred.bex_const hTrans hc (Delta0Pred.bex_const hTrans hd
          ((Delta0Pred.pair_mem_const hTrans hNe he₁M 3 1).and
            ((Delta0Pred.pair_mem_const hTrans hNe he₂M 2 0).and
              (Delta0Pred.bex_const hTrans hAB
                ((Delta0Pred.isPair hTrans hNe 4 3 0).and
                  (Delta0Pred.bex_const hTrans hCD
                    ((Delta0Pred.isPair hTrans hNe 3 2 0).and
                      (Delta0Pred.isPair hTrans hNe 1 0 6))))))))))).toDefinable
    have hP' : Definable1 M (fun pr => ∃ x ∈ a, ∃ y ∈ b, ∃ u ∈ c, ∃ v ∈ d,
        ZFSet.pair x u ∈ e₁ ∧ ZFSet.pair y v ∈ e₂ ∧
        pr = ZFSet.pair (ZFSet.pair x y) (ZFSet.pair u v)) :=
      hP.of_iff fun _ _ => exists_congr fun x => and_congr_right fun hx =>
        exists_congr fun y => and_congr_right fun hy =>
          exists_congr fun u => and_congr_right fun hu =>
            exists_congr fun v => and_congr_right fun hv =>
              and_congr_right fun _ => and_congr_right fun _ =>
                ⟨fun ⟨xy, _, hxy, uv, _, huv, hp⟩ => hxy ▸ huv ▸ hp,
                 fun hp => ⟨ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl,
                   ZFSet.pair u v, ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩, rfl, hp⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hAB hCD)
  refine ⟨f, hfM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h1 h2 => ?_⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨u, hxu, huu⟩ := he₁Inj.1.2 x hx
    obtain ⟨v, hyv, huv⟩ := he₂Inj.1.2 y hy
    have hu := (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hxu)).2
    have hv := (ZFSet.pair_mem_prod.mp (he₂Inj.1.1 hyv)).2
    refine ⟨ZFSet.pair u v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hz, ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩⟩, x, hx, y, hy, u, hu, v, hv, hxu, hyv, rfl⟩,
      fun w hw => ?_⟩
    obtain ⟨_, x', _, y', _, u', _, v', _, hxu', hyv', hp⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    rw [hp2, huu u' hxu', huv v' hyv']
  · obtain ⟨_, x1, hx1, y1, hy1, u1, hu1, v1, hv1, hxu1, hyv1, hp1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, x2, hx2, y2, hy2, u2, hu2, v2, hv2, hxu2, hyv2, hp2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, hw1⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, hw2⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hw1.symm.trans hw2)
    rw [he₁Inj.2 x1 hx1 x2 hx2 u1 hu1 hxu1 hxu2,
      he₂Inj.2 y1 hy1 y2 hy2 v1 hv1 hyv1 hyv2]

/-- A proper initial segment `wfRecGraph (godelEnumStep κ) ξ` (`ξ ∈ κ`) cannot exhaust `κ × κ`. -/
private theorem godel_exists_avail {κ ξ G : ZFSet.{u}} (hκM : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hκInf : ZFSet.omega ⊆ κ) (hξ : ξ ∈ κ)
    (hGM_mem : G ∈ M) (hGFn : IsFunction G) (hGeq : G = wfRecGraph (godelEnumStep κ) κ) :
    ∃ p ∈ ZFSet.prod κ κ, ∀ η ∈ κ, ZFSet.pair η p ∉ wfRecGraph (godelEnumStep κ) ξ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hκOrd := hκCard.1
  by_contra hAll
  push Not at hAll
  have hξM : ξ ∈ M := hTrans hκM hξ
  let Gξ := restrict G ξ
  have hGξM : Gξ ∈ M := restrict_mem hGM_mem hξM
  have hexHit : ∀ α ∈ κ, ∃ η ∈ ξ, ZFSet.pair η (ZFSet.pair α ∅) ∈ Gξ := by
    intro α hα
    have h0κ : (∅ : ZFSet.{u}) ∈ κ := hκInf ZFSet.omega_zero
    obtain ⟨η, _, hmem⟩ := hAll (ZFSet.pair α ∅) (ZFSet.pair_mem_prod.mpr ⟨hα, h0κ⟩)
    obtain ⟨η', hη'ξ, hp⟩ := mem_wfRecGraph.mp hmem
    obtain ⟨rfl, hv⟩ := ZFSet.pair_inj.mp hp
    have hηκ := hκOrd.isTransitive.mem_trans hη'ξ hξ
    exact ⟨η, hη'ξ, mem_restrict.mpr
      ⟨hGeq ▸ mem_wfRecGraph.mpr ⟨η, hηκ, hv ▸ rfl⟩, η, hη'ξ, ZFSet.pair α ∅, rfl⟩⟩
  let inj := ZFSet.sep (fun pr => ∃ α ∈ κ, ∃ η ∈ ξ, pr = ZFSet.pair α η ∧
      ZFSet.pair η (ZFSet.pair α ∅) ∈ Gξ ∧
      ∀ ζ ∈ η, ZFSet.pair ζ (ZFSet.pair α ∅) ∉ Gξ) (ZFSet.prod κ ξ)
  have hinjM : inj ∈ M := by
    have hKK := TransitiveModel.prod_mem hκM hκM
    have hP : Definable1 M (fun pr => ∃ α ∈ κ, ∃ η ∈ ξ, pr = ZFSet.pair α η ∧
        ∃ a0 ∈ ZFSet.prod κ κ, (∃ z ∈ κ, z = ∅ ∧ a0 = ZFSet.pair α z) ∧
          ZFSet.pair η a0 ∈ Gξ ∧ ∀ ζ ∈ η, ZFSet.pair ζ a0 ∉ Gξ) :=
      (Delta0Pred.bex_const hTrans hκM (Delta0Pred.bex_const hTrans hξM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.bex_const hTrans hKK
            ((Delta0Pred.bex_const hTrans hκM
              ((Delta0Pred.isEmpty hTrans hNe 0).and
                (Delta0Pred.isPair hTrans hNe 3 0 1))).and
              ((Delta0Pred.pair_mem_const hTrans hNe hGξM 1 0).and
                (Delta0Pred.ball hTrans 1
                  (Delta0Pred.pair_mem_const hTrans hNe hGξM 0 1).not))))))).toDefinable
    have h0κ : (∅ : ZFSet.{u}) ∈ κ := hκInf ZFSet.omega_zero
    have hP' : Definable1 M (fun pr => ∃ α ∈ κ, ∃ η ∈ ξ, pr = ZFSet.pair α η ∧
        ZFSet.pair η (ZFSet.pair α ∅) ∈ Gξ ∧
        ∀ ζ ∈ η, ZFSet.pair ζ (ZFSet.pair α ∅) ∉ Gξ) :=
      hP.of_iff fun _ _ => exists_congr fun α => and_congr_right fun hα =>
        exists_congr fun η => and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨a0, _, ⟨z, _, hz, ha0⟩, hm, hmin⟩ => by
            rw [hz] at ha0; rw [ha0] at hm hmin; exact ⟨hm, hmin⟩,
           fun ⟨hm, hmin⟩ => ⟨ZFSet.pair α ∅, ZFSet.pair_mem_prod.mpr ⟨hα, h0κ⟩,
             ⟨∅, h0κ, rfl, rfl⟩, hm, hmin⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hκM hξM)
  apply hκCard.2 ξ hξ
  refine ⟨inj, hinjM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun α₁ _ α₂ _ η _ h1 h2 => ?_⟩
  · let R : Set Ordinal.{u} :=
      { d | ∃ η ∈ ξ, ZFSet.pair η (ZFSet.pair α ∅) ∈ Gξ ∧ d = η.rank }
    have hRne : R.Nonempty := let ⟨η, hη, hm⟩ := hexHit α hα; ⟨η.rank, η, hη, hm, rfl⟩
    obtain ⟨η₀, hη₀, hm₀, hη₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hmin₀ : ∀ ζ ∈ η₀, ZFSet.pair ζ (ZFSet.pair α ∅) ∉ Gξ := fun ζ hζ hm =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
        ⟨ζ, (hκOrd.mem hξ).isTransitive.mem_trans hζ hη₀, hm, rfl⟩
        (hη₀r ▸ ZFSet.rank_lt_of_mem hζ)
    refine ⟨η₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hη₀⟩,
        α, hα, η₀, hη₀, rfl, hm₀, hmin₀⟩, fun η hη => ?_⟩
    obtain ⟨_, α', _, η', hη', hp, hm', hmin'⟩ := ZFSet.mem_sep.mp hη
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous ((hκOrd.mem hξ).mem hη')
        ((hκOrd.mem hξ).mem hη₀) with hlt | heq | hgt
    · exact (hmin₀ η hlt hm').elim
    · exact heq
    · exact (hmin' η₀ hgt hm₀).elim
  · obtain ⟨_, _, _, _, _, hp1, hm1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, hm2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have heq := hGFn.2 η (ZFSet.pair α₁ ∅) (ZFSet.pair α₂ ∅)
      (mem_restrict.mp hm1).1 (mem_restrict.mp hm2).1
    exact (ZFSet.pair_inj.mp heq).1

/-- **Hessenberg's theorem inside `M`**: for every infinite cardinal `κ` in `M`, there is an
injection `κ × κ ↪ κ` in `M`. -/
theorem hasInjectionIn_card_prod_self {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hκInf : ZFSet.omega ⊆ κ) :
    HasInjectionIn M (ZFSet.prod κ κ) κ := by
  have hAcc : ∀ γ : Ordinal.{u}, ∀ κ ∈ M, κ.rank = γ →
      IsCardinalIn M κ → ZFSet.omega ⊆ κ → HasInjectionIn M (ZFSet.prod κ κ) κ := by
    intro γ
    refine WellFounded.induction
      (C := fun γ => ∀ κ ∈ M, κ.rank = γ → IsCardinalIn M κ → ZFSet.omega ⊆ κ →
        HasInjectionIn M (ZFSet.prod κ κ) κ)
      (wellFounded_lt (α := Ordinal.{u})) γ fun γ ih κ hκM hκr hκCard hκInf => ?_
    have hTrans := TransitiveModel.trans (M := M)
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hκOrd := hκCard.1
    by_cases hκW : κ = ZFSet.omega
    · exact hκW ▸ hasInjectionIn_omega_prod_omega
    · have hWmemκ : ZFSet.omega ∈ κ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hκOrd with h | heq | h
        · exact h
        · exact (hκW heq.symm).elim
        · exact (ZFSet.mem_irrefl _ (hκInf h)).elim
      have hκLim : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn hκM hκCard hκInf
      -- By IH, for every `δ ∈ κ`, `¬ HasInjectionIn M κ (δ × δ)`!
      have hSmall : ∀ δ ∈ κ, ¬ HasInjectionIn M κ (ZFSet.prod δ δ) := by
        intro δ hδ hκdd
        have hδM : δ ∈ M := hTrans hκM hδ
        have hδOrd := hκOrd.mem hδ
        by_cases hδW : ZFSet.omega ⊆ δ
        · -- Let `μ` be the least ordinal `≤ δ` with `HasInjectionIn M δ μ` (a cardinal in `κ`!).
          let S : Set Ordinal.{u} :=
            { ξ | ∃ μ ∈ insert δ δ, ZFSet.IsOrdinal μ ∧ HasInjectionIn M δ μ ∧ ξ = μ.rank }
          have hSne : S.Nonempty := ⟨δ.rank, δ, ZFSet.mem_insert _ _, hδOrd,
            hasInjectionIn_refl hδM, rfl⟩
          obtain ⟨μ, hμins, hμOrd, hδμ, hμr⟩ :=
            WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
          have hμκ : μ ∈ κ := by
            rcases ZFSet.mem_insert_iff.mp hμins with rfl | hlt
            · exact hδ
            · exact hκOrd.isTransitive.mem_trans hlt hδ
          have hμM : μ ∈ M := hTrans hκM hμκ
          have hμCard : IsCardinalIn M μ := by
            refine ⟨hμOrd, fun β hβ hμβ => ?_⟩
            have hβins : β ∈ insert δ δ := by
              rcases ZFSet.mem_insert_iff.mp hμins with rfl | hlt
              · exact ZFSet.mem_insert_of_mem _ hβ
              · exact ZFSet.mem_insert_of_mem _ (hδOrd.isTransitive.mem_trans hβ hlt)
            have hδβ := hasInjectionIn_trans hδM hμM (hTrans hμM hβ) hδμ hμβ
            exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨β, hβins, hμOrd.mem hβ, hδβ, rfl⟩ (hμr ▸ ZFSet.rank_lt_of_mem hβ)
          have hμInf : ZFSet.omega ⊆ μ := fun n hn => by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn) hμOrd with h | rfl | h
            · exact h
            · exact ((isCardinalIn_alephNatIn (M := M) 0).2 n hn
                (hasInjectionIn_trans hW hδM hμM (hasInjectionIn_of_subset hW hδW) hδμ)).elim
            · exact ((isCardinalIn_alephNatIn (M := M) 0).2 μ
                (isOrdinal_omega.isTransitive.mem_trans h hn)
                (hasInjectionIn_trans hW hδM hμM (hasInjectionIn_of_subset hW hδW) hδμ)).elim
          have hμμ := ih μ.rank (hκr ▸ ZFSet.rank_lt_of_mem hμκ) μ hμM rfl hμCard hμInf
          have hddμμ := hasInjectionIn_prod_map hδM hδM hμM hμM hδμ hδμ
          have hκμ := hasInjectionIn_trans hκM (TransitiveModel.prod_mem hδM hδM) hμM hκdd
            (hasInjectionIn_trans (TransitiveModel.prod_mem hδM hδM)
              (TransitiveModel.prod_mem hμM hμM) hμM hddμμ hμμ)
          exact hκCard.2 μ hμκ hκμ
        · -- `δ ∈ ω`, so `δ × δ ⊆ ω × ω ↪ ω`, giving `κ ↪ ω`, contradicting `ω ∈ κ`!
          have hδsubW : δ ⊆ ZFSet.omega := by
            rcases ZFSet.IsOrdinal.mem_trichotomous hδOrd isOrdinal_omega with h | rfl | h
            · exact isOrdinal_omega.isTransitive _ h
            · exact (hδW fun _ hx => hx).elim
            · exact (hδW (hδOrd.isTransitive _ h)).elim
          have hsub : ZFSet.prod δ δ ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz =>
            let ⟨_, ha, _, hb, he⟩ := ZFSet.mem_prod.mp hz
            he ▸ ZFSet.pair_mem_prod.mpr ⟨hδsubW ha, hδsubW hb⟩
          exact hκCard.2 ZFSet.omega hWmemκ
            (hasInjectionIn_trans hκM (TransitiveModel.prod_mem hδM hδM) hW hκdd
              (hasInjectionIn_trans (TransitiveModel.prod_mem hδM hδM)
                (TransitiveModel.prod_mem hW hW) hW
                (hasInjectionIn_of_subset (TransitiveModel.prod_mem hδM hδM) hsub)
                hasInjectionIn_omega_prod_omega))
      -- Now run `wfRecGraph (godelEnumStep κ) κ`!
      let step := godelEnumStep κ
      let G := wfRecGraph step κ
      have hGM : ∀ ξ ∈ M, ∀ r ∈ M, step ξ r ∈ M := fun _ _ _ _ => godelEnumStep_mem hκM
      have hGM_mem : G ∈ M := by
        obtain ⟨f, hfM, haf, hdom⟩ :=
          exists_wfRecApprox_mem hGM (definable3_godelEnumStep hκM hκOrd) hκM
        have heq : G = restrict f κ := by
          ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
          constructor
          · rintro ⟨ξ, hξ, rfl⟩
            have hξd := haf.2.1.mem_trans hξ hdom
            exact ⟨haf.apply_eq hξd ▸ pair_apply_mem haf.1 hξd, ξ, hξ, wfRec step ξ, rfl⟩
          · rintro ⟨hzf, ξ, hξ, w, rfl⟩
            have hξd := haf.2.1.mem_trans hξ hdom
            exact ⟨ξ, hξ, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hξd)) ▸ rfl⟩
        rw [heq]; exact restrict_mem hfM hκM
      have hGFn : IsFunction G := by
        refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
        · obtain ⟨ξ, _, rfl⟩ := mem_wfRecGraph.mp hz; exact ⟨ξ, _, rfl⟩
        · obtain ⟨ξ₁, _, h1⟩ := mem_wfRecGraph.mp h1
          obtain ⟨ξ₂, _, h2⟩ := mem_wfRecGraph.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
          rfl
      -- At every `ξ ∈ κ`, `wfRecGraph step ξ` cannot cover all of `κ × κ`.
      have hStepSpec : ∀ ξ ∈ κ, wfRec step ξ ∈ ZFSet.prod κ κ ∧
          (∀ η ∈ ξ, wfRec step η ≠ wfRec step ξ) ∧
          (∀ q ∈ ZFSet.prod κ κ, (∀ η ∈ ξ, wfRec step η ≠ q) → ¬ godelLt q (wfRec step ξ)) := by
        intro ξ hξ
        have hexAvail := godel_exists_avail hκM hκCard hκInf hξ hGM_mem hGFn rfl
        obtain ⟨p₀, hp₀, hnot₀, hmin₀⟩ := exists_godelLt_min hexAvail
        have hexMin : ∃ p ∈ ZFSet.prod κ κ,
            (∀ η ∈ κ, ZFSet.pair η p ∉ wfRecGraph step ξ) ∧
            (∀ q ∈ ZFSet.prod κ κ, (∀ η ∈ κ, ZFSet.pair η q ∉ wfRecGraph step ξ) →
              ¬ godelLt q p) := ⟨p₀, hp₀, hnot₀, hmin₀⟩
        obtain ⟨hp, hnot, hmin⟩ := godelEnumStep_spec (ξ := ξ) hexMin
        rw [wfRec_eq]
        change godelEnumStep κ ξ (wfRecGraph step ξ) ∈ ZFSet.prod κ κ ∧ _
        refine ⟨hp, fun η hη heq => hnot η (hκOrd.isTransitive.mem_trans hη hξ)
            (mem_wfRecGraph.mpr ⟨η, hη, heq ▸ rfl⟩),
          fun q hq hqnot => hmin q hq fun η _ hmem => ?_⟩
        obtain ⟨η', hη'ξ, hpair⟩ := mem_wfRecGraph.mp hmem
        obtain ⟨rfl, hv⟩ := ZFSet.pair_inj.mp hpair
        exact hqnot η hη'ξ hv.symm
      -- Now show `G` is surjective onto `κ × κ` (so `G⁻¹ : κ × κ ↪ κ` is our injection)!
      have hGSurj : ∀ p ∈ ZFSet.prod κ κ, ∃ ξ ∈ κ, ZFSet.pair ξ p ∈ G := by
        intro p hp
        by_contra hMiss
        push Not at hMiss
        obtain ⟨α, hα, β, hβ, rfl⟩ := ZFSet.mem_prod.mp hp
        have hmκ : α ∪ β ∈ κ := by
          rcases ord_union_eq_left_or_right (hκOrd.mem hα) (hκOrd.mem hβ) with ⟨heq, _⟩ | ⟨heq, _⟩
          · rw [heq]; exact hα
          · rw [heq]; exact hβ
        let δ := insert (α ∪ β) (α ∪ β)
        have hδκ : δ ∈ κ := hκLim.2.2 _ hmκ
        -- Every `ξ ∈ κ` has `wfRec step ξ ∈ δ × δ` (because `¬ godelLt (α, β) (wfRec step ξ)`!)
        apply hSmall δ hδκ
        refine ⟨G, hGM_mem, ⟨fun z hz => ?_, fun ξ hξ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ q _ h1 h2 => ?_⟩
        · obtain ⟨ξ, hξ, rfl⟩ := mem_wfRecGraph.mp hz
          have hsp := hStepSpec ξ hξ
          obtain ⟨a, ha, b, hb, hab⟩ := ZFSet.mem_prod.mp hsp.1
          have hnotgt : ¬ godelLt (ZFSet.pair α β) (ZFSet.pair a b) := by
            rw [← hab]
            exact hsp.2.2 _ hp fun η hη heq =>
              hMiss η (hκOrd.isTransitive.mem_trans hη hξ)
                (mem_wfRecGraph.mpr ⟨η, hκOrd.isTransitive.mem_trans hη hξ, heq ▸ rfl⟩)
          have hle : a ∪ b ∈ δ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_union (hκOrd.mem ha) (hκOrd.mem hb))
                (isOrdinal_union (hκOrd.mem hα) (hκOrd.mem hβ)) with hlt | heq | hgt
            · exact ZFSet.mem_insert_of_mem _ hlt
            · rw [heq]; exact ZFSet.mem_insert _ _
            · exact (hnotgt ⟨α, β, a, b, rfl, rfl, Or.inl hgt⟩).elim
          have haδ : a ∈ δ := by
            rcases ord_union_eq_left_or_right (hκOrd.mem ha) (hκOrd.mem hb) with ⟨h, _⟩ | ⟨h, hs⟩
            · rwa [h] at hle
            · rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem ha) (hκOrd.mem hb) with
                hl | rfl | hg
              · rw [h] at hle; exact (hκOrd.mem hδκ).isTransitive.mem_trans hl hle
              · rwa [h] at hle
              · exact (ZFSet.mem_irrefl _ (hs hg)).elim
          have hbδ : b ∈ δ := by
            rcases ord_union_eq_left_or_right (hκOrd.mem ha) (hκOrd.mem hb) with ⟨h, hs⟩ | ⟨h, _⟩
            · rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hb) (hκOrd.mem ha) with
                hl | rfl | hg
              · rw [h] at hle; exact (hκOrd.mem hδκ).isTransitive.mem_trans hl hle
              · rwa [h] at hle
              · exact (ZFSet.mem_irrefl _ (hs hg)).elim
            · rwa [h] at hle
          exact ZFSet.pair_mem_prod.mpr ⟨hξ, hab ▸ ZFSet.pair_mem_prod.mpr ⟨haδ, hbδ⟩⟩
        · refine ⟨wfRec step ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩,
            fun y hy => hGFn.2 ξ y (wfRec step ξ) hy (mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩)⟩
        · obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2
          obtain ⟨rfl, hv1⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, hv2⟩ := ZFSet.pair_inj.mp hp2
          rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hξ₁) (hκOrd.mem hξ₂) with
            hlt | heq | hgt
          · exact ((hStepSpec ξ₂ hξ₂).2.1 ξ₁ hlt (hv1.symm.trans hv2)).elim
          · exact heq
          · exact ((hStepSpec ξ₁ hξ₁).2.1 ξ₂ hgt (hv2.symm.trans hv1)).elim
      -- `G` is a surjection `κ ↠ κ × κ`, so `κ × κ ↪ κ` via `hasInjectionIn_of_hasSurjectionIn`.
      exact hasInjectionIn_of_hasSurjectionIn (TransitiveModel.prod_mem hκM hκM) hκM
        ⟨G, hGM_mem, ⟨fun z hz => by
          obtain ⟨ξ, hξ, rfl⟩ := mem_wfRecGraph.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hξ, (hStepSpec ξ hξ).1⟩,
          fun ξ hξ => ⟨wfRec step ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩,
            fun y hy => hGFn.2 ξ y (wfRec step ξ) hy (mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩)⟩⟩,
         hGSurj⟩
  exact hAcc κ.rank κ hκM rfl hκCard hκInf

/-! ### Coding Countable Binary Sequences under `CH` -/

/-- The restriction of a binary sequence `t` to an ordinal `β`. -/
def restrictBin (t β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t

/-- The set of all binary sequences `t : α → 2` (`α ∈ ω₁^M`) in `M`. -/
def binSeqsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t)
    (TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)))

private theorem delta0Pred_isFunc {c : ZFSet.{u}} (hcM : c ∈ M) :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ 0) c (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hMain : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 1, ∃ x ∈ ρ 0, ∃ y ∈ c, z = ZFSet.pair x y) ∧
      (∀ x ∈ ρ 0, ∃ y ∈ c, ZFSet.pair x y ∈ ρ 1 ∧ ∀ y' ∈ c, ZFSet.pair x y' ∈ ρ 1 → y' = y)) :=
    (Delta0Pred.ball hTrans 1 (Delta0Pred.bex hTrans 1 (Delta0Pred.bex_const hTrans hcM
      (Delta0Pred.isPair hTrans hNe 1 0 2)))).and
    (Delta0Pred.ball hTrans 0 (Delta0Pred.bex_const hTrans hcM
      ((Delta0Pred.pair_mem hTrans hNe 1 0 3).and
        (Delta0Pred.ball_const hTrans hcM
          ((Delta0Pred.pair_mem hTrans hNe 2 0 4).imp (Delta0Pred.eq hNe 0 1))))))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := hsub z hz; exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨y, _, hxy, huniq⟩ := htot x hx
      refine ⟨y, hxy, fun y' hxy' => ?_⟩
      obtain ⟨x', _, y'', hy'', hp⟩ := hsub _ hxy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact huniq y' hy'' hxy'
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz); exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨y, hxy, huniq⟩ := htot x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hsub hxy)).2, hxy, fun y' _ hxy' => huniq y' hxy'⟩

theorem binSeqsIn_mem : binSeqsIn M ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hP : Definable1 M (fun t => ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t) :=
    (Delta0Pred.bex_const hTrans aleph1In_mem (delta0Pred_isFunc h2M)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem aleph1In_mem h2M))

/-- A uniform family in `M` assigning to each `α ∈ ω₁^M` an injection `e_α : α ↪ ω`. -/
private theorem exists_countable_enum_family :
    ∃ E ∈ M, IsFunction E ∧ dom E = aleph1In M ∧
      (∀ α ∈ aleph1In M, apply E α ∈ M ∧ IsInjection α ZFSet.omega (apply E α)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let U := TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hUM : U ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem aleph1In_mem hW)
  obtain ⟨γ, hγM, hγOrd, u, huM, huFunc, huSurj⟩ := TransitiveModel.choice hUM
  have huFn := isFunction_of_isFunc huFunc
  have huDom := dom_eq_of_isFunc huFunc
  have hIsInj : Delta0Pred M (fun ρ => IsInjection (ρ 0) ZFSet.omega (ρ 1)) :=
    ((delta0Pred_isFunc hW).and
      (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 1 (Delta0Pred.ball_const hTrans hW
        ((Delta0Pred.pair_mem hTrans hNe 2 0 4).imp
          ((Delta0Pred.pair_mem hTrans hNe 1 0 4).imp (Delta0Pred.eq hNe 2 1))))))).of_iff
      fun _ _ => Iff.rfl
  let chooseE : ZFSet.{u} → ZFSet.{u} := fun α =>
    open Classical in
    if h : ∃ ξ ∈ γ, IsInjection α ZFSet.omega (apply u ξ) then
      let R : Set Ordinal.{u} := { d | ∃ ξ ∈ γ, IsInjection α ZFSet.omega (apply u ξ) ∧ d = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hi⟩ := h; ⟨ξ.rank, ξ, hξ, hi, rfl⟩
      apply u (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    else ∅
  have hChooseEMem : ∀ α ∈ aleph1In M, chooseE α ∈ M := fun α _ => by
    dsimp only [chooseE]; split_ifs with h
    · let R : Set Ordinal.{u} := { d | ∃ ξ ∈ γ, IsInjection α ZFSet.omega (apply u ξ) ∧ d = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hi⟩ := h; ⟨ξ.rank, ξ, hξ, hi, rfl⟩
      obtain ⟨ξ₀, hξ₀, _, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
        rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
      change apply u (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet ∈ M
      rw [hEq]; exact hTrans hUM (apply_mem_codomain huFunc hξ₀)
    · exact TransitiveModel.empty_mem M
  have hChooseEDef : Definable2 M (fun α e => e = chooseE α) := by
    have hAt : Delta0Pred M (fun ρ => ∃ f ∈ U, ZFSet.pair (ρ 0) f ∈ u ∧
        IsInjection (ρ 1) ZFSet.omega f) :=
      Delta0Pred.bex_const hTrans hUM
        ((Delta0Pred.pair_mem_const hTrans hNe huM 1 0).and
          (hIsInj.reindex (fun | 0 => 2 | 1 => 0 | n => n)))
    have hC1 : Delta0Pred M (fun ρ =>
        ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 1) ∈ u ∧ IsInjection (ρ 0) ZFSet.omega (ρ 1) ∧
          ∀ η ∈ ξ, ¬ (∃ f ∈ U, ZFSet.pair η f ∈ u ∧ IsInjection (ρ 0) ZFSet.omega f)) :=
      Delta0Pred.bex_const hTrans hγM
        ((Delta0Pred.pair_mem_const hTrans hNe huM 0 2).and
          ((hIsInj.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (Delta0Pred.ball hTrans 0 (hAt.reindex (fun | 0 => 0 | 1 => 2 | n => n)).not)))
    have hC2 : Delta0Pred M (fun ρ =>
        (∀ ξ ∈ γ, ¬ (∃ f ∈ U, ZFSet.pair ξ f ∈ u ∧ IsInjection (ρ 0) ZFSet.omega f)) ∧ ρ 1 = ∅) :=
      (Delta0Pred.ball_const hTrans hγM (hAt.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not).and
        (Delta0Pred.isEmpty hTrans hNe 1)
    refine (hC1.or hC2).toDefinable.of_iff fun ρ _ => ?_
    have hAtIff : ∀ ξ ∈ γ, (∃ f ∈ U, ZFSet.pair ξ f ∈ u ∧ IsInjection (ρ 0) ZFSet.omega f) ↔
        IsInjection (ρ 0) ZFSet.omega (apply u ξ) := fun ξ hξ =>
      ⟨fun ⟨f, _, hξf, hi⟩ => (apply_eq_of_mem huFn hξf) ▸ hi,
       fun hi => ⟨apply u ξ, apply_mem_codomain huFunc hξ,
         pair_apply_mem huFn (huDom.symm ▸ hξ), hi⟩⟩
    dsimp only [chooseE]; split_ifs with h
    · let R : Set Ordinal.{u} :=
        { d | ∃ ξ ∈ γ, IsInjection (ρ 0) ZFSet.omega (apply u ξ) ∧ d = ξ.rank }
      have hRne : R.Nonempty := let ⟨ξ, hξ, hi⟩ := h; ⟨ξ.rank, ξ, hξ, hi, rfl⟩
      obtain ⟨ξ₀, hξ₀, hi₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
        rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
      change _ ↔ ρ 1 = apply u (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
      rw [hEq]
      constructor
      · rintro (⟨ξ, hξ, hξf, hif, hmin⟩ | ⟨hno, _⟩)
        · have hfeq : ρ 1 = apply u ξ := (apply_eq_of_mem huFn hξf).symm
          have hξeq : ξ = ξ₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ) (hγOrd.mem hξ₀) with
              hlt | heq | hgt
            · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
                ⟨ξ, hξ, hfeq ▸ hif, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
            · exact heq
            · exact (hmin ξ₀ hgt ((hAtIff ξ₀ hξ₀).mpr hi₀)).elim
          rwa [hξeq] at hfeq
        · exact (hno ξ₀ hξ₀ ((hAtIff ξ₀ hξ₀).mpr hi₀)).elim
      · intro heq; rw [heq]; left
        refine ⟨ξ₀, hξ₀, pair_apply_mem huFn (huDom.symm ▸ hξ₀), hi₀, fun η hη hηi => ?_⟩
        have hηγ := hγOrd.isTransitive.mem_trans hη hξ₀
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
          ⟨η, hηγ, (hAtIff η hηγ).mp hηi, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    · constructor
      · rintro (⟨ξ, hξ, hξf, hif, _⟩ | ⟨_, heq⟩)
        · exact (h ⟨ξ, hξ, (apply_eq_of_mem huFn hξf) ▸ hif⟩).elim
        · exact heq
      · intro heq; right
        exact ⟨fun ξ hξ hξi => h ⟨ξ, hξ, (hAtIff ξ hξ).mp hξi⟩, heq⟩
  obtain ⟨E, hEM, hEFn, hEdom, hEapp⟩ := mkFuncIn_mem aleph1In_mem hChooseEMem hChooseEDef
  refine ⟨E, hEM, hEFn, hEdom, fun α hα => ⟨hEapp α hα ▸ hChooseEMem α hα, ?_⟩⟩
  rw [hEapp α hα]
  obtain ⟨f, hfM, hfInj⟩ := isCountableIn_of_mem_aleph1In (M := M) hα
  have hfU : f ∈ U :=
    (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem hW)).mpr
      ⟨hfM, fun z hz => by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans ha hα, hb⟩⟩
  obtain ⟨ξ, hξ, hξf⟩ := huSurj f hfU
  have hex : ∃ ξ' ∈ γ, IsInjection α ZFSet.omega (apply u ξ') :=
    ⟨ξ, hξ, (apply_eq_of_mem huFn hξf).symm ▸ hfInj⟩
  dsimp only [chooseE]; split_ifs
  let R : Set Ordinal.{u} :=
    { d | ∃ ξ' ∈ γ, IsInjection α ZFSet.omega (apply u ξ') ∧ d = ξ'.rank }
  have hRne : R.Nonempty := let ⟨ξ', hξ', hi⟩ := hex; ⟨ξ'.rank, ξ', hξ', hi, rfl⟩
  obtain ⟨ξ₀, hξ₀, hi₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
  have hEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
    rw [hξ₀r, (hγOrd.mem hξ₀).toZFSet_rank_eq]
  change IsInjection α ZFSet.omega
    (apply u (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet)
  rwa [hEq]

/-- Under `CH`, there is an injection `c : binSeqsIn M ↪ aleph1In M` in `M`. -/
theorem hasInjectionIn_binSeqsIn_aleph1 (hCH : CHIn M) :
    HasInjectionIn M (binSeqsIn M) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h1M : zfNat.{u} 1 ∈ M := hTrans hW (zfNat_mem_omega 1)
  let U := TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hUM : U ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem aleph1In_mem hW)
  obtain ⟨E, hEM, hEFn, hEdom, hEProp⟩ := exists_countable_enum_family (M := M)
  have hEInj : ∀ α ∈ aleph1In M, IsInjection α ZFSet.omega (apply E α) := fun α hα =>
    (hEProp α hα).2
  -- Code `t ∈ BinSeqs` as `(dom t, { n ∈ ω | ∃ β ∈ dom t, (β, 1) ∈ t ∧ (β, n) ∈ E(dom t) })`.
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have hCodeSetMem : ∀ t ∈ binSeqsIn M, ∀ α ∈ aleph1In M,
      ZFSet.sep (fun n => ∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧
        ZFSet.pair β n ∈ apply E α) ZFSet.omega ∈ M := fun t ht α hα1 => by
    have hP0 : Definable1 M (fun n => ∃ β ∈ α,
        (∃ b ∈ zfNat.{u} 2, b = zfNat.{u} 1 ∧ ZFSet.pair β b ∈ t) ∧
        ZFSet.pair β n ∈ apply E α) :=
      (Delta0Pred.bex_const hTrans (hTrans aleph1In_mem hα1)
        ((Delta0Pred.bex_const hTrans h2M
          ((Delta0Pred.eq_const h1M 0).and
            (Delta0Pred.pair_mem_const hTrans hNe (hTrans binSeqsIn_mem ht) 1 0))).and
          (Delta0Pred.pair_mem_const hTrans hNe (hEProp α hα1).1 0 1))).toDefinable
    exact TransitiveModel.sep_mem_of_definable
      (hP0.of_iff fun _ _ => exists_congr fun β => and_congr_right fun _ =>
        and_congr_left fun _ => ⟨fun ⟨b, _, hb, hm⟩ => hb ▸ hm, fun hm => ⟨zfNat 1, h12, rfl, hm⟩⟩)
      hW
  have hCodeInj : HasInjectionIn M (binSeqsIn M)
      (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)) := by
    let G := ZFSet.sep (fun pr => ∃ t ∈ binSeqsIn M, ∃ α ∈ aleph1In M,
        ZFSet.IsFunc α (zfNat.{u} 2) t ∧ ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
          pr = ZFSet.pair t (ZFSet.pair α S) ∧
          ∃ e ∈ U, ZFSet.pair α e ∈ E ∧
            (∀ n ∈ S, n ∈ ZFSet.omega ∧
              ∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ e) ∧
            (∀ n ∈ ZFSet.omega,
              (∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ e) → n ∈ S))
      (ZFSet.prod (binSeqsIn M)
        (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)))
    have hGM : G ∈ M := by
      have hCod := TransitiveModel.prod_mem aleph1In_mem hPowW
      have hP : Definable1 M (fun pr => ∃ t ∈ binSeqsIn M, ∃ α ∈ aleph1In M,
          ZFSet.IsFunc α (zfNat.{u} 2) t ∧ ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
            (∃ aS ∈ ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
              aS = ZFSet.pair α S ∧ pr = ZFSet.pair t aS) ∧
            ∃ e ∈ U, ZFSet.pair α e ∈ E ∧
              (∀ n ∈ S, n ∈ ZFSet.omega ∧
                ∃ β ∈ α, (∃ b ∈ zfNat.{u} 2, b = zfNat.{u} 1 ∧ ZFSet.pair β b ∈ t) ∧
                  ZFSet.pair β n ∈ e) ∧
              (∀ n ∈ ZFSet.omega,
                (∃ β ∈ α, (∃ b ∈ zfNat.{u} 2, b = zfNat.{u} 1 ∧ ZFSet.pair β b ∈ t) ∧
                  ZFSet.pair β n ∈ e) → n ∈ S)) :=
        (Delta0Pred.bex_const hTrans binSeqsIn_mem (Delta0Pred.bex_const hTrans aleph1In_mem
          ((delta0Pred_isFunc h2M).and
            (Delta0Pred.bex_const hTrans hPowW
              ((Delta0Pred.bex_const hTrans hCod
                ((Delta0Pred.isPair hTrans hNe 2 1 0).and
                  (Delta0Pred.isPair hTrans hNe 3 0 4))).and
               (Delta0Pred.bex_const hTrans hUM
                 ((Delta0Pred.pair_mem_const hTrans hNe hEM 2 0).and
                   ((Delta0Pred.ball hTrans 1
                     ((Delta0Pred.mem_const hW 0).and
                       (Delta0Pred.bex hTrans 3
                         ((Delta0Pred.bex_const hTrans h2M
                           ((Delta0Pred.eq_const h1M 0).and
                             (Delta0Pred.pair_mem hTrans hNe 1 0 6))).and
                          (Delta0Pred.pair_mem hTrans hNe 0 1 2))))).and
                    (Delta0Pred.ball_const hTrans hW
                      ((Delta0Pred.bex hTrans 3
                        ((Delta0Pred.bex_const hTrans h2M
                          ((Delta0Pred.eq_const h1M 0).and
                            (Delta0Pred.pair_mem hTrans hNe 1 0 6))).and
                         (Delta0Pred.pair_mem hTrans hNe 0 1 2))).imp
                       (Delta0Pred.mem hNe 0 2))))))))))).toDefinable
      have hP' : Definable1 M (fun pr => ∃ t ∈ binSeqsIn M, ∃ α ∈ aleph1In M,
          ZFSet.IsFunc α (zfNat.{u} 2) t ∧ ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
            pr = ZFSet.pair t (ZFSet.pair α S) ∧
            ∃ e ∈ U, ZFSet.pair α e ∈ E ∧
              (∀ n ∈ S, n ∈ ZFSet.omega ∧
                ∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ e) ∧
              (∀ n ∈ ZFSet.omega,
                (∃ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ e) → n ∈ S)) :=
        hP.of_iff fun _ _ => exists_congr fun t => and_congr_right fun _ =>
          exists_congr fun α => and_congr_right fun hα => and_congr_right fun _ =>
            exists_congr fun S => and_congr_right fun hS =>
              and_congr
                ⟨fun ⟨aS, _, haS, hp⟩ => haS ▸ hp,
                 fun hp => ⟨ZFSet.pair α S, ZFSet.pair_mem_prod.mpr ⟨hα, hS⟩, rfl, hp⟩⟩
                (exists_congr fun e => and_congr_right fun _ => and_congr_right fun _ =>
                  and_congr
                    (forall_congr' fun n => imp_congr_right fun _ => and_congr_right fun _ =>
                      exists_congr fun β => and_congr_right fun _ => and_congr_left fun _ =>
                        ⟨fun ⟨b, _, hb, hm⟩ => hb ▸ hm, fun hm => ⟨zfNat 1, h12, rfl, hm⟩⟩)
                    (forall_congr' fun n => imp_congr_right fun _ => imp_congr
                      (exists_congr fun β => and_congr_right fun _ => and_congr_left fun _ =>
                        ⟨fun ⟨b, _, hb, hm⟩ => hb ▸ hm, fun hm => ⟨zfNat 1, h12, rfl, hm⟩⟩)
                      Iff.rfl))
      exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem binSeqsIn_mem hCod)
    have hEαU : ∀ α ∈ aleph1In M, apply E α ∈ U := fun α hα => by
      have hi := hEInj α hα
      exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem hW)).mpr
        ⟨(hEProp α hα).1, fun z hz => by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans ha hα, hb⟩⟩
    have hGmem : ∀ t α S, ZFSet.pair t (ZFSet.pair α S) ∈ G ↔
        t ∈ binSeqsIn M ∧ α = dom t ∧ S = ZFSet.sep (fun n => ∃ β ∈ α,
          ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ apply E α) ZFSet.omega := by
      intro t α S; constructor
      · intro hmem
        obtain ⟨_, t', ht', α', hα', htF, S', _, hpr, e, _, hαe, hf, hb⟩ := ZFSet.mem_sep.mp hmem
        obtain ⟨rfl, hpr2⟩ := ZFSet.pair_inj.mp hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr2
        have heq : e = apply E α := (apply_eq_of_mem hEFn hαe).symm
        refine ⟨ht', (dom_eq_of_isFunc htF).symm, ?_⟩
        ext n; rw [ZFSet.mem_sep]; rw [heq] at hf hb
        exact ⟨hf n, fun ⟨h1, h2⟩ => hb n h1 h2⟩
      · rintro ⟨ht, hα, hS⟩
        obtain ⟨_, α', hα'1, htF⟩ := ZFSet.mem_sep.mp ht
        have hαeq : α = α' := hα.trans (dom_eq_of_isFunc htF)
        subst hαeq
        have hSM : S ∈ M := hS ▸ hCodeSetMem t ht α hα'1
        have hSP : S ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          (TransitiveModel.mem_powersetIn hW).mpr ⟨hSM, hS ▸ ZFSet.sep_subset⟩
        refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hα'1, hSP⟩⟩,
          t, ht, α, hα'1, htF, S, hSP, rfl, apply E α, hEαU α hα'1,
          pair_apply_mem hEFn (hEdom.symm ▸ hα'1), ?_, ?_⟩
        · intro n hn; exact ZFSet.mem_sep.mp (hS ▸ hn)
        · intro n hnw hex; exact hS ▸ ZFSet.mem_sep.mpr ⟨hnw, hex⟩
    refine ⟨G, hGM, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun t₁ ht₁ t₂ ht₂ w hw h1 h2 => ?_⟩
    · obtain ⟨_, α, hα1, htF⟩ := ZFSet.mem_sep.mp ht
      let S := ZFSet.sep (fun n => ∃ β ∈ α,
        ZFSet.pair β (zfNat.{u} 1) ∈ t ∧ ZFSet.pair β n ∈ apply E α) ZFSet.omega
      refine ⟨ZFSet.pair α S, (hGmem t α S).mpr ⟨ht, (dom_eq_of_isFunc htF).symm, rfl⟩,
        fun w hw => ?_⟩
      obtain ⟨_, _, _, α', _, _, S', _, hpr, _⟩ := ZFSet.mem_sep.mp hw
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
      obtain ⟨_, hα', hS'⟩ := (hGmem t α' S').mp hw
      have hαeq : α' = α := hα'.trans (dom_eq_of_isFunc htF)
      subst hαeq; rw [hS']
    · obtain ⟨α, _, S, _, rfl⟩ := ZFSet.mem_prod.mp hw
      obtain ⟨_, hα1, hS1⟩ := (hGmem t₁ α S).mp h1
      obtain ⟨_, hα2, hS2⟩ := (hGmem t₂ α S).mp h2
      obtain ⟨_, α₁, hα₁1, ht₁F⟩ := ZFSet.mem_sep.mp ht₁
      obtain ⟨_, α₂, hα₂1, ht₂F⟩ := ZFSet.mem_sep.mp ht₂
      have he1 : α₁ = α := (dom_eq_of_isFunc ht₁F).symm.trans hα1.symm
      have he2 : α₂ = α := (dom_eq_of_isFunc ht₂F).symm.trans hα2.symm
      rw [he1] at hα₁1 ht₁F; rw [he2] at hα₂1 ht₂F
      have hEαInj := hEInj α hα₁1
      -- Show `t₁ = t₂` extensionality on `α × 2`!
      have hBit : ∀ β ∈ α, ZFSet.pair β (zfNat.{u} 1) ∈ t₁ ↔ ZFSet.pair β (zfNat.{u} 1) ∈ t₂ := by
        intro β hβ
        obtain ⟨n, hβn, _⟩ := hEαInj.1.2 β hβ
        have hnw := (ZFSet.pair_mem_prod.mp (hEαInj.1.1 hβn)).2
        have h1iff : n ∈ S ↔ ZFSet.pair β (zfNat.{u} 1) ∈ t₁ := by
          rw [hS1, ZFSet.mem_sep]
          refine ⟨fun ⟨_, β', hβ', hb1, hβ'n⟩ => ?_, fun h => ⟨hnw, β, hβ, h, hβn⟩⟩
          exact (hEαInj.2 β' hβ' β hβ n hnw hβ'n hβn) ▸ hb1
        have h2iff : n ∈ S ↔ ZFSet.pair β (zfNat.{u} 1) ∈ t₂ := by
          rw [hS2, ZFSet.mem_sep]
          refine ⟨fun ⟨_, β', hβ', hb1, hβ'n⟩ => ?_, fun h => ⟨hnw, β, hβ, h, hβn⟩⟩
          exact (hEαInj.2 β' hβ' β hβ n hnw hβ'n hβn) ▸ hb1
        exact h1iff.symm.trans h2iff
      ext z; constructor <;> intro hz
      · obtain ⟨β, hβ, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (ht₁F.1 hz)
        rcases ZFSet.mem_insert_iff.mp hb2 with rfl | hb1
        · exact (hBit β hβ).mp hz
        · rcases ZFSet.mem_insert_iff.mp hb1 with rfl | hb0
          · obtain ⟨b₂, hb₂m, _⟩ := ht₂F.2 β hβ
            rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (ht₂F.1 hb₂m)).2 with
              rfl | hb₂1
            · have h01 := (isFunction_of_isFunc ht₁F).2 β ∅ (zfNat.{u} 1) hz ((hBit β hβ).mpr hb₂m)
              have h0in1 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
              exact (ZFSet.notMem_empty ∅ (h01 ▸ h0in1)).elim
            · rcases ZFSet.mem_insert_iff.mp hb₂1 with rfl | hb₂0
              · exact hb₂m
              · exact (ZFSet.notMem_empty _ hb₂0).elim
          · exact (ZFSet.notMem_empty _ hb0).elim
      · obtain ⟨β, hβ, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (ht₂F.1 hz)
        rcases ZFSet.mem_insert_iff.mp hb2 with rfl | hb1
        · exact (hBit β hβ).mpr hz
        · rcases ZFSet.mem_insert_iff.mp hb1 with rfl | hb0
          · obtain ⟨b₁, hb₁m, _⟩ := ht₁F.2 β hβ
            rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (ht₁F.1 hb₁m)).2 with
              rfl | hb₁1
            · have h01 := (isFunction_of_isFunc ht₂F).2 β ∅ (zfNat.{u} 1) hz ((hBit β hβ).mp hb₁m)
              have h0in1 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
              exact (ZFSet.notMem_empty ∅ (h01 ▸ h0in1)).elim
            · rcases ZFSet.mem_insert_iff.mp hb₁1 with rfl | hb₁0
              · exact hb₁m
              · exact (ZFSet.notMem_empty _ hb₁0).elim
          · exact (ZFSet.notMem_empty _ hb0).elim
  -- Compose `binSeqsIn M ↪ ω₁^M × 𝒫^M(ω) ↪ ω₁^M × ω₁^M ↪ ω₁^M`!
  exact hasInjectionIn_trans binSeqsIn_mem
    (TransitiveModel.prod_mem aleph1In_mem hPowW) aleph1In_mem hCodeInj
    (hasInjectionIn_trans (TransitiveModel.prod_mem aleph1In_mem hPowW)
      (TransitiveModel.prod_mem (aleph1In_mem (M := M)) (aleph1In_mem (M := M))) aleph1In_mem
      (hasInjectionIn_prod_map aleph1In_mem hPowW aleph1In_mem aleph1In_mem
        (hasInjectionIn_refl aleph1In_mem) hCH)
      (hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In))

/-! ### Jensen's Construction of a Normal Binary Souslin Tree from `♢` -/

private theorem restrictBin_subset (t β : ZFSet.{u}) : restrictBin t β ⊆ t := ZFSet.sep_subset

private theorem mem_restrictBin {t β p : ZFSet.{u}} :
    p ∈ restrictBin t β ↔ p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b :=
  ZFSet.mem_sep

private theorem restrictBin_isFunc {α β t : ZFSet.{u}}
    (hβα : β ⊆ α) (ht : ZFSet.IsFunc α (zfNat.{u} 2) t) :
    ZFSet.IsFunc β (zfNat.{u} 2) (restrictBin t β) := by
  refine ⟨fun z hz => ?_, fun γ hγ => ?_⟩
  · obtain ⟨_, γ, hγ, b, hb, rfl⟩ := mem_restrictBin.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγ, hb⟩
  · obtain ⟨b, hγb, huniq⟩ := ht.2 γ (hβα hγ)
    have hb2 := (ZFSet.pair_mem_prod.mp (ht.1 hγb)).2
    refine ⟨b, mem_restrictBin.mpr ⟨hγb, γ, hγ, b, hb2, rfl⟩,
      fun b' hb' => huniq b' (mem_restrictBin.mp hb').1⟩

private theorem restrictBin_mem {t β : ZFSet.{u}} (htM : t ∈ M) (hβM : β ∈ M) :
    restrictBin t β ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hP : Definable1 M (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) :=
    (Delta0Pred.bex_const hTrans hβM (Delta0Pred.bex_const hTrans h2M
      (Delta0Pred.isPair hTrans hNe 1 0 2))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP htM

private theorem restrictBin_eq_self {α t : ZFSet.{u}} (ht : ZFSet.IsFunc α (zfNat.{u} 2) t) :
    restrictBin t α = t := by
  ext p; rw [mem_restrictBin]
  exact ⟨And.left, fun hp =>
    let ⟨γ, hγ, b, hb, heq⟩ := ZFSet.mem_prod.mp (ht.1 hp)
    ⟨hp, γ, hγ, b, hb, heq⟩⟩

private theorem restrictBin_of_subset {α β t s : ZFSet.{u}}
    (ht : ZFSet.IsFunc α (zfNat.{u} 2) t) (hs : ZFSet.IsFunc β (zfNat.{u} 2) s)
    (hts : t ⊆ s) : restrictBin s α = t := by
  ext p; rw [mem_restrictBin]
  constructor
  · rintro ⟨hps, γ, hγ, b, _, rfl⟩
    obtain ⟨b', hγb', _⟩ := ht.2 γ hγ
    have heq := (isFunction_of_isFunc hs).2 γ b b' hps (hts hγb')
    exact heq ▸ hγb'
  · intro hpt
    obtain ⟨γ, hγ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hpt)
    exact ⟨hts hpt, γ, hγ, b, hb, rfl⟩

private theorem insert_bin_isFunc {α t b : ZFSet.{u}} (hαOrd : ZFSet.IsOrdinal α)
    (ht : ZFSet.IsFunc α (zfNat.{u} 2) t) (hb : b ∈ zfNat.{u} 2) :
    ZFSet.IsFunc (insert α α) (zfNat.{u} 2) (insert (ZFSet.pair α b) t) := by
  refine ⟨fun z hz => ?_, fun γ hγ => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzt
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hb⟩
    · obtain ⟨γ, hγ, c, hc, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hzt)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hc⟩
  · rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγα
    · refine ⟨b, ZFSet.mem_insert _ _, fun b' hb' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hb' with hp | hmem
      · exact (ZFSet.pair_inj.mp hp).2
      · exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (ht.1 hmem)).1).elim
    · obtain ⟨c, hγc, huniq⟩ := ht.2 γ hγα
      refine ⟨c, ZFSet.mem_insert_of_mem _ hγc, fun c' hc' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hc' with hp | hmem
      · exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hp).1 ▸ hγα)).elim
      · exact huniq c' hmem

private theorem delta0Pred_isRestrictBin :
    Delta0Pred M (fun ρ => ρ 2 = restrictBin (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hMain : Delta0Pred M (fun ρ =>
      (∀ p ∈ ρ 2, p ∈ ρ 0 ∧ ∃ γ ∈ ρ 1, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) ∧
      (∀ p ∈ ρ 0, (∃ γ ∈ ρ 1, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) → p ∈ ρ 2)) :=
    (Delta0Pred.ball hTrans 2
      ((Delta0Pred.mem hNe 0 1).and
        (Delta0Pred.bex hTrans 2 (Delta0Pred.bex_const hTrans h2M
          (Delta0Pred.isPair hTrans hNe 1 0 2))))).and
    (Delta0Pred.ball hTrans 0
      ((Delta0Pred.bex hTrans 2 (Delta0Pred.bex_const hTrans h2M
        (Delta0Pred.isPair hTrans hNe 1 0 2))).imp
        (Delta0Pred.mem hNe 0 3)))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hf, hb⟩; ext p; rw [mem_restrictBin]
    exact ⟨hf p, fun ⟨h1, h2⟩ => hb p h1 h2⟩
  · intro heq; rw [heq]
    exact ⟨fun p hp => mem_restrictBin.mp hp, fun p h1 h2 => mem_restrictBin.mpr ⟨h1, h2⟩⟩

/-- `A` is a maximal antichain inside a set of binary sequences `Tsub`. -/
private def IsMaxAntichainIn (Tsub A : ZFSet.{u}) : Prop :=
  A ⊆ Tsub ∧
  (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) ∧
  (∀ x ∈ Tsub, ∃ a ∈ A, a ⊆ x ∨ x ⊆ a)

private theorem delta0Pred_isMaxAntichainIn :
    Delta0Pred M (fun ρ => IsMaxAntichainIn (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  exact ((Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).and
    ((Delta0Pred.ball hTrans 1 (Delta0Pred.ball hTrans 2
      ((Delta0Pred.eq hNe 1 0).not.imp
        (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).not))).and
     (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 2
       ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).or
        (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1))))))).of_iff fun _ _ => Iff.rfl

/-- `s` is a valid limit branch of length `α` through `t ∈ Tsub`, sealing `A` when `A` is a
maximal antichain of `Tsub`. -/
private def GoodBranch (M : Set ZFSet.{u}) [TransitiveModel M]
    (α Tsub A t s : ZFSet.{u}) : Prop :=
  s ∈ binSeqsIn M ∧ ZFSet.IsFunc α (zfNat.{u} 2) s ∧ t ⊆ s ∧
  (∀ β ∈ α, restrictBin s β ∈ Tsub) ∧
  (IsMaxAntichainIn Tsub A → ∃ a ∈ A, a ⊆ s)

private theorem delta0Pred_goodBranch :
    Delta0Pred M (fun ρ => GoodBranch M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hMain : Delta0Pred M (fun ρ =>
      ρ 4 ∈ binSeqsIn M ∧ ZFSet.IsFunc (ρ 0) (zfNat.{u} 2) (ρ 4) ∧
      (∀ p ∈ ρ 3, p ∈ ρ 4) ∧
      (∀ β ∈ ρ 0, ∃ u ∈ ρ 1, u = restrictBin (ρ 4) β) ∧
      (IsMaxAntichainIn (ρ 1) (ρ 2) → ∃ a ∈ ρ 2, ∀ p ∈ a, p ∈ ρ 4)) :=
    (Delta0Pred.mem_const binSeqsIn_mem 4).and
      (((delta0Pred_isFunc h2M).reindex (fun | 0 => 0 | 1 => 4 | n => n)).and
        ((Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 5)).and
          ((Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 2
            (delta0Pred_isRestrictBin.reindex (fun | 0 => 6 | 1 => 1 | 2 => 0 | n => n)))).and
           ((delta0Pred_isMaxAntichainIn.reindex (fun | 0 => 1 | 1 => 2 | n => n)).imp
             (Delta0Pred.bex hTrans 2 (Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 6)))))))
  refine hMain.of_iff fun _ _ => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun _ => and_congr_left fun _ => forall_congr' fun β =>
      imp_congr_right fun _ => ⟨fun ⟨u, hu, heq⟩ => heq ▸ hu, fun h => ⟨_, h, rfl⟩⟩

/-- Union of all earlier tree levels stored in `r` below `α`. -/
private def prevLevels (M : Set ZFSet.{u}) [TransitiveModel M] (α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ β ∈ α, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
    ZFSet.pair β L ∈ r ∧ t ∈ L) (binSeqsIn M)

/-- Guessed subset `A_α = { t ∈ prevLevels α r | c(t) ∈ D(α) }` at stage `α`. -/
private def guessedSubset (M : Set ZFSet.{u}) [TransitiveModel M]
    (D c α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => t ∈ prevLevels M α r ∧
    ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
      ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair α a ∈ D ∧ ξ ∈ a) (binSeqsIn M)

/-- Recursive level builder for Jensen's Souslin tree from `D` and `c : binSeqsIn M ↪ ω₁^M`. -/
private def souslinLevelStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (D c α r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if α = ∅ then {∅}
  else if ∃ β ∈ α, α = insert β β then
    ZFSet.sep (fun s => ∃ β ∈ α, α = insert β β ∧
      ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ r ∧
        ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β b) t) (binSeqsIn M)
  else
    let Tsub := prevLevels M α r
    let A := guessedSubset M D c α r
    ZFSet.sep (fun s => ∃ t ∈ Tsub, GoodBranch M α Tsub A t s ∧
      ∀ s' ∈ binSeqsIn M, GoodBranch M α Tsub A t s' →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) (binSeqsIn M)

private theorem delta0Pred_eq_prevLevels :
    Delta0Pred M (fun ρ => ρ 2 = prevLevels M (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowB : TransitiveModel.powersetIn M (binSeqsIn M) ∈ M :=
    TransitiveModel.powersetIn_mem binSeqsIn_mem
  have hIn : Delta0Pred M (fun ρ =>
      ∃ β ∈ ρ 1, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
        ZFSet.pair β L ∈ ρ 2 ∧ ρ 0 ∈ L) :=
    Delta0Pred.bex hTrans 1 (Delta0Pred.bex_const hTrans hPowB
      ((Delta0Pred.pair_mem hTrans hNe 1 0 4).and (Delta0Pred.mem hNe 2 0)))
  have hMain : Delta0Pred M (fun ρ =>
      (∀ t ∈ ρ 2, t ∈ binSeqsIn M ∧
        ∃ β ∈ ρ 0, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
          ZFSet.pair β L ∈ ρ 1 ∧ t ∈ L) ∧
      (∀ t ∈ binSeqsIn M,
        (∃ β ∈ ρ 0, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
          ZFSet.pair β L ∈ ρ 1 ∧ t ∈ L) → t ∈ ρ 2)) :=
    (Delta0Pred.ball hTrans 2 ((Delta0Pred.mem_const binSeqsIn_mem 0).and hIn)).and
    (Delta0Pred.ball_const hTrans binSeqsIn_mem (hIn.imp (Delta0Pred.mem hNe 0 3)))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hf, hb⟩; ext t; rw [prevLevels, ZFSet.mem_sep]
    exact ⟨hf t, fun ⟨h1, h2⟩ => hb t h1 h2⟩
  · intro heq; rw [heq]
    exact ⟨fun t ht => ZFSet.mem_sep.mp ht, fun t h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩

private theorem prevLevels_mem {α r : ZFSet.{u}} (hαM : α ∈ M) (hrM : r ∈ M) :
    prevLevels M α r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowB : TransitiveModel.powersetIn M (binSeqsIn M) ∈ M :=
    TransitiveModel.powersetIn_mem binSeqsIn_mem
  have hP : Definable1 M (fun t => ∃ β ∈ α, ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M),
      ZFSet.pair β L ∈ r ∧ t ∈ L) :=
    (Delta0Pred.bex_const hTrans hαM (Delta0Pred.bex_const hTrans hPowB
      ((Delta0Pred.pair_mem_const hTrans hNe hrM 1 0).and (Delta0Pred.mem hNe 2 0)))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP binSeqsIn_mem

private theorem guessedSubset_mem {D c α r : ZFSet.{u}} (hDM : D ∈ M) (hcM : c ∈ M)
    (hαM : α ∈ M) (hrM : r ∈ M) : guessedSubset M D c α r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hTM := prevLevels_mem hαM hrM
  have hP : Definable1 M (fun t => t ∈ prevLevels M α r ∧
      ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
        ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair α a ∈ D ∧ ξ ∈ a) :=
    ((Delta0Pred.mem_const hTM 0).and
      (Delta0Pred.bex_const hTrans aleph1In_mem
        ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).and
          (Delta0Pred.bex_const hTrans hPow1
            (((Delta0Pred.pair_mem_const hTrans hNe hDM 0 1).spec hαM).and
              (Delta0Pred.mem hNe 1 0)))))).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP binSeqsIn_mem

private theorem souslinLevelStep_mem {D c α r : ZFSet.{u}} (hDM : D ∈ M) (hcM : c ∈ M)
    (hαM : α ∈ M) (hrM : r ∈ M) : souslinLevelStep M D c α r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hPowB : TransitiveModel.powersetIn M (binSeqsIn M) ∈ M :=
    TransitiveModel.powersetIn_mem binSeqsIn_mem
  dsimp only [souslinLevelStep]
  split_ifs
  · exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  · have hP0 : Definable1 M (fun s => ∃ β ∈ α, (∃ a ∈ M, a = α ∧ a = insert β β) ∧
        ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ r ∧
          ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2,
            (∃ p ∈ ZFSet.prod α (zfNat.{u} 2), p = ZFSet.pair β b ∧
              (∀ z ∈ s, z = p ∨ z ∈ t) ∧ p ∈ s ∧ (∀ z ∈ t, z ∈ s))) :=
      (DefinablePred.bex_const hTrans hαM
        ((DefinablePred.ex (((Delta0Pred.eq_const hαM 0).and
            (Delta0Pred.isSucc hTrans hNe 1 0)).toDefinable)).and
          (DefinablePred.bex_const hTrans hPowB
            ((Delta0Pred.pair_mem_const hTrans hNe hrM 1 0).toDefinable.and
              (DefinablePred.bex hTrans 0 (DefinablePred.bex_const hTrans h2M
                (DefinablePred.bex_const hTrans (TransitiveModel.prod_mem hαM h2M)
                  (((Delta0Pred.isPair hTrans hNe 4 1 0).and
                    ((Delta0Pred.ball hTrans 5 ((Delta0Pred.eq hNe 0 1).or
                        (Delta0Pred.mem hNe 0 3))).and
                      ((Delta0Pred.mem hNe 0 5).and
                        (Delta0Pred.ball hTrans 2
                          (Delta0Pred.mem hNe 0 6))))).toDefinable)))))))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP : Definable1 M (fun s => ∃ β ∈ α, α = insert β β ∧
        ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ r ∧
          ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β b) t) :=
      hP0.of_iff fun ρ _ => exists_congr fun β => and_congr_right fun hβ =>
        and_congr ⟨fun ⟨_, _, h1, h2⟩ => h1 ▸ h2, fun h => ⟨α, hαM, rfl, h⟩⟩
          (exists_congr fun L => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun t => and_congr_right fun _ => exists_congr fun b =>
              and_congr_right fun hb =>
                ⟨fun ⟨p, _, hp, h1, h2, h3⟩ => ZFSet.ext fun z => by
                  rw [ZFSet.mem_insert_iff]
                  exact ⟨fun hz => hp ▸ h1 z hz, fun hz => hz.elim (fun h => h ▸ hp ▸ h2) (h3 z)⟩,
                 fun hs => ⟨ZFSet.pair β b, ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩, rfl,
                   fun z hz => ZFSet.mem_insert_iff.mp (hs ▸ hz), hs ▸ ZFSet.mem_insert _ _,
                   fun z hz => hs ▸ ZFSet.mem_insert_of_mem _ hz⟩⟩)
    exact TransitiveModel.sep_mem_of_definable hP binSeqsIn_mem
  · have hTM := prevLevels_mem hαM hrM
    have hAM := guessedSubset_mem hDM hcM hαM hrM
    have hGB0 : Delta0Pred M (fun ρ => GoodBranch M α (prevLevels M α r)
        (guessedSubset M D c α r) (ρ 0) (ρ 1)) :=
      (((delta0Pred_goodBranch.spec hαM).spec hTM).spec hAM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP : Definable1 M (fun s => ∃ t ∈ prevLevels M α r,
        GoodBranch M α (prevLevels M α r) (guessedSubset M D c α r) t s ∧
        ∀ s' ∈ binSeqsIn M,
          GoodBranch M α (prevLevels M α r) (guessedSubset M D c α r) t s' →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) :=
      (Delta0Pred.bex_const hTrans hTM
        ((hGB0.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and
          (Delta0Pred.ball_const hTrans binSeqsIn_mem
            ((hGB0.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
              (Delta0Pred.ball_const hTrans aleph1In_mem
                ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
                  (Delta0Pred.ball_const hTrans aleph1In_mem
                    ((Delta0Pred.pair_mem_const hTrans hNe hcM 4 0).imp
                      (Delta0Pred.mem hNe 1 0).not)))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP binSeqsIn_mem

private theorem definable3_souslinLevelStep {D c : ZFSet.{u}} (hDM : D ∈ M) (hcM : c ∈ M) :
    Definable3 M (fun α r Y => Y = souslinLevelStep M D c α r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hPowB : TransitiveModel.powersetIn M (binSeqsIn M) ∈ M :=
    TransitiveModel.powersetIn_mem binSeqsIn_mem
  -- Case 1: `α = ∅ ∧ Y = {∅}`
  have hC0 : Delta0Pred M (fun ρ => ρ 0 = ∅ ∧ (∀ z ∈ ρ 2, z = ∅) ∧ ∃ z ∈ ρ 2, z = ∅) :=
    (Delta0Pred.isEmpty hTrans hNe 0).and
      ((Delta0Pred.ball hTrans 2 (Delta0Pred.isEmpty hTrans hNe 0)).and
        (Delta0Pred.bex hTrans 2 (Delta0Pred.isEmpty hTrans hNe 0)))
  -- Helper `IsInsPair (β, b, t, s)`: `s = insert (β, b) t`
  have hIsIns : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 3, z = ZFSet.pair (ρ 0) (ρ 1) ∨ z ∈ ρ 2) ∧
      ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 3 ∧ (∀ z ∈ ρ 2, z ∈ ρ 3)) :=
    (Delta0Pred.ball hTrans 3
      ((Delta0Pred.isPair hTrans hNe 1 2 0).or (Delta0Pred.mem hNe 0 3))).and
      ((Delta0Pred.pair_mem hTrans hNe 0 1 3).and
        (Delta0Pred.ball hTrans 2 (Delta0Pred.mem hNe 0 4)))
  -- Successor predicate `SuccMem (s, α, r)` (0 = s, 1 = α, 2 = r):
  have hSuccMem : Delta0Pred M (fun ρ =>
      ∃ β ∈ ρ 1, ρ 1 = insert β β ∧
        ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ ρ 2 ∧
          ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, ρ 0 = insert (ZFSet.pair β b) t) :=
    (Delta0Pred.bex hTrans 1 ((Delta0Pred.isSucc hTrans hNe 0 2).and
      (Delta0Pred.bex_const hTrans hPowB ((Delta0Pred.pair_mem hTrans hNe 1 0 4).and
        (Delta0Pred.bex hTrans 0 (Delta0Pred.bex_const hTrans h2M
          (hIsIns.reindex (fun | 0 => 3 | 1 => 0 | 2 => 1 | 3 => 4 | n => n)))))))).of_iff
      fun ρ _ => exists_congr fun β => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun L => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun t => and_congr_right fun _ => exists_congr fun b =>
            and_congr_right fun _ =>
              ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
                rw [ZFSet.mem_insert_iff]
                exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩,
               fun hs => ⟨fun z hz => by
                   simp only [Function.comp_apply, envCons_succ] at hs ⊢
                   exact ZFSet.mem_insert_iff.mp (hs ▸ hz),
                 by simp only [Function.comp_apply, envCons_succ] at hs ⊢
                    rw [hs]; exact ZFSet.mem_insert _ _,
                 fun z hz => by
                   simp only [Function.comp_apply, envCons_succ] at hs ⊢
                   rw [hs]; exact ZFSet.mem_insert_of_mem _ hz⟩⟩
  have hIsSuccOrd : Delta0Pred M (fun ρ => ∃ β ∈ ρ 0, ρ 0 = insert β β) :=
    Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1)
  have hC1 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ (∃ β ∈ ρ 0, ρ 0 = insert β β) ∧
      (∀ s ∈ ρ 2, s ∈ binSeqsIn M ∧
        ∃ β ∈ ρ 0, ρ 0 = insert β β ∧
          ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ ρ 1 ∧
            ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β b) t) ∧
      (∀ s ∈ binSeqsIn M,
        (∃ β ∈ ρ 0, ρ 0 = insert β β ∧
          ∃ L ∈ TransitiveModel.powersetIn M (binSeqsIn M), ZFSet.pair β L ∈ ρ 1 ∧
            ∃ t ∈ L, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β b) t) → s ∈ ρ 2)) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (hIsSuccOrd.and
        ((Delta0Pred.ball hTrans 2 ((Delta0Pred.mem_const binSeqsIn_mem 0).and hSuccMem)).and
          (Delta0Pred.ball_const hTrans binSeqsIn_mem (hSuccMem.imp (Delta0Pred.mem hNe 0 3)))))
  -- Limit case: quantify `Tsub, A ∈ 𝒫^M(binSeqsIn M)`!
  have hEqA : Delta0Pred M (fun ρ =>
      -- `0 = A, 1 = Tsub, 2 = α`
      (∀ t ∈ ρ 0, t ∈ binSeqsIn M ∧ t ∈ ρ 1 ∧
        ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
          ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 2) a ∈ D ∧ ξ ∈ a) ∧
      (∀ t ∈ binSeqsIn M, (t ∈ ρ 1 ∧
        ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
          ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 2) a ∈ D ∧ ξ ∈ a) →
        t ∈ ρ 0)) :=
    have hPred : Delta0Pred M (fun ρ => ρ 0 ∈ ρ 2 ∧
        ∃ ξ ∈ aleph1In M, ZFSet.pair (ρ 0) ξ ∈ c ∧
          ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 3) a ∈ D ∧ ξ ∈ a) :=
      (Delta0Pred.mem hNe 0 2).and
        (Delta0Pred.bex_const hTrans aleph1In_mem
          ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).and
            (Delta0Pred.bex_const hTrans hPow1
              ((Delta0Pred.pair_mem_const hTrans hNe hDM 5 0).and (Delta0Pred.mem hNe 1 0)))))
    (Delta0Pred.ball hTrans 0 ((Delta0Pred.mem_const binSeqsIn_mem 0).and hPred)).and
    (Delta0Pred.ball_const hTrans binSeqsIn_mem (hPred.imp (Delta0Pred.mem hNe 0 1)))
  -- `LimMem (s, A, Tsub, α)`:
  have hLimMem : Delta0Pred M (fun ρ =>
      ∃ t ∈ ρ 2, GoodBranch M (ρ 3) (ρ 2) (ρ 1) t (ρ 0) ∧
        ∀ s' ∈ binSeqsIn M, GoodBranch M (ρ 3) (ρ 2) (ρ 1) t s' →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair (ρ 0) ξ ∈ c → ξ' ∉ ξ) :=
    Delta0Pred.bex hTrans 2
      ((delta0Pred_goodBranch.reindex
          (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 0 | 4 => 1 | n => n)).and
        (Delta0Pred.ball_const hTrans binSeqsIn_mem
          ((delta0Pred_goodBranch.reindex
              (fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 1 | 4 => 0 | n => n)).imp
            (Delta0Pred.ball_const hTrans aleph1In_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
                (Delta0Pred.ball_const hTrans aleph1In_mem
                  ((Delta0Pred.pair_mem_const hTrans hNe hcM 4 0).imp
                    (Delta0Pred.mem hNe 1 0).not)))))))
  have hC2 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ¬ (∃ β ∈ ρ 0, ρ 0 = insert β β) ∧
      ∃ Tsub ∈ TransitiveModel.powersetIn M (binSeqsIn M), Tsub = prevLevels M (ρ 0) (ρ 1) ∧
        ∃ A ∈ TransitiveModel.powersetIn M (binSeqsIn M),
          ((∀ t ∈ A, t ∈ binSeqsIn M ∧ t ∈ Tsub ∧
              ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
                ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 0) a ∈ D ∧ ξ ∈ a) ∧
           (∀ t ∈ binSeqsIn M, (t ∈ Tsub ∧
              ∃ ξ ∈ aleph1In M, ZFSet.pair t ξ ∈ c ∧
                ∃ a ∈ TransitiveModel.powersetIn M (aleph1In M), ZFSet.pair (ρ 0) a ∈ D ∧ ξ ∈ a) →
              t ∈ A)) ∧
          (∀ s ∈ ρ 2, s ∈ binSeqsIn M ∧ ∃ t ∈ Tsub, GoodBranch M (ρ 0) Tsub A t s ∧
              ∀ s' ∈ binSeqsIn M, GoodBranch M (ρ 0) Tsub A t s' →
                ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
                  ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) ∧
          (∀ s ∈ binSeqsIn M, (∃ t ∈ Tsub, GoodBranch M (ρ 0) Tsub A t s ∧
              ∀ s' ∈ binSeqsIn M, GoodBranch M (ρ 0) Tsub A t s' →
                ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
                  ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) → s ∈ ρ 2)) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (hIsSuccOrd.not.and
        (Delta0Pred.bex_const hTrans hPowB
          ((delta0Pred_eq_prevLevels.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
            (Delta0Pred.bex_const hTrans hPowB
              ((hEqA.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).and
                ((Delta0Pred.ball hTrans 4 ((Delta0Pred.mem_const binSeqsIn_mem 0).and
                    (hLimMem.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)))).and
                 (Delta0Pred.ball_const hTrans binSeqsIn_mem
                   ((hLimMem.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)).imp
                     (Delta0Pred.mem hNe 0 5)))))))))
  refine ((hC0.or hC1).or hC2).toDefinable.of_iff fun ρ hρ => ?_
  dsimp only [souslinLevelStep]
  split_ifs with h0 h1
  · constructor
    · rintro ((⟨_, hf, ⟨z, hz, rfl⟩⟩ | ⟨hne, _⟩) | ⟨hne, _⟩)
      · ext w; rw [ZFSet.mem_singleton]; exact ⟨hf w, fun h => h ▸ hz⟩
      · exact (hne h0).elim
      · exact (hne h0).elim
    · intro heq; left; left
      exact ⟨h0, fun z hz => ZFSet.mem_singleton.mp (heq ▸ hz), ∅,
        heq ▸ ZFSet.mem_singleton.mpr rfl, rfl⟩
  · constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, _, hf, hb⟩) | ⟨_, hns, _⟩)
      · exact (h0 heq0).elim
      · ext s; rw [ZFSet.mem_sep]; exact ⟨hf s, fun ⟨a, b⟩ => hb s a b⟩
      · exact (hns h1).elim
    · intro heq; left; right
      exact ⟨h0, h1, fun s hs => ZFSet.mem_sep.mp (heq ▸ hs),
        fun s h1' h2' => heq ▸ ZFSet.mem_sep.mpr ⟨h1', h2'⟩⟩
  · constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, hs1, _⟩) | ⟨_, _, Tsub, _, hTeq, A, _, ⟨hAf, hAb⟩, hf, hb⟩)
      · exact (h0 heq0).elim
      · exact (h1 hs1).elim
      · have hAeq : A = guessedSubset M D c (ρ 0) (ρ 1) := by
          ext t; rw [guessedSubset, ZFSet.mem_sep, ← hTeq]
          exact ⟨hAf t, fun ⟨a, b⟩ => hAb t a b⟩
        rw [hTeq, hAeq] at hf hb
        ext s; rw [ZFSet.mem_sep]; exact ⟨hf s, fun ⟨a, b⟩ => hb s a b⟩
    · intro heq; right
      refine ⟨h0, h1, prevLevels M (ρ 0) (ρ 1),
        (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr
          ⟨prevLevels_mem (hρ 0) (hρ 1), ZFSet.sep_subset⟩, rfl,
        guessedSubset M D c (ρ 0) (ρ 1),
        (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr
          ⟨guessedSubset_mem hDM hcM (hρ 0) (hρ 1), ZFSet.sep_subset⟩,
        ⟨fun t ht => ZFSet.mem_sep.mp ht, fun t h1' h2' => ZFSet.mem_sep.mpr ⟨h1', h2'⟩⟩,
        fun s hs => ZFSet.mem_sep.mp (heq ▸ hs),
        fun s h1' h2' => heq ▸ ZFSet.mem_sep.mpr ⟨h1', h2'⟩⟩

/-- Step function extending a chain of binary sequences `u_0 ⊆ u_1 ⊆ ...` in `Tsub` to cover
`lam` via a surjection `e : ω ↠ lam`. -/
private def branchBuildStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (lam Tsub c e t₀ n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then t₀
  else if h : ∃ k ∈ n, n = insert k k ∧
      ∃ v ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair k u ∈ r →
        u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
          ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v)) ∧
        ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair k u ∈ r →
          u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v')) →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair v ξ ∈ c → ξ' ∉ ξ then
    h.choose_spec.2.2.choose
  else ∅

private theorem definable3_branchBuildStep {lam Tsub c e t₀ : ZFSet.{u}}
    (hlamM : lam ∈ M) (hlamLim : IsLimitOrdinal lam)
    (hTsubM : Tsub ∈ M) (hTsubB : Tsub ⊆ binSeqsIn M)
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (heM : e ∈ M) (ht₀M : t₀ ∈ M) :
    Definable3 M (fun n r y => y = branchBuildStep M lam Tsub c e t₀ n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hlamOrd := hlamLim.1
  have hUnionEq : ∀ (β x m : ZFSet.{u}), β ∈ lam → x ∈ lam →
      (((∀ z ∈ β, z ∈ m) ∧ (∀ z ∈ x, z ∈ m) ∧ (m = β ∨ m = x)) ↔ m = β ∪ x) := by
    intro β x m hβ hx
    rcases ord_union_eq_left_or_right (hlamOrd.mem hβ) (hlamOrd.mem hx) with ⟨heq, hs⟩ | ⟨heq, hs⟩
    · rw [heq]; constructor
      · rintro ⟨hb, _, rfl | rfl⟩
        · rfl
        · exact ZFSet.ext fun z => ⟨fun hz => hs hz, fun hz => hb z hz⟩
      · rintro rfl; exact ⟨fun _ h => h, fun _ h => hs h, Or.inl rfl⟩
    · rw [heq]; constructor
      · rintro ⟨_, hx', rfl | rfl⟩
        · exact ZFSet.ext fun z => ⟨fun hz => hs hz, fun hz => hx' z hz⟩
        · rfl
      · rintro rfl; exact ⟨fun _ h => hs h, fun _ h => h, Or.inr rfl⟩
  have hStepGood : Delta0Pred M (fun ρ =>
      ρ 0 ∈ Tsub ∧
      (∀ u ∈ Tsub, ZFSet.pair (ρ 1) u ∈ ρ 2 →
        u ⊆ ρ 0 ∧ (∀ x ∈ lam, ZFSet.pair (ρ 1) x ∈ e →
          ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) (ρ 0)))) := by
    have hRaw : Delta0Pred M (fun ρ =>
        ρ 0 ∈ Tsub ∧
        (∀ u ∈ Tsub, ZFSet.pair (ρ 1) u ∈ ρ 2 →
          (∀ p ∈ u, p ∈ ρ 0) ∧
          (∀ x ∈ lam, ZFSet.pair (ρ 1) x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ∀ m ∈ lam, (∀ z ∈ β, z ∈ m) → (∀ z ∈ x, z ∈ m) → (m = β ∨ m = x) →
                ∀ s ∈ lam, s = insert m m → ZFSet.IsFunc s (zfNat.{u} 2) (ρ 0)))) :=
      (Delta0Pred.mem_const hTsubM 0).and
        (Delta0Pred.ball_const hTrans hTsubM
          ((Delta0Pred.pair_mem hTrans hNe 2 0 3).imp
            ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).and
              (Delta0Pred.ball_const hTrans hlamM
                ((Delta0Pred.pair_mem_const hTrans hNe heM 3 0).imp
                  (Delta0Pred.ball_const hTrans hlamM
                    (((delta0Pred_isFunc h2M).reindex (fun | 0 => 0 | 1 => 2 | n => n)).imp
                      (Delta0Pred.ball_const hTrans hlamM
                        ((Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).imp
                          ((Delta0Pred.ball hTrans 2 (Delta0Pred.mem hNe 0 1)).imp
                            (((Delta0Pred.eq hNe 0 1).or (Delta0Pred.eq hNe 0 2)).imp
                              (Delta0Pred.ball_const hTrans hlamM
                                ((Delta0Pred.isSucc hTrans hNe 1 0).imp
                                  ((delta0Pred_isFunc h2M).reindex
                                    (fun | 0 => 0 | 1 => 5 | n => n)))))))))))))))
    refine hRaw.of_iff fun ρ _ => and_congr_right fun _ =>
      forall_congr' fun u => imp_congr_right fun _ => imp_congr_right fun _ =>
        and_congr_right fun _ => forall_congr' fun x => imp_congr_right fun hx =>
          imp_congr_right fun _ => forall_congr' fun β => imp_congr_right fun hβ =>
            imp_congr_right fun _ => ?_
    have hmlam : β ∪ x ∈ lam := by
      rcases ord_union_eq_left_or_right (hlamOrd.mem hβ) (hlamOrd.mem hx) with ⟨h, _⟩ | ⟨h, _⟩
      · rw [h]; exact hβ
      · rw [h]; exact hx
    constructor
    · intro h
      obtain ⟨h1, h2, h3⟩ := (hUnionEq β x (β ∪ x) hβ hx).mpr rfl
      exact h (β ∪ x) hmlam h1 h2 h3 (insert (β ∪ x) (β ∪ x)) (hlamLim.2.2 _ hmlam) rfl
    · intro h m hm h1 h2 h3 s _ rfl
      have hmeq : m = β ∪ x := (hUnionEq β x m hβ hx).mp ⟨h1, h2, h3⟩
      exact hmeq ▸ h
  have hIsMin : Delta0Pred M (fun ρ =>
      (ρ 0 ∈ Tsub ∧ ∀ u ∈ Tsub, ZFSet.pair (ρ 1) u ∈ ρ 2 →
        u ⊆ ρ 0 ∧ (∀ x ∈ lam, ZFSet.pair (ρ 1) x ∈ e →
          ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) (ρ 0))) ∧
      ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair (ρ 1) u ∈ ρ 2 →
        u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair (ρ 1) x ∈ e →
          ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v')) →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair (ρ 0) ξ ∈ c → ξ' ∉ ξ) :=
    (hStepGood.and (Delta0Pred.ball_const hTrans hTsubM
      ((hStepGood.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).imp
        (Delta0Pred.ball_const hTrans aleph1In_mem
          ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
            (Delta0Pred.ball_const hTrans aleph1In_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hcM 3 0).imp
                (Delta0Pred.mem hNe 1 0).not))))))).of_iff fun ρ _ =>
      and_congr_right fun _ => forall_congr' fun v' => imp_congr_right fun hv' =>
        imp_congr ⟨fun ⟨_, h⟩ => h, fun h => ⟨hv', h⟩⟩ Iff.rfl
  have hC0 : Delta0Pred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = t₀) :=
    (Delta0Pred.isEmpty hTrans hNe 0).and (Delta0Pred.eq_const ht₀M 2)
  have hC1 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧
        (ρ 2 ∈ Tsub ∧ ∀ u ∈ Tsub, ZFSet.pair k u ∈ ρ 1 →
          u ⊆ ρ 2 ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) (ρ 2))) ∧
        ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair k u ∈ ρ 1 →
          u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v')) →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair (ρ 2) ξ ∈ c → ξ' ∉ ξ) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (Delta0Pred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).and
        (hIsMin.reindex (fun | 0 => 3 | 1 => 0 | 2 => 2 | n => n))))
  have hC2 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ (¬ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ v ∈ Tsub,
        (v ∈ Tsub ∧ ∀ u ∈ Tsub, ZFSet.pair k u ∈ ρ 1 →
          u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v)) ∧
        ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair k u ∈ ρ 1 →
          u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v')) →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair v ξ ∈ c → ξ' ∉ ξ) ∧ ρ 2 = ∅) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (((Delta0Pred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).and
          (Delta0Pred.bex_const hTrans hTsubM
            (hIsMin.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n))))).not).and
        (Delta0Pred.isEmpty hTrans hNe 2))
  refine ((hC0.or hC1).or hC2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [branchBuildStep]
  split_ifs with h0 h1
  · constructor
    · rintro ((⟨_, hy⟩ | ⟨hne, _⟩) | ⟨hne, _⟩)
      · exact hy
      · exact (hne h0).elim
      · exact (hne h0).elim
    · intro hy; left; left; exact ⟨h0, hy⟩
  · obtain ⟨hk, hkeq, hvc⟩ := h1.choose_spec
    obtain ⟨hvT, hvg, hvmin⟩ := hvc.choose_spec
    constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, k', hk', hk'eq, ⟨hv2T, hv2g⟩, hv2min⟩) | ⟨_, hno, _⟩)
      · exact (h0 heq0).elim
      · have hkEq : k' = h1.choose := by
          rcases ZFSet.mem_insert_iff.mp (by rw [← hkeq]; exact hk') with h | h
          · exact h
          · rcases ZFSet.mem_insert_iff.mp (by rw [← hk'eq]; exact hk) with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        rw [hkEq] at hv2g hv2min
        obtain ⟨ξ1, h1c, _⟩ := hcInj.1.2 (ρ 2) (hTsubB hv2T)
        obtain ⟨ξ2, h2c, _⟩ := hcInj.1.2 hvc.choose (hTsubB hvT)
        have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 h1c)).2
        have hξ2 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 h2c)).2
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ1)
            (isOrdinal_aleph1In.mem hξ2) with hlt | heq | hgt
        · exact (hvmin _ hv2T hv2g ξ1 hξ1 h1c ξ2 hξ2 h2c hlt).elim
        · exact hcInj.2 (ρ 2) (hTsubB hv2T) hvc.choose (hTsubB hvT) ξ2 hξ2 (heq ▸ h1c) h2c
        · exact (hv2min _ hvT hvg ξ2 hξ2 h2c ξ1 hξ1 h1c hgt).elim
      · exact (hno ⟨h1.choose, hk, hkeq, hvc.choose, hvT, ⟨hvT, hvg⟩, hvmin⟩).elim
    · intro hy; rw [hy]; left; right
      exact ⟨h0, h1.choose, hk, hkeq, ⟨hvT, hvg⟩, hvmin⟩
  · constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, k, hk, hkeq, ⟨hvT, hvg⟩, hvmin⟩) | ⟨_, _, hy⟩)
      · exact (h0 heq0).elim
      · exact (h1 ⟨k, hk, hkeq, ρ 2, hvT, hvg, hvmin⟩).elim
      · exact hy
    · intro hy; right
      refine ⟨h0, fun ⟨k, hk, hkeq, v, hvT, ⟨_, hvg⟩, hvmin⟩ =>
        h1 ⟨k, hk, hkeq, v, hvT, hvg, hvmin⟩, hy⟩

/-- Inductive chain invariant for `branchBuildStep`. -/
private theorem branchBuildStep_chain {lam Tsub c e t₀ : ZFSet.{u}}
    (hlamLim : IsLimitOrdinal lam)
    (hTsubB : Tsub ⊆ binSeqsIn M)
    (hTsubH : ∀ u ∈ Tsub, dom u ∈ lam)
    (hTsubNorm : ∀ u ∈ Tsub, ∀ β ∈ lam, dom u ⊆ β → ∃ v ∈ Tsub, dom v = β ∧ u ⊆ v)
    (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (heFunc : ZFSet.IsFunc ZFSet.omega lam e) (ht₀ : t₀ ∈ Tsub) :
    ∀ n : ℕ, wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} n) ∈ Tsub ∧
      t₀ ⊆ wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} n) ∧
      (∀ k < n, wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} k) ⊆
        wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} n)) ∧
      (∀ k, n = k + 1 → apply e (zfNat.{u} k) ∈
        dom (wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} n))) := by
  let step := branchBuildStep M lam Tsub c e t₀
  have hlamOrd := hlamLim.1
  intro n
  induction n with
  | zero =>
    have h0eq : wfRec step (zfNat.{u} 0) = t₀ := by
      change wfRec step ∅ = t₀; rw [wfRec_eq]; dsimp only [step, branchBuildStep]; simp
    rw [h0eq]
    exact ⟨ht₀, fun _ h => h, fun k hk => by omega, fun k hk => by omega⟩
  | succ k ih =>
    obtain ⟨hukT, ht₀uk, hprev, _⟩ := ih
    have hukB := hTsubB hukT
    obtain ⟨_, β, _, hukF⟩ := ZFSet.mem_sep.mp hukB
    have hβEq : dom (wfRec step (zfNat.{u} k)) = β := dom_eq_of_isFunc hukF
    have hβlam : β ∈ lam := hβEq ▸ hTsubH _ hukT
    have hx : apply e (zfNat.{u} k) ∈ lam := apply_mem_codomain heFunc (zfNat_mem_omega k)
    have hmlam : β ∪ apply e (zfNat.{u} k) ∈ lam := by
      rcases ord_union_eq_left_or_right (hlamOrd.mem hβlam) (hlamOrd.mem hx) with ⟨h, _⟩ | ⟨h, _⟩
      · rw [h]; exact hβlam
      · rw [h]; exact hx
    let target := insert (β ∪ apply e (zfNat.{u} k)) (β ∪ apply e (zfNat.{u} k))
    have htargetLam : target ∈ lam := hlamLim.2.2 _ hmlam
    have hβsubT : dom (wfRec step (zfNat.{u} k)) ⊆ target := by
      rw [hβEq]; intro z hz
      exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hz))
    obtain ⟨v₀, hv₀T, hv₀dom, hukv₀⟩ := hTsubNorm _ hukT target htargetLam hβsubT
    have hGoodV : ∀ v ∈ Tsub, (wfRec step (zfNat.{u} k) ⊆ v ∧
        ZFSet.IsFunc target (zfNat.{u} 2) v) →
        ∀ u ∈ Tsub, ZFSet.pair (zfNat.{u} k) u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
          u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair (zfNat.{u} k) x ∈ e →
            ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v) := by
      intro v _ ⟨huv, hvF⟩ u _ hmem
      obtain ⟨m, _, hpair⟩ := mem_wfRecGraph.mp hmem
      obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hpair
      rw [hval] at *
      refine ⟨huv, fun x _ hkx β' _ huF => ?_⟩
      have hxeq : x = apply e (zfNat.{u} k) :=
        (apply_eq_of_mem (isFunction_of_isFunc heFunc) hkx).symm
      have hβ'eq : β' = β := (dom_eq_of_isFunc huF).symm.trans hβEq
      rw [hxeq, hβ'eq]; exact hvF
    have hv₀Func : ZFSet.IsFunc target (zfNat.{u} 2) v₀ := by
      obtain ⟨_, γ, _, hv₀F⟩ := ZFSet.mem_sep.mp (hTsubB hv₀T)
      exact ((dom_eq_of_isFunc hv₀F).symm.trans hv₀dom) ▸ hv₀F
    let R : Set Ordinal.{u} := { d | ∃ v ∈ Tsub,
      (∀ u ∈ Tsub, ZFSet.pair (zfNat.{u} k) u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
        u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair (zfNat.{u} k) x ∈ e →
          ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v)) ∧
      d = (apply c v).rank }
    have hRne : R.Nonempty :=
      ⟨(apply c v₀).rank, v₀, hv₀T, hGoodV v₀ hv₀T ⟨hukv₀, hv₀Func⟩, rfl⟩
    obtain ⟨v₁, hv₁T, hv₁g, hv₁r⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hv₁min : ∀ v' ∈ Tsub, (∀ u ∈ Tsub,
        ZFSet.pair (zfNat.{u} k) u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
        u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair (zfNat.{u} k) x ∈ e →
          ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v')) →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair v₁ ξ ∈ c → ξ' ∉ ξ := by
      intro v' hv'T hv'g ξ' _ h1' ξ _ h1 hlt
      have hξ'eq : apply c v' = ξ' := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1'
      have hξeq : apply c v₁ = ξ := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
        ⟨v', hv'T, hv'g, rfl⟩ (hv₁r ▸ hξ'eq ▸ hξeq ▸ ZFSet.rank_lt_of_mem hlt)
    have hne0 : zfNat.{u} (k + 1) ≠ ∅ := fun h => by
      have hm : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
      exact ZFSet.notMem_empty _ (h ▸ hm)
    have hex1 : ∃ m ∈ zfNat.{u} (k + 1), zfNat.{u} (k + 1) = insert m m ∧
        ∃ v ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair m u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
          u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair m x ∈ e →
            ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v)) ∧
          ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair m u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
            u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair m x ∈ e →
              ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
                ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v')) →
            ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
              ∀ ξ ∈ aleph1In M, ZFSet.pair v ξ ∈ c → ξ' ∉ ξ :=
      ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl, v₁, hv₁T, hv₁g, hv₁min⟩
    have heval : ∃ w ∈ Tsub, wfRec step (zfNat.{u} (k + 1)) = w ∧
        wfRec step (zfNat.{u} k) ⊆ w ∧ ZFSet.IsFunc target (zfNat.{u} 2) w := by
      rw [wfRec_eq]
      change ∃ w ∈ Tsub, branchBuildStep M lam Tsub c e t₀ (zfNat.{u} (k + 1))
        (wfRecGraph step (zfNat.{u} (k + 1))) = w ∧ _
      dsimp only [branchBuildStep]
      split_ifs with h0'
      · exact (hne0 h0').elim
      · have hmEq : hex1.choose = zfNat.{u} k := by
          rcases ZFSet.mem_insert_iff.mp hex1.choose_spec.1 with h | h
          · exact h
          · have hm' : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
            rw [hex1.choose_spec.2.1] at hm'
            rcases ZFSet.mem_insert_iff.mp hm' with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        have hwc := hex1.choose_spec.2.2.choose_spec
        have hmemK : ZFSet.pair hex1.choose (wfRec step (zfNat.{u} k)) ∈
            wfRecGraph step (zfNat.{u} (k + 1)) := by
          rw [hmEq]; exact mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩
        have hgu := hwc.2.1 (wfRec step (zfNat.{u} k)) hukT hmemK
        have hpairE : ZFSet.pair hex1.choose (apply e (zfNat.{u} k)) ∈ e := by
          rw [hmEq]
          exact pair_apply_mem (isFunction_of_isFunc heFunc)
            ((dom_eq_of_isFunc heFunc).symm ▸ zfNat_mem_omega k)
        exact ⟨hex1.choose_spec.2.2.choose, hwc.1, rfl, hgu.1,
          hgu.2 (apply e (zfNat.{u} k)) hx hpairE β hβlam hukF⟩
    obtain ⟨w, hwT, hweq, hukw, hwF⟩ := heval
    rw [hweq]
    refine ⟨hwT, fun z hz => hukw (ht₀uk hz), fun j hj => ?_, fun k' hk' => ?_⟩
    · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
      · exact fun z hz => hukw (hprev j hlt hz)
      · exact hukw
    · obtain rfl : k' = k := Nat.succ.inj hk'.symm
      rw [dom_eq_of_isFunc hwF]
      dsimp only [target]
      rcases ord_union_eq_left_or_right (hlamOrd.mem hβlam) (hlamOrd.mem hx) with ⟨h, hs⟩ | ⟨h, _⟩
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hlamOrd.mem hx) (hlamOrd.mem hβlam) with
          hl | rfl | hg
        · exact ZFSet.mem_insert_of_mem _ (by rw [h]; exact hl)
        · rw [h]; exact ZFSet.mem_insert _ _
        · exact (ZFSet.mem_irrefl _ (hs hg)).elim
      · rw [h]; exact ZFSet.mem_insert _ _

/-- At a limit ordinal `lam ∈ ω₁^M`, given a normal downward-closed subtree `Tsub` of height
`lam` and any `t ∈ Tsub`, there exists a `GoodBranch M lam Tsub A t s`. -/
private theorem exists_goodBranch_at_limit {lam Tsub A c t : ZFSet.{u}}
    (hlam1 : lam ∈ aleph1In M) (hlamLim : IsLimitOrdinal lam)
    (hTsubM : Tsub ∈ M) (hTsubB : Tsub ⊆ binSeqsIn M)
    (hTsubH : ∀ u ∈ Tsub, dom u ∈ lam)
    (hTsubDown : ∀ u ∈ Tsub, ∀ β ∈ dom u, restrictBin u β ∈ Tsub)
    (hTsubNorm : ∀ u ∈ Tsub, ∀ β ∈ lam, dom u ⊆ β → ∃ v ∈ Tsub, dom v = β ∧ u ⊆ v)
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (ht : t ∈ Tsub) :
    ∃ s ∈ binSeqsIn M, GoodBranch M lam Tsub A t s := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hlamM : lam ∈ M := hTrans aleph1In_mem hlam1
  have hlamOrd := hlamLim.1
  have hexT₀ : ∃ t₀ ∈ Tsub, t ⊆ t₀ ∧ (IsMaxAntichainIn Tsub A → ∃ a ∈ A, a ⊆ t₀) := by
    by_cases hM : IsMaxAntichainIn Tsub A
    · obtain ⟨a, haA, hat | hta⟩ := hM.2.2 t ht
      · exact ⟨t, ht, fun _ h => h, fun _ => ⟨a, haA, hat⟩⟩
      · exact ⟨a, hM.1 haA, hta, fun _ => ⟨a, haA, fun _ h => h⟩⟩
    · exact ⟨t, ht, fun _ h => h, fun h => (hM h).elim⟩
  obtain ⟨t₀, ht₀, htt₀, ht₀A⟩ := hexT₀
  have ht₀M : t₀ ∈ M := hTrans hTsubM ht₀
  have h0lam : (∅ : ZFSet.{u}) ∈ lam := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamOrd with h | heq | h
    · exact h
    · exact (hlamLim.2.1 heq.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  obtain ⟨e, heM, heFunc, heSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hlamM hW h0lam (isCountableIn_of_mem_aleph1In hlam1)
  let step := branchBuildStep M lam Tsub c e t₀
  have hGM : ∀ n ∈ M, ∀ r ∈ M, step n r ∈ M := fun _ _ _ _ => by
    dsimp only [step, branchBuildStep]; split_ifs with h0 h1
    · exact ht₀M
    · exact hTrans hTsubM h1.choose_spec.2.2.choose_spec.1
    · exact TransitiveModel.empty_mem M
  have hStepDef := definable3_branchBuildStep hlamM hlamLim hTsubM hTsubB hcM hcInj heM ht₀M
  let G := wfRecGraph step ZFSet.omega
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hGM hStepDef hW
    have heq : G = restrict f ZFSet.omega := by
      ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec step n, rfl⟩
      · rintro ⟨hzf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hChain := branchBuildStep_chain hlamLim hTsubB hTsubH hTsubNorm hcInj heFunc ht₀
  -- Set `s := ⋃₀ ran G ∈ M`!
  let s := ZFSet.sUnion (ran G)
  have hsM : s ∈ M := TransitiveModel.sUnion_mem (ran_mem hGM_mem)
  have hsmem : ∀ p, p ∈ s ↔ ∃ n : ℕ, p ∈ wfRec step (zfNat.{u} n) := by
    intro p; rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨u, hu, hpu⟩
      obtain ⟨m, hm⟩ := mem_ran.mp hu
      obtain ⟨m', hm'w, hp⟩ := mem_wfRecGraph.mp hm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'w
      exact ⟨n, hpu⟩
    · rintro ⟨n, hpn⟩
      exact ⟨wfRec step (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, mem_wfRecGraph.mpr ⟨zfNat.{u} n, zfNat_mem_omega n, rfl⟩⟩, hpn⟩
  have hsFunc : ZFSet.IsFunc lam (zfNat.{u} 2) s := by
    refine ⟨fun p hp => ?_, fun γ hγ => ?_⟩
    · obtain ⟨n, hpn⟩ := (hsmem p).mp hp
      obtain ⟨_, α, _, huF⟩ := ZFSet.mem_sep.mp (hTsubB (hChain n).1)
      have hαlam : α ∈ lam := (dom_eq_of_isFunc huF) ▸ hTsubH _ (hChain n).1
      obtain ⟨γ, hγ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (huF.1 hpn)
      exact ZFSet.pair_mem_prod.mpr ⟨hlamOrd.isTransitive.mem_trans hγ hαlam, hb⟩
    · obtain ⟨m, hm, hmγ⟩ := heSurj γ hγ
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      have hγdom : γ ∈ dom (wfRec step (zfNat.{u} (k + 1))) :=
        (apply_eq_of_mem (isFunction_of_isFunc heFunc) hmγ) ▸ (hChain (k + 1)).2.2.2 k rfl
      obtain ⟨_, α, _, huF⟩ := ZFSet.mem_sep.mp (hTsubB (hChain (k + 1)).1)
      obtain ⟨b, hγb, huniq⟩ := huF.2 γ ((dom_eq_of_isFunc huF) ▸ hγdom)
      refine ⟨b, (hsmem _).mpr ⟨k + 1, hγb⟩, fun b' hb' => ?_⟩
      obtain ⟨n, hγb'⟩ := (hsmem _).mp hb'
      rcases le_total n (k + 1) with hle | hle
      · rcases Nat.lt_or_eq_of_le hle with hlt | rfl
        · exact huniq b' ((hChain (k + 1)).2.2.1 n hlt hγb')
        · exact huniq b' hγb'
      · obtain ⟨_, α', _, huF'⟩ := ZFSet.mem_sep.mp (hTsubB (hChain n).1)
        rcases Nat.lt_or_eq_of_le hle with hlt | rfl
        · exact (isFunction_of_isFunc huF').2 γ b' b hγb' ((hChain n).2.2.1 (k + 1) hlt hγb)
        · exact huniq b' hγb'
  have hsB : s ∈ binSeqsIn M := ZFSet.mem_sep.mpr
    ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem h2M)).mpr
      ⟨hsM, fun z hz =>
        let ⟨γ, hγ, b, hb, heq⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        heq ▸ ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans hγ hlam1, hb⟩⟩,
     lam, hlam1, hsFunc⟩
  refine ⟨s, hsB, hsB, hsFunc, fun p hp => (hsmem p).mpr ⟨0, (hChain 0).2.1 (htt₀ hp)⟩,
    fun β hβ => ?_, fun hMax => ?_⟩
  · obtain ⟨m, hm, hmβ⟩ := heSurj β hβ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    have hβdom : β ∈ dom (wfRec step (zfNat.{u} (k + 1))) :=
      (apply_eq_of_mem (isFunction_of_isFunc heFunc) hmβ) ▸ (hChain (k + 1)).2.2.2 k rfl
    have hEq : restrictBin s β = restrictBin (wfRec step (zfNat.{u} (k + 1))) β := by
      have hsub : wfRec step (zfNat.{u} (k + 1)) ⊆ s := fun p hp => (hsmem p).mpr ⟨k + 1, hp⟩
      obtain ⟨_, α, _, huF⟩ := ZFSet.mem_sep.mp (hTsubB (hChain (k + 1)).1)
      have hαEq : dom (wfRec step (zfNat.{u} (k + 1))) = α := dom_eq_of_isFunc huF
      have hαlam : α ∈ lam := hαEq ▸ hTsubH _ (hChain (k + 1)).1
      have hβα : β ⊆ α := (hlamOrd.mem hαlam).isTransitive _ (hαEq ▸ hβdom)
      have hrestF := restrictBin_isFunc hβα huF
      exact restrictBin_of_subset hrestF hsFunc
        (fun p hp => hsub (restrictBin_subset _ _ hp))
    rw [hEq]
    exact hTsubDown _ (hChain (k + 1)).1 β hβdom
  · obtain ⟨a, haA, hat₀⟩ := ht₀A hMax
    exact ⟨a, haA, fun p hp => (hsmem p).mpr ⟨0, (hChain 0).2.1 (hat₀ hp)⟩⟩

/-- Extend any antichain `A ⊆ T` (`T ⊆ binSeqsIn M`) in `M` to a maximal antichain `A' ∈ M` of
`T` using `c : binSeqsIn M ↪ ω₁^M`. -/
private theorem exists_maxAntichain_extending {T c A : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hAM : A ∈ M) (hAT : A ⊆ T) (hAanti : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) :
    ∃ A' ∈ M, A ⊆ A' ∧ IsMaxAntichainIn T A' := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- Recursive step on `ξ ∈ ω₁^M`: return `{t}` if `c(t) = ξ` and `t ∈ T` is incomparable with
  -- `A` and all `⋃_{η ∈ ξ} r(η)`; else `∅`.
  let extStep : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun ξ r =>
    ZFSet.sep (fun t => ZFSet.pair t ξ ∈ c ∧
      (∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) ∧
      (∀ η ∈ ξ, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ r →
        ∀ a ∈ B, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a))) T
  have hPowT : TransitiveModel.powersetIn M T ∈ M := TransitiveModel.powersetIn_mem hTM
  have hStepDef : Definable3 M (fun ξ r Y => Y = extStep ξ r) := by
    have hPred : Delta0Pred M (fun ρ =>
        -- `0 = t, 1 = ξ, 2 = r`
        ZFSet.pair (ρ 0) (ρ 1) ∈ c ∧
        (∀ a ∈ A, ¬ (a ⊆ ρ 0) ∧ ¬ (ρ 0 ⊆ a)) ∧
        (∀ η ∈ ρ 1, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ ρ 2 →
          ∀ a ∈ B, ¬ (a ⊆ ρ 0) ∧ ¬ (ρ 0 ⊆ a))) :=
      (Delta0Pred.pair_mem_const hTrans hNe hcM 0 1).and
        ((Delta0Pred.ball_const hTrans hAM
          ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).not.and
           (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).not)).and
         (Delta0Pred.ball hTrans 1 (Delta0Pred.ball_const hTrans hPowT
           ((Delta0Pred.pair_mem hTrans hNe 1 0 4).imp
             (Delta0Pred.ball hTrans 0
               ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 4)).not.and
                (Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 1)).not))))))
    have hMain : Delta0Pred M (fun ρ =>
        (∀ t ∈ ρ 2, t ∈ T ∧ ZFSet.pair t (ρ 0) ∈ c ∧
          (∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) ∧
          (∀ η ∈ ρ 0, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ ρ 1 →
            ∀ a ∈ B, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a))) ∧
        (∀ t ∈ T, (ZFSet.pair t (ρ 0) ∈ c ∧
          (∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) ∧
          (∀ η ∈ ρ 0, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ ρ 1 →
            ∀ a ∈ B, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a))) → t ∈ ρ 2)) :=
      (Delta0Pred.ball hTrans 2 ((Delta0Pred.mem_const hTM 0).and hPred)).and
      (Delta0Pred.ball_const hTrans hTM (hPred.imp (Delta0Pred.mem hNe 0 3)))
    refine hMain.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext t; rw [ZFSet.mem_sep]; exact ⟨hf t, fun ⟨a, b⟩ => hb t a b⟩
    · intro heq; rw [heq]; exact ⟨fun t ht => ZFSet.mem_sep.mp ht,
        fun t a b => ZFSet.mem_sep.mpr ⟨a, b⟩⟩
  have hGM : ∀ ξ ∈ M, ∀ r ∈ M, extStep ξ r ∈ M := fun ξ hξM r hrM => by
    have hP0 : Delta0Pred M (fun ρ =>
        ZFSet.pair (ρ 2) (ρ 0) ∈ c ∧
        (∀ a ∈ A, ¬ (a ⊆ ρ 2) ∧ ¬ (ρ 2 ⊆ a)) ∧
        (∀ η ∈ ρ 0, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ ρ 1 →
          ∀ a ∈ B, ¬ (a ⊆ ρ 2) ∧ ¬ (ρ 2 ⊆ a))) :=
      (Delta0Pred.pair_mem_const hTrans hNe hcM 2 0).and
        ((Delta0Pred.ball_const hTrans hAM
          ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 4)).not.and
           (Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 1)).not)).and
         (Delta0Pred.ball hTrans 0 (Delta0Pred.ball_const hTrans hPowT
           ((Delta0Pred.pair_mem hTrans hNe 1 0 3).imp
             (Delta0Pred.ball hTrans 0
               ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 6)).not.and
                (Delta0Pred.ball hTrans 5 (Delta0Pred.mem hNe 0 1)).not))))))
    have hP : Definable1 M (fun t => ZFSet.pair t ξ ∈ c ∧
        (∀ a ∈ A, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a)) ∧
        (∀ η ∈ ξ, ∀ B ∈ TransitiveModel.powersetIn M T, ZFSet.pair η B ∈ r →
          ∀ a ∈ B, ¬ (a ⊆ t) ∧ ¬ (t ⊆ a))) :=
      ((hP0.spec hξM).spec hrM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP hTM
  let G := wfRecGraph extStep (aleph1In M)
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hGM hStepDef aleph1In_mem
    have heq : G = restrict f (aleph1In M) := by
      ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨ξ, hξ, rfl⟩
        have hξd := haf.2.1.mem_trans hξ hdom
        exact ⟨haf.apply_eq hξd ▸ pair_apply_mem haf.1 hξd, ξ, hξ, wfRec extStep ξ, rfl⟩
      · rintro ⟨hzf, ξ, hξ, w, rfl⟩
        have hξd := haf.2.1.mem_trans hξ hdom
        exact ⟨ξ, hξ, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hξd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM aleph1In_mem
  have hwfMem : ∀ ξ ∈ aleph1In M, wfRec extStep ξ ∈ TransitiveModel.powersetIn M T := fun ξ hξ =>
    (TransitiveModel.mem_powersetIn hTM).mpr
      ⟨hTrans (ran_mem hGM_mem) (mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩⟩),
       by rw [wfRec_eq]; exact ZFSet.sep_subset⟩
  let A' := A ∪ ZFSet.sUnion (ran G)
  have hA'M : A' ∈ M := TransitiveModel.union_mem hAM (TransitiveModel.sUnion_mem (ran_mem hGM_mem))
  have hA'mem : ∀ x, x ∈ A' ↔ x ∈ A ∨ ∃ ξ ∈ aleph1In M, x ∈ wfRec extStep ξ := by
    intro x; rw [ZFSet.mem_union, ZFSet.mem_sUnion]; apply or_congr_right
    constructor
    · rintro ⟨B, hB, hxB⟩
      obtain ⟨ξ, hξB⟩ := mem_ran.mp hB
      obtain ⟨ξ', hξ', hp⟩ := mem_wfRecGraph.mp hξB
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨ξ, hξ', hxB⟩
    · rintro ⟨ξ, hξ, hx⟩
      exact ⟨wfRec extStep ξ, mem_ran.mpr ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩⟩, hx⟩
  refine ⟨A', hA'M, fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun x hx => ?_,
    fun x hx y hy hne hxy => ?_, fun t ht => ?_⟩
  · rcases (hA'mem x).mp hx with hxA | ⟨ξ, hξ, hxξ⟩
    · exact hAT hxA
    · exact ((TransitiveModel.mem_powersetIn hTM).mp (hwfMem ξ hξ)).2 hxξ
  · rcases (hA'mem x).mp hx with hxA | ⟨ξ₁, hξ₁, hx1⟩ <;>
    rcases (hA'mem y).mp hy with hyA | ⟨ξ₂, hξ₂, hy2⟩
    · exact hAanti x hxA y hyA hne hxy
    · rw [wfRec_eq] at hy2
      exact ((ZFSet.mem_sep.mp hy2).2.2.1 x hxA).1 hxy
    · rw [wfRec_eq] at hx1
      exact ((ZFSet.mem_sep.mp hx1).2.2.1 y hyA).2 hxy
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ₁)
          (isOrdinal_aleph1In.mem hξ₂) with hlt | rfl | hgt
      · rw [wfRec_eq] at hy2
        exact ((ZFSet.mem_sep.mp hy2).2.2.2 ξ₁ hlt (wfRec extStep ξ₁) (hwfMem ξ₁ hξ₁)
          (mem_wfRecGraph.mpr ⟨ξ₁, hlt, rfl⟩) x hx1).1 hxy
      · rw [wfRec_eq] at hx1 hy2
        exact hne (hcInj.2 x (hTB (ZFSet.mem_sep.mp hx1).1) y (hTB (ZFSet.mem_sep.mp hy2).1)
          ξ₁ hξ₁ (ZFSet.mem_sep.mp hx1).2.1 (ZFSet.mem_sep.mp hy2).2.1)
      · rw [wfRec_eq] at hx1
        exact ((ZFSet.mem_sep.mp hx1).2.2.2 ξ₂ hgt (wfRec extStep ξ₂) (hwfMem ξ₂ hξ₂)
          (mem_wfRecGraph.mpr ⟨ξ₂, hgt, rfl⟩) y hy2).2 hxy
  · -- Maximality: for `t ∈ T`, let `ξ = c(t) ∈ ω₁^M`. Either `t ∈ wfRec extStep ξ ⊆ A'` or some
    -- element of `A ∪ ⋃_{η ∈ ξ} wfRec extStep η ⊆ A'` is comparable with `t`!
    obtain ⟨ξ, htξ, _⟩ := hcInj.1.2 t (hTB ht)
    have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 htξ)).2
    by_cases hcomp : ∃ a ∈ A', a ⊆ t ∨ t ⊆ a
    · exact hcomp
    · push Not at hcomp
      refine ⟨t, (hA'mem t).mpr (Or.inr ⟨ξ, hξ1, ?_⟩), Or.inl fun _ h => h⟩
      rw [wfRec_eq]
      refine ZFSet.mem_sep.mpr ⟨ht, htξ,
        fun a ha => hcomp a ((hA'mem a).mpr (Or.inl ha)),
        fun η hη B _ hηB a haB => ?_⟩
      obtain ⟨η', hη'ξ, hp⟩ := mem_wfRecGraph.mp hηB
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hcomp a ((hA'mem a).mpr (Or.inr ⟨η, isOrdinal_aleph1In.isTransitive.mem_trans hη'ξ hξ1,
        haB⟩))

/-- One closure step for the sealing club: for any `α ∈ ω₁^M`, find `β ∈ ω₁^M` above `α` closing
`c` and `A'` on `T_{<α}`. -/
private theorem sealing_step_exists {T c A' α : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTcnt : IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') (hα1 : α ∈ aleph1In M) :
    ∃ β ∈ aleph1In M, α ∈ β ∧
      (∀ t ∈ T, dom t ∈ α → apply c t ∈ β) ∧
      (∀ t ∈ T, dom t ∈ α → ∃ a ∈ A', dom a ∈ β ∧ (a ⊆ t ∨ t ⊆ a)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let Tα := ZFSet.sep (fun t => dom t ∈ α) T
  have hTαEq : Tα = ZFSet.sep (fun t => ∃ β ∈ α, ZFSet.IsFunc β (zfNat.{u} 2) t) T := by
    ext t; simp only [Tα, ZFSet.mem_sep]; apply and_congr_right; intro ht
    obtain ⟨_, γ, _, htF⟩ := ZFSet.mem_sep.mp (hTB ht)
    exact ⟨fun h => ⟨γ, (dom_eq_of_isFunc htF) ▸ h, htF⟩,
      fun ⟨β, hβ, hF⟩ => (dom_eq_of_isFunc hF).symm ▸ hβ⟩
  have hTαM : Tα ∈ M := by
    rw [hTαEq]
    have hP : Definable1 M (fun t => ∃ β ∈ α, ZFSet.IsFunc β (zfNat.{u} 2) t) :=
      (Delta0Pred.bex_const hTrans hαM (delta0Pred_isFunc h2M)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hTM
  let I₁ := ZFSet.sep (fun ξ => ∃ t ∈ Tα, ZFSet.pair t ξ ∈ c) (aleph1In M)
  have hI₁M : I₁ ∈ M := by
    have hP : Definable1 M (fun ξ => ∃ t ∈ Tα, ZFSet.pair t ξ ∈ c) :=
      (Delta0Pred.bex_const hTrans hTαM
        (Delta0Pred.pair_mem_const hTrans hNe hcM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hI₁Cnt : IsCountableIn M I₁ := by
    let f₁ := restrict c Tα
    have hf₁M : f₁ ∈ M := restrict_mem hcM hTαM
    refine isCountableIn_of_hasSurjectionIn hI₁M hTαM ⟨f₁, hf₁M, ⟨fun z hz => ?_, fun t ht => ?_⟩,
        fun ξ hξ => ?_⟩ hTcnt
    · obtain ⟨hzc, t, ht, ξ, rfl⟩ := mem_restrict.mp hz
      have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hzc)).2
      exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_sep.mpr ⟨hξ1, t, ht, hzc⟩⟩
    · obtain ⟨ξ, htξ, hu⟩ := hcInj.1.2 t (hTB (ZFSet.mem_sep.mp ht).1)
      refine ⟨ξ, mem_restrict.mpr ⟨htξ, t, ht, ξ, rfl⟩,
        fun ξ' hξ' => hu ξ' (mem_restrict.mp hξ').1⟩
    · obtain ⟨_, t, ht, htξ⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨t, ht, mem_restrict.mpr ⟨htξ, t, ht, ξ, rfl⟩⟩
  obtain ⟨β₁, hβ₁1, hβ₁bd⟩ := exists_bound_of_isCountableIn_aleph1 hI₁M ZFSet.sep_subset hI₁Cnt
  let GoodA : ZFSet.{u} → ZFSet.{u} → Prop := fun t a =>
    a ∈ A' ∧ (a ⊆ t ∨ t ⊆ a) ∧
    ∀ a' ∈ A', (a' ⊆ t ∨ t ⊆ a') →
      ∀ ξ' ∈ aleph1In M, ZFSet.pair a' ξ' ∈ c →
        ∀ ξ ∈ aleph1In M, ZFSet.pair a ξ ∈ c → ξ' ∉ ξ
  have hGoodADef : Delta0Pred M (fun ρ => GoodA (ρ 0) (ρ 1)) :=
    (Delta0Pred.mem_const hA'M 1).and
      (((Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).or
        (Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2))).and
       (Delta0Pred.ball_const hTrans hA'M
         (((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).or
           (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1))).imp
          (Delta0Pred.ball_const hTrans aleph1In_mem
            ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
              (Delta0Pred.ball_const hTrans aleph1In_mem
                ((Delta0Pred.pair_mem_const hTrans hNe hcM 4 0).imp
                  (Delta0Pred.mem hNe 1 0).not)))))))
  let I₂ := ZFSet.sep (fun γ => ∃ t ∈ Tα, ∃ a ∈ A',
      ZFSet.IsFunc γ (zfNat.{u} 2) a ∧ GoodA t a) (aleph1In M)
  have hI₂M : I₂ ∈ M := by
    have hP : Definable1 M (fun γ => ∃ t ∈ Tα, ∃ a ∈ A',
        ZFSet.IsFunc γ (zfNat.{u} 2) a ∧ GoodA t a) :=
      (Delta0Pred.bex_const hTrans hTαM (Delta0Pred.bex_const hTrans hA'M
        (((delta0Pred_isFunc h2M).reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
          (hGoodADef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hGoodAEx : ∀ t ∈ Tα, ∃ a ∈ A', GoodA t a := fun t ht => by
    have htT := (ZFSet.mem_sep.mp ht).1
    let R : Set Ordinal.{u} :=
      { d | ∃ a ∈ A', (a ⊆ t ∨ t ⊆ a) ∧ d = (apply c a).rank }
    have hRne : R.Nonempty :=
      let ⟨a, ha, hc⟩ := hA'Max.2.2 t htT; ⟨(apply c a).rank, a, ha, hc, rfl⟩
    obtain ⟨a₀, ha₀, hcmp₀, ha₀r⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    refine ⟨a₀, ha₀, ha₀, hcmp₀, fun a' ha' hcmp' ξ' _ h1' ξ _ h1 hlt => ?_⟩
    have hξ'eq := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1'
    have hξeq := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1
    exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
      ⟨a', ha', hcmp', rfl⟩ (ha₀r ▸ hξ'eq ▸ hξeq ▸ ZFSet.rank_lt_of_mem hlt)
  have hGoodAUniq : ∀ t a₁ a₂, GoodA t a₁ → GoodA t a₂ → a₁ = a₂ := fun t a₁ a₂ h1 h2 => by
    obtain ⟨ξ1, hm1, _⟩ := hcInj.1.2 a₁ (hTB (hA'Max.1 h1.1))
    obtain ⟨ξ2, hm2, _⟩ := hcInj.1.2 a₂ (hTB (hA'Max.1 h2.1))
    have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hm1)).2
    have hξ2 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hm2)).2
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ1)
        (isOrdinal_aleph1In.mem hξ2) with hlt | heq | hgt
    · exact (h2.2.2 a₁ h1.1 h1.2.1 ξ1 hξ1 hm1 ξ2 hξ2 hm2 hlt).elim
    · exact hcInj.2 a₁ (hTB (hA'Max.1 h1.1)) a₂ (hTB (hA'Max.1 h2.1)) ξ2 hξ2 (heq ▸ hm1) hm2
    · exact (h1.2.2 a₂ h2.1 h2.2.1 ξ2 hξ2 hm2 ξ1 hξ1 hm1 hgt).elim
  have hI₂Cnt : IsCountableIn M I₂ := by
    let f₂ := ZFSet.sep (fun pr => ∃ t ∈ Tα, ∃ γ ∈ I₂, pr = ZFSet.pair t γ ∧
        ∃ a ∈ A', ZFSet.IsFunc γ (zfNat.{u} 2) a ∧ GoodA t a) (ZFSet.prod Tα I₂)
    have hf₂M : f₂ ∈ M := by
      have hP : Definable1 M (fun pr => ∃ t ∈ Tα, ∃ γ ∈ I₂, pr = ZFSet.pair t γ ∧
          ∃ a ∈ A', ZFSet.IsFunc γ (zfNat.{u} 2) a ∧ GoodA t a) :=
        (Delta0Pred.bex_const hTrans hTαM (Delta0Pred.bex_const hTrans hI₂M
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.bex_const hTrans hA'M
              (((delta0Pred_isFunc h2M).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (hGoodADef.reindex (fun | 0 => 2 | 1 => 0 | n => n))))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hTαM hI₂M)
    refine isCountableIn_of_hasSurjectionIn hI₂M hTαM
      ⟨f₂, hf₂M, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun γ hγ => ?_⟩ hTcnt
    · obtain ⟨a, ha, hga⟩ := hGoodAEx t ht
      obtain ⟨_, γ, hγ1, haF⟩ := ZFSet.mem_sep.mp (hTB (hA'Max.1 ha))
      have hγI : γ ∈ I₂ := ZFSet.mem_sep.mpr ⟨hγ1, t, ht, a, ha, haF, hga⟩
      refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hγI⟩,
          t, ht, γ, hγI, rfl, a, ha, haF, hga⟩, fun γ' hγ' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, a', _, ha'F, hga'⟩ := ZFSet.mem_sep.mp hγ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have haeq : a' = a := hGoodAUniq t a' a hga' hga
      rw [haeq] at ha'F
      exact (dom_eq_of_isFunc ha'F).symm.trans (dom_eq_of_isFunc haF)
    · obtain ⟨_, t, ht, a, ha, haF, hga⟩ := ZFSet.mem_sep.mp hγ
      exact ⟨t, ht, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hγ⟩, t, ht, γ, hγ, rfl, a, ha, haF, hga⟩⟩
  obtain ⟨β₂, hβ₂1, hβ₂bd⟩ := exists_bound_of_isCountableIn_aleph1 hI₂M ZFSet.sep_subset hI₂Cnt
  have hm1 : α ∪ β₁ ∈ aleph1In M := by
    rcases ord_union_eq_left_or_right (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ₁1) with ⟨h, _⟩ | ⟨h, _⟩
    · rw [h]; exact hα1
    · rw [h]; exact hβ₁1
  have hm2 : (α ∪ β₁) ∪ β₂ ∈ aleph1In M := by
    rcases ord_union_eq_left_or_right (isOrdinal_aleph1In.mem hm1)
        (isOrdinal_aleph1In.mem hβ₂1) with ⟨h, _⟩ | ⟨h, _⟩
    · rw [h]; exact hm1
    · rw [h]; exact hβ₂1
  let β := insert ((α ∪ β₁) ∪ β₂) ((α ∪ β₁) ∪ β₂)
  have hβ1 : β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 _ hm2
  have hle_m : ∀ x ∈ aleph1In M, x ⊆ (α ∪ β₁) ∪ β₂ → x ∈ β := fun x hx hsub => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hx)
        (isOrdinal_aleph1In.mem hm2) with hlt | rfl | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim
  refine ⟨β, hβ1,
    hle_m α hα1 fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))),
    fun t ht hdt => ?_, fun t ht hdt => ?_⟩
  · have hctI : apply c t ∈ I₁ := ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hcInj.1 (hTB ht), t, ZFSet.mem_sep.mpr ⟨ht, hdt⟩,
        pair_apply_mem (isFunction_of_isFunc hcInj.1) ((dom_eq_of_isFunc hcInj.1).symm ▸ hTB ht)⟩
    have hctβ₁ : apply c t ∈ β₁ := hβ₁bd _ hctI
    have hβ₁m : β₁ ⊆ (α ∪ β₁) ∪ β₂ := fun z hz =>
      ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))
    exact ZFSet.mem_insert_of_mem _ (hβ₁m hctβ₁)
  · obtain ⟨a, ha, hga⟩ := hGoodAEx t (ZFSet.mem_sep.mpr ⟨ht, hdt⟩)
    obtain ⟨_, γ, hγ1, haF⟩ := ZFSet.mem_sep.mp (hTB (hA'Max.1 ha))
    have hγβ₂ : γ ∈ β₂ := hβ₂bd γ (ZFSet.mem_sep.mpr ⟨hγ1, t, ZFSet.mem_sep.mpr ⟨ht, hdt⟩,
      a, ha, haF, hga⟩)
    exact ⟨a, ha, (dom_eq_of_isFunc haF).symm ▸
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr hγβ₂)), hga.2.1⟩

/-- Closure relation for one step of the sealing-club recursion. -/
private def SealingClose (M : Set ZFSet.{u}) [TransitiveModel M]
    (T c A' α β : ZFSet.{u}) : Prop :=
  β ∈ aleph1In M ∧ α ∈ β ∧
  (∀ t ∈ T, dom t ∈ α → apply c t ∈ β) ∧
  (∀ t ∈ T, dom t ∈ α → ∃ a ∈ A', dom a ∈ β ∧ (a ⊆ t ∨ t ⊆ a))

/-- Recursion step for iterating `SealingClose` `ω` times. -/
private def sealingNextStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (T c A' α₀ n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then α₀
  else if h : ∃ k ∈ n, n = insert k k ∧ ∃ β ∈ aleph1In M,
      (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ r → SealingClose M T c A' α β) ∧
      ∀ β' ∈ β, ¬ (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ r → SealingClose M T c A' α β') then
    h.choose_spec.2.2.choose
  else ∅

/-- Definability of `sealingNextStep`. -/
private theorem definable3_sealingNextStep {T c A' α₀ : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') (hα₀M : α₀ ∈ M) :
    Definable3 M (fun n r y => y = sealingNextStep M T c A' α₀ n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hDomIn : ∀ i j, Delta0Pred M (fun ρ =>
      ∃ β ∈ ρ j, ZFSet.IsFunc β (zfNat.{u} 2) (ρ i)) := fun i j =>
    Delta0Pred.bex hTrans j ((delta0Pred_isFunc h2M).reindex (fun | 0 => 0 | 1 => i + 1 | n => n))
  have hCloseDef : Delta0Pred M (fun ρ => SealingClose M T c A' (ρ 0) (ρ 1)) := by
    have hRaw : Delta0Pred M (fun ρ =>
        ρ 1 ∈ aleph1In M ∧ ρ 0 ∈ ρ 1 ∧
        (∀ t ∈ T, (∃ γ ∈ ρ 0, ZFSet.IsFunc γ (zfNat.{u} 2) t) →
          ∃ ξ ∈ ρ 1, ZFSet.pair t ξ ∈ c) ∧
        (∀ t ∈ T, (∃ γ ∈ ρ 0, ZFSet.IsFunc γ (zfNat.{u} 2) t) →
          ∃ a ∈ A', (∃ γ ∈ ρ 1, ZFSet.IsFunc γ (zfNat.{u} 2) a) ∧ (a ⊆ t ∨ t ⊆ a))) :=
      (Delta0Pred.mem_const aleph1In_mem 1).and
        ((Delta0Pred.mem hNe 0 1).and
          ((Delta0Pred.ball_const hTrans hTM
            ((hDomIn 0 1).imp
              (Delta0Pred.bex hTrans 2 (Delta0Pred.pair_mem_const hTrans hNe hcM 1 0)))).and
           (Delta0Pred.ball_const hTrans hTM
            ((hDomIn 0 1).imp
              (Delta0Pred.bex_const hTrans hA'M
                ((hDomIn 0 3).and
                  ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).or
                   (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)))))))))
    have hDomIff : ∀ t ∈ T, ∀ x : ZFSet.{u},
        (∃ γ ∈ x, ZFSet.IsFunc γ (zfNat.{u} 2) t) ↔ dom t ∈ x :=
      fun t ht x => by
        obtain ⟨_, δ, _, htF⟩ := ZFSet.mem_sep.mp (hTB ht)
        exact ⟨fun ⟨γ, hγ, hF⟩ => by rw [dom_eq_of_isFunc hF]; exact hγ,
          fun h => ⟨δ, (dom_eq_of_isFunc htF) ▸ h, htF⟩⟩
    exact hRaw.of_iff fun ρ _ => and_congr_right fun _ => and_congr_right fun _ => and_congr
      (forall_congr' fun t => imp_congr_right fun ht => imp_congr (hDomIff t ht (ρ 0))
        ⟨fun ⟨ξ, hξ, hm⟩ => (apply_eq_of_mem (isFunction_of_isFunc hcInj.1) hm) ▸ hξ,
         fun h => ⟨apply c t, h, pair_apply_mem (isFunction_of_isFunc hcInj.1)
           ((dom_eq_of_isFunc hcInj.1).symm ▸ hTB ht)⟩⟩)
      (forall_congr' fun t => imp_congr_right fun ht => imp_congr (hDomIff t ht (ρ 0))
        (exists_congr fun a => and_congr_right fun ha =>
          and_congr_left fun _ => hDomIff a (hA'Max.1 ha) (ρ 1)))
  have hC0 : Delta0Pred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = α₀) :=
    (Delta0Pred.isEmpty hTrans hNe 0).and (Delta0Pred.eq_const hα₀M 2)
  have hAllC : Delta0Pred M (fun ρ =>
      ∀ α ∈ aleph1In M, ZFSet.pair (ρ 1) α ∈ ρ 2 → SealingClose M T c A' α (ρ 0)) :=
    Delta0Pred.ball_const hTrans aleph1In_mem
      ((Delta0Pred.pair_mem hTrans hNe 2 0 3).imp
        (hCloseDef.reindex (fun | 0 => 0 | 1 => 1 | n => n)))
  have hMinC : Delta0Pred M (fun ρ =>
      ρ 0 ∈ aleph1In M ∧
      (∀ α ∈ aleph1In M, ZFSet.pair (ρ 1) α ∈ ρ 2 → SealingClose M T c A' α (ρ 0)) ∧
      ∀ β' ∈ ρ 0, ¬ (∀ α ∈ aleph1In M, ZFSet.pair (ρ 1) α ∈ ρ 2 → SealingClose M T c A' α β')) :=
    (Delta0Pred.mem_const aleph1In_mem 0).and
      (hAllC.and (Delta0Pred.ball hTrans 0
        (hAllC.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).not))
  have hC1 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧
        ρ 2 ∈ aleph1In M ∧
        (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ ρ 1 → SealingClose M T c A' α (ρ 2)) ∧
        ∀ β' ∈ ρ 2, ¬ (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ ρ 1 → SealingClose M T c A' α β')) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (Delta0Pred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).and
        (hMinC.reindex (fun | 0 => 3 | 1 => 0 | 2 => 2 | n => n))))
  have hC2 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ (¬ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ β ∈ aleph1In M,
        (β ∈ aleph1In M ∧
          (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ ρ 1 → SealingClose M T c A' α β) ∧
          ∀ β' ∈ β, ¬ (∀ α ∈ aleph1In M, ZFSet.pair k α ∈ ρ 1 → SealingClose M T c A' α β'))) ∧
      ρ 2 = ∅) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (((Delta0Pred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).and
          (Delta0Pred.bex_const hTrans aleph1In_mem
            (hMinC.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n))))).not).and
        (Delta0Pred.isEmpty hTrans hNe 2))
  refine ((hC0.or hC1).or hC2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [sealingNextStep]
  split_ifs with h0 h1
  · constructor
    · rintro ((⟨_, hy⟩ | ⟨hne, _⟩) | ⟨hne, _⟩)
      · exact hy
      · exact (hne h0).elim
      · exact (hne h0).elim
    · intro hy; left; left; exact ⟨h0, hy⟩
  · obtain ⟨hk, hkeq, hbc⟩ := h1.choose_spec
    obtain ⟨hb1, hba, hbmin⟩ := hbc.choose_spec
    constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, k', hk', hk'eq, hy1, hya, hymin⟩) | ⟨_, hno, _⟩)
      · exact (h0 heq0).elim
      · have hkEq : k' = h1.choose := by
          rcases ZFSet.mem_insert_iff.mp (by rw [← hkeq]; exact hk') with h | h
          · exact h
          · rcases ZFSet.mem_insert_iff.mp (by rw [← hk'eq]; exact hk) with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        rw [hkEq] at hya hymin
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hy1)
            (isOrdinal_aleph1In.mem hb1) with hlt | heq | hgt
        · exact (hbmin _ hlt hya).elim
        · exact heq
        · exact (hymin _ hgt hba).elim
      · exact (hno ⟨h1.choose, hk, hkeq, hbc.choose, hb1, hb1, hba, hbmin⟩).elim
    · intro hy; rw [hy]; left; right; exact ⟨h0, h1.choose, hk, hkeq, hb1, hba, hbmin⟩
  · constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, k, hk, hkeq, hb1, hba, hbmin⟩) | ⟨_, _, hy⟩)
      · exact (h0 heq0).elim
      · exact (h1 ⟨k, hk, hkeq, ρ 2, hb1, hba, hbmin⟩).elim
      · exact hy
    · intro hy; right
      exact ⟨h0, fun ⟨k, hk, hkeq, β, hβ1, _, hba, hbmin⟩ =>
        h1 ⟨k, hk, hkeq, β, hβ1, hba, hbmin⟩, hy⟩

/-- Unboundedness of the sealing club via `ω`-iteration of `sealing_step_exists`. -/
private theorem sealing_club_unbounded {T c A' α₀ : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTcnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') (hα₀1 : α₀ ∈ aleph1In M) :
    ∃ lam ∈ aleph1In M, α₀ ∈ lam ∧ IsLimitOrdinal lam ∧
      (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
      (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hα₀M : α₀ ∈ M := hTrans aleph1In_mem hα₀1
  let nextStep := sealingNextStep M T c A' α₀
  have hGM : ∀ n ∈ M, ∀ r ∈ M, nextStep n r ∈ M := fun _ _ _ _ => by
    dsimp only [nextStep, sealingNextStep]; split_ifs with h0 h1
    · exact hα₀M
    · exact hTrans aleph1In_mem h1.choose_spec.2.2.choose_spec.1
    · exact TransitiveModel.empty_mem M
  have hStepDef := definable3_sealingNextStep hTM hTB hcM hcInj hA'M hA'Max hα₀M
  let G := wfRecGraph nextStep ZFSet.omega
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hGM hStepDef hW
    have heq : G = restrict f ZFSet.omega := by
      ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec nextStep n, rfl⟩
      · rintro ⟨hzf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hSeq : ∀ n : ℕ, wfRec nextStep (zfNat.{u} n) ∈ aleph1In M ∧
      (n = 0 → wfRec nextStep (zfNat.{u} n) = α₀) ∧
      ∀ k, n = k + 1 →
        SealingClose M T c A' (wfRec nextStep (zfNat.{u} k)) (wfRec nextStep (zfNat.{u} n)) := by
    intro n; induction n with
    | zero =>
      have h0eq : wfRec nextStep (zfNat.{u} 0) = α₀ := by
        change wfRec nextStep ∅ = α₀; rw [wfRec_eq]; dsimp only [nextStep, sealingNextStep]; simp
      rw [h0eq]; exact ⟨hα₀1, fun _ => rfl, fun k hk => by omega⟩
    | succ k ih =>
      obtain ⟨hk1, _, _⟩ := ih
      obtain ⟨β₀, hβ₀1, hβ₀c⟩ :=
        sealing_step_exists hTM hTB (hTcnt _ hk1) hcM hcInj hA'M hA'Max hk1
      let R : Set Ordinal.{u} :=
        { d | ∃ β ∈ aleph1In M,
            SealingClose M T c A' (wfRec nextStep (zfNat.{u} k)) β ∧ d = β.rank }
      have hRne : R.Nonempty := ⟨β₀.rank, β₀, hβ₀1, ⟨hβ₀1, hβ₀c⟩, rfl⟩
      obtain ⟨β₁, hβ₁1, hβ₁c, hβ₁r⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
      have hne0 : zfNat.{u} (k + 1) ≠ ∅ := fun h => by
        have hm : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
        exact ZFSet.notMem_empty _ (h ▸ hm)
      have hex1 : ∃ m ∈ zfNat.{u} (k + 1), zfNat.{u} (k + 1) = insert m m ∧
          ∃ β ∈ aleph1In M,
            (∀ α ∈ aleph1In M, ZFSet.pair m α ∈ wfRecGraph nextStep (zfNat.{u} (k + 1)) →
              SealingClose M T c A' α β) ∧
            ∀ β' ∈ β, ¬ (∀ α ∈ aleph1In M,
              ZFSet.pair m α ∈ wfRecGraph nextStep (zfNat.{u} (k + 1)) →
              SealingClose M T c A' α β') := by
        refine ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl, β₁, hβ₁1, fun α _ hm => ?_,
          fun β' hβ' h => ?_⟩
        · obtain ⟨m', _, hp⟩ := mem_wfRecGraph.mp hm
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hβ₁c
        · exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
            ⟨β', isOrdinal_aleph1In.isTransitive.mem_trans hβ' hβ₁1,
              h _ hk1 (mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩), rfl⟩
            (hβ₁r ▸ ZFSet.rank_lt_of_mem hβ')
      have heval : SealingClose M T c A'
          (wfRec nextStep (zfNat.{u} k)) (wfRec nextStep (zfNat.{u} (k + 1))) := by
        have hmEq : hex1.choose = zfNat.{u} k := by
          rcases ZFSet.mem_insert_iff.mp hex1.choose_spec.1 with h | h
          · exact h
          · have hm' : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
            rw [hex1.choose_spec.2.1] at hm'
            rcases ZFSet.mem_insert_iff.mp hm' with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        have hStep : SealingClose M T c A' (wfRec nextStep (zfNat.{u} k))
            (nextStep (zfNat.{u} (k + 1)) (wfRecGraph nextStep (zfNat.{u} (k + 1)))) := by
          have hmem : ZFSet.pair hex1.choose (wfRec nextStep (zfNat.{u} k)) ∈
              wfRecGraph nextStep (zfNat.{u} (k + 1)) := by
            rw [hmEq]; exact mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩
          have hres := hex1.choose_spec.2.2.choose_spec.2.1 _ hk1 hmem
          have hEq : nextStep (zfNat.{u} (k + 1)) (wfRecGraph nextStep (zfNat.{u} (k + 1))) =
              hex1.choose_spec.2.2.choose := by
            open Classical in
            change (if zfNat.{u} (k + 1) = ∅ then α₀ else if h : _ then _ else ∅) = _
            simp only [hne0, ↓reduceIte, hex1, ↓reduceDIte]
          exact hEq ▸ hres
        rw [wfRec_eq (G := nextStep) (x := zfNat.{u} (k + 1))]; exact hStep
      exact ⟨heval.1, fun h => by omega, fun k' hk' => by
        obtain rfl : k' = k := Nat.succ.inj hk'.symm; exact heval⟩
  let lam := ZFSet.sUnion (ran G)
  have hranSub : ran G ⊆ aleph1In M := fun y hy => by
    obtain ⟨n, hn⟩ := mem_ran.mp hy; obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'w
    exact (hSeq k).1
  have hranCnt : IsCountableIn M (ran G) := by
    have hGFn : IsFunction G :=
      ⟨fun z hz => let ⟨n, _, h⟩ := mem_wfRecGraph.mp hz; h ▸ ⟨n, _, rfl⟩,
       fun a b₁ b₂ h1 h2 => by
         obtain ⟨_, _, h1⟩ := mem_wfRecGraph.mp h1; obtain ⟨_, _, h2⟩ := mem_wfRecGraph.mp h2
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl⟩
    refine isCountableIn_of_hasSurjectionIn (ran_mem hGM_mem) hW
      ⟨G, hGM_mem, ⟨fun z hz => ?_, fun n hn => ?_⟩, fun y hy => ?_⟩ (hasInjectionIn_refl hW)
    · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩⟩
    · exact ⟨wfRec nextStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩,
        fun y hy => hGFn.2 n y (wfRec nextStep n) hy (mem_wfRecGraph.mpr ⟨n, hn, rfl⟩)⟩
    · obtain ⟨n, hn⟩ := mem_ran.mp hy; obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨n, hn'w, hn⟩
  have hlamOrd : ZFSet.IsOrdinal lam := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr
        ⟨a, ha, (isOrdinal_aleph1In.mem (hranSub ha)).isTransitive.mem_trans hy hxa⟩
    · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph1In.mem (hranSub ha)).mem hxa
  have hlam1 : lam ∈ aleph1In M := by
    obtain ⟨β, hβ1, hbd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hGM_mem) hranSub hranCnt
    have hsub : lam ⊆ β := fun x hx =>
      let ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      (isOrdinal_aleph1In.mem hβ1).isTransitive.mem_trans hxa (hbd a ha)
    rcases ZFSet.IsOrdinal.mem_trichotomous hlamOrd
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · exact isOrdinal_aleph1In.isTransitive.mem_trans hlt hβ1
    · exact hβ1
    · exact (ZFSet.mem_irrefl β (hsub hgt)).elim
  have hInRan : ∀ k : ℕ, wfRec nextStep (zfNat.{u} k) ∈ ran G := fun k =>
    mem_ran.mpr ⟨zfNat.{u} k, mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_omega k, rfl⟩⟩
  have hα₀lam : α₀ ∈ lam := ZFSet.mem_sUnion.mpr
    ⟨wfRec nextStep (zfNat.{u} 1), hInRan 1, (hSeq 0).2.1 rfl ▸ (hSeq 1).2.2 0 rfl |>.2.1⟩
  have hlamLim : IsLimitOrdinal lam := by
    refine ⟨hlamOrd, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hα₀lam), fun β hβ => ?_⟩
    obtain ⟨a, ha, hβa⟩ := ZFSet.mem_sUnion.mp hβ; obtain ⟨n, hn⟩ := mem_ran.mp ha
    obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'w
    have h1 := ((hSeq (k + 1)).2.2 k rfl).2.1
    have hs : insert β β ∈ wfRec nextStep (zfNat.{u} (k + 1)) := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hlamOrd.mem hβ))
          (isOrdinal_aleph1In.mem (hSeq (k + 1)).1) with hlt | heq | hgt
      · exact hlt
      · exfalso; have h1' : wfRec nextStep (zfNat.{u} k) ∈ insert β β := heq ▸ h1
        rcases ZFSet.mem_insert_iff.mp h1' with h | h
        · exact ZFSet.mem_irrefl _ (h ▸ hβa)
        · exact ZFSet.mem_asymm hβa h
      · exfalso; rcases ZFSet.mem_insert_iff.mp hgt with h | h
        · exact ZFSet.mem_asymm h1 (h ▸ hβa)
        · exact ZFSet.mem_asymm h1
            ((isOrdinal_aleph1In.mem (hSeq k).1).isTransitive.mem_trans h hβa)
    exact ZFSet.mem_sUnion.mpr ⟨wfRec nextStep (zfNat.{u} (k + 1)), hInRan (k + 1), hs⟩
  refine ⟨lam, hlam1, hα₀lam, hlamLim, fun t ht hdt => ?_, fun t ht hdt => ?_⟩
  · obtain ⟨a, ha, hdta⟩ := ZFSet.mem_sUnion.mp hdt; obtain ⟨n, hn⟩ := mem_ran.mp ha
    obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'w
    exact ZFSet.mem_sUnion.mpr ⟨wfRec nextStep (zfNat.{u} (k + 1)), hInRan (k + 1),
      ((hSeq (k + 1)).2.2 k rfl).2.2.1 t ht hdta⟩
  · obtain ⟨a, ha, hdta⟩ := ZFSet.mem_sUnion.mp hdt; obtain ⟨n, hn⟩ := mem_ran.mp ha
    obtain ⟨n', hn'w, hp⟩ := mem_wfRecGraph.mp hn; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'w
    obtain ⟨u, huA', hdu, hcmp⟩ := ((hSeq (k + 1)).2.2 k rfl).2.2.2 t ht hdta
    exact ⟨u, huA', ZFSet.mem_sUnion.mpr
      ⟨wfRec nextStep (zfNat.{u} (k + 1)), hInRan (k + 1), hdu⟩, hcmp⟩

/-- Club of limit ordinals `lam ∈ ω₁^M` closed under `c` and under a maximal antichain `A'`. -/
private theorem exists_sealing_club {T c A' : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTcnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') :
    let C := ZFSet.sep (fun lam => IsLimitOrdinal lam ∧
      (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
      (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a))) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  intro C
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hDomIn : ∀ i j, Delta0Pred M (fun ρ =>
      ∃ β ∈ ρ j, ZFSet.IsFunc β (zfNat.{u} 2) (ρ i)) := fun i j =>
    Delta0Pred.bex hTrans j ((delta0Pred_isFunc h2M).reindex (fun | 0 => 0 | 1 => i + 1 | n => n))
  have hLim : Delta0Pred M (fun ρ => IsLimitOrdinal (ρ 0)) :=
    ((Delta0Pred.isOrdinal hTrans hNe 0).and
      ((Delta0Pred.isEmpty hTrans hNe 0).not.and
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.bex hTrans 1 (Delta0Pred.isSucc hTrans hNe 1 0))))).of_iff fun ρ _ =>
      and_congr_right fun _ => and_congr_right fun _ =>
        forall_congr' fun β => imp_congr_right fun _ =>
          ⟨fun ⟨s, hs, hseq⟩ => hseq ▸ hs, fun hs => ⟨insert β β, hs, rfl⟩⟩
  have hCM : C ∈ M := by
    have hP0 : Definable1 M (fun lam => IsLimitOrdinal lam ∧
        (∀ t ∈ T, (∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) →
          ∃ ξ ∈ lam, ZFSet.pair t ξ ∈ c) ∧
        (∀ t ∈ T, (∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) →
          ∃ a ∈ A', (∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) a) ∧ (a ⊆ t ∨ t ⊆ a))) :=
      (hLim.and
        ((Delta0Pred.ball_const hTrans hTM
          ((hDomIn 0 1).imp
            (Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hcM 1 0)))).and
         (Delta0Pred.ball_const hTrans hTM
          ((hDomIn 0 1).imp
            (Delta0Pred.bex_const hTrans hA'M
              ((hDomIn 0 2).and
                ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).or
                 (Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1))))))))).toDefinable
    have hDomIff : ∀ t ∈ T, ∀ lam : ZFSet.{u},
        (∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) ↔ dom t ∈ lam :=
      fun t ht lam => by
        obtain ⟨_, α, _, htF⟩ := ZFSet.mem_sep.mp (hTB ht)
        have hEq := dom_eq_of_isFunc htF
        exact ⟨fun ⟨β, hβ, hF⟩ => by rw [dom_eq_of_isFunc hF]; exact hβ,
          fun h => ⟨α, hEq ▸ h, htF⟩⟩
    have hP : Definable1 M (fun lam => IsLimitOrdinal lam ∧
        (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
        (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a))) :=
      hP0.of_iff fun ρ _ => and_congr_right fun _ => and_congr
        (forall_congr' fun t => imp_congr_right fun ht => imp_congr (hDomIff t ht (ρ 0))
          ⟨fun ⟨ξ, hξ, hm⟩ => (apply_eq_of_mem (isFunction_of_isFunc hcInj.1) hm) ▸ hξ,
           fun h => ⟨apply c t, h, pair_apply_mem (isFunction_of_isFunc hcInj.1)
             ((dom_eq_of_isFunc hcInj.1).symm ▸ hTB ht)⟩⟩)
        (forall_congr' fun t => imp_congr_right fun ht => imp_congr (hDomIff t ht (ρ 0))
          (exists_congr fun a => and_congr_right fun ha =>
            and_congr_left fun _ => hDomIff a (hA'Max.1 ha) (ρ 0)))
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  refine ⟨hCM, ZFSet.sep_subset, fun α₀ hα₀1 => ?_, fun lam hlam1 hne hlim => ?_⟩
  · obtain ⟨lam, hlam1, hα₀lam, hlamLim, hcCl, hA'Cl⟩ :=
      sealing_club_unbounded hTM hTB hTcnt hcM hcInj hA'M hA'Max hα₀1
    exact ⟨lam, ZFSet.mem_sep.mpr ⟨hlam1, hlamLim, hcCl, hA'Cl⟩, hα₀lam⟩
  · refine ZFSet.mem_sep.mpr ⟨hlam1, ⟨isOrdinal_aleph1In.mem hlam1, hne, fun β hβ => ?_⟩,
      fun t ht hdt => ?_, fun t ht hdt => ?_⟩
    · obtain ⟨γ, hγC, hβγ, hγlam⟩ := hlim β hβ
      exact (isOrdinal_aleph1In.mem hlam1).isTransitive.mem_trans
        ((ZFSet.mem_sep.mp hγC).2.1.2.2 β hβγ) hγlam
    · obtain ⟨γ, hγC, hdtγ, hγlam⟩ := hlim (dom t) hdt
      exact (isOrdinal_aleph1In.mem hlam1).isTransitive.mem_trans
        ((ZFSet.mem_sep.mp hγC).2.2.1 t ht hdtγ) hγlam
    · obtain ⟨γ, hγC, hdtγ, hγlam⟩ := hlim (dom t) hdt
      obtain ⟨a, ha, hdaγ, hcmp⟩ := (ZFSet.mem_sep.mp hγC).2.2.2 t ht hdtγ
      exact ⟨a, ha, (isOrdinal_aleph1In.mem hlam1).isTransitive.mem_trans hdaγ hγlam, hcmp⟩

/-- Inductive invariant on level `δ ∈ ω₁^M` of Jensen's Souslin tree. -/
private def SouslinLevelOk (M : Set ZFSet.{u}) [TransitiveModel M]
    (D c δ : ZFSet.{u}) : Prop :=
  let step := souslinLevelStep M D c
  wfRec step δ ⊆ binSeqsIn M ∧
  (∀ t ∈ wfRec step δ, ZFSet.IsFunc δ (zfNat.{u} 2) t) ∧
  IsCountableIn M (wfRec step δ) ∧
  (∀ t ∈ wfRec step δ, ∀ β ∈ δ, restrictBin t β ∈ wfRec step β) ∧
  (∀ β ∈ δ, ∀ t ∈ wfRec step β, ∃ s ∈ wfRec step δ, t ⊆ s)

private theorem souslin_succ_level_ok {D c δ β₀ : ZFSet.{u}}
    (hδ1 : δ ∈ aleph1In M) (hβ₀δ : β₀ ∈ δ) (hδeq : δ = insert β₀ β₀)
    (hLevM : ∀ α ∈ aleph1In M, wfRec (souslinLevelStep M D c) α ∈ M)
    (hPrevβ : SouslinLevelOk M D c β₀) : SouslinLevelOk M D c δ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let step := souslinLevelStep M D c
  have hδM : δ ∈ M := hTrans aleph1In_mem hδ1
  have hβ₀1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ₀δ hδ1
  have hβ₀M : β₀ ∈ M := hTrans aleph1In_mem hβ₀1
  have h0 : δ ≠ ∅ := fun h => ZFSet.notMem_empty _ (h ▸ hβ₀δ)
  have h1' : ∃ β ∈ δ, δ = insert β β := ⟨β₀, hβ₀δ, hδeq⟩
  have hStepEq : ∀ s, s ∈ wfRec step δ ↔
      ∃ t ∈ wfRec step β₀, ∃ b ∈ zfNat.{u} 2, s = insert (ZFSet.pair β₀ b) t := by
    intro s; rw [wfRec_eq]; dsimp only [step, souslinLevelStep]
    simp only [h0, h1', ↓reduceIte, ZFSet.mem_sep]; constructor
    · rintro ⟨_, β, hβδ, hβeq, L, _, hβL, t, htL, b, hb, rfl⟩
      have hβuniq : β = β₀ := by
        rcases ZFSet.mem_insert_iff.mp (hδeq ▸ hβδ) with h | h
        · exact h
        · rcases ZFSet.mem_insert_iff.mp (hβeq ▸ hβ₀δ) with h' | h'
          · exact h'.symm
          · exact (ZFSet.mem_asymm h h').elim
      subst hβuniq
      obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hβL
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨t, htL, b, hb, rfl⟩
    · rintro ⟨t, ht, b, hb, rfl⟩
      have htF := hPrevβ.2.1 t ht
      have hsF := insert_bin_isFunc (isOrdinal_aleph1In.mem hβ₀1) htF hb
      have hsM := TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hβ₀M (hTrans h2M hb)) (hTrans (hLevM β₀ hβ₀1) ht)
      have hsB : insert (ZFSet.pair β₀ b) t ∈ binSeqsIn M := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem h2M)).mpr
          ⟨hsM, fun z hz =>
            let ⟨γ, hγ, c', hc', heq⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
            heq ▸ ZFSet.pair_mem_prod.mpr
              ⟨isOrdinal_aleph1In.isTransitive.mem_trans hγ (hδeq ▸ hδ1), hc'⟩⟩,
         δ, hδ1, hδeq ▸ hsF⟩
      exact ⟨hsB, β₀, hβ₀δ, hδeq, wfRec step β₀,
        (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr ⟨hLevM β₀ hβ₀1, hPrevβ.1⟩,
        mem_wfRecGraph.mpr ⟨β₀, hβ₀δ, rfl⟩, t, ht, b, hb, rfl⟩
  have hSubB : wfRec step δ ⊆ binSeqsIn M := by
    rw [wfRec_eq]; dsimp only [step, souslinLevelStep]; simp only [h0, h1', ↓reduceIte]
    exact ZFSet.sep_subset
  have hCntδ : IsCountableIn M (wfRec step δ) := by
    let domP := ZFSet.prod (wfRec step β₀) (zfNat.{u} 2)
    have hdomPM : domP ∈ M := TransitiveModel.prod_mem (hLevM β₀ hβ₀1) h2M
    have hdomPCnt : IsCountableIn M domP := by
      have h2cnt : IsCountableIn M (zfNat.{u} 2) :=
        hasInjectionIn_of_subset h2M (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))
      exact hasInjectionIn_trans hdomPM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map (hLevM β₀ hβ₀1) h2M hW hW hPrevβ.2.2.1 h2cnt)
        hasInjectionIn_omega_prod_omega
    let surj := ZFSet.sep (fun pr => ∃ t ∈ wfRec step β₀, ∃ b ∈ zfNat.{u} 2,
        ∃ s ∈ wfRec step δ, pr = ZFSet.pair (ZFSet.pair t b) s ∧
          s = insert (ZFSet.pair β₀ b) t) (ZFSet.prod domP (wfRec step δ))
    have hsurjM : surj ∈ M := by
      have hP0 : Definable1 M (fun pr => ∃ t ∈ wfRec step β₀, ∃ b ∈ zfNat.{u} 2,
          ∃ s ∈ wfRec step δ, (∃ tb ∈ domP, tb = ZFSet.pair t b ∧ pr = ZFSet.pair tb s) ∧
            (∃ p ∈ ZFSet.prod δ (zfNat.{u} 2),
              (∃ β' ∈ δ, β' = β₀ ∧ p = ZFSet.pair β' b) ∧
              (∀ z ∈ s, z = p ∨ z ∈ t) ∧ p ∈ s ∧ (∀ z ∈ t, z ∈ s))) :=
        (Delta0Pred.bex_const hTrans (hLevM β₀ hβ₀1) (Delta0Pred.bex_const hTrans h2M
          (Delta0Pred.bex_const hTrans (hLevM δ hδ1)
            ((Delta0Pred.bex_const hTrans hdomPM
              ((Delta0Pred.isPair hTrans hNe 3 2 0).and
                (Delta0Pred.isPair hTrans hNe 0 1 4))).and
             (Delta0Pred.bex_const hTrans (TransitiveModel.prod_mem hδM h2M)
               (((Delta0Pred.bex_const hTrans hδM
                  ((Delta0Pred.eq_const hβ₀M 0).and
                    (Delta0Pred.isPair hTrans hNe 0 3 1))).and
                 ((Delta0Pred.ball hTrans 1
                   ((Delta0Pred.eq hNe 0 1).or (Delta0Pred.mem hNe 0 4))).and
                  ((Delta0Pred.mem hNe 0 1).and
                    (Delta0Pred.ball hTrans 3 (Delta0Pred.mem hNe 0 2))))))))))).toDefinable
      have hP : Definable1 M (fun pr => ∃ t ∈ wfRec step β₀, ∃ b ∈ zfNat.{u} 2,
          ∃ s ∈ wfRec step δ, pr = ZFSet.pair (ZFSet.pair t b) s ∧
            s = insert (ZFSet.pair β₀ b) t) :=
        hP0.of_iff fun _ _ => exists_congr fun t => and_congr_right fun ht =>
          exists_congr fun b => and_congr_right fun hb =>
            exists_congr fun s => and_congr_right fun _ => and_congr
              ⟨fun ⟨tb, _, htb, hp⟩ => htb ▸ hp,
               fun hp => ⟨ZFSet.pair t b, ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩, rfl, hp⟩⟩
              ⟨fun ⟨p, _, ⟨β', _, hβ', hp⟩, h1, h2, h3⟩ => ZFSet.ext fun z => by
                rw [hβ'] at hp; rw [ZFSet.mem_insert_iff]
                exact ⟨fun hz => hp ▸ h1 z hz, fun hz => hz.elim (fun h => h ▸ hp ▸ h2) (h3 z)⟩,
               fun hs => ⟨ZFSet.pair β₀ b, ZFSet.pair_mem_prod.mpr ⟨hβ₀δ, hb⟩,
                 ⟨β₀, hβ₀δ, rfl, rfl⟩,
                 fun z hz => ZFSet.mem_insert_iff.mp (hs ▸ hz),
                 by rw [hs]; exact ZFSet.mem_insert _ _,
                 fun z hz => by rw [hs]; exact ZFSet.mem_insert_of_mem _ hz⟩⟩
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hdomPM (hLevM δ hδ1))
    refine isCountableIn_of_hasSurjectionIn (hLevM δ hδ1) hdomPM
      ⟨surj, hsurjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun s hs => ?_⟩ hdomPCnt
    · obtain ⟨t, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      have hsM : insert (ZFSet.pair β₀ b) t ∈ wfRec step δ := (hStepEq _).mpr ⟨t, ht, b, hb, rfl⟩
      refine ⟨insert (ZFSet.pair β₀ b) t, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hsM⟩, t, ht, b, hb, _, hsM, rfl, rfl⟩, fun s' hs' => ?_⟩
      obtain ⟨_, t', _, b', _, s'', _, hp, hs''⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hp; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      exact hp2.symm ▸ hs''
    · obtain ⟨t, ht, b, hb, rfl⟩ := (hStepEq s).mp hs
      exact ⟨ZFSet.pair t b, ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩, hs⟩,
          t, ht, b, hb, _, hs, rfl, rfl⟩⟩
  refine ⟨hSubB, fun s hs => ?_, hCntδ, fun s hs η hη => ?_, fun η hη t ht => ?_⟩
  · obtain ⟨t, ht, b, hb, rfl⟩ := (hStepEq s).mp hs
    exact hδeq ▸ insert_bin_isFunc (isOrdinal_aleph1In.mem hβ₀1) (hPrevβ.2.1 t ht) hb
  · obtain ⟨t, ht, b, hb, rfl⟩ := (hStepEq s).mp hs
    have htF := hPrevβ.2.1 t ht
    have hsF := insert_bin_isFunc (isOrdinal_aleph1In.mem hβ₀1) htF hb
    rcases ZFSet.mem_insert_iff.mp (hδeq ▸ hη) with rfl | hηβ₀
    · rw [restrictBin_of_subset htF hsF (fun _ h => ZFSet.mem_insert_of_mem _ h)]; exact ht
    · have hEq : restrictBin (insert (ZFSet.pair β₀ b) t) η = restrictBin t η := by
        have hrF := restrictBin_isFunc ((isOrdinal_aleph1In.mem hβ₀1).isTransitive _ hηβ₀) htF
        exact restrictBin_of_subset hrF hsF
          (fun z hz => ZFSet.mem_insert_of_mem _ (restrictBin_subset _ _ hz))
      rw [hEq]; exact hPrevβ.2.2.2.1 t ht η hηβ₀
  · have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
      change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
    rcases ZFSet.mem_insert_iff.mp (hδeq ▸ hη) with rfl | hηβ₀
    · exact ⟨insert (ZFSet.pair η ∅) t, (hStepEq _).mpr ⟨t, ht, ∅, h02, rfl⟩,
        fun _ h => ZFSet.mem_insert_of_mem _ h⟩
    · obtain ⟨u, hu, htu⟩ := hPrevβ.2.2.2.2 η hηβ₀ t ht
      exact ⟨insert (ZFSet.pair β₀ ∅) u, (hStepEq _).mpr ⟨u, hu, ∅, h02, rfl⟩,
        fun z hz => ZFSet.mem_insert_of_mem _ (htu hz)⟩

private theorem souslin_limit_level_ok {D c δ : ZFSet.{u}}
    (hDM : D ∈ M) (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hGM_mem : wfRecGraph (souslinLevelStep M D c) (aleph1In M) ∈ M)
    (hLevM : ∀ α ∈ aleph1In M, wfRec (souslinLevelStep M D c) α ∈ M)
    (hδ1 : δ ∈ aleph1In M) (h0 : δ ≠ ∅) (h1 : ¬ ∃ β ∈ δ, δ = insert β β)
    (hPrev : ∀ β ∈ δ, SouslinLevelOk M D c β) : SouslinLevelOk M D c δ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let step := souslinLevelStep M D c
  let G := wfRecGraph step (aleph1In M)
  have hδOrd := isOrdinal_aleph1In.mem hδ1
  have hδM : δ ∈ M := hTrans aleph1In_mem hδ1
  have hδLim : IsLimitOrdinal δ := by
    refine ⟨hδOrd, h0, fun β hβ => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδOrd.mem hβ)) hδOrd with
      hlt | heq | hgt
    · exact hlt
    · exact (h1 ⟨β, hβ, heq.symm⟩).elim
    · rcases ZFSet.mem_insert_iff.mp hgt with rfl | hlt'
      · exact (ZFSet.mem_irrefl _ hβ).elim
      · exact (ZFSet.mem_asymm hβ hlt').elim
  let r := wfRecGraph step δ
  have hrM : r ∈ M := by
    have heq : r = restrict G δ := by
      ext z; dsimp only [r, G]; rw [mem_wfRecGraph, mem_restrict]; constructor
      · rintro ⟨β, hβ, rfl⟩
        exact ⟨mem_wfRecGraph.mpr ⟨β, isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1, rfl⟩,
          β, hβ, wfRec step β, rfl⟩
      · rintro ⟨hG, β, hβ, w, rfl⟩
        obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hG; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨β, hβ, rfl⟩
    rw [heq]; exact restrict_mem hGM_mem hδM
  let Tsub := prevLevels M δ r
  let A := guessedSubset M D c δ r
  have hTsubM : Tsub ∈ M := prevLevels_mem hδM hrM
  have hTsubMem : ∀ t, t ∈ Tsub ↔ ∃ β ∈ δ, t ∈ wfRec step β := by
    intro t; dsimp only [Tsub, prevLevels]; rw [ZFSet.mem_sep]; constructor
    · rintro ⟨_, β, hβ, L, _, hβL, htL⟩
      obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hβL; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨β, hβ, htL⟩
    · rintro ⟨β, hβ, ht⟩
      have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1
      exact ⟨(hPrev β hβ).1 ht, β, hβ, wfRec step β,
        (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr ⟨hLevM β hβ1, (hPrev β hβ).1⟩,
        mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩, ht⟩
  have hTsubCnt : IsCountableIn M Tsub := by
    have hTsubEq : Tsub = ZFSet.sUnion (ran r) := by
      ext t; rw [hTsubMem, ZFSet.mem_sUnion]; constructor
      · rintro ⟨β, hβ, ht⟩
        exact ⟨wfRec step β, mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩, ht⟩
      · rintro ⟨L, hL, htL⟩
        obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨β', hβ'δ, hp⟩ := mem_wfRecGraph.mp hβL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨β, hβ'δ, htL⟩
    rw [hTsubEq]
    have hranCnt : IsCountableIn M (ran r) := by
      have hrFn : IsFunction r :=
        ⟨fun z hz => let ⟨β, _, h⟩ := mem_wfRecGraph.mp hz; h ▸ ⟨β, _, rfl⟩,
         fun a b₁ b₂ h1 h2 => by
           obtain ⟨_, _, h1⟩ := mem_wfRecGraph.mp h1; obtain ⟨_, _, h2⟩ := mem_wfRecGraph.mp h2
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; rfl⟩
      refine isCountableIn_of_hasSurjectionIn (ran_mem hrM) hδM
        ⟨r, hrM, ⟨fun z hz => ?_, fun β hβ => ?_⟩, fun L hL => ?_⟩
        (isCountableIn_of_mem_aleph1In hδ1)
      · obtain ⟨β, hβ, rfl⟩ := mem_wfRecGraph.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩⟩
      · exact ⟨wfRec step β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩,
          fun y hy => hrFn.2 β y (wfRec step β) hy (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩)⟩
      · obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨β', hβ'δ, hp⟩ := mem_wfRecGraph.mp hβL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨β, hβ'δ, hβL⟩
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hrM) hranCnt fun L hL => ?_
    obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨β', hβ'δ, hp⟩ := mem_wfRecGraph.mp hβL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hPrev β hβ'δ).2.2.1
  have hTsubH : ∀ u ∈ Tsub, dom u ∈ δ := fun u hu => by
    obtain ⟨β, hβ, huβ⟩ := (hTsubMem u).mp hu
    rwa [dom_eq_of_isFunc ((hPrev β hβ).2.1 u huβ)]
  have hTsubDown : ∀ u ∈ Tsub, ∀ β ∈ dom u, restrictBin u β ∈ Tsub := fun u hu β hβ => by
    obtain ⟨η, hη, huη⟩ := (hTsubMem u).mp hu
    have hβη : β ∈ η := (dom_eq_of_isFunc ((hPrev η hη).2.1 u huη)) ▸ hβ
    exact (hTsubMem _).mpr ⟨β, hδOrd.isTransitive.mem_trans hβη hη,
      (hPrev η hη).2.2.2.1 u huη β hβη⟩
  have hTsubNorm : ∀ u ∈ Tsub, ∀ β ∈ δ, dom u ⊆ β → ∃ v ∈ Tsub, dom v = β ∧ u ⊆ v :=
    fun u hu β hβ hsub => by
      obtain ⟨η, hη, huη⟩ := (hTsubMem u).mp hu
      have hηeq : dom u = η := dom_eq_of_isFunc ((hPrev η hη).2.1 u huη)
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hη) (hδOrd.mem hβ) with hlt | rfl | hgt
      · obtain ⟨v, hvβ, huv⟩ := (hPrev β hβ).2.2.2.2 η hlt u huη
        exact ⟨v, (hTsubMem v).mpr ⟨β, hβ, hvβ⟩,
          dom_eq_of_isFunc ((hPrev β hβ).2.1 v hvβ), huv⟩
      · exact ⟨u, hu, hηeq, fun _ h => h⟩
      · exact (ZFSet.mem_irrefl β (hsub (hηeq ▸ hgt))).elim
  have hLimStep : ∀ s, s ∈ wfRec step δ ↔
      s ∈ binSeqsIn M ∧ ∃ t ∈ Tsub, GoodBranch M δ Tsub A t s ∧
        ∀ s' ∈ binSeqsIn M, GoodBranch M δ Tsub A t s' →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ := by
    intro s; rw [wfRec_eq]; dsimp only [step, souslinLevelStep]
    simp only [h0, h1, ↓reduceIte, ZFSet.mem_sep]; exact Iff.rfl
  have hBestEx : ∀ t ∈ Tsub, ∃ s ∈ wfRec step δ, GoodBranch M δ Tsub A t s ∧
      ∀ s' ∈ binSeqsIn M, GoodBranch M δ Tsub A t s' →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ := fun t ht => by
    obtain ⟨s₀, hs₀B, hs₀G⟩ := exists_goodBranch_at_limit hδ1 hδLim hTsubM ZFSet.sep_subset
      hTsubH hTsubDown hTsubNorm hcM hcInj ht
    let R : Set Ordinal.{u} :=
      { d | ∃ s ∈ binSeqsIn M, GoodBranch M δ Tsub A t s ∧ d = (apply c s).rank }
    have hRne : R.Nonempty := ⟨(apply c s₀).rank, s₀, hs₀B, hs₀G, rfl⟩
    obtain ⟨s₁, hs₁B, hs₁G, hs₁r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hmin : ∀ s' ∈ binSeqsIn M, GoodBranch M δ Tsub A t s' →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair s₁ ξ ∈ c → ξ' ∉ ξ :=
      fun s' hs'B hs'G ξ' _ h1' ξ _ h1 hlt => by
        have hξ'eq := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1'
        have hξeq := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
          ⟨s', hs'B, hs'G, rfl⟩ (hs₁r ▸ hξ'eq ▸ hξeq ▸ ZFSet.rank_lt_of_mem hlt)
    exact ⟨s₁, (hLimStep s₁).mpr ⟨hs₁B, t, ht, hs₁G, hmin⟩, hs₁G, hmin⟩
  have hCntδ : IsCountableIn M (wfRec step δ) := by
    let surj := ZFSet.sep (fun pr => ∃ t ∈ Tsub, ∃ s ∈ wfRec step δ,
        pr = ZFSet.pair t s ∧ GoodBranch M δ Tsub A t s ∧
        ∀ s' ∈ binSeqsIn M, GoodBranch M δ Tsub A t s' →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) (ZFSet.prod Tsub (wfRec step δ))
    have hsurjM : surj ∈ M := by
      have hAM := guessedSubset_mem hDM hcM hδM hrM
      have hGB0 : Delta0Pred M (fun ρ => GoodBranch M δ Tsub A (ρ 0) (ρ 1)) :=
        (((delta0Pred_goodBranch.spec hδM).spec hTsubM).spec hAM).of_iff fun _ _ => by
          dsimp only [A]; simp only [envCons_zero, envCons_succ]
      have hP : Definable1 M (fun pr => ∃ t ∈ Tsub, ∃ s ∈ wfRec step δ,
          pr = ZFSet.pair t s ∧ GoodBranch M δ Tsub A t s ∧
          ∀ s' ∈ binSeqsIn M, GoodBranch M δ Tsub A t s' →
            ∀ ξ' ∈ aleph1In M, ZFSet.pair s' ξ' ∈ c →
              ∀ ξ ∈ aleph1In M, ZFSet.pair s ξ ∈ c → ξ' ∉ ξ) :=
        (Delta0Pred.bex_const hTrans hTsubM (Delta0Pred.bex_const hTrans (hLevM δ hδ1)
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((hGB0.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (Delta0Pred.ball_const hTrans binSeqsIn_mem
                ((hGB0.reindex (fun | 0 => 2 | 1 => 0 | n => n)).imp
                  (Delta0Pred.ball_const hTrans aleph1In_mem
                    ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
                      (Delta0Pred.ball_const hTrans aleph1In_mem
                        ((Delta0Pred.pair_mem_const hTrans hNe hcM 3 0).imp
                          (Delta0Pred.mem hNe 1 0).not)))))))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hTsubM (hLevM δ hδ1))
    refine isCountableIn_of_hasSurjectionIn (hLevM δ hδ1) hTsubM
      ⟨surj, hsurjM, ⟨ZFSet.sep_subset, fun t ht => ?_⟩, fun s hs => ?_⟩ hTsubCnt
    · obtain ⟨s, hs, hsG, hsmin⟩ := hBestEx t ht
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩,
          t, ht, s, hs, rfl, hsG, hsmin⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hs'G, hs'min⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨ξ1, hm1, _⟩ := hcInj.1.2 s' hs'G.1; obtain ⟨ξ2, hm2, _⟩ := hcInj.1.2 s hsG.1
      have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hm1)).2
      have hξ2 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 hm2)).2
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ1)
          (isOrdinal_aleph1In.mem hξ2) with hlt | heq | hgt
      · exact (hsmin s' hs'G.1 hs'G ξ1 hξ1 hm1 ξ2 hξ2 hm2 hlt).elim
      · exact hcInj.2 s' hs'G.1 s hsG.1 ξ2 hξ2 (heq ▸ hm1) hm2
      · exact (hs'min s hsG.1 hsG ξ2 hξ2 hm2 ξ1 hξ1 hm1 hgt).elim
    · obtain ⟨_, t, ht, hsG, hsmin⟩ := (hLimStep s).mp hs
      exact ⟨t, ht, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, t, ht, s, hs, rfl, hsG, hsmin⟩⟩
  refine ⟨fun s hs => ((hLimStep s).mp hs).1,
    fun s hs => ((hLimStep s).mp hs).2.choose_spec.2.1.2.1,
    hCntδ, fun s hs β hβ => ?_, fun β hβ t ht => ?_⟩
  · obtain ⟨_, _, _, hsG, _⟩ := (hLimStep s).mp hs
    obtain ⟨γ, hγ, hmem⟩ := (hTsubMem _).mp (hsG.2.2.2.1 β hβ)
    have hγeq : γ = β := (dom_eq_of_isFunc ((hPrev γ hγ).2.1 _ hmem)).symm.trans
      (dom_eq_of_isFunc (restrictBin_isFunc (hδOrd.isTransitive _ hβ) hsG.2.1))
    exact hγeq ▸ hmem
  · obtain ⟨s, hs, hsG, _⟩ := hBestEx t ((hTsubMem t).mpr ⟨β, hβ, ht⟩)
    exact ⟨s, hs, hsG.2.2.1⟩

/-- Every antichain of the diamond-constructed Souslin tree is countable in `M`. -/
private theorem souslin_antichain_countable {D c T A : ZFSet.{u}}
    (hDFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) D)
    (hDstat : ∀ X ∈ TransitiveModel.powersetIn M (aleph1In M),
      IsStationaryIn M (ZFSet.sep (fun α => apply D α = X ∩ α) (aleph1In M)))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTmem : ∀ t, t ∈ T ↔ ∃ α ∈ aleph1In M, t ∈ wfRec (souslinLevelStep M D c) α)
    (hLevM : ∀ α ∈ aleph1In M, wfRec (souslinLevelStep M D c) α ∈ M)
    (hLevProps : ∀ α ∈ aleph1In M, SouslinLevelOk M D c α)
    (hTltCnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hAM : A ∈ M) (hAT : A ⊆ T) (hAanti : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ⊆ y)) :
    IsCountableIn M A := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  let step := souslinLevelStep M D c
  obtain ⟨A', hA'M, hAA', hA'Max⟩ :=
    exists_maxAntichain_extending hTM hTB hcM hcInj hAM hAT hAanti
  obtain ⟨hCM, hCClub⟩ := exists_sealing_club hTM hTB hTltCnt hcM hcInj hA'M hA'Max
  let C := ZFSet.sep (fun lam => IsLimitOrdinal lam ∧
    (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
    (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a))) (aleph1In M)
  let X := ZFSet.sep (fun ξ => ∃ a ∈ A', ZFSet.pair a ξ ∈ c) (aleph1In M)
  have hXM : X ∈ M := by
    have hP : Definable1 M (fun ξ => ∃ a ∈ A', ZFSet.pair a ξ ∈ c) :=
      (Delta0Pred.bex_const hTrans hA'M
        (Delta0Pred.pair_mem_const hTrans hNe hcM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M) :=
    (TransitiveModel.mem_powersetIn aleph1In_mem).mpr ⟨hXM, ZFSet.sep_subset⟩
  obtain ⟨lam, hlamS, hlamC⟩ := (hDstat X hXP).2 C hCM hCClub
  have hDlam : apply D lam = X ∩ lam := (ZFSet.mem_sep.mp hlamS).2
  obtain ⟨hlam1, hlamLim, hcCl, hA'Cl⟩ := ZFSet.mem_sep.mp hlamC
  have hA'sub : A' ⊆ ZFSet.sep (fun t => dom t ∈ lam) T := by
    intro u huA'
    have huT := hA'Max.1 huA'
    obtain ⟨α, hα1, huα⟩ := (hTmem u).mp huT
    have hdomU : dom u = α := dom_eq_of_isFunc ((hLevProps α hα1).2.1 u huα)
    refine ZFSet.mem_sep.mpr ⟨huT, ?_⟩
    by_contra hnotlt
    have hsLev : restrictBin u lam ∈ wfRec step lam := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
          (isOrdinal_aleph1In.mem hlam1) with hlt | rfl | hgt
      · exact (hnotlt (hdomU.symm ▸ hlt)).elim
      · rw [restrictBin_eq_self ((hLevProps α hα1).2.1 u huα)]; exact huα
      · exact (hLevProps α hα1).2.2.2.1 u huα lam hgt
    have hne0 : lam ≠ ∅ := hlamLim.2.1
    have hnotS : ¬ ∃ β ∈ lam, lam = insert β β := fun ⟨β, hβ, heq⟩ =>
      ZFSet.mem_irrefl lam (heq ▸ hlamLim.2.2 β hβ)
    rw [wfRec_eq] at hsLev; dsimp only [step, souslinLevelStep] at hsLev
    simp only [hne0, hnotS, ↓reduceIte] at hsLev
    obtain ⟨_, _, _, hsG, _⟩ := ZFSet.mem_sep.mp hsLev
    let r := wfRecGraph step lam
    let Tsub := prevLevels M lam r
    let Alam := guessedSubset M D c lam r
    have hTsubIff : ∀ t, t ∈ Tsub ↔ t ∈ T ∧ dom t ∈ lam := by
      intro t; dsimp only [Tsub, prevLevels]; rw [ZFSet.mem_sep]; constructor
      · rintro ⟨_, β, hβ, L, _, hβL, htL⟩
        obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hβL; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hlam1
        exact ⟨(hTmem t).mpr ⟨β, hβ1, htL⟩,
          (dom_eq_of_isFunc ((hLevProps β hβ1).2.1 t htL)).symm ▸ hβ⟩
      · rintro ⟨htT, hdt⟩
        obtain ⟨β, hβ1, htβ⟩ := (hTmem t).mp htT
        have hβlam : β ∈ lam := (dom_eq_of_isFunc ((hLevProps β hβ1).2.1 t htβ)) ▸ hdt
        exact ⟨hTB htT, β, hβlam, wfRec step β,
          (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr ⟨hLevM β hβ1, (hLevProps β hβ1).1⟩,
          mem_wfRecGraph.mpr ⟨β, hβlam, rfl⟩, htβ⟩
    have hAlamIff : ∀ t, t ∈ Alam ↔ t ∈ A' ∧ dom t ∈ lam := by
      intro t; dsimp only [Alam, guessedSubset]; rw [ZFSet.mem_sep]; constructor
      · rintro ⟨htB, htTsub, ξ, _, htξ, a, _, hlamA, hξa⟩
        obtain ⟨_, hdt⟩ := (hTsubIff t).mp htTsub
        have haeq : a = X ∩ lam :=
          (apply_eq_of_mem (isFunction_of_isFunc hDFunc) hlamA).symm.trans hDlam
        obtain ⟨hξ1, u', hu'A', hu'ξ⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp (haeq ▸ hξa)).1
        have hteq : t = u' := hcInj.2 t htB u' (hTB (hA'Max.1 hu'A')) ξ hξ1 htξ hu'ξ
        exact ⟨hteq ▸ hu'A', hdt⟩
      · rintro ⟨htA', hdt⟩
        have htT := hA'Max.1 htA'
        have hctMem : ZFSet.pair t (apply c t) ∈ c := pair_apply_mem
          (isFunction_of_isFunc hcInj.1) ((dom_eq_of_isFunc hcInj.1).symm ▸ hTB htT)
        have hctX : apply c t ∈ X :=
          ZFSet.mem_sep.mpr ⟨apply_mem_codomain hcInj.1 (hTB htT), t, htA', hctMem⟩
        exact ⟨hTB htT, (hTsubIff t).mpr ⟨htT, hdt⟩, apply c t,
          apply_mem_codomain hcInj.1 (hTB htT), hctMem, apply D lam,
          apply_mem_codomain hDFunc hlam1,
          pair_apply_mem (isFunction_of_isFunc hDFunc) ((dom_eq_of_isFunc hDFunc).symm ▸ hlam1),
          hDlam.symm ▸ ZFSet.mem_inter.mpr ⟨hctX, hcCl t htT hdt⟩⟩
    have hMaxAlam : IsMaxAntichainIn Tsub Alam := by
      refine ⟨fun t ht => let ⟨htA', hdt⟩ := (hAlamIff t).mp ht;
          (hTsubIff t).mpr ⟨hA'Max.1 htA', hdt⟩,
        fun x hx y hy hne => hA'Max.2.1 x ((hAlamIff x).mp hx).1 y ((hAlamIff y).mp hy).1 hne,
        fun t ht => ?_⟩
      obtain ⟨htT, hdt⟩ := (hTsubIff t).mp ht
      obtain ⟨a, haA', hda, hcmp⟩ := hA'Cl t htT hdt
      exact ⟨a, (hAlamIff a).mpr ⟨haA', hda⟩, hcmp⟩
    obtain ⟨a, haAlam, has⟩ := hsG.2.2.2.2 hMaxAlam
    obtain ⟨haA', hda⟩ := (hAlamIff a).mp haAlam
    exact hA'Max.2.1 a haA' u huA' (fun h => hnotlt (h ▸ hda))
      (fun p hp => restrictBin_subset u lam (has hp))
  have hTltM : ZFSet.sep (fun t => dom t ∈ lam) T ∈ M := by
    have hEq : ZFSet.sep (fun t => dom t ∈ lam) T =
        ZFSet.sep (fun t => ∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) T := by
      ext t; simp only [ZFSet.mem_sep]; apply and_congr_right; intro ht
      obtain ⟨_, γ, _, htF⟩ := ZFSet.mem_sep.mp (hTB ht)
      exact ⟨fun h => ⟨γ, (dom_eq_of_isFunc htF) ▸ h, htF⟩,
        fun ⟨β, hβ, hF⟩ => (dom_eq_of_isFunc hF).symm ▸ hβ⟩
    rw [hEq]
    have hP : Definable1 M (fun t => ∃ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) t) :=
      (Delta0Pred.bex_const hTrans (hTrans aleph1In_mem hlam1)
        (delta0Pred_isFunc h2M)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hTM
  exact isCountableIn_of_hasInjectionIn hAM hTltM
    (hasInjectionIn_of_subset hAM fun x hx => hA'sub (hAA' hx)) (hTltCnt lam hlam1)

/-- **Jensen's theorem inside `M`**: `♢` implies the existence of a normal binary Souslin tree of
height `ω₁^M` inside `M`. -/
theorem diamondIn_implies_existsBinarySouslinTreeIn (hD : DiamondIn M) :
    ExistsBinarySouslinTreeIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hCH := diamondIn_implies_chIn hD
  obtain ⟨D, hDM, hDFunc, _, hDstat⟩ := hD
  obtain ⟨c, hcM, hcInj⟩ := hasInjectionIn_binSeqsIn_aleph1 hCH
  let step := souslinLevelStep M D c
  let G := wfRecGraph step (aleph1In M)
  have hGM : ∀ α ∈ M, ∀ r ∈ M, step α r ∈ M := fun _ hα _ hr => souslinLevelStep_mem hDM hcM hα hr
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_souslinLevelStep hDM hcM) aleph1In_mem
    have heq : G = restrict f (aleph1In M) := by
      ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨α, hα, rfl⟩
        have hαd := haf.2.1.mem_trans hα hdom
        exact ⟨haf.apply_eq hαd ▸ pair_apply_mem haf.1 hαd, α, hα, wfRec step α, rfl⟩
      · rintro ⟨hzf, α, hα, w, rfl⟩
        have hαd := haf.2.1.mem_trans hα hdom
        exact ⟨α, hα, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hαd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM aleph1In_mem
  have hLevM : ∀ α ∈ aleph1In M, wfRec step α ∈ M := fun α hα =>
    hTrans (ran_mem hGM_mem) (mem_ran.mpr ⟨α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩)
  have hLevProps : ∀ α ∈ aleph1In M, SouslinLevelOk M D c α := fun α hα => by
    have hAcc : ∀ γ : Ordinal.{u}, ∀ δ ∈ aleph1In M, δ.rank = γ → SouslinLevelOk M D c δ := fun γ =>
      WellFounded.induction
        (C := fun γ => ∀ δ ∈ aleph1In M, δ.rank = γ → SouslinLevelOk M D c δ)
        (wellFounded_lt (α := Ordinal.{u})) γ fun γ ih δ hδ1 hδr => by
          have hPrev : ∀ β ∈ δ, SouslinLevelOk M D c β := fun β hβ =>
            ih β.rank (hδr ▸ ZFSet.rank_lt_of_mem hβ) β
              (isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1) rfl
          by_cases h0 : δ = ∅
          · subst h0
            have h0B : (∅ : ZFSet.{u}) ∈ binSeqsIn M := ZFSet.mem_sep.mpr
              ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem h2M)).mpr
                ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩,
               ∅, omega_subset_aleph1In ZFSet.omega_zero,
               ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩⟩
            dsimp only [SouslinLevelOk]
            rw [wfRec_eq]; dsimp only [souslinLevelStep]; simp only [↓reduceIte]
            refine ⟨fun t ht => (ZFSet.mem_singleton.mp ht) ▸ h0B,
              fun t ht => by
                rw [ZFSet.mem_singleton.mp ht]
                exact ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩,
              isCountableIn_singleton (TransitiveModel.empty_mem M),
              fun _ _ β hβ => (ZFSet.notMem_empty _ hβ).elim,
              fun β hβ => (ZFSet.notMem_empty _ hβ).elim⟩
          · by_cases h1 : ∃ β ∈ δ, δ = insert β β
            · obtain ⟨β₀, hβ₀δ, hδeq⟩ := h1
              exact souslin_succ_level_ok hδ1 hβ₀δ hδeq hLevM (hPrev β₀ hβ₀δ)
            · exact souslin_limit_level_ok hDM hcM hcInj hGM_mem hLevM hδ1 h0 h1 hPrev
    exact hAcc α.rank α hα rfl
  let T := ZFSet.sUnion (ran G)
  have hTM : T ∈ M := TransitiveModel.sUnion_mem (ran_mem hGM_mem)
  have hTmem : ∀ t, t ∈ T ↔ ∃ α ∈ aleph1In M, t ∈ wfRec step α := by
    intro t; rw [ZFSet.mem_sUnion]; constructor
    · rintro ⟨L, hL, htL⟩
      obtain ⟨α, hαL⟩ := mem_ran.mp hL; obtain ⟨α', hα'1, hp⟩ := mem_wfRecGraph.mp hαL
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨α, hα'1, htL⟩
    · rintro ⟨α, hα1, ht⟩
      exact ⟨wfRec step α, mem_ran.mpr ⟨α, mem_wfRecGraph.mpr ⟨α, hα1, rfl⟩⟩, ht⟩
  have hTB : T ⊆ binSeqsIn M := fun t ht =>
    let ⟨α, hα1, htα⟩ := (hTmem t).mp ht; (hLevProps α hα1).1 htα
  have hTltCnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T) := by
    intro α hα1
    have hαM : α ∈ M := hTrans aleph1In_mem hα1
    let rα := restrict G α
    have hrαM : rα ∈ M := restrict_mem hGM_mem hαM
    have hEq : ZFSet.sep (fun t => dom t ∈ α) T = ZFSet.sUnion (ran rα) := by
      ext t; rw [ZFSet.mem_sep]; constructor
      · rintro ⟨htT, hdtα⟩
        obtain ⟨β, hβ1, htβ⟩ := (hTmem t).mp htT
        have hβα : β ∈ α := (dom_eq_of_isFunc ((hLevProps β hβ1).2.1 t htβ)) ▸ hdtα
        exact ZFSet.mem_sUnion.mpr ⟨wfRec step β, mem_ran.mpr ⟨β, mem_restrict.mpr
          ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβα, wfRec step β, rfl⟩⟩, htβ⟩
      · intro h; obtain ⟨L, hL, htL⟩ := ZFSet.mem_sUnion.mp h
        obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨hG, β', hβ'α, w, hp⟩ := mem_restrict.mp hβL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨β'', hβ''1, hp'⟩ := mem_wfRecGraph.mp hG
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact ⟨(hTmem t).mpr ⟨β, hβ''1, htL⟩,
          (dom_eq_of_isFunc ((hLevProps β hβ''1).2.1 t htL)).symm ▸ hβ'α⟩
    rw [hEq]
    have hranCnt : IsCountableIn M (ran rα) := by
      have hrFn : IsFunction rα :=
        ⟨fun z hz => let ⟨_, β, _, w, h⟩ := mem_restrict.mp hz; h ▸ ⟨β, w, rfl⟩,
         fun a b₁ b₂ h1 h2 => by
           obtain ⟨h1G, _⟩ := mem_restrict.mp h1; obtain ⟨h2G, _⟩ := mem_restrict.mp h2
           obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1G; obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2G
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
           rfl⟩
      refine isCountableIn_of_hasSurjectionIn (ran_mem hrαM) hαM
        ⟨rα, hrαM, ⟨fun z hz => ?_, fun β hβ => ?_⟩, fun L hL => ?_⟩
        (isCountableIn_of_mem_aleph1In hα1)
      · obtain ⟨_, β, hβα, _, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hβα, mem_ran.mpr ⟨β, hz⟩⟩
      · have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hα1
        have hm := mem_restrict.mpr ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβ, wfRec step β, rfl⟩
        exact ⟨wfRec step β, hm, fun y hy => hrFn.2 β y (wfRec step β) hy hm⟩
      · obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨_, β', hβ'α, _, hp⟩ := mem_restrict.mp hβL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨β, hβ'α, hβL⟩
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hrαM) hranCnt fun L hL => ?_
    obtain ⟨β, hβL⟩ := mem_ran.mp hL; obtain ⟨hG, _, _, _, hp⟩ := mem_restrict.mp hβL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨β', hβ'1, hp'⟩ := mem_wfRecGraph.mp hG
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'; exact (hLevProps β hβ'1).2.2.1
  refine ⟨T, hTM, fun t ht => ?_, ?_, fun t ht β hβ => ?_, fun t ht b hb => ?_,
    fun t ht β hβ hsub => ?_, fun A hAM hAT hAanti =>
      souslin_antichain_countable hDFunc hDstat hcM hcInj hTM hTB hTmem hLevM hLevProps hTltCnt
        hAM hAT hAanti⟩
  · obtain ⟨α, hα1, htα⟩ := (hTmem t).mp ht; exact ⟨α, hα1, (hLevProps α hα1).2.1 t htα⟩
  · intro h0
    have h0in0 : (∅ : ZFSet.{u}) ∈ wfRec step ∅ := by
      rw [wfRec_eq]; dsimp only [step, souslinLevelStep]
      simp only [↓reduceIte, ZFSet.mem_singleton]
    exact ZFSet.notMem_empty ∅
      (h0 ▸ (hTmem ∅).mpr ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, h0in0⟩)
  · obtain ⟨α, hα1, htα⟩ := (hTmem t).mp ht
    have hβα : β ∈ α := (dom_eq_of_isFunc ((hLevProps α hα1).2.1 t htα)) ▸ hβ
    exact (hTmem _).mpr ⟨β, isOrdinal_aleph1In.isTransitive.mem_trans hβα hα1,
      (hLevProps α hα1).2.2.2.1 t htα β hβα⟩
  · obtain ⟨α, hα1, htα⟩ := (hTmem t).mp ht
    rw [dom_eq_of_isFunc ((hLevProps α hα1).2.1 t htα)]
    have hs1 : insert α α ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α hα1
    refine (hTmem _).mpr ⟨insert α α, hs1, ?_⟩
    rw [wfRec_eq]; dsimp only [step, souslinLevelStep]
    have hne : insert α α ≠ (∅ : ZFSet.{u}) := fun h =>
      ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert _ _)
    have hex : ∃ β ∈ insert α α, insert α α = insert β β := ⟨α, ZFSet.mem_insert _ _, rfl⟩
    simp only [hne, hex, ↓reduceIte]
    have hsF := insert_bin_isFunc (isOrdinal_aleph1In.mem hα1) ((hLevProps α hα1).2.1 t htα) hb
    have hsM := TransitiveModel.insert_mem
      (TransitiveModel.pair_mem (hTrans aleph1In_mem hα1) (hTrans h2M hb))
      (hTrans (hLevM α hα1) htα)
    have hsB : insert (ZFSet.pair α b) t ∈ binSeqsIn M := ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem h2M)).mpr
        ⟨hsM, fun z hz =>
          let ⟨γ, hγ, c', hc', heq⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
          heq ▸ ZFSet.pair_mem_prod.mpr
            ⟨isOrdinal_aleph1In.isTransitive.mem_trans hγ hs1, hc'⟩⟩,
       insert α α, hs1, hsF⟩
    exact ZFSet.mem_sep.mpr ⟨hsB, α, ZFSet.mem_insert _ _, rfl, wfRec step α,
      (TransitiveModel.mem_powersetIn binSeqsIn_mem).mpr ⟨hLevM α hα1, (hLevProps α hα1).1⟩,
      mem_wfRecGraph.mpr ⟨α, ZFSet.mem_insert _ _, rfl⟩, t, htα, b, hb, rfl⟩
  · obtain ⟨α, hα1, htα⟩ := (hTmem t).mp ht
    have hdomEq : dom t = α := dom_eq_of_isFunc ((hLevProps α hα1).2.1 t htα)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
    · obtain ⟨s, hsβ, hts⟩ := (hLevProps β hβ).2.2.2.2 α hlt t htα
      exact ⟨s, (hTmem s).mpr ⟨β, hβ, hsβ⟩, dom_eq_of_isFunc ((hLevProps β hβ).2.1 s hsβ), hts⟩
    · exact ⟨t, ht, hdomEq, fun _ h => h⟩
    · exact (ZFSet.mem_irrefl β (hsub (hdomEq ▸ hgt))).elim

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Mostowski
section _Consolidated_002

/-!
# Mostowski Collapse and Existence of Countable Transitive Models of ZFC

This file constructs a concrete countable transitive model of ZFC (`CTM`) inside `ZFSet.{u}`:

1. Equip `ZFSet.{u}` with a `FirstOrder.Language` structure `setLang` having one binary
   relation `∈`.
2. Translate `ZFFormula` to `setLang.BoundedFormula`, so any `setLang.ElementarySubstructure` of
   `ZFSet.{u}` preserves `Realize` for every `ZFFormula`.
3. Apply Mathlib's Downward Löwenheim–Skolem theorem to get a countable `S ⪯ ZFSet.{u}`.
4. Apply the **Mostowski Collapse** `mostowskiCollapse S` to obtain a countable transitive subset
   `M = mostowskiCollapse S '' S` isomorphic to `(S, ∈)`, and transfer all ZFC axioms to `M`.

This yields `Nonempty CTM.{u}` with no additional axioms beyond Lean's standard foundations.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open FirstOrder FirstOrder.Language ZFFormula
open scoped Cardinal

/-! ### First-order language of set theory in `Mathlib.ModelTheory` -/

/-- The first-order language of set theory: no function symbols and a single binary relation `∈`. -/
def setLang : Language.{0, 0} where
  Functions _ := Empty
  Relations
    | 2 => Unit
    | _ => Empty

/-- The binary membership relation symbol in `setLang`. -/
def setLang.memRel : setLang.Relations 2 := ()

/-- Standard `setLang`-structure on `ZFSet.{u}`, interpreting `memRel` as `∈`. -/
instance instSetLangStructureZFSet : setLang.Structure ZFSet.{u} where
  funMap f := Empty.elim f
  RelMap {n} r xs :=
    match n, r with
    | 2, () => xs 0 ∈ xs 1

theorem setLang_card_le_aleph0 : setLang.card ≤ Cardinal.aleph0 := by
  rw [Language.card]
  have hF : (Σ n, setLang.Functions n) ≃ Empty :=
    ⟨fun ⟨_, f⟩ => Empty.elim f, Empty.elim, fun ⟨_, f⟩ => Empty.elim f, fun e => Empty.elim e⟩
  have hR : (Σ n, setLang.Relations n) ≃ Unit :=
    ⟨fun _ => (), fun _ => ⟨2, ()⟩, fun ⟨n, r⟩ => by
        rcases n with _ | _ | _ | n
        · exact Empty.elim r
        · exact Empty.elim r
        · cases r; rfl
        · exact Empty.elim r,
      fun () => rfl⟩
  have hSym : setLang.Symbols ≃ Unit :=
    (hF.sumCongr hR).trans (Equiv.emptySum Empty Unit)
  rw [Cardinal.mk_congr hSym, Cardinal.mk_punit]
  exact Cardinal.one_le_aleph0

/-! ### Translation from `ZFFormula` to `setLang.BoundedFormula` -/

/-- Convert a de Bruijn index `i` in `ZFFormula` (with `n` bound variables in scope and `m + 1`
free variable slots) into a `setLang.Term (Fin (m + 1) ⊕ Fin n)`. -/
def varTerm (m n i : ℕ) : setLang.Term (Fin (m + 1) ⊕ Fin n) :=
  if h : i < n then
    Term.var (Sum.inr ⟨n - 1 - i, by omega⟩)
  else if h' : i - n < m + 1 then
    Term.var (Sum.inl ⟨i - n, h'⟩)
  else
    Term.var (Sum.inl ⟨0, Nat.zero_lt_succ m⟩)

/-- Translate a `ZFFormula` into a `setLang.BoundedFormula (Fin (m + 1)) n`. -/
def toBoundedFormula (m : ℕ) : ∀ (n : ℕ), ZFFormula → setLang.BoundedFormula (Fin (m + 1)) n
  | n, .mem i j =>
      setLang.memRel.boundedFormula ![varTerm m n i, varTerm m n j]
  | n, .eq i j =>
      (varTerm m n i).bdEqual (varTerm m n j)
  | n, .not φ => (toBoundedFormula m n φ).not
  | n, .and φ ψ => (toBoundedFormula m n φ) ⊓ (toBoundedFormula m n ψ)
  | n, .ex φ => ∃' (toBoundedFormula m (n + 1) φ)

private theorem realize_varTerm_substructure {S : setLang.Substructure ZFSet.{u}}
    {m n i : ℕ} (hi : i < m + 1 + n)
    {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}}
    (hxs : ∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val)
    (hv : ∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val) :
    ((varTerm m n i).realize (Sum.elim v xs)).val = ρ i := by
  unfold varTerm
  split_ifs with h₁ h₂
  · simp only [Term.realize_var, Sum.elim_inr]
    exact (hxs i h₁).symm
  · simp only [Term.realize_var, Sum.elim_inl]
    exact (hv i (by omega) hi).symm
  · omega

private theorem realize_toBoundedFormula_substructure {S : setLang.Substructure ZFSet.{u}}
    {m : ℕ} :
    ∀ {n : ℕ} (φ : ZFFormula), φ.freeBound ≤ m + 1 + n →
      ∀ {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}},
      (∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val) →
      (∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val) →
      ((toBoundedFormula m n φ).Realize v xs ↔ Realize (S : Set ZFSet.{u}) φ ρ)
  | n, .mem i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i)
      ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j)
      ((le_max_right _ _).trans hbd)
    simp only [toBoundedFormula, BoundedFormula.realize_rel, realize_mem]
    change (((varTerm m n i).realize (Sum.elim v xs)).val ∈
      ((varTerm m n j).realize (Sum.elim v xs)).val) ↔ ρ i ∈ ρ j
    rw [realize_varTerm_substructure hi hxs hv, realize_varTerm_substructure hj hxs hv]
  | n, .eq i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i)
      ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j)
      ((le_max_right _ _).trans hbd)
    simp only [toBoundedFormula, BoundedFormula.realize_bdEqual, realize_eq]
    rw [Subtype.ext_iff, realize_varTerm_substructure hi hxs hv,
      realize_varTerm_substructure hj hxs hv]
  | n, .not φ, hbd, _, _, _, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_not, realize_not]
    exact not_congr (realize_toBoundedFormula_substructure φ hbd hxs hv)
  | n, .and φ ψ, hbd, _, _, _, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_inf, realize_and]
    exact and_congr
      (realize_toBoundedFormula_substructure φ ((le_max_left _ _).trans hbd) hxs hv)
      (realize_toBoundedFormula_substructure ψ ((le_max_right _ _).trans hbd) hxs hv)
  | n, .ex φ, hbd, v, xs, ρ, hxs, hv => by
    have hbd' : φ.freeBound ≤ m + 1 + (n + 1) := by
      simp only [freeBound] at hbd
      omega
    simp only [toBoundedFormula, BoundedFormula.realize_ex, realize_ex]
    constructor
    · rintro ⟨a, ha⟩
      refine ⟨a.val, a.property, ?_⟩
      refine (realize_toBoundedFormula_substructure φ hbd' (v := v) (xs := Fin.snoc xs a)
        (ρ := envCons a.val ρ) ?_ ?_).mp ha
      · intro j hj
        cases j with
        | zero =>
          have hidx : (⟨n + 1 - 1 - 0, by omega⟩ : Fin (n + 1)) = Fin.last n := by
            ext; simp
          rw [hidx, Fin.snoc_last]; rfl
        | succ j =>
          have hidx : (⟨n + 1 - 1 - (j + 1), by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := by
            ext; simp; omega
          rw [hidx, Fin.snoc_castSucc, envCons_succ]
          exact hxs j (by omega)
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hidx : (⟨j + 1 - (n + 1), by omega⟩ : Fin (m + 1)) = ⟨j - n, by omega⟩ := by
            ext; simp
          rw [hidx, envCons_succ]
          exact hv j (by omega) (by omega)
    · rintro ⟨x, hxS, hx⟩
      refine ⟨⟨x, hxS⟩, ?_⟩
      refine (realize_toBoundedFormula_substructure φ hbd' (v := v) (xs := Fin.snoc xs ⟨x, hxS⟩)
        (ρ := envCons x ρ) ?_ ?_).mpr hx
      · intro j hj
        cases j with
        | zero =>
          have hidx : (⟨n + 1 - 1 - 0, by omega⟩ : Fin (n + 1)) = Fin.last n := by
            ext; simp
          rw [hidx, Fin.snoc_last]; rfl
        | succ j =>
          have hidx : (⟨n + 1 - 1 - (j + 1), by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := by
            ext; simp; omega
          rw [hidx, Fin.snoc_castSucc, envCons_succ]
          exact hxs j (by omega)
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hidx : (⟨j + 1 - (n + 1), by omega⟩ : Fin (m + 1)) = ⟨j - n, by omega⟩ := by
            ext; simp
          rw [hidx, envCons_succ]
          exact hv j (by omega) (by omega)

/-- An elementary `setLang`-substructure `S ⪯ ZFSet.{u}` preserves `Realize` for every
`ZFFormula` on assignments taking values in `S`. -/
theorem realize_elementarySubstructure_iff
    (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ (S : Set ZFSet.{u})) :
    Realize (S : Set ZFSet.{u}) φ ρ ↔ Realize Set.univ φ ρ := by
  let m := φ.freeBound
  let vS : Fin (m + 1) → S := fun i => ⟨ρ i.val, hρ i.val⟩
  let vTop : Fin (m + 1) → (⊤ : setLang.Substructure ZFSet.{u}) :=
    fun i => ⟨ρ i.val, Set.mem_univ _⟩
  have hS : (toBoundedFormula m 0 φ).Realize vS Fin.elim0 ↔ Realize (S : Set ZFSet.{u}) φ ρ :=
    realize_toBoundedFormula_substructure (S := (S : setLang.Substructure ZFSet.{u}))
      φ (by omega) (fun _ hj => (Nat.not_lt_zero _ hj).elim) (fun j _ _ => rfl)
  have hTop : (toBoundedFormula m 0 φ).Realize vTop Fin.elim0 ↔ Realize Set.univ φ ρ :=
    realize_toBoundedFormula_substructure (S := (⊤ : setLang.Substructure ZFSet.{u}))
      φ (by omega) (fun _ hj => (Nat.not_lt_zero _ hj).elim) (fun j _ _ => rfl)
  have hTop_eq : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ vS) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize vTop Fin.elim0 := by
    change Formula.Realize (toBoundedFormula m 0 φ) (Subtype.val ∘ vS) ↔
      Formula.Realize (toBoundedFormula m 0 φ) vTop
    have h := Substructure.realize_formula_top (L := setLang) (M := ZFSet.{u})
      (φ := toBoundedFormula m 0 φ) (v := vTop)
    exact h.symm
  have hElem : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ vS) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize vS Fin.elim0 :=
    S.isElementary (toBoundedFormula m 0 φ) vS
  rw [← hS, ← hElem, hTop_eq, hTop]

/-! ### Mostowski Collapse -/

/-- A subset `S ⊆ ZFSet.{u}` is extensional if distinct elements of `S` differ on some
element of `S`. -/
def IsExtensionalIn (S : Set ZFSet.{u}) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, (∀ z ∈ S, z ∈ x ↔ z ∈ y) → x = y

/-- Auxiliary `Small` instance for the subset of elements of `x` belonging to `S`. -/
instance small_mem_and (S : Set ZFSet.{u}) (x : ZFSet.{u}) :
    Small.{u} { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } :=
  small_of_injective (f := fun y : { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } =>
    (⟨y.val, y.property.1⟩ : x)) (fun _ _ h => Subtype.ext (Subtype.mk.inj h))

/-- The Mostowski collapse of `x` relative to a class `S ⊆ ZFSet.{u}`:
`π(x) = { π(y) | y ∈ x ∧ y ∈ S }`. -/
def mostowskiCollapse (S : Set ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun y : { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } => mostowskiCollapse S y.val)
termination_by x
decreasing_by exact y.property.1

theorem mem_mostowskiCollapse {S : Set ZFSet.{u}} {x z : ZFSet.{u}} :
    z ∈ mostowskiCollapse S x ↔ ∃ y ∈ S, y ∈ x ∧ mostowskiCollapse S y = z := by
  rw [mostowskiCollapse, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨y, hyx, hyS⟩, rfl⟩
    exact ⟨y, hyS, hyx, rfl⟩
  · rintro ⟨y, hyS, hyx, rfl⟩
    exact ⟨⟨y, hyx, hyS⟩, rfl⟩

/-- On an extensional class `S`, the Mostowski collapse is injective. -/
theorem mostowskiCollapse_injOn {S : Set ZFSet.{u}} (hS : IsExtensionalIn S) :
    Set.InjOn (mostowskiCollapse S) S := by
  intro x hxS
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro y hyS heq
    apply hS x hxS y hyS
    intro z hzS
    constructor
    · intro hzx
      have hmem : mostowskiCollapse S z ∈ mostowskiCollapse S y := by
        rw [← heq, mem_mostowskiCollapse]
        exact ⟨z, hzS, hzx, rfl⟩
      rw [mem_mostowskiCollapse] at hmem
      obtain ⟨w, hwS, hwy, hwz⟩ := hmem
      have hzw : z = w := ih z hzx hzS hwS hwz.symm
      exact hzw ▸ hwy
    · intro hzy
      have hmem : mostowskiCollapse S z ∈ mostowskiCollapse S x := by
        rw [heq, mem_mostowskiCollapse]
        exact ⟨z, hzS, hzy, rfl⟩
      rw [mem_mostowskiCollapse] at hmem
      obtain ⟨w, hwS, hwx, hwz⟩ := hmem
      have hwz' : w = z := ih w hwx hwS hzS hwz
      exact hwz' ▸ hwx

/-- On an extensional class `S`, the Mostowski collapse is an `∈`-isomorphism. -/
theorem mostowskiCollapse_mem_iff {S : Set ZFSet.{u}} (hS : IsExtensionalIn S)
    {x y : ZFSet.{u}} (hx : x ∈ S) :
    mostowskiCollapse S x ∈ mostowskiCollapse S y ↔ x ∈ y := by
  rw [mem_mostowskiCollapse]
  constructor
  · rintro ⟨w, hwS, hwy, hwx⟩
    have heq : w = x := mostowskiCollapse_injOn hS hwS hx hwx
    exact heq ▸ hwy
  · intro hxy
    exact ⟨x, hx, hxy, rfl⟩

/-- The image of any class under its Mostowski collapse is transitive. -/
theorem isTransitiveClass_mostowskiCollapse_image (S : Set ZFSet.{u}) :
    IsTransitiveClass (mostowskiCollapse S '' S) := by
  rintro u v ⟨x, _, rfl⟩ hvu
  rw [mem_mostowskiCollapse] at hvu
  obtain ⟨y, hyS, _, rfl⟩ := hvu
  exact ⟨y, hyS, rfl⟩

/-- The Mostowski collapse of an extensional class preserves satisfaction of every `ZFFormula`. -/
theorem realize_mostowskiCollapse_image {S : Set ZFSet.{u}} (hS : IsExtensionalIn S)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ S) :
    Realize (mostowskiCollapse S '' S) φ (mostowskiCollapse S ∘ ρ) ↔ Realize S φ ρ := by
  induction φ generalizing ρ with
  | mem i j =>
    exact mostowskiCollapse_mem_iff hS (hρ i)
  | eq i j =>
    exact (mostowskiCollapse_injOn hS).eq_iff (hρ i) (hρ j)
  | not φ ih =>
    exact not_congr (ih ρ hρ)
  | and φ ψ ih₁ ih₂ =>
    exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | ex φ ih =>
    simp only [realize_ex]
    constructor
    · rintro ⟨u, ⟨x, hxS, rfl⟩, hu⟩
      refine ⟨x, hxS, ?_⟩
      have hcomp : envCons (mostowskiCollapse S x) (mostowskiCollapse S ∘ ρ) =
          mostowskiCollapse S ∘ envCons x ρ := by
        funext i; cases i <;> rfl
      rw [hcomp] at hu
      exact (ih (envCons x ρ) (fun i => by
        cases i with | zero => exact hxS | succ i => exact hρ i)).mp hu
    · rintro ⟨x, hxS, hx⟩
      refine ⟨mostowskiCollapse S x, ⟨x, hxS, rfl⟩, ?_⟩
      have hcomp : envCons (mostowskiCollapse S x) (mostowskiCollapse S ∘ ρ) =
          mostowskiCollapse S ∘ envCons x ρ := by
        funext i; cases i <;> rfl
      rw [hcomp]
      exact (ih (envCons x ρ) (fun i => by
        cases i with | zero => exact hxS | succ i => exact hρ i)).mpr hx

/-! ### Characterizing `ω` by a `Δ₀` Formula -/

/-- `Δ₀` formula characterizing the von Neumann ordinal `ω`: an ordinal containing `∅`, closed
under successor, every element of which is either `∅` or a successor. -/
def ZFFormula.isOmega (w : ℕ) : ZFFormula :=
  .and (isOrdinal w)
    (.and (bex w (isEmpty 0))
      (.and (ball w (bex (w + 1) (isSucc 1 0)))
        (ball w ((isEmpty 0).or (bex (w + 1) (isSucc 0 1))))))

theorem ZFFormula.isDelta0_isOmega (w : ℕ) : IsDelta0Formula (isOmega w) :=
  .and (isDelta0_isOrdinal w)
    (.and (.bex w (isDelta0_isEmpty 0))
      (.and (.ball w (.bex _ (isDelta0_isSucc 1 0)))
        (.ball w (.or (isDelta0_isEmpty 0) (.bex _ (isDelta0_isSucc 0 1))))))

/-- The `n`-th finite von Neumann ordinal as a `ZFSet.{u}`. -/
def natToZF : ℕ → ZFSet.{u}
  | 0 => ∅
  | n + 1 => insert (natToZF n) (natToZF n)

private theorem natToZF_eq_ofNat (n : ℕ) : natToZF.{u} n = ZFSet.mk (PSet.ofNat n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [natToZF, ih, PSet.ofNat]
    rfl

private theorem mem_omega_iff_exists_natToZF {x : ZFSet.{u}} :
    x ∈ ZFSet.omega ↔ ∃ n : ℕ, x = natToZF n := by
  induction x using Quotient.inductionOn with
  | _ x =>
    constructor
    · rintro ⟨⟨n⟩, h⟩
      exact ⟨n, (ZFSet.sound h).trans (natToZF_eq_ofNat n).symm⟩
    · rintro ⟨n, h⟩
      rw [h, natToZF_eq_ofNat]
      exact ⟨⟨n⟩, PSet.Equiv.rfl⟩

private theorem isOrdinal_natToZF (n : ℕ) : ZFSet.IsOrdinal (natToZF.{u} n) := by
  induction n with
  | zero => exact ZFSet.isOrdinal_empty
  | succ n ih => exact ZFSet.isOrdinal_succ ih

theorem realize_isOmega_iff {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {w : ℕ} {ρ : ℕ → ZFSet.{u}} (hw : ρ w ∈ M) :
    Realize M (isOmega w) ρ ↔ ρ w = ZFSet.omega := by
  rw [isOmega, realize_and, realize_and, realize_and,
    realize_isOrdinal hM hw,
    realize_bex_of_transitive hM hw,
    realize_ball_of_transitive hM hw,
    realize_ball_of_transitive hM hw]
  constructor
  · rintro ⟨_, ⟨z, hzw, hz0⟩, hsucc, hcases⟩
    rw [realize_isEmpty hM (hM hw hzw)] at hz0
    simp only [envCons_zero] at hz0
    have h0 : (∅ : ZFSet.{u}) ∈ ρ w := hz0 ▸ hzw
    have hsub : ZFSet.omega ⊆ ρ w := by
      intro x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff_exists_natToZF.mp hx
      clear hx
      induction n with
      | zero => exact h0
      | succ n ih =>
        have hstep := hsucc (natToZF n) ih
        rw [realize_bex_of_transitive hM (by simpa using hw)] at hstep
        obtain ⟨s, hsw, hs⟩ := hstep
        rw [realize_isSucc hM (x := 1) (y := 0) (by simpa using hM hw ih) (hM hw hsw)] at hs
        simp only [envCons_zero, envCons_succ] at hs
        change insert (natToZF n) (natToZF n) ∈ ρ w
        exact hs ▸ hsw
    have hsup : ρ w ⊆ ZFSet.omega := by
      intro x hx
      induction x using ZFSet.inductionOn with
      | h x ih =>
        have hc := hcases x hx
        rw [realize_or, realize_isEmpty hM (hM hw hx),
          realize_bex_of_transitive hM (by simpa using hw)] at hc
        simp only [envCons_zero] at hc
        rcases hc with rfl | ⟨k, hkw, hk⟩
        · exact ZFSet.omega_zero
        · rw [realize_isSucc hM (x := 0) (y := 1) (hM hw hkw) (by simpa using hM hw hx)] at hk
          simp only [envCons_zero, envCons_succ] at hk
          have hkx : k ∈ x := by rw [hk]; exact ZFSet.mem_insert k k
          rw [hk]
          exact ZFSet.omega_succ (ih k hkx hkw)
    exact le_antisymm hsup hsub
  · intro heq
    refine ⟨heq ▸ isOrdinal_omega, ⟨∅, heq ▸ ZFSet.omega_zero, ?_⟩, ?_, ?_⟩
    · rw [realize_isEmpty hM (hM hw (heq ▸ ZFSet.omega_zero))]
      rfl
    · intro n hn
      rw [realize_bex_of_transitive hM (by simpa using hw)]
      have hns : insert n n ∈ ρ w := heq ▸ ZFSet.omega_succ (heq ▸ hn)
      refine ⟨insert n n, hns, ?_⟩
      rw [realize_isSucc hM (x := 1) (y := 0) (by simpa using hM hw hn) (hM hw hns)]
      rfl
    · intro n hn
      rw [realize_or, realize_isEmpty hM (hM hw hn),
        realize_bex_of_transitive hM (by simpa using hw)]
      obtain ⟨k, rfl⟩ := mem_omega_iff_exists_natToZF.mp (heq ▸ hn)
      cases k with
      | zero => exact Or.inl rfl
      | succ k =>
        right
        have hkw : natToZF k ∈ ρ w := heq ▸ mem_omega_iff_exists_natToZF.mpr ⟨k, rfl⟩
        refine ⟨natToZF k, hkw, ?_⟩
        rw [realize_isSucc hM (x := 0) (y := 1) (hM hw hkw) (by simpa using hM hw hn)]
        rfl

/-! ### Transfer of ZFC Axioms to the Mostowski Collapse of an Elementary Substructure -/

/-- An elementary substructure `S ⪯ ZFSet.{u}` is extensional. -/
theorem isExtensionalIn_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    IsExtensionalIn (S : Set ZFSet.{u}) := by
  intro x hx y hy hxy
  let extF : ZFFormula :=
    (ZFFormula.all ((ZFFormula.mem 0 1).iff (ZFFormula.mem 0 2))).imp (.eq 0 1)
  have hρ : ∀ i, envOfList [x, y] i ∈ (S : Set ZFSet.{u}) := by
    intro i
    rcases i with _ | _ | i
    · exact hx
    · exact hy
    · have h0 : Realize Set.univ (.ex (isEmpty 0)) (fun _ => x) :=
        ⟨∅, trivial, (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
      rw [← realize_elementarySubstructure_iff S _ _ (fun _ => hx)] at h0
      obtain ⟨e, heS, he0⟩ := h0
      have he_eq : e = ∅ := by
        have h' := (realize_elementarySubstructure_iff S (isEmpty 0) (envCons e (fun _ => x))
          (fun i => by cases i <;> assumption)).mp he0
        exact (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mp h'
      change ∅ ∈ (S : Set ZFSet.{u})
      rw [← he_eq]
      exact heS
  have huniv : Realize Set.univ extF (envOfList [x, y]) := by
    simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
      envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    intro h
    exact ZFSet.ext fun z => h z trivial
  rw [← realize_elementarySubstructure_iff S extF (envOfList [x, y]) hρ] at huniv
  simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
    envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ] at huniv
  exact huniv hxy

private theorem mostowski_transfer
    (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ ρ' : ℕ → ZFSet.{u},
      (∀ i, ρ' i ∈ (S : Set ZFSet.{u})) ∧
      (∀ i, mostowskiCollapse (S : Set ZFSet.{u}) (ρ' i) = ρ i) ∧
      (Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ ρ ↔
        Realize Set.univ φ ρ') := by
  let Sc : Set ZFSet.{u} := (S : Set ZFSet.{u})
  let π := mostowskiCollapse Sc
  have hExt : IsExtensionalIn Sc := isExtensionalIn_elementarySubstructure S
  let ρ' : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
  have hρ'S : ∀ i, ρ' i ∈ Sc := fun i => (Classical.choose_spec (hρ i)).1
  have hρ'eq : ∀ i, π (ρ' i) = ρ i := fun i => (Classical.choose_spec (hρ i)).2
  have hcomp : π ∘ ρ' = ρ := funext hρ'eq
  refine ⟨ρ', hρ'S, hρ'eq, ?_⟩
  rw [← hcomp, realize_mostowskiCollapse_image hExt φ ρ' hρ'S,
    realize_elementarySubstructure_iff S φ ρ' hρ'S]

private theorem mostowski_separation (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (a : ZFSet.{u}) (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ b ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ∀ x : ZFSet.{u}, x ∈ b ↔
        x ∈ a ∧ Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
          (envCons x ρ) := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let sepF : ZFFormula :=
    .ex (.all ((ZFFormula.mem 0 1).iff
      (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
  have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with | zero => exact ha | succ i => exact hρ i
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S sepF (envCons a ρ) hρa
  have huniv : Realize Set.univ sepF ρ' := by
    refine ⟨ZFSet.sep (fun x => Realize Set.univ φ (envCons x (fun i => ρ' (i + 1))))
      (ρ' 0), trivial, ?_⟩
    rw [realize_all]
    intro x _
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    refine and_congr_right fun _ => ?_
    refine realize_congr fun i _ => ?_
    cases i <;> rfl
  obtain ⟨b, hbM, hb⟩ := hiff.mpr huniv
  rw [realize_all] at hb
  refine ⟨b, hbM, fun x => ?_⟩
  constructor
  · intro hxb
    have hxM : x ∈ M := hTrans hbM hxb
    have hx := hb x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
    have hcongr : Realize M φ (envCons x (envCons b (envCons a ρ)) ∘
        fun | 0 => 0 | n + 1 => n + 3) ↔ Realize M φ (envCons x ρ) :=
      realize_congr fun i _ => by cases i <;> rfl
    rw [hcongr] at hx
    exact hx.mp hxb
  · rintro ⟨hxa, hφx⟩
    have hxM : x ∈ M := hTrans ha hxa
    have hx := hb x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
    have hcongr : Realize M φ (envCons x (envCons b (envCons a ρ)) ∘
        fun | 0 => 0 | n + 1 => n + 3) ↔ Realize M φ (envCons x ρ) :=
      realize_congr fun i _ => by cases i <;> rfl
    rw [hcongr] at hx
    exact hx.mpr ⟨hxa, hφx⟩

private theorem mostowski_collection (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (a : ZFSet.{u}) (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (hex : ∀ x ∈ a, ∃ y ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
        (envCons x (envCons y ρ))) :
    ∃ b ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ∀ x ∈ a, ∃ y ∈ b,
        Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
          (envCons x (envCons y ρ)) := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let antF : ZFFormula :=
    ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))
  let consF : ZFFormula :=
    .ex (ball 1 (bex 1 (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4))))
  have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with | zero => exact ha | succ i => exact hρ i
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (antF.imp consF) (envCons a ρ) hρa
  have huniv : Realize Set.univ (antF.imp consF) ρ' := by
    rw [realize_imp]
    intro hant
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial] at hant
    have hex' : ∀ x ∈ ρ' 0, ∃ y ∈ (Set.univ : Set ZFSet.{u}),
        Realize Set.univ φ (envCons x (envCons y (fun i => ρ' (i + 1)))) := by
      intro x hx
      obtain ⟨y, _, hy⟩ := hant x hx
      rw [realize_reindex] at hy
      refine ⟨y, trivial, (realize_congr fun i _ => ?_).mp hy⟩
      rcases i with _ | _ | i <;> rfl
    obtain ⟨b, _, hb⟩ := TransitiveModel.collection (M := Set.univ) φ
      (fun i => ρ' (i + 1)) (fun _ => trivial) (ρ' 0) trivial hex'
    refine ⟨b, trivial, ?_⟩
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
    intro x hx
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    obtain ⟨y, hyb, hxy⟩ := hb x hx
    refine ⟨y, hyb, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  have hMimp := hiff.mpr huniv
  rw [realize_imp] at hMimp
  have hMant : Realize M antF (envCons a ρ) := by
    rw [realize_ball_of_transitive hTrans ha]
    intro x hx
    obtain ⟨y, hyM, hxy⟩ := hex x hx
    refine ⟨y, hyM, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  obtain ⟨b, hbM, hb⟩ := hMimp hMant
  rw [realize_ball_of_transitive hTrans ha] at hb
  refine ⟨b, hbM, fun x hx => ?_⟩
  have hbx := hb x hx
  rw [realize_bex_of_transitive hTrans hbM] at hbx
  obtain ⟨y, hyb, hxy⟩ := hbx
  rw [realize_reindex] at hxy
  exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hxy⟩

private theorem mostowski_choice (S : setLang.ElementarySubstructure ZFSet.{u})
    (hEmpty_M : (∅ : ZFSet.{u}) ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    {a : ZFSet.{u}} (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ α ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ZFSet.IsOrdinal α ∧
      ∃ f ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
        ZFSet.IsFunc α a f ∧ ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let choiceF : ZFFormula :=
    .ex (.and (isOrdinal 0)
      (.ex (.and (isFunc 1 2 0)
        (ball 2 (bex 2 (bex 2 (isPair 1 2 0)))))))
  let ρ : ℕ → ZFSet.{u} := envCons a (fun _ => ∅)
  have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S choiceF ρ hρ
  have huniv : Realize Set.univ choiceF ρ' := by
    obtain ⟨α, _, hord, f, _, hfunc, hsurj⟩ :=
      TransitiveModel.choice (M := Set.univ) (a := ρ' 0) trivial
    refine ⟨α, trivial, (realize_isOrdinal (fun _ _ _ _ => trivial) trivial).mpr hord,
      f, trivial, (realize_isFunc (fun _ _ _ _ => trivial) trivial trivial trivial).mpr hfunc, ?_⟩
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
    intro y hy
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    obtain ⟨ξ, hξα, hξy⟩ := hsurj y hy
    refine ⟨ξ, hξα, ?_⟩
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    exact ⟨ZFSet.pair ξ y, hξy, (realize_isPair (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
  obtain ⟨α, hαM, hord, f, hfM, hfunc, hsurj⟩ := hiff.mpr huniv
  rw [realize_isOrdinal hTrans hαM] at hord
  rw [realize_isFunc hTrans hαM ha hfM] at hfunc
  rw [realize_ball_of_transitive hTrans ha] at hsurj
  refine ⟨α, hαM, hord, f, hfM, hfunc, fun y hy => ?_⟩
  have hy' := hsurj y hy
  rw [realize_bex_of_transitive hTrans hαM] at hy'
  obtain ⟨ξ, hξα, hξ'⟩ := hy'
  rw [realize_bex_of_transitive hTrans hfM] at hξ'
  obtain ⟨p, hpf, hp⟩ := hξ'
  rw [realize_isPair hTrans (hTrans hfM hpf)] at hp
  simp only [envCons_zero, envCons_succ] at hp
  rw [hp] at hpf
  exact ⟨ξ, hξα, hpf⟩

/-- The Mostowski collapse of any elementary substructure `S ⪯ ZFSet.{u}` is a transitive
model of all of ZFC. -/
theorem transitiveModel_mostowskiCollapse_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) := by
  set Sc : Set ZFSet.{u} := (S : Set ZFSet.{u})
  set π := mostowskiCollapse Sc
  set M := π '' Sc
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image Sc
  have hS_ne : Sc.Nonempty := by
    have : Nonempty S := inferInstance
    exact ⟨(Classical.arbitrary S).val, (Classical.arbitrary S).property⟩
  have hEmpty_M : (∅ : ZFSet.{u}) ∈ M := by
    obtain ⟨c, hcS⟩ := hS_ne
    have hρ : ∀ _ : ℕ, π c ∈ M := fun _ => ⟨c, hcS, rfl⟩
    obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (.ex (isEmpty 0)) (fun _ => π c) hρ
    have huniv : Realize Set.univ (.ex (isEmpty 0)) ρ' :=
      ⟨∅, trivial, (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
    obtain ⟨e, heM, he0⟩ := hiff.mpr huniv
    rw [realize_isEmpty hTrans heM] at he0
    exact he0 ▸ heM
  refine
    { trans := hTrans
      nonempty := ⟨∅, hEmpty_M⟩
      upair_mem := fun x y hx hy => by
        let ρ : ℕ → ZFSet.{u} := envCons x (envCons y (fun _ => ∅))
        have hρ : ∀ i, ρ i ∈ M := fun i => by
          rcases i with _ | _ | i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (.ex (isUPair 1 2 0)) ρ hρ
        have huniv : Realize Set.univ (.ex (isUPair 1 2 0)) ρ' :=
          ⟨{ρ' 0, ρ' 1}, trivial, (realize_isUPair (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
        obtain ⟨u, huM, hu⟩ := hiff.mpr huniv
        rw [realize_isUPair hTrans huM] at hu
        simpa [ρ] using hu ▸ huM
      sUnion_mem := fun x hx => by
        let sUnionF : ZFFormula :=
          .ex (.and (ball 1 (ball 0 (.mem 0 2))) (ball 0 (bex 2 (.mem 1 0))))
        let ρ : ℕ → ZFSet.{u} := envCons x (fun _ => ∅)
        have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S sUnionF ρ hρ
        have huniv : Realize Set.univ sUnionF ρ' := by
          refine ⟨ZFSet.sUnion (ρ' 0), trivial, ?_⟩
          rw [realize_and,
            realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial,
            realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
          refine ⟨fun w hw => ?_, fun z hz => ?_⟩
          · rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
            intro z hz
            exact ZFSet.mem_sUnion.mpr ⟨w, hw, hz⟩
          · rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
            obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
            exact ⟨w, hw, hzw⟩
        obtain ⟨u, huM, hu⟩ := hiff.mpr huniv
        rw [realize_and, realize_ball_of_transitive hTrans hx,
          realize_ball_of_transitive hTrans huM] at hu
        have heq : u = ZFSet.sUnion x := by
          ext z
          rw [ZFSet.mem_sUnion]
          constructor
          · intro hzu
            have h2 := hu.2 z hzu
            rw [realize_bex_of_transitive hTrans hx] at h2
            exact h2
          · rintro ⟨w, hwx, hzw⟩
            have h1 := hu.1 w hwx
            rw [realize_ball_of_transitive hTrans (hTrans hx hwx)] at h1
            exact h1 z hzw
        exact heq ▸ huM
      omega_mem := by
        obtain ⟨ρ', _, _, hiff⟩ :=
          mostowski_transfer S (.ex (isOmega 0)) (fun _ => ∅) (fun _ => hEmpty_M)
        have huniv : Realize Set.univ (.ex (isOmega 0)) ρ' :=
          ⟨ZFSet.omega, trivial, (realize_isOmega_iff (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
        obtain ⟨w, hwM, hw⟩ := hiff.mpr huniv
        rw [realize_isOmega_iff hTrans hwM] at hw
        exact hw ▸ hwM
      powerset := fun x hx => by
        let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (subset 0 2)))
        let ρ : ℕ → ZFSet.{u} := envCons x (fun _ => ∅)
        have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S powF ρ hρ
        have huniv : Realize Set.univ powF ρ' := by
          refine ⟨(ρ' 0).powerset, trivial, ?_⟩
          rw [realize_all]
          intro y _
          rw [realize_iff, realize_mem,
            realize_subset (fun _ _ _ _ => trivial) trivial]
          exact ZFSet.mem_powerset
        obtain ⟨p, hpM, hp⟩ := hiff.mpr huniv
        rw [realize_all] at hp
        refine ⟨p, hpM, fun y => ?_⟩
        constructor
        · intro hyp
          have hyM : y ∈ M := hTrans hpM hyp
          have hy := hp y hyM
          rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
          exact ⟨hyM, hy.mp hyp⟩
        · rintro ⟨hyM, hsub⟩
          have hy := hp y hyM
          rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
          exact hy.mpr hsub
      separation := mostowski_separation S
      collection := mostowski_collection S
      choice := fun _ ha => mostowski_choice S hEmpty_M ha }

/-! ### Existence of a Countable Transitive Model of ZFC -/

private theorem natToZF_injective : Function.Injective natToZF.{u} := by
  intro m n h
  have hr : (natToZF.{u} m).rank = (natToZF.{u} n).rank := congrArg ZFSet.rank h
  have hrank : ∀ k : ℕ, (natToZF.{u} k).rank = (k : Ordinal.{u}) := by
    intro k
    induction k with
    | zero => simp [natToZF]
    | succ k ih =>
      simp only [natToZF, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      exact max_eq_left le_self_add
  rw [hrank m, hrank n] at hr
  exact Nat.cast_injective hr

/-- There exists a countable transitive model of ZFC inside `ZFSet.{u}`. -/
theorem exists_ctm : Nonempty CTM.{u} := by
  have hinf : Infinite ZFSet.{u} := Infinite.of_injective natToZF.{u} natToZF_injective
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set ZFSet.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by
    simp
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by
    simpa using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #ZFSet.{u} := by
    simp
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := ZFSet.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  have hS_cnt : (S : Set ZFSet.{u}).Countable := by
    rw [Set.countable_iff_exists_injective]
    have hmk : #S = Cardinal.aleph0 := by
      simpa using hcard
    exact Cardinal.le_aleph0_iff_set_countable.mp hmk.le |> fun h =>
      Set.countable_iff_exists_injective.mp (by simpa using h)
  have : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact ⟨⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS_cnt.image _⟩⟩

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Forcing.Bridge.Transfer
section _Consolidated_003

/-!
# Transfer from countable transitive models to the universe

If a sentence of the language of set theory holds in every countable transitive model of ZFC
(`CTM.{u}`), then it holds in the universe `Set.univ : Set ZFSet.{u}`. This is the classical
argument: a countable elementary substructure `S ⪯ ZFSet.{u}` (downward Löwenheim–Skolem) has a
Mostowski collapse that is a countable transitive model, and the collapse preserves satisfaction of
every formula (`realize_mostowskiCollapse_image`), so the sentence holds in the collapse if and only
if it holds in `S`, if and only if it holds in the universe.

## Main results

* `satisfies_univ_of_forall_ctm`: if every `CTM.{u}` satisfies `φ`, so does `Set.univ`.
* `satisfies_univ_imp_of_forall_ctm`: if every `CTM.{u}` satisfies `φ → ψ`, then `Set.univ`
  satisfying `φ` gives `Set.univ` satisfying `ψ`.

The only assumption on the universe is the one in the definition of `CTM`: the models are the
`TransitiveModel`s of the framework. Nothing is assumed about `Set.univ` beyond its being
`ZFSet.{u}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open FirstOrder FirstOrder.Language ZFFormula
open scoped Cardinal

private theorem natToZF_injective' : Function.Injective natToZF.{u} := by
  intro m n h
  have hr : (natToZF.{u} m).rank = (natToZF.{u} n).rank := congrArg ZFSet.rank h
  have hrank : ∀ k : ℕ, (natToZF.{u} k).rank = (k : Ordinal.{u}) := by
    intro k
    induction k with
    | zero => simp [natToZF]
    | succ k ih =>
      simp only [natToZF, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      exact max_eq_left le_self_add
  rw [hrank m, hrank n] at hr
  exact Nat.cast_injective hr

/-- Downward Löwenheim–Skolem for `ZFSet.{u}` in the language `setLang`: there is a countable
elementary substructure. -/
theorem exists_countable_elementarySubstructure :
    ∃ S : setLang.ElementarySubstructure ZFSet.{u}, (S : Set ZFSet.{u}).Countable := by
  have hinf : Infinite ZFSet.{u} := Infinite.of_injective natToZF.{u} natToZF_injective'
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set ZFSet.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by
    simp
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by
    simpa using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #ZFSet.{u} := by
    simp
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := ZFSet.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  refine ⟨S, ?_⟩
  have hmk : #S = Cardinal.aleph0 := by
    simpa using hcard
  exact Cardinal.le_aleph0_iff_set_countable.mp hmk.le

/-- For a sentence `φ`, the Mostowski collapse of an elementary substructure `S ⪯ ZFSet.{u}`
satisfies `φ` if and only if the universe does. -/
theorem satisfies_mostowskiCollapse_image_iff
    (S : setLang.ElementarySubstructure ZFSet.{u}) {φ : ZFFormula} (hφ : φ.IsSentence) :
    Satisfies (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ ↔
      Satisfies (Set.univ : Set ZFSet.{u}) φ := by
  obtain ⟨e, heS⟩ : (S : Set ZFSet.{u}).Nonempty :=
    ⟨(Classical.arbitrary S).val, (Classical.arbitrary S).property⟩
  have hρS : ∀ _ : ℕ, e ∈ (S : Set ZFSet.{u}) := fun _ => heS
  have hext := isExtensionalIn_elementarySubstructure S
  set π := mostowskiCollapse (S : Set ZFSet.{u}) with hπ
  have h1 := realize_mostowskiCollapse_image hext φ (fun _ => e) hρS
  have h2 := realize_elementarySubstructure_iff S φ (fun _ => e) hρS
  have h3 := realize_of_isSentence (M := (Set.univ : Set ZFSet.{u})) hφ (fun _ : ℕ => e)
  have h4 := realize_of_isSentence
    (M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) hφ (π ∘ fun _ : ℕ => e)
  exact h4.symm.trans (h1.trans (h2.trans h3))

/-- **Transfer.** A sentence satisfied by every countable transitive model of ZFC in `ZFSet.{u}`
is satisfied by the universe `Set.univ : Set ZFSet.{u}`. -/
theorem satisfies_univ_of_forall_ctm {φ : ZFFormula} (hφ : φ.IsSentence)
    (h : ∀ M : CTM.{u}, Satisfies M.carrier φ) : Satisfies (Set.univ : Set ZFSet.{u}) φ := by
  obtain ⟨S, hS⟩ := exists_countable_elementarySubstructure.{u}
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact (satisfies_mostowskiCollapse_image_iff S hφ).mp
    (h ⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS.image _⟩)

/-- Consequence for implications: if every countable transitive model satisfies `φ → ψ`, then
`ψ` holds in the universe whenever `φ` does. -/
theorem satisfies_univ_imp_of_forall_ctm {φ ψ : ZFFormula} (hφ : φ.IsSentence)
    (hψ : ψ.IsSentence) (h : ∀ M : CTM.{u}, Satisfies M.carrier φ → Satisfies M.carrier ψ)
    (hu : Satisfies (Set.univ : Set ZFSet.{u}) φ) : Satisfies (Set.univ : Set ZFSet.{u}) ψ := by
  obtain ⟨S, hS⟩ := exists_countable_elementarySubstructure.{u}
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact (satisfies_mostowskiCollapse_image_iff S hψ).mp
    (h ⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS.image _⟩
      ((satisfies_mostowskiCollapse_image_iff S hφ).mpr hu))

end TopologyByExample.Forcing

end

end _Consolidated_003
