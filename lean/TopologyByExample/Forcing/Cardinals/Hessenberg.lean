/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Model.PairingNaturals

/-!
# The product of an infinite cardinal with itself

Hessenberg's theorem in a transitive model: `κ × κ` injects into `κ` for every infinite cardinal
`κ`. The proof enumerates the pairs in Gödel's order. Consequently the union and the product of two
sets of size at most `κ` have size at most `κ`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Gödel's canonical well-ordering on pairs of ordinals: `(α₁, β₁) <_G (α₂, β₂)` iff
`max α₁ β₁ < max α₂ β₂`, or ties are broken lexicographically. -/
private def godelLt (p q : ZFSet.{u}) : Prop :=
  ∃ α₁ β₁ α₂ β₂, p = ZFSet.pair α₁ β₁ ∧ q = ZFSet.pair α₂ β₂ ∧
    let m₁ := α₁ ∪ β₁
    let m₂ := α₂ ∪ β₂
    (m₁ ∈ m₂) ∨ (m₁ = m₂ ∧ (α₁ ∈ α₂ ∨ (α₁ = α₂ ∧ β₁ ∈ β₂)))

/-- For ordinals `α, β`, `α ∪ β` is their maximum (an ordinal equal to `α` or `β`). -/
theorem ord_union_eq_left_or_right {α β : ZFSet.{u}}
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

theorem isOrdinal_union {α β : ZFSet.{u}}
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

/-- Binary union of two sets of size `≤ κ` has size `≤ κ` (for an infinite cardinal `κ ∈ M`). -/
lemma hasInjectionIn_union_of_card {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ a b : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (ha : a ∈ M) (hb : b ∈ M)
    (haκ : HasInjectionIn M a κ) (hbκ : HasInjectionIn M b κ) :
    HasInjectionIn M (a ∪ b) κ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨fa, hfaM, hfaInj⟩ := haκ
  obtain ⟨fb, hfbM, hfbInj⟩ := hbκ
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
  have h1κ : ({∅} : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 1)
  have hU : a ∪ b ∈ M := TransitiveModel.union_mem ha hb
  have hKK : ZFSet.prod κ κ ∈ M := TransitiveModel.prod_mem hκM hκM
  let g := ZFSet.sep (fun z =>
      ∃ x ∈ a ∪ b, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair x pr ∧
        ((x ∈ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair ∅ ξ ∧ ZFSet.pair x ξ ∈ fa) ∨
         (x ∉ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair {∅} ξ ∧ ZFSet.pair x ξ ∈ fb)))
    (ZFSet.prod (a ∪ b) (ZFSet.prod κ κ))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ x ∈ a ∪ b, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair x pr ∧
          ((x ∈ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair ∅ ξ ∧ ZFSet.pair x ξ ∈ fa) ∨
           (x ∉ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair {∅} ξ ∧ ZFSet.pair x ξ ∈ fb))) :=
      (Delta0Pred.bex_const hT hU
        (Delta0Pred.bex_const hT hKK
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (((Delta0Pred.mem_const ha 1).and
              (Delta0Pred.bex_const hT hκM
                ((((Delta0Pred.isPair hT hNe 0 1 2).spec h0M).reindex
                  (fun | 0 => 0 | 1 => 1 | n => n)).and
                  (Delta0Pred.pair_mem_const hT hNe hfaM 2 0)))).or
             ((Delta0Pred.mem_const ha 1).not.and
              (Delta0Pred.bex_const hT hκM
                ((((Delta0Pred.isPair hT hNe 0 1 2).spec h1M).reindex
                  (fun | 0 => 0 | 1 => 1 | n => n)).and
                  (Delta0Pred.pair_mem_const hT hNe hfbM 2 0)))))))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hU hKK)
  have hgInj : IsInjection (a ∪ b) (ZFSet.prod κ κ) g := by
    refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ pr _ h1 h2 => ?_⟩
    · by_cases hxa : x ∈ a
      · obtain ⟨ξ, hxξ, _⟩ := hfaInj.1.2 x hxa
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (hfaInj.1.1 hxξ)).2
        refine ⟨ZFSet.pair ∅ ξ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξκ⟩⟩,
           x, hx, ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξκ⟩, rfl,
           Or.inl ⟨hxa, ξ, hξκ, rfl, hxξ⟩⟩, fun pr' hpr' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hcase⟩ := ZFSet.mem_sep.mp hpr'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hcase with ⟨_, ξ', _, rfl, hxξ'⟩ | ⟨hna, _⟩
        · rw [(isFunction_of_isFunc hfaInj.1).2 x ξ' ξ hxξ' hxξ]
        · exact (hna hxa).elim
      · have hxb : x ∈ b := (ZFSet.mem_union.mp hx).resolve_left hxa
        obtain ⟨ξ, hxξ, _⟩ := hfbInj.1.2 x hxb
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (hfbInj.1.1 hxξ)).2
        refine ⟨ZFSet.pair {∅} ξ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨h1κ, hξκ⟩⟩,
           x, hx, ZFSet.pair {∅} ξ, ZFSet.pair_mem_prod.mpr ⟨h1κ, hξκ⟩, rfl,
           Or.inr ⟨hxa, ξ, hξκ, rfl, hxξ⟩⟩, fun pr' hpr' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hcase⟩ := ZFSet.mem_sep.mp hpr'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hcase with ⟨ha', _⟩ | ⟨_, ξ', _, rfl, hxξ'⟩
        · exact (hxa ha').elim
        · rw [(isFunction_of_isFunc hfbInj.1).2 x ξ' ξ hxξ' hxξ]
    · obtain ⟨_, _, _, _, _, hp1, hc1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, hc2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases hc1 with ⟨ha1, ξ1, hξ1, rfl, hf1⟩ | ⟨hna1, ξ1, hξ1, rfl, hf1⟩
      · rcases hc2 with ⟨ha2, ξ2, _, hpeq, hf2⟩ | ⟨_, ξ2, _, hpeq, _⟩
        · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hpeq
          exact hfaInj.2 x₁ ha1 x₂ ha2 ξ1 hξ1 hf1 hf2
        · have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
          rw [← (ZFSet.pair_inj.mp hpeq).1] at h0
          exact (ZFSet.notMem_empty ∅ h0).elim
      · rcases hc2 with ⟨_, _, _, hpeq, _⟩ | ⟨hna2, ξ2, _, hpeq, hf2⟩
        · have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
          rw [(ZFSet.pair_inj.mp hpeq).1] at h0
          exact (ZFSet.notMem_empty ∅ h0).elim
        · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hpeq
          exact hfbInj.2 x₁ ((ZFSet.mem_union.mp hx₁).resolve_left hna1)
            x₂ ((ZFSet.mem_union.mp hx₂).resolve_left hna2) ξ1 hξ1 hf1 hf2
  exact hasInjectionIn_trans hU hKK hκM ⟨g, hgM, hgInj⟩
    (hasInjectionIn_card_prod_self hκM hκCard hWκ)

/-- Two sets injecting into the same infinite cardinal have product of size
at most that cardinal, with all witnesses internal to the model. -/
theorem hasInjectionIn_prod_of_bounds {κ A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hA : A ∈ M) (hB : B ∈ M)
    (ha : HasInjectionIn M A κ) (hb : HasInjectionIn M B κ) :
    HasInjectionIn M (ZFSet.prod A B) κ :=
  hasInjectionIn_trans (TransitiveModel.prod_mem hA hB) (TransitiveModel.prod_mem hκM hκM) hκM
    (hasInjectionIn_prod_map hA hB hκM hκM ha hb) (hasInjectionIn_card_prod_self hκM hκ hωκ)

/-- An infinite cardinal `κ ∈ M` absorbs a single extra element: `insert y κ ↪ κ` inside `M`. -/
theorem hasInjectionIn_insert_card {κ y : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hyM : y ∈ M) :
    HasInjectionIn M (insert y κ) κ := by
  by_cases hyκ : y ∈ κ
  · have heq : insert y κ = κ := by
      ext z; rw [ZFSet.mem_insert_iff]; exact ⟨fun h => h.elim (fun h => h ▸ hyκ) id, Or.inr⟩
    rw [heq]; exact hasInjectionIn_refl hκM
  · have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hInsM : insert y κ ∈ M := TransitiveModel.insert_mem hyM hκM
    let f := ZFSet.sep (fun p => ∃ x v, p = ZFSet.pair x v ∧
        ((x = y ∧ v = ∅) ∨
         (x ∈ ZFSet.omega.{u} ∧ v = insert x x) ∨
         (x ≠ y ∧ x ∉ ZFSet.omega.{u} ∧ v = x))) (ZFSet.prod (insert y κ) κ)
    have hfM : f ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=y, 2=w`
          ∃ x v, ρ 0 = ZFSet.pair x v ∧
            ((x = ρ 1 ∧ v = ∅) ∨
             (x ∈ ρ 2 ∧ v = insert x x) ∨
             (x ≠ ρ 1 ∧ x ∉ ρ 2 ∧ v = x))) :=
        PureDelta0.bex_pair 0
          (((PureDelta0.eq 1 3).and (PureDelta0.isEmpty 0)).or
            (((PureDelta0.mem 1 4).and (PureDelta0.isSucc 1 0)).or
              ((PureDelta0.eq 1 3).not.and ((PureDelta0.mem 1 4).not.and (PureDelta0.eq 0 1)))))
      have hD1 := hRaw.toDefinable1 (M := M) [y, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hInsM hκM)
    refine ⟨f, hfM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun x hx => ?_⟩,
      fun x₁ _ x₂ _ v _ h1 h2 => ?_⟩
    · by_cases hxy : x = y
      · subst hxy
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hWκ (zfNat_mem_omega 0)⟩,
          x, ∅, rfl, Or.inl ⟨rfl, rfl⟩⟩, fun v hv => ?_⟩
        obtain ⟨_, _, _, hp, ⟨_, rfl⟩ | ⟨hxW, _⟩ | ⟨hne, _⟩⟩ := ZFSet.mem_sep.mp hv
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (hyκ (hWκ ((ZFSet.pair_inj.mp hp).1 ▸ hxW))).elim
        · exact (hne (ZFSet.pair_inj.mp hp).1.symm).elim
      · have hxκ : x ∈ κ := (ZFSet.mem_insert_iff.mp hx).resolve_left hxy
        by_cases hxW : x ∈ ZFSet.omega.{u}
        · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hxW
          have hSκ : zfNat.{u} (n + 1) ∈ κ := hWκ (zfNat_mem_omega (n + 1))
          refine ⟨zfNat (n + 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hSκ⟩,
            zfNat n, zfNat (n + 1), rfl, Or.inr (Or.inl ⟨hxW, rfl⟩)⟩, fun v hv => ?_⟩
          obtain ⟨_, _, _, hp, ⟨hEq, _⟩ | ⟨_, rfl⟩ | ⟨_, hnotW, _⟩⟩ := ZFSet.mem_sep.mp hv
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hxy hEq).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hnotW hxW).elim
        · refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxκ⟩,
            x, x, rfl, Or.inr (Or.inr ⟨hxy, hxW, rfl⟩)⟩, fun v hv => ?_⟩
          obtain ⟨_, _, _, hp, ⟨hEq, _⟩ | ⟨hW', _⟩ | ⟨_, _, rfl⟩⟩ := ZFSet.mem_sep.mp hv
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hxy hEq).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hxW hW').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨_, _, _, hp1, h1'⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, hp2, h2'⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases h1' with ⟨rfl, rfl⟩ | ⟨hx₁W, rfl⟩ | ⟨h1ne, h1notW, rfl⟩ <;>
      rcases h2' with ⟨rfl, h0⟩ | ⟨hx₂W, hS⟩ | ⟨h2ne, h2notW, hEq⟩
      · rfl
      · exact (ZFSet.notMem_empty x₂ (hS ▸ ZFSet.mem_insert x₂ x₂)).elim
      · exact (h2notW (hEq.symm ▸ zfNat_mem_omega 0)).elim
      · exact (ZFSet.notMem_empty x₁ (h0.symm ▸ ZFSet.mem_insert x₁ x₁)).elim
      · obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hx₁W; obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hx₂W
        exact congrArg zfNat (Nat.succ.inj (zfNat_injective hS))
      · obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hx₁W
        exact (h2notW (hEq.symm ▸ zfNat_mem_omega (n₁ + 1))).elim
      · exact (h1notW (h0 ▸ zfNat_mem_omega 0)).elim
      · obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hx₂W
        exact (h1notW (hS ▸ zfNat_mem_omega (n₂ + 1))).elim
      · exact hEq

end TopologyByExample.Forcing
