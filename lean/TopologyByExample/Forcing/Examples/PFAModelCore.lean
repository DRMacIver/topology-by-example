/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.KappaCCPreservation
public import TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import TopologyByExample.Forcing.Examples.OCADefs

/-!
# Laver-Guided Countable-Support Iteration and Ultrapower Reflection for `PFA`

Extracted from `PFAModel` Sections 3–5 to compile in parallel with `PFAModelOCA` and `OCAModel`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula
/-! ## Section 3: Laver-Guided Countable-Support Iteration `pfaIterSpec` -/

section LaverCSIteration

/-! ### Part 3A: Closure Properties of `V_κ^M` for a Supercompact Cardinal `κ` -/

section VStageClosure

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem isOrdinal_succ {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    ZFSet.IsOrdinal (insert α α) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun u hu v hv => ZFSet.mem_insert_iff.mpr (Or.inr
    ((ZFSet.mem_insert_iff.mp hu).elim (fun h => h ▸ hv)
      (fun h => hα.isTransitive.mem_trans hv h))),
    fun u hu => (ZFSet.mem_insert_iff.mp hu).elim (fun h => h ▸ hα) (fun h => hα.mem h)⟩

/-- For an infinite cardinal `κ` in `M`, `κ.rank` is closed under `+ 1`. -/
private theorem rank_add_one_lt_of_isCardinalIn {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ) {r : Ordinal.{u}}
    (hr : r < κ.rank) : r + 1 < κ.rank := by
  have hLim : IsLimitOrdinal κ := by
    refine ⟨hκCard.1, fun h => ZFSet.notMem_empty _ (h ▸ hWκ), fun α hα => ?_⟩
    have hαM := TransitiveModel.trans hκM hα
    have hαOrd := hκCard.1.mem hα
    have hSuccOrd : ZFSet.IsOrdinal (insert α α) := isOrdinal_succ hαOrd
    rcases ZFSet.IsOrdinal.mem_trichotomous hSuccOrd hκCard.1 with hlt | hEq | hgt
    · exact hlt
    · exfalso
      have hαInf : ¬ IsFiniteIn M α := by
        intro ⟨n, hBij⟩
        have hSuccFin : IsFiniteIn M (insert α α) :=
          isFiniteIn_insert hαM hαM ⟨n, hBij⟩
        obtain ⟨m, f, hfM, hfBij⟩ := hSuccFin
        have hmκ : zfNat.{u} m ∈ κ :=
          hκCard.1.isTransitive.mem_trans (zfNat_mem_omega m) hWκ
        obtain ⟨g, hgM, hgInj, _⟩ := hasBijectionIn_symm (TransitiveModel.trans hκM hmκ)
          (TransitiveModel.insert_mem hαM hαM) ⟨f, hfM, hfBij⟩
        have hInj : HasInjectionIn M κ (zfNat.{u} m) := by rw [← hEq]; exact ⟨g, hgM, hgInj⟩
        exact hκCard.2 (zfNat m) hmκ hInj
      -- Since `α` is an infinite ordinal, `insert α α` injects into `α`!
      have hWα : ZFSet.omega.{u} ⊆ α := by
        rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hαOrd with hlt | hEqW | hgt
        · exact fun z hz => hαOrd.isTransitive.mem_trans hz hlt
        · exact hEqW ▸ fun _ h => h
        · exfalso
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hgt
          exact hαInf ⟨n, hasBijectionIn_refl hαM⟩
      let g := ZFSet.sep (fun pr =>
          pr = ZFSet.pair α ∅ ∨
          (∃ n ∈ ZFSet.omega.{u}, pr = ZFSet.pair n (insert n n)) ∨
          (∃ β ∈ α, β ∉ ZFSet.omega.{u} ∧ pr = ZFSet.pair β β))
        (ZFSet.prod (insert α α) α)
      have hgM : g ∈ M := by
        have hSuccM := TransitiveModel.insert_mem hαM hαM
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ρ 0 = ZFSet.pair (ρ 1) (ρ 2) ∨
            (∃ n ∈ ρ 3, ∃ s ∈ ρ 3, (∀ z ∈ s, z = n ∨ z ∈ n) ∧ n ∈ s ∧ n ⊆ s ∧
              ρ 0 = ZFSet.pair n s) ∨
            (∃ β ∈ ρ 1, β ∉ ρ 3 ∧ ρ 0 = ZFSet.pair β β)) :=
          (PureDelta0.isPair 1 2 0).or ((PureDelta0.bex 3 (PureDelta0.bex 4
            ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
              ((PureDelta0.mem 1 0).and ((PureDelta0.subset 1 0).and
                (PureDelta0.isPair 1 0 2)))))).or
            (PureDelta0.bex 1 ((PureDelta0.mem 0 4).not.and (PureDelta0.isPair 0 0 1))))
        have hD := hRaw.toDefinable1 (M := M) [α, ∅, ZFSet.omega.{u}] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hαM
          · exact TransitiveModel.empty_mem M
          · exact TransitiveModel.omega_mem)
        refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
          (TransitiveModel.prod_mem hSuccM hαM)
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine or_congr_right (or_congr_left (exists_congr fun n => and_congr_right fun hn => ?_))
        constructor
        · rintro ⟨s, _, h1, h2, h3, hEq⟩
          have hs : s = insert n n := by
            ext z; rw [ZFSet.mem_insert_iff]
            exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (fun h => h3 h)⟩
          exact hs ▸ hEq
        · intro hEq
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
          have hsW : insert (zfNat.{u} m) (zfNat.{u} m) ∈ ZFSet.omega.{u} :=
            zfNat_mem_omega (m + 1)
          exact ⟨insert (zfNat m) (zfNat m), hsW, fun z hz => ZFSet.mem_insert_iff.mp hz,
            ZFSet.mem_insert_iff.mpr (Or.inl rfl), fun z hz => ZFSet.mem_insert_iff.mpr (Or.inr hz),
            hEq⟩
      have hInj : HasInjectionIn M (insert α α) α := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hx with hxa | hxα
          · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨hx, hWα ZFSet.omega_zero⟩, Or.inl (hxa ▸ rfl)⟩, fun y hy => ?_⟩
            rcases (ZFSet.mem_sep.mp hy).2 with hp | ⟨n, hn, hp⟩ | ⟨β, hβα, _, hp⟩
            · exact (ZFSet.pair_inj.mp hp).2
            · have hE := (ZFSet.pair_inj.mp hp).1
              exact (ZFSet.mem_irrefl α ((hxa.symm.trans hE) ▸ hWα hn)).elim
            · have hE := (ZFSet.pair_inj.mp hp).1
              exact (ZFSet.mem_irrefl α ((hxa.symm.trans hE) ▸ hβα)).elim
          · by_cases hxW : x ∈ ZFSet.omega.{u}
            · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hxW
              have hsW : insert (zfNat.{u} m) (zfNat.{u} m) ∈ ZFSet.omega.{u} :=
                zfNat_mem_omega (m + 1)
              refine ⟨insert (zfNat m) (zfNat m), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
                ⟨hx, hWα hsW⟩, Or.inr (Or.inl ⟨zfNat m, hxW, rfl⟩)⟩, fun y hy => ?_⟩
              rcases (ZFSet.mem_sep.mp hy).2 with hp | ⟨n, _, hp⟩ | ⟨β, _, hβW, hp⟩
              · exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hp).1 ▸ hxα)).elim
              · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
              · exact (hβW ((ZFSet.pair_inj.mp hp).1 ▸ hxW)).elim
            · refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxα⟩,
                Or.inr (Or.inr ⟨x, hxα, hxW, rfl⟩)⟩, fun y hy => ?_⟩
              rcases (ZFSet.mem_sep.mp hy).2 with hp | ⟨n, hn, hp⟩ | ⟨β, _, _, hp⟩
              · exact (ZFSet.mem_irrefl α ((ZFSet.pair_inj.mp hp).1 ▸ hxα)).elim
              · exact (hxW ((ZFSet.pair_inj.mp hp).1 ▸ hn)).elim
              · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · rcases (ZFSet.mem_sep.mp h1).2 with hp1 | ⟨n₁, hn₁, hp1⟩ | ⟨β₁, _, hβ₁W, hp1⟩ <;>
          rcases (ZFSet.mem_sep.mp h2).2 with hp2 | ⟨n₂, hn₂, hp2⟩ | ⟨β₂, _, hβ₂W, hp2⟩
          · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
          · have h0 := (ZFSet.pair_inj.mp hp1).2.symm.trans (ZFSet.pair_inj.mp hp2).2
            exact (ZFSet.notMem_empty n₂ (h0 ▸ ZFSet.mem_insert_iff.mpr (Or.inl rfl))).elim
          · have h0 := (ZFSet.pair_inj.mp hp1).2.symm.trans (ZFSet.pair_inj.mp hp2).2
            exact (hβ₂W (h0 ▸ ZFSet.omega_zero)).elim
          · have h0 := (ZFSet.pair_inj.mp hp2).2.symm.trans (ZFSet.pair_inj.mp hp1).2
            exact (ZFSet.notMem_empty n₁ (h0 ▸ ZFSet.mem_insert_iff.mpr (Or.inl rfl))).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, hSuccEq⟩ := ZFSet.pair_inj.mp hp2
            obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
            obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
            change zfNat (m₁ + 1) = zfNat (m₂ + 1) at hSuccEq
            exact congrArg zfNat (Nat.succ.inj (zfNat_injective hSuccEq))
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp2
            obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
            exact (hβ₂W (hEq ▸ zfNat_mem_omega (m₁ + 1))).elim
          · have h0 := (ZFSet.pair_inj.mp hp2).2.symm.trans (ZFSet.pair_inj.mp hp1).2
            exact (hβ₁W (h0 ▸ ZFSet.omega_zero)).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp2
            obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
            exact (hβ₁W (hEq.symm ▸ zfNat_mem_omega (m₂ + 1))).elim
          · exact (ZFSet.pair_inj.mp hp1).1.trans (((ZFSet.pair_inj.mp hp1).2.symm.trans
              (ZFSet.pair_inj.mp hp2).2).trans (ZFSet.pair_inj.mp hp2).1.symm)
      rw [hEq] at hInj
      exact hκCard.2 α hα hInj
    · rcases ZFSet.mem_insert_iff.mp hgt with hκEq | hκLt
      · exact (ZFSet.mem_irrefl κ (hκEq ▸ hα)).elim
      · exact (ZFSet.mem_irrefl κ (hκCard.1.isTransitive.mem_trans hκLt hα)).elim
  have hrκ : r.toZFSet ∈ κ := by
    rw [← hκCard.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
    exact ⟨r, hr, rfl⟩
  have hSuccMem : insert r.toZFSet r.toZFSet ∈ κ := hLim.2.2 _ hrκ
  have hSuccRk : r + 1 ≤ (insert r.toZFSet r.toZFSet).rank := by
    rw [Order.add_one_le_iff]
    calc r = r.toZFSet.rank := (Ordinal.rank_toZFSet r).symm
      _ < (insert r.toZFSet r.toZFSet).rank :=
        ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
  exact lt_of_le_of_lt hSuccRk (ZFSet.rank_lt_of_mem hSuccMem)

private theorem vStageIn_trans {κ x y : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hx : x ∈ vStageIn M κ) (hyx : y ∈ x) : y ∈ vStageIn M κ := by
  obtain ⟨hxM, hxRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hx
  exact (mem_vStageIn_iff hκM hκOrd).mpr
    ⟨TransitiveModel.trans hxM hyx, (ZFSet.rank_lt_of_mem hyx).trans hxRk⟩

private theorem empty_mem_vStageIn {κ : ZFSet.{u}} (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ)
    (hκOrd : ZFSet.IsOrdinal κ) : (∅ : ZFSet.{u}) ∈ vStageIn M κ :=
  (mem_vStageIn_iff hκM hκOrd).mpr ⟨TransitiveModel.empty_mem M,
    ZFSet.rank_lt_of_mem (hκOrd.isTransitive.mem_trans ZFSet.omega_zero hWκ)⟩

private theorem insert_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (ha : a ∈ vStageIn M κ) (hb : b ∈ vStageIn M κ) :
    insert a b ∈ vStageIn M κ := by
  obtain ⟨haM, haRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp ha
  obtain ⟨hbM, hbRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp hb
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨TransitiveModel.insert_mem haM hbM, ?_⟩
  have hLe : (insert a b).rank ≤ max (a.rank + 1) b.rank := by
    rw [ZFSet.rank_le_iff]; intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzb
    · exact lt_of_lt_of_le (Order.lt_succ _) (le_max_left _ _)
    · exact lt_of_lt_of_le (ZFSet.rank_lt_of_mem hzb) (le_max_right _ _)
  exact lt_of_le_of_lt hLe (max_lt (rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard haRk) hbRk)

private theorem singleton_mem_vStageIn {κ a : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ) (ha : a ∈ vStageIn M κ) :
    ({a} : ZFSet.{u}) ∈ vStageIn M κ :=
  insert_mem_vStageIn hκM hWκ hκCard ha (empty_mem_vStageIn hκM hWκ hκCard.1)

private theorem pair_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (ha : a ∈ vStageIn M κ) (hb : b ∈ vStageIn M κ) :
    ZFSet.pair a b ∈ vStageIn M κ := by
  have h1 := singleton_mem_vStageIn hκM hWκ hκCard ha
  have h2 := insert_mem_vStageIn hκM hWκ hκCard ha (singleton_mem_vStageIn hκM hWκ hκCard hb)
  have hEq : ZFSet.pair a b = insert {a} { {a, b} } := by ext z; simp only [ZFSet.pair,
      ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  rw [hEq]
  exact insert_mem_vStageIn hκM hWκ hκCard h1 (singleton_mem_vStageIn hκM hWκ hκCard h2)

private theorem powersetIn_mem_vStageIn {κ a : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ) (ha : a ∈ vStageIn M κ) :
    TransitiveModel.powersetIn M a ∈ vStageIn M κ := by
  obtain ⟨haM, haRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp ha
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨TransitiveModel.powersetIn_mem haM, ?_⟩
  have hLe : (TransitiveModel.powersetIn M a).rank ≤ a.rank + 1 := by
    rw [ZFSet.rank_le_iff]; intro z hz
    have hzSub := ((TransitiveModel.mem_powersetIn haM).mp hz).2
    have hzLe : z.rank ≤ a.rank := ZFSet.rank_le_iff.mpr fun w hw => ZFSet.rank_lt_of_mem (hzSub hw)
    exact lt_of_le_of_lt hzLe (Order.lt_succ _)
  exact lt_of_le_of_lt hLe (rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard haRk)

private theorem prod_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (ha : a ∈ vStageIn M κ) (hb : b ∈ vStageIn M κ) :
    ZFSet.prod a b ∈ vStageIn M κ := by
  obtain ⟨haM, haRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp ha
  obtain ⟨hbM, hbRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp hb
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨TransitiveModel.prod_mem haM hbM, ?_⟩
  let r := max a.rank b.rank
  have hr : r < κ.rank := max_lt haRk hbRk
  have hr3 : r + 1 + 1 + 1 < κ.rank :=
    rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard
      (rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard
        (rank_add_one_lt_of_isCardinalIn hκM hWκ hκCard hr))
  have hLe : (ZFSet.prod a b).rank ≤ r + 1 + 1 + 1 := by
    rw [ZFSet.rank_le_iff]; intro pr hpr
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hxR : x.rank < r := lt_of_lt_of_le (ZFSet.rank_lt_of_mem hx) (le_max_left _ _)
    have hyR : y.rank < r := lt_of_lt_of_le (ZFSet.rank_lt_of_mem hy) (le_max_right _ _)
    have hPairLe : (ZFSet.pair x y).rank ≤ r + 1 + 1 := by
      rw [ZFSet.rank_le_iff]; intro u hu
      rcases ZFSet.mem_pair.mp hu with rfl | rfl
      · have : ({x} : ZFSet.{u}).rank ≤ r := ZFSet.rank_le_iff.mpr fun w hw =>
          (ZFSet.mem_singleton.mp hw) ▸ hxR
        exact lt_of_le_of_lt this ((Order.lt_succ r).trans (Order.lt_succ _))
      · have : ({x, y} : ZFSet.{u}).rank ≤ r := ZFSet.rank_le_iff.mpr fun w hw =>
          (ZFSet.mem_pair.mp hw).elim (fun h => h ▸ hxR) (fun h => h ▸ hyR)
        exact lt_of_le_of_lt this ((Order.lt_succ r).trans (Order.lt_succ _))
    exact lt_of_le_of_lt hPairLe (Order.lt_succ _)
  exact lt_of_le_of_lt hLe hr3

private theorem tc_mem_vStageIn {κ a : ZFSet.{u}} (hκM : κ ∈ M)
    (hκOrd : ZFSet.IsOrdinal κ) (ha : a ∈ vStageIn M κ) :
    tc a ∈ vStageIn M κ := by
  obtain ⟨haM, haRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp ha
  refine (mem_vStageIn_iff hκM hκOrd).mpr ⟨tc_mem haM, ?_⟩
  have hLe : (tc a).rank ≤ a.rank := ZFSet.rank_le_iff.mpr fun z hz => rank_lt_of_mem_tc hz
  exact lt_of_le_of_lt hLe haRk

private theorem subset_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hκCard : IsCardinalIn M κ)
    (haM : a ∈ M) (hab : a ⊆ b) (hb : b ∈ vStageIn M κ) :
    a ∈ vStageIn M κ := by
  obtain ⟨_, hbRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp hb
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨haM, ?_⟩
  have hLe : a.rank ≤ b.rank := ZFSet.rank_le_iff.mpr fun z hz => ZFSet.rank_lt_of_mem (hab hz)
  exact lt_of_le_of_lt hLe hbRk

private theorem niceNamePool_mem_vStageIn {κ P A : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hPV : P ∈ vStageIn M κ) (hAV : A ∈ vStageIn M κ) :
    niceNamePool M P A ∈ vStageIn M κ := by
  have hPM := ((mem_vStageIn_iff hκM hκCard.1).mp hPV).1
  have hAM := ((mem_vStageIn_iff hκM hκCard.1).mp hAV).1
  have hTcV : tc {A} ∈ vStageIn M κ :=
    tc_mem_vStageIn hκM hκCard.1 (singleton_mem_vStageIn hκM hWκ hκCard hAV)
  have hPowV := powersetIn_mem_vStageIn hκM hWκ hκCard (prod_mem_vStageIn hκM hWκ hκCard hTcV hPV)
  exact subset_mem_vStageIn hκM hκCard (niceNamePool_mem hPM hAM) ZFSet.sep_subset hPowV

/-- If `κ` is regular uncountable in `M`, then any small subset `y ∈ M` of `V_κ^M` (`|y|^M < κ`)
is an element of `V_κ^M`. -/
private theorem mem_vStageIn_of_subset_and_small {κ y : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκReg : IsRegularCardinalIn M κ)
    (hyM : y ∈ M) (hySub : y ⊆ vStageIn M κ)
    (hySmall : ∃ μ ∈ κ, HasInjectionIn M y μ) :
    y ∈ vStageIn M κ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- Map each `z ∈ y` to the least `α ∈ κ` with `z ∈ vStageIn M (insert α α)`.
  let G := ZFSet.sep (fun pr => ∃ z ∈ y, ∃ α ∈ κ, pr = ZFSet.pair z α ∧
      z ∈ vStageIn M (insert α α) ∧ ∀ β ∈ α, z ∉ vStageIn M (insert β β)) (ZFSet.prod y κ)
  have hVGrM : wfRecGraph (vStageStep M) κ ∈ M :=
    wfRecGraph_mem (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep hκM
  have hGM : G ∈ M := by
    -- By `mem_vStageIn_iff`, `z ∈ vStageIn M (insert α α) ↔ z ⊆ vStageIn M α`.
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair z α ∧
          (∃ v ∈ ρ 3, ZFSet.pair α v ∈ ρ 4 ∧ z ⊆ v) ∧
          ∀ β ∈ α, ¬ ∃ v ∈ ρ 3, ZFSet.pair β v ∈ ρ 4 ∧ z ⊆ v) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.subset 2 0))).and
          (PureDelta0.ball 0 (PureDelta0.bex 6
            ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.subset 3 0))).not))))
    have hD := hRaw.toDefinable1 (M := M) [y, κ, ran (wfRecGraph (vStageStep M) κ),
        wfRecGraph (vStageStep M) κ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hyM
      · exact hκM
      · exact ran_mem hVGrM
      · exact hVGrM)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
      (TransitiveModel.prod_mem hyM hκM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun z => and_congr_right fun hzy =>
      exists_congr fun α => and_congr_right fun hακ => and_congr_right fun _ => ?_
    have hSubIff : ∀ γ ∈ κ,
        (∃ v ∈ ran (wfRecGraph (vStageStep M) κ),
          ZFSet.pair γ v ∈ wfRecGraph (vStageStep M) κ ∧ z ⊆ v) ↔
        z ∈ vStageIn M (insert γ γ) := fun γ hγκ => by
      have hγM := hTrans hκM hγκ
      have hγOrd := hκReg.1.1.mem hγκ
      have hSuccOrd : ZFSet.IsOrdinal (insert γ γ) := isOrdinal_succ hγOrd
      have hSuccM := TransitiveModel.insert_mem hγM hγM
      have hSuccRk : (insert γ γ).rank = γ.rank + 1 := by
        apply le_antisymm
        · rw [ZFSet.rank_le_iff]; intro u hu
          rcases ZFSet.mem_insert_iff.mp hu with rfl | huγ
          · exact Order.lt_succ _
          · exact (ZFSet.rank_lt_of_mem huγ).trans (Order.lt_succ _)
        · rw [Order.add_one_le_iff]
          exact ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
      rw [mem_vStageIn_iff hSuccM hSuccOrd, hSuccRk]
      constructor
      · rintro ⟨v, _, hγv, hzv⟩
        obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hγv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        refine ⟨hTrans hyM hzy, Order.lt_succ_iff.mpr (ZFSet.rank_le_iff.mpr fun w hw => ?_)⟩
        exact ((mem_vStageIn_iff hγM hγOrd).mp (hzv hw)).2
      · rintro ⟨hzM, hzLt⟩
        have hGr : ZFSet.pair γ (vStageIn M γ) ∈ wfRecGraph (vStageStep M) κ :=
          mem_wfRecGraph.mpr ⟨γ, hγκ, rfl⟩
        refine ⟨vStageIn M γ, mem_ran.mpr ⟨γ, hGr⟩, hGr, fun w hw => ?_⟩
        exact (mem_vStageIn_iff hγM hγOrd).mpr ⟨hTrans hzM hw,
          lt_of_lt_of_le (ZFSet.rank_lt_of_mem hw) (Order.lt_succ_iff.mp hzLt)⟩
    exact and_congr (hSubIff α hακ) (forall_congr' fun β => imp_congr_right fun hβα =>
      not_congr (hSubIff β (hκReg.1.1.isTransitive.mem_trans hβα hακ)))
  have hGFunc : ZFSet.IsFunc y κ G := by
    refine ⟨ZFSet.sep_subset, fun z hzy => ?_⟩
    obtain ⟨hzM, hzRk⟩ := (mem_vStageIn_iff hκM hκReg.1.1).mp (hySub hzy)
    let α := z.rank.toZFSet
    have hακ : α ∈ κ := by
      rw [← hκReg.1.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨z.rank, hzRk, rfl⟩
    have hαOrd : ZFSet.IsOrdinal α := hκReg.1.1.mem hακ
    have hαM : α ∈ M := hTrans hκM hακ
    have hzIn : z ∈ vStageIn M (insert α α) := by
      refine (mem_vStageIn_iff (TransitiveModel.insert_mem hαM hαM) (isOrdinal_succ hαOrd)).mpr
        ⟨hzM, ?_⟩
      calc z.rank = α.rank := (Ordinal.rank_toZFSet z.rank).symm
        _ < (insert α α).rank := ZFSet.rank_lt_of_mem (ZFSet.mem_insert_iff.mpr (Or.inl rfl))
    have hMin : ∀ β ∈ α, z ∉ vStageIn M (insert β β) := by
      intro β hβα hzB
      have hβM := hTrans hαM hβα
      have hβOrd := hαOrd.mem hβα
      have hLt := ((mem_vStageIn_iff (TransitiveModel.insert_mem hβM hβM)
        (isOrdinal_succ hβOrd)).mp hzB).2
      have hSuccLe : (insert β β).rank ≤ α.rank := ZFSet.rank_le_iff.mpr fun u hu => by
        rcases ZFSet.mem_insert_iff.mp hu with rfl | huβ
        · exact ZFSet.rank_lt_of_mem hβα
        · exact ZFSet.rank_lt_of_mem (hαOrd.isTransitive.mem_trans huβ hβα)
      have := lt_of_lt_of_le hLt hSuccLe
      rw [Ordinal.rank_toZFSet] at this
      exact lt_irrefl _ this
    refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzy, hακ⟩, z, hzy, α, hακ, rfl,
      hzIn, hMin⟩, fun α' hα' => ?_⟩
    obtain ⟨_, _, _, _, hα'κ, hEq, hIn', hMin'⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hα'κ) hαOrd with hlt | hEq | hgt
    · exact (hMin α' hlt hIn').elim
    · exact hEq
    · exact (hMin' α hgt hzIn).elim
  have hRanSub : ran G ⊆ κ := fun α hα => by
    obtain ⟨z, hzα⟩ := mem_ran.mp hα; exact (ZFSet.pair_mem_prod.mp (hGFunc.1 hzα)).2
  have hRanSmall : ∃ μ ∈ κ, HasInjectionIn M (ran G) μ := by
    obtain ⟨μ, hμκ, hyμ⟩ := hySmall
    have hSurj : HasSurjectionIn M y (ran G) :=
      ⟨G, hGM, ⟨fun pr hpr => let ⟨z, hz, α, _, hEq⟩ := ZFSet.mem_prod.mp (hGFunc.1 hpr)
          hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hz, mem_ran.mpr ⟨z, hEq ▸ hpr⟩⟩, hGFunc.2⟩,
        fun α hα => let ⟨z, hzα⟩ := mem_ran.mp hα
          ⟨z, (ZFSet.pair_mem_prod.mp (hGFunc.1 hzα)).1, hzα⟩⟩
    exact ⟨μ, hμκ, hasInjectionIn_trans (ran_mem hGM) hyM (hTrans hκM hμκ)
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hGM) hyM hSurj) hyμ⟩
  obtain ⟨γ, hγκ, hγBd⟩ :=
    exists_bound_lt_of_regular hκM hκReg hWκ (ran_mem hGM) hRanSub hRanSmall
  have hγRk : γ.rank < κ.rank := ZFSet.rank_lt_of_mem hγκ
  refine (mem_vStageIn_iff hκM hκReg.1.1).mpr ⟨hyM, lt_of_le_of_lt
    (ZFSet.rank_le_iff.mpr fun z hzy => ?_)
    (rank_add_one_lt_of_isCardinalIn hκM hWκ hκReg.1 hγRk)⟩
  obtain ⟨α, hzα, _⟩ := hGFunc.2 z hzy
  have hαγ : α ∈ γ := hγBd α (mem_ran.mpr ⟨z, hzα⟩)
  obtain ⟨_, _, _, _, hακ, hEq, hzIn, _⟩ := ZFSet.mem_sep.mp hzα
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hαM := hTrans hκM hακ
  have hαOrd := hκReg.1.1.mem hακ
  have hzLt := ((mem_vStageIn_iff (TransitiveModel.insert_mem hαM hαM)
    (isOrdinal_succ hαOrd)).mp hzIn).2
  have hSuccLe : (insert α α).rank ≤ γ.rank := ZFSet.rank_le_iff.mpr fun u hu => by
    rcases ZFSet.mem_insert_iff.mp hu with rfl | huα
    · exact ZFSet.rank_lt_of_mem hαγ
    · exact ZFSet.rank_lt_of_mem ((hκReg.1.1.mem hγκ).isTransitive.mem_trans huα hαγ)
  exact lt_of_lt_of_le hzLt (hSuccLe.trans (le_of_lt (Order.lt_succ _)))

end VStageClosure

/-! ### Part 3B: Trivial Stage, Good Stage Formula, and `pfaIterSpec` -/

/-- Trivial 1-element forcing poset carrier name `{∅}` over any poset with `P.one = ∅`. -/
def trivQP : ZFSet.{u} := check (∅ : ZFSet.{u}) {∅}
/-- Trivial 1-element forcing poset order name `{(∅, ∅)}` over any poset with `P.one = ∅`. -/
def trivQle : ZFSet.{u} := check (∅ : ZFSet.{u}) {ZFSet.pair ∅ ∅}
/-- Trivial 1-element forcing poset top-element name `∅`. -/
def trivQone : ZFSet.{u} := ∅
/-- Ambient name pool `{∅}` for the trivial 1-element forcing poset. -/
def trivB : ZFSet.{u} := {∅}

theorem trivQP_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivQP ∈ M :=
  check_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))

theorem trivQle_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivQle ∈ M :=
  check_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)))

theorem trivB_mem {M : Set ZFSet.{u}} [TransitiveModel M] : trivB ∈ M :=
  TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)

theorem trivForcedPosetData (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅) :
    ∃ Q : ForcedPosetData M P,
      Q.B = trivB ∧ Q.qP = trivQP ∧ Q.qLe = trivQle ∧ Q.qOne = trivQone ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
        IsProperIn (M.extend P hG).carrier (Q.eval hG) := by
  have : TransitiveModel M.carrier := M.model
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := hOne ▸ P.one_mem_P
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let Q : ForcedPosetData M P := {
    B := trivB
    qP := trivQP
    qLe := trivQle
    qOne := trivQone
    B_mem := trivB_mem
    Q_P_mem := trivQP_mem
    Q_le_mem := trivQle_mem
    Q_one_mem := h0M
    B_names := fun τ hτ => (ZFSet.mem_singleton.mp hτ) ▸ isName_empty P.P
    Q_P_name := isName_check h0P {∅}
    Q_le_name := isName_check h0P {ZFSet.pair ∅ ∅}
    Q_one_name := isName_empty P.P
    Q_one_mem_B := ZFSet.mem_singleton.mpr rfl
    evalPoset := fun {G} hG => by
      let MG := (M.extend P hG).carrier
      have : TransitiveModel MG := (M.extend P hG).model
      have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
      have hVP : val G trivQP = {∅} := val_check h0G {∅}
      have hVLe : val G trivQle = {ZFSet.pair ∅ ∅} := val_check h0G {ZFSet.pair ∅ ∅}
      have hVOne : val G trivQone = ∅ := val_empty G
      have hRaw : IsRawForcingPoset ({∅} : ZFSet.{u}) {ZFSet.pair ∅ ∅} ∅ :=
        ⟨ZFSet.mem_singleton.mpr rfl,
         fun pr hpr => (ZFSet.mem_singleton.mp hpr) ▸
           ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩,
         fun p hp => (ZFSet.mem_singleton.mp hp) ▸ ZFSet.mem_singleton.mpr rfl,
         fun p hp _ _ r hr _ _ => by
           have h1 := ZFSet.mem_singleton.mp hp
           have h2 := ZFSet.mem_singleton.mp hr
           rw [h1, h2]; exact ZFSet.mem_singleton.mpr rfl,
         fun p hp => by
           have hp0 := ZFSet.mem_singleton.mp hp; subst hp0; exact ZFSet.mem_singleton.mpr rfl⟩
      refine ⟨mkForcingPosetOfRaw
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
        (TransitiveModel.singleton_mem
          (TransitiveModel.pair_mem (TransitiveModel.empty_mem MG) (TransitiveModel.empty_mem MG)))
        (TransitiveModel.empty_mem MG) hRaw, hVP.symm, hVLe.symm, hVOne.symm⟩
    B_full := fun r hrP σ hσM hσN hrMem => by
      refine ⟨∅, ZFSet.mem_singleton.mpr rfl,
        (forcesEq_iff_forall_generic M P hrP h0M hσM (isName_empty P.P) hσN).mpr
          fun G hG hrG => ?_⟩
      have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
      have hIn := (truth_mem hG hσM trivQP_mem hσN (isName_check h0P {∅})).mpr ⟨r, hrG, hrMem⟩
      unfold trivQP at hIn
      rw [val_check h0G {∅}, ZFSet.mem_singleton] at hIn
      rw [val_empty, hIn]
  }
  refine ⟨Q, rfl, rfl, rfl, rfl, fun G hG => ?_⟩
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
  refine isProperIn_of_hasCCC (Q.eval hG) fun A hAM hAAnti => ?_
  have hASub : A ⊆ {∅} := by
    have h1 := hAAnti.1
    rw [Q.eval_P hG] at h1
    change A ⊆ val G trivQP at h1
    unfold trivQP at h1
    rwa [val_check h0G {∅}] at h1
  exact isCountableIn_of_subset hAM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)) hASub
    (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
      (by have hEq : ({∅} : ZFSet.{u}) = insert ∅ ∅ := by ext z; simp only [ZFSet.mem_singleton,
          insert_empty_eq]
          rw [hEq]; exact isFiniteIn_insert (TransitiveModel.empty_mem MG)
            (TransitiveModel.empty_mem MG) isFiniteIn_empty))

/-- First-order formula expressing `IsGoodStageTriple`:
`(ρ iP, ρ iLe, ∅)` is a raw forcing poset, `ρ iQP, ρ iQle, ρ iQone` are `(ρ iP)`-names, and
`∅` forces `isProperPosetF (ρ iQP) (ρ iQle) (ρ iQone)` over `(ρ iP, ρ iLe)`. -/
def ZFFormula.isGoodStageTripleF (iP iLe iQP iQle iQone : ℕ) : ZFFormula :=
  .ex (.and (ZFFormula.isEmpty 0)
    (.and (isRawForcingPosetF (iP + 1) (iLe + 1) 0)
      (.and (isNameF (iP + 1) (iQP + 1))
        (.and (isNameF (iP + 1) (iQle + 1))
          (.and (isNameF (iP + 1) (iQone + 1))
            ((forcesF (isProperPosetF 0 1 2)).reindex
              (fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
                   | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0)))))))

/-- Semantic predicate for a valid proper stage-poset triple `(QP, Qle, Qone)` over `(P, le)`. -/
def IsGoodStageTriple (M : Set ZFSet.{u}) [TransitiveModel M]
    (P le QP Qle Qone : ZFSet.{u}) : Prop :=
  ∃ hPM : P ∈ M, ∃ hLeM : le ∈ M, ∃ hRaw : IsRawForcingPoset P le ∅,
    IsName P QP ∧ IsName P Qle ∧ IsName P Qone ∧
    Forces (mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw)
      (ZFFormula.isProperPosetF 0 1 2) ∅
      (envCons QP (envCons Qle (envCons Qone (fun _ => ∅))))

theorem realize_isGoodStageTripleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {iP iLe iQP iQle iQone : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M)
    (hQPM : ρ iQP ∈ M) (hQleM : ρ iQle ∈ M) (hQoneM : ρ iQone ∈ M) :
    Realize M (ZFFormula.isGoodStageTripleF iP iLe iQP iQle iQone) ρ ↔
      IsGoodStageTriple M (ρ iP) (ρ iLe) (ρ iQP) (ρ iQle) (ρ iQone) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isGoodStageTripleF IsGoodStageTriple
  rw [realize_ex]
  constructor
  · rintro ⟨z, hzM, hR⟩
    simp only [realize_and] at hR
    obtain ⟨hz0, hRawR, hN1, hN2, hN3, hFR⟩ := hR
    have hzEq : z = ∅ := (realize_isEmpty hT (i := 0) (ρ := envCons z ρ) hzM).mp hz0
    subst hzEq
    have hRaw : IsRawForcingPoset (ρ iP) (ρ iLe) ∅ :=
      (realize_isRawForcingPosetF (by simpa using hPM) (by simpa using hLeM) hzM).mp hRawR
    have h1 : IsName (ρ iP) (ρ iQP) :=
      (realize_isNameF (by simpa only using hPM) (by simpa only using hQPM)).mp hN1
    have h2 : IsName (ρ iP) (ρ iQle) :=
      (realize_isNameF (by simpa only using hPM) (by simpa only using hQleM)).mp hN2
    have h3 : IsName (ρ iP) (ρ iQone) :=
      (realize_isNameF (by simpa only using hPM) (by simpa only using hQoneM)).mp hN3
    rw [realize_reindex] at hFR
    have hEnv : (envCons ∅ ρ ∘
        fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
            | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0) =
        envCons (ρ iP) (envCons (ρ iLe) (envCons ∅
          (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | n <;> rfl
    rw [hEnv] at hFR
    let poset := mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw
    have hF : Forces poset (ZFFormula.isProperPosetF 0 1 2) ∅
        (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))) :=
      (realize_forcesF poset (ZFFormula.isProperPosetF 0 1 2) (fun i => by
        rcases i with _ | _ | _ | i <;>
          [exact hQPM; exact hQleM; exact hQoneM; exact TransitiveModel.empty_mem M])).mp hFR
    exact ⟨hPM, hLeM, hRaw, h1, h2, h3, hF⟩
  · rintro ⟨_, _, hRaw, h1, h2, h3, hF⟩
    refine ⟨∅, TransitiveModel.empty_mem M, ?_⟩
    simp only [realize_and]
    refine ⟨(realize_isEmpty hT (i := 0) (ρ := envCons ∅ ρ) (TransitiveModel.empty_mem M)).mpr rfl,
      (realize_isRawForcingPosetF (by simpa using hPM) (by simpa using hLeM)
        (TransitiveModel.empty_mem M)).mpr hRaw,
      (realize_isNameF (by simpa using hPM) (by simpa using hQPM)).mpr h1,
      (realize_isNameF (by simpa using hPM) (by simpa using hQleM)).mpr h2,
      (realize_isNameF (by simpa using hPM) (by simpa using hQoneM)).mpr h3, ?_⟩
    rw [realize_reindex]
    have hEnv : (envCons ∅ ρ ∘
        fun | 0 => iP + 1 | 1 => iLe + 1 | 2 => 0
            | 3 => iQP + 1 | 4 => iQle + 1 | 5 => iQone + 1 | _ => 0) =
        envCons (ρ iP) (envCons (ρ iLe) (envCons ∅
          (envCons (ρ iQP) (envCons (ρ iQle) (envCons (ρ iQone) (fun _ => ∅)))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | n <;> rfl
    rw [hEnv]
    let poset := mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M) hRaw
    exact (realize_forcesF poset (ZFFormula.isProperPosetF 0 1 2) (fun i => by
      rcases i with _ | _ | _ | i <;>
        [exact hQPM; exact hQleM; exact hQoneM; exact TransitiveModel.empty_mem M])).mpr hF

/-- First-order formula expressing `ρ iB = insert (ρ iOne) (niceNamePool M (ρ iP) (ρ iA))`. -/
def ZFFormula.isNicePoolInsertF (iP iA iOne iB : ℕ) : ZFFormula :=
  .ex (.and (isTcSingletonF (iA + 1) 0)
    (.all ((ZFFormula.mem 0 (iB + 2)).iff
      (.or (.eq 0 (iOne + 2))
        (.and (isNameF (iP + 2) 0)
          (ball 0 (bex 2 (bex (iP + 4) (isPair 1 0 2)))))))))

theorem realize_isNicePoolInsertF {M : Set ZFSet.{u}} [TransitiveModel M]
    {iP iA iOne iB : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hAM : ρ iA ∈ M) (hOneM : ρ iOne ∈ M) (hBM : ρ iB ∈ M) :
    Realize M (ZFFormula.isNicePoolInsertF iP iA iOne iB) ρ ↔
      ρ iB = insert (ρ iOne) (niceNamePool M (ρ iP) (ρ iA)) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isNicePoolInsertF
  rw [realize_ex]
  constructor
  · rintro ⟨T, hTM, hR⟩
    rw [realize_and, realize_isTcSingletonF (by simpa using hAM) hTM, realize_all] at hR
    obtain ⟨hTEq, hAll⟩ := hR
    simp only [envCons_zero, envCons_succ] at hTEq
    subst hTEq
    ext τ
    rw [ZFSet.mem_insert_iff, mem_niceNamePool hPM hAM]
    constructor
    · intro hτB
      have hτM := hT hBM hτB
      have hTτ := hAll τ hτM; rw [realize_iff] at hTτ
      have hI := hTτ.mp hτB
      rw [realize_or, realize_eq, realize_and] at hI
      rcases hI with hEq | ⟨hN, hSub⟩
      · exact Or.inl hEq
      · refine Or.inr ⟨hτM, fun pr hpr => ?_,
          (realize_isNameF (by simpa only [envCons_succ] using hPM) hτM).mp hN⟩
        rw [realize_ball_of_transitive hT hτM] at hSub
        have hP := hSub pr hpr
        rw [realize_bex_of_transitive hT hTM] at hP
        obtain ⟨σ, hσT, hP2⟩ := hP
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hP2
        obtain ⟨p, hpP, hEq⟩ := hP2
        have hEq' : pr = ZFSet.pair σ p := (realize_isPair hT (by simpa using hT hτM hpr)).mp hEq
        exact hEq' ▸ ZFSet.pair_mem_prod.mpr ⟨hσT, hpP⟩
    · rintro (rfl | ⟨hτM, hτSub, hτN⟩)
      · have hT1 := hAll (ρ iOne) hOneM; rw [realize_iff] at hT1
        refine hT1.mpr ?_
        rw [realize_or, realize_eq]; exact Or.inl rfl
      · have hTτ := hAll τ hτM; rw [realize_iff] at hTτ
        refine hTτ.mpr ?_
        rw [realize_or, realize_and]
        refine Or.inr ⟨(realize_isNameF (by simpa only [envCons_succ] using hPM) hτM).mpr hτN, ?_⟩
        rw [realize_ball_of_transitive hT hτM]
        intro pr hpr
        obtain ⟨σ, hσT, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hτSub hpr)
        rw [realize_bex_of_transitive hT hTM]
        refine ⟨σ, hσT, ?_⟩
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
        exact ⟨p, hpP, (realize_isPair hT (by simpa using hT hτM hpr)).mpr rfl⟩
  · intro hEq
    have hTM : tc ({ρ iA} : ZFSet.{u}) ∈ M := tc_mem (TransitiveModel.singleton_mem hAM)
    refine ⟨tc ({ρ iA} : ZFSet.{u}), hTM, ?_⟩
    rw [realize_and, realize_isTcSingletonF (by simpa using hAM) hTM, realize_all]
    refine ⟨rfl, fun τ hτM => ?_⟩
    rw [realize_iff, realize_mem, realize_or, realize_eq, realize_and,
      realize_isNameF (by simpa using hPM) hτM, realize_ball_of_transitive hT hτM]
    simp only [envCons_zero, envCons_succ, hEq, ZFSet.mem_insert_iff, mem_niceNamePool hPM hAM]
    refine or_congr_right ⟨fun ⟨_, hSub, hN⟩ => ⟨hN, fun pr hpr => ?_⟩, fun ⟨hN, hSub⟩ =>
      ⟨hτM, fun pr hpr => ?_, hN⟩⟩
    · obtain ⟨σ, hσT, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hSub hpr)
      rw [realize_bex_of_transitive hT hTM]
      refine ⟨σ, hσT, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
      exact ⟨p, hpP, (realize_isPair hT (by simpa using hT hτM hpr)).mpr rfl⟩
    · have hP := hSub pr hpr
      rw [realize_bex_of_transitive hT hTM] at hP
      obtain ⟨σ, hσT, hP2⟩ := hP
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hP2
      obtain ⟨p, hpP, hPair⟩ := hP2
      have hPairEq : pr = ZFSet.pair σ p :=
        (realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hT hτM hpr)).mp hPair
      exact hPairEq ▸ ZFSet.pair_mem_prod.mpr ⟨hσT, hpP⟩

/-- Stage-`β` goodness predicate for the Laver-guided iteration with function `f`:
`f` is a function and `f(β)` is a triple `((QP, Qle), Qone)` of `P`-names forced by `∅` to be a
proper forcing poset over `(P, le)`. -/
def PFAStageGood (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : Prop :=
  IsFunction f ∧ ∃ QP Qle Qone : ZFSet.{u},
    ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f ∧
    IsGoodStageTriple M P le QP Qle Qone

/-- First-order formula expressing `PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)` AND extracting
the unique `(QP, Qle, Qone)` when it holds. -/
def ZFFormula.isPfaStageTripleF (if_ iβ iP iLe iQP iQle iQone : ℕ) : ZFFormula :=
  .and (isFunctionF if_)
    (.and (isGoodStageTripleF iP iLe iQP iQle iQone)
      (.ex (.and (isPair (iQP + 1) (iQle + 1) 0)
        (.ex (.and (isPair 1 (iQone + 2) 0) (pairMemF (iβ + 2) 0 (if_ + 2)))))))

theorem realize_isPfaStageTripleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQP iQle iQone : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M)
    (hQPM : ρ iQP ∈ M) (hQleM : ρ iQle ∈ M) (hQoneM : ρ iQone ∈ M) :
    Realize M (ZFFormula.isPfaStageTripleF if_ iβ iP iLe iQP iQle iQone) ρ ↔
      IsFunction (ρ if_) ∧
      ZFSet.pair (ρ iβ) (ZFSet.pair (ZFSet.pair (ρ iQP) (ρ iQle)) (ρ iQone)) ∈ ρ if_ ∧
      IsGoodStageTriple M (ρ iP) (ρ iLe) (ρ iQP) (ρ iQle) (ρ iQone) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isPfaStageTripleF
  rw [realize_and, realize_isFunctionF hfM, realize_and,
    realize_isGoodStageTripleF hPM hLeM hQPM hQleM hQoneM, realize_ex]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨hG, w, hwM, hW, t, htM, hT', hIn⟩
    have hwEq : w = ZFSet.pair (ρ iQP) (ρ iQle) := (realize_isPair hT hwM).mp hW
    have htEq : t = ZFSet.pair w (ρ iQone) := (realize_isPair hT htM).mp hT'
    rw [realize_pairMemF (by simpa only [envCons_succ] using hfM)] at hIn
    simp only [envCons_zero, envCons_succ, htEq, hwEq] at hIn
    exact ⟨hIn, hG⟩
  · rintro ⟨hIn, hG⟩
    have hwM : ZFSet.pair (ρ iQP) (ρ iQle) ∈ M := TransitiveModel.pair_mem hQPM hQleM
    have htM : ZFSet.pair (ZFSet.pair (ρ iQP) (ρ iQle)) (ρ iQone) ∈ M :=
      TransitiveModel.pair_mem hwM hQoneM
    refine ⟨hG, _, hwM, (realize_isPair hT hwM).mpr rfl, _, htM, (realize_isPair hT htM).mpr rfl,
      (realize_pairMemF (by simpa only [envCons_succ] using hfM)).mpr hIn⟩

/-- Forced poset carrier name at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in if h : PFAStageGood M f β P le then h.2.choose else trivQP

/-- Forced poset order name at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in if h : PFAStageGood M f β P le then h.2.choose_spec.choose else trivQle

/-- Forced poset top-element name at stage `β` of `pfaIterSpec M κ f`. -/
def pfaStageQone (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : PFAStageGood M f β P le then h.2.choose_spec.choose_spec.choose else trivQone

/-- Ambient name pool at stage `β` of the Laver-guided CS iteration `pfaIterSpec M κ f`. -/
def pfaStageB (M : Set ZFSet.{u}) [TransitiveModel M] (f β P le : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if _ : PFAStageGood M f β P le then
    insert (pfaStageQone M f β P le) (niceNamePool M P (pfaStageQP M f β P le))
  else trivB

theorem pfaStageGood_eq {M : Set ZFSet.{u}} [TransitiveModel M]
    {f β P le QP Qle Qone : ZFSet.{u}}
    (hfFn : IsFunction f)
    (hMem : ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f)
    (hGood : IsGoodStageTriple M P le QP Qle Qone) :
    pfaStageQP M f β P le = QP ∧ pfaStageQle M f β P le = Qle ∧
    pfaStageQone M f β P le = Qone ∧
    pfaStageB M f β P le = insert Qone (niceNamePool M P QP) := by
  have hG : PFAStageGood M f β P le := ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
  have hSpec := hG.2.choose_spec.choose_spec.choose_spec
  have hTEq := hfFn.2 β _ _ hSpec.1 hMem
  obtain ⟨h12, h3⟩ := ZFSet.pair_inj.mp hTEq
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h12
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold pfaStageQP; simp only [hG, ↓reduceDIte]; exact h1
  · unfold pfaStageQle; simp only [hG, ↓reduceDIte]; exact h2
  · unfold pfaStageQone; simp only [hG, ↓reduceDIte]; exact h3
  · unfold pfaStageB pfaStageQP pfaStageQone; simp only [hG, ↓reduceDIte]
    exact congrArg₂ insert h3 (congrArg (niceNamePool M P) h1)

theorem pfaStageNotGood_eq {M : Set ZFSet.{u}} [TransitiveModel M] {f β P le : ZFSet.{u}}
    (hNot : ¬ PFAStageGood M f β P le) :
    pfaStageQP M f β P le = trivQP ∧ pfaStageQle M f β P le = trivQle ∧
    pfaStageQone M f β P le = trivQone ∧ pfaStageB M f β P le = trivB := by
  unfold pfaStageQP pfaStageQle pfaStageQone pfaStageB
  simp only [hNot, ↓reduceDIte, and_self]

private theorem triple_components_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {f β QP Qle Qone : ZFSet.{u}} (hfM : f ∈ M)
    (hMem : ZFSet.pair β (ZFSet.pair (ZFSet.pair QP Qle) Qone) ∈ f) :
    QP ∈ M ∧ Qle ∈ M ∧ Qone ∈ M := by
  have htM := oca_snd_mem_of_pair_mem (TransitiveModel.trans hfM hMem)
  have hwM := oca_fst_mem_of_pair_mem htM
  exact ⟨oca_fst_mem_of_pair_mem hwM, oca_snd_mem_of_pair_mem hwM, oca_snd_mem_of_pair_mem htM⟩

theorem pfaStageB_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageB M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivB
  let φ : ZFFormula :=
    .or (.ex (.ex (.ex (.and (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)
          (ZFFormula.isNicePoolInsertF 5 2 0 9)))))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivB_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivB := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
    constructor
    · intro hEq
      refine ⟨QP, h1, Qle, h2, Qone, h3, ?_⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3,
        realize_isNicePoolInsertF (by simpa [h2I] using hρ 1) h1 h3 (by simpa [h6I] using hρ 3)]
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I]
      exact ⟨⟨hfFn, hMem, hGood⟩, hEq⟩
    · rintro ⟨QP', h1', Qle', h2', Qone', h3', hR⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1' h2' h3',
        realize_isNicePoolInsertF (by simpa only [envCons_succ, h2I] using hρ 1) h1' h3'
          (by simpa only [envCons_succ, h6I] using hρ 3)] at hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR
      have hTEq := hfFn.2 (ρ 0) _ _ hR.1.2.1 hMem
      obtain ⟨h12, hEq3⟩ := ZFSet.pair_inj.mp hTEq
      obtain ⟨hEq1, _⟩ := ZFSet.pair_inj.mp h12
      rw [hR.2, hEq1, hEq3]
  · rw [(pfaStageNotGood_eq hG).2.2.2]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨QP', h1', Qle', h2', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        rw [realize_and, realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1' h2' h3'] at hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR
        exact ⟨hR.1.1, QP', Qle', Qone', hR.1.2.1, hR.1.2.2⟩
      · exact hEq

theorem pfaStageQP_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageQP M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivQP
  let φ : ZFFormula :=
    .or (.ex (.ex (ZFFormula.isPfaStageTripleF 3 2 4 6 8 1 0)))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivQP_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivQP := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).1]
    constructor
    · intro hEq
      refine ⟨Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          (by simpa only [envCons_succ, h6I] using hρ 3) h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I, hEq]
      exact ⟨hfFn, hMem, hGood⟩
    · rintro ⟨Qle', h2', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        (by simpa only [envCons_succ, h6I] using hρ 3) h2' h3').mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
      have hTEq := hfFn.2 (ρ 0) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).1
  · rw [(pfaStageNotGood_eq hG).1]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨Qle', h2', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          (by simpa only [envCons_succ, h6I] using hρ 3) h2' h3').mp hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
        exact ⟨hR'.1, ρ 3, Qle', Qone', hR'.2.1, hR'.2.2⟩
      · exact hEq

theorem pfaStageQle_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {f : ZFSet.{u}} (hfM : f ∈ M) :
    DefinablePred M (fun ρ => ρ 3 = pfaStageQle M f (ρ 0) (ρ 1) (ρ 2)) := by
  let params : ℕ → ZFSet.{u} := fun | 0 => f | _ => trivQle
  let φ : ZFFormula :=
    .or (.ex (.ex (ZFFormula.isPfaStageTripleF 3 2 4 6 1 8 0)))
      (.and (.not (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0)))))
        (.eq 6 3))
  refine ⟨φ, params, fun i => by cases i <;> [exact hfM; exact trivQle_mem], fun ρ hρ => ?_⟩
  have hfI : interleave ρ params 1 = f := by
    change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl
  have hTI : interleave ρ params 3 = trivQle := by
    change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl
  have h0I : interleave ρ params 0 = ρ 0 := interleave_even ρ params 0
  have h2I : interleave ρ params 2 = ρ 1 := interleave_even ρ params 1
  have h4I : interleave ρ params 4 = ρ 2 := interleave_even ρ params 2
  have h6I : interleave ρ params 6 = ρ 3 := interleave_even ρ params 3
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF 4 3 5 7 2 1 0))))
        (interleave ρ params) ↔ PFAStageGood M f (ρ 0) (ρ 1) (ρ 2) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, hQPM, Qle, hQleM, Qone, hQoneM, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        hQPM hQleM hQoneM).mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I] at hR'
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      refine ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2) h1 h2 h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I]
      exact ⟨hfFn, hMem, hGood⟩
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, h6I, hTI]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M f (ρ 0) (ρ 1) (ρ 2)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
    constructor
    · intro hEq
      refine ⟨QP, h1, Qone, h3,
        (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          h1 (by simpa only [envCons_succ, h6I] using hρ 3) h3).mpr ?_⟩
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I, hEq]
      exact ⟨hfFn, hMem, hGood⟩
    · rintro ⟨QP', h1', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
        (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
        h1' (by simpa only [envCons_succ, h6I] using hρ 3) h3').mp hR
      simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
      have hTEq := hfFn.2 (ρ 0) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).2
  · rw [(pfaStageNotGood_eq hG).2.1]
    simp only [hG, not_false_eq_true, true_and]
    constructor
    · intro hEq; exact Or.inr hEq
    · rintro (⟨QP', h1', Qone', h3', hR⟩ | hEq)
      · exfalso; apply hG
        have hR' := (realize_isPfaStageTripleF (by simpa only [envCons_succ, hfI] using hfM)
          (by simpa [h2I] using hρ 1) (by simpa [h4I] using hρ 2)
          h1' (by simpa only [envCons_succ, h6I] using hρ 3) h3').mp hR
        simp only [envCons_zero, envCons_succ, hfI, h0I, h2I, h4I, h6I] at hR'
        exact ⟨hR'.1, QP', ρ 3, Qone', hR'.2.1, hR'.2.2⟩
      · exact hEq

theorem forcingPoset_ext {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} (hP : P.P = Q.P) (hLe : P.le = Q.le) (hOne : P.one = Q.one) :
    P = Q := by
  cases P; cases Q; simp only at hP hLe hOne; subst hP; subst hLe; subst hOne; rfl

/-- The Laver-guided countable-support iteration specification `pfaIterSpec M κ f : CSIterSpec M κ`,
defined uniformly for ANY `CTM` `M`, ordinal `κ ∈ M`, and parameter `f ∈ M`. -/
def pfaIterSpec (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    CSIterSpec M κ where
  κ_mem := hκM
  κ_ord := hκOrd
  stageB := pfaStageB M.carrier f
  stageQP := pfaStageQP M.carrier f
  stageQle := pfaStageQle M.carrier f
  stageQone := pfaStageQone M.carrier f
  stageB_mem := fun β P le _ hPM _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      obtain ⟨h1, _, h3⟩ := triple_components_mem hfM hMem
      rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
      exact TransitiveModel.insert_mem h3 (niceNamePool_mem hPM h1)
    · rw [(pfaStageNotGood_eq hG).2.2.2]; exact trivB_mem
  stageQP_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).1]
      exact (triple_components_mem hfM hMem).1
    · rw [(pfaStageNotGood_eq hG).1]; exact trivQP_mem
  stageQle_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
      exact (triple_components_mem hfM hMem).2.1
    · rw [(pfaStageNotGood_eq hG).2.1]; exact trivQle_mem
  stageQone_mem := fun β P le _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
      rw [(pfaStageGood_eq hfFn hMem hGood).2.2.1]
      exact (triple_components_mem hfM hMem).2.2
    · rw [(pfaStageNotGood_eq hG).2.2.1]; exact TransitiveModel.empty_mem M.carrier
  stageB_def := haveI : TransitiveModel M.carrier := M.model; pfaStageB_def hfM
  stageQP_def := haveI : TransitiveModel M.carrier := M.model; pfaStageQP_def hfM
  stageQle_def := haveI : TransitiveModel M.carrier := M.model; pfaStageQle_def hfM
  stage_forced := fun β _ P hOne => by
    have : TransitiveModel M.carrier := M.model
    by_cases hG : PFAStageGood M.carrier f β P.P P.le
    · obtain ⟨hfFn, QP, Qle, Qone, hMem, _, _, hRaw, hN1, hN2, hN3, hF⟩ := hG
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      have hEqs := pfaStageGood_eq hfFn hMem ⟨P.P_mem, P.le_mem, hRaw, hN1, hN2, hN3, hF⟩
      have hPEq : mkForcingPosetOfRaw P.P_mem P.le_mem (TransitiveModel.empty_mem M.carrier) hRaw =
          P := forcingPoset_ext rfl rfl hOne.symm
      have hF' : Forces P (ZFFormula.isProperPosetF 0 1 2) ∅
          (envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))) := hPEq ▸ hF
      let Q : ForcedPosetData M P := {
        B := insert Qone (niceNamePool M.carrier P.P QP)
        qP := QP
        qLe := Qle
        qOne := Qone
        B_mem := TransitiveModel.insert_mem h3 (niceNamePool_mem P.P_mem h1)
        Q_P_mem := h1
        Q_le_mem := h2
        Q_one_mem := h3
        B_names := fun τ hτ => (ZFSet.mem_insert_iff.mp hτ).elim (fun h => h ▸ hN3)
          (fun h => ((mem_niceNamePool P.P_mem h1).mp h).2.2)
        Q_P_name := hN1
        Q_le_name := hN2
        Q_one_name := hN3
        Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
        evalPoset := fun {G} hG' => by
          let MG := (M.extend P hG').carrier
          have : TransitiveModel MG := (M.extend P hG').model
          have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG'.one_mem
          let ρN := envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))
          have hReal : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρN) :=
            (truth_lemma hG' (ZFFormula.isProperPosetF 0 1 2)
              (fun i => by rcases i with _ | _ | _ | i <;>
                [exact h1; exact h2; exact h3; exact TransitiveModel.empty_mem M.carrier])
              (fun i => by rcases i with _ | _ | _ | i <;>
                [exact hN1; exact hN2; exact hN3; exact isName_empty P.P])).mpr ⟨∅, h0G, hF'⟩
          have hV1 : val G QP ∈ MG := ⟨QP, h1, hN1, rfl⟩
          have hV2 : val G Qle ∈ MG := ⟨Qle, h2, hN2, rfl⟩
          have hV3 : val G Qone ∈ MG := ⟨Qone, h3, hN3, rfl⟩
          obtain ⟨hRawQ, _⟩ := (realize_isProperPosetF (iP := 0) (ile := 1) (ione := 2)
            (ρ := val G ∘ ρN) hV1 hV2 hV3).mp hReal
          exact ⟨mkForcingPosetOfRaw hV1 hV2 hV3 hRawQ, rfl, rfl, rfl⟩
        B_full := fun r hrP σ hσM hσN hrMem => by
          obtain ⟨τ, hτP, hEq⟩ := niceNamePool_full M P h1 hN1 r hrP σ hσM hσN hrMem
          exact ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτP), hEq⟩
      }
      exact ⟨Q, hEqs.2.2.2.symm, hEqs.1.symm, hEqs.2.1.symm, hEqs.2.2.1.symm⟩
    · obtain ⟨Q, hB, hQP, hQle, hQone, _⟩ := trivForcedPosetData M P hOne
      have hEqs := pfaStageNotGood_eq hG
      exact ⟨Q, hB.trans hEqs.2.2.2.symm, hQP.trans hEqs.1.symm, hQle.trans hEqs.2.1.symm,
        hQone.trans hEqs.2.2.1.symm⟩

/-- The length-`κ` Laver-guided countable-support proper forcing poset `P_κ`. -/
def pfaIterPoset (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    ForcingPoset M.carrier :=
  csIterPoset M (pfaIterSpec M hκM hκOrd hfM) (ZFSet.mem_insert κ κ)

/-- Every stage iterand of `pfaIterSpec M κ f` is forced to be proper! -/
theorem pfaIterSpec_allProper (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    CSIterAllProper M (pfaIterSpec M hκM hκOrd hfM) := by
  have : TransitiveModel M.carrier := M.model
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro β hβ G hG
  let Pβ := csIterPoset M spec (ZFSet.mem_insert_of_mem κ hβ)
  let Q := csIterStageQ M spec hβ
  let MG := (M.extend Pβ hG).carrier
  have : TransitiveModel MG := (M.extend Pβ hG).model
  have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
  by_cases hGood : PFAStageGood M.carrier f β Pβ.P Pβ.le
  · obtain ⟨hfFn, QP, Qle, Qone, hMem, _, _, hRaw, hN1, hN2, hN3, hF⟩ := hGood
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    have hEqs := pfaStageGood_eq hfFn hMem ⟨Pβ.P_mem, Pβ.le_mem, hRaw, hN1, hN2, hN3, hF⟩
    have hPEq : mkForcingPosetOfRaw Pβ.P_mem Pβ.le_mem (TransitiveModel.empty_mem M.carrier) hRaw =
        Pβ := forcingPoset_ext rfl rfl rfl
    have hF' : Forces Pβ (ZFFormula.isProperPosetF 0 1 2) ∅
        (envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))) := hPEq ▸ hF
    let ρN := envCons QP (envCons Qle (envCons Qone (fun _ => ∅)))
    have hReal : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρN) :=
      (truth_lemma hG (ZFFormula.isProperPosetF 0 1 2)
        (fun i => by rcases i with _ | _ | _ | i <;>
          [exact h1; exact h2; exact h3; exact TransitiveModel.empty_mem M.carrier])
        (fun i => by rcases i with _ | _ | _ | i <;>
          [exact hN1; exact hN2; exact hN3; exact isName_empty Pβ.P])).mpr ⟨∅, h0G, hF'⟩
    have hV1 : val G QP ∈ MG := ⟨QP, h1, hN1, rfl⟩
    have hV2 : val G Qle ∈ MG := ⟨Qle, h2, hN2, rfl⟩
    have hV3 : val G Qone ∈ MG := ⟨Qone, h3, hN3, rfl⟩
    obtain ⟨hRawQ, hPropQ⟩ := (realize_isProperPosetF (iP := 0) (ile := 1) (ione := 2)
      (ρ := val G ∘ ρN) hV1 hV2 hV3).mp hReal
    have hQEq : Q.eval hG = mkForcingPosetOfRaw hV1 hV2 hV3 hRawQ := by
      have hP : (Q.eval hG).P = val G QP := by
        rw [Q.eval_P hG, csIterStageQ_QP]; exact congrArg (val G) hEqs.1
      have hL : (Q.eval hG).le = val G Qle := by
        rw [Q.eval_le hG, csIterStageQ_Qle]; exact congrArg (val G) hEqs.2.1
      have hO : (Q.eval hG).one = val G Qone := by
        rw [Q.eval_one hG, csIterStageQ_Qone]; exact congrArg (val G) hEqs.2.2.1
      exact forcingPoset_ext hP hL hO
    rwa [hQEq]
  · have hEqs := pfaStageNotGood_eq hGood
    refine isProperIn_of_hasCCC (Q.eval hG) fun A hAM hAAnti => ?_
    have hASub : A ⊆ {∅} := by
      have h1 := hAAnti.1
      rw [Q.eval_P hG, csIterStageQ_QP] at h1
      have h2 : A ⊆ val G trivQP := (congrArg (val G) hEqs.1) ▸ h1
      unfold trivQP at h2
      rwa [val_check h0G {∅}] at h2
    exact isCountableIn_of_subset hAM
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)) hASub
      (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG))
        (by have hEq : ({∅} : ZFSet.{u}) = insert ∅ ∅ := by ext z; simp only [ZFSet.mem_singleton,
            insert_empty_eq]
            rw [hEq]; exact isFiniteIn_insert (TransitiveModel.empty_mem MG)
              (TransitiveModel.empty_mem MG) isFiniteIn_empty))

/-- The length-`κ` Laver-guided CS iteration `pfaIterPoset` is proper in `M`! -/
theorem pfaIterPoset_isProper (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    IsProperIn M.carrier (pfaIterPoset M hκM hκOrd hfM) :=
  csIter_isProper (pfaIterSpec M hκM hκOrd hfM) (pfaIterSpec_allProper M hκM hκOrd hfM)

/-- Every generic extension by `pfaIterPoset` preserves `ω₁^M`! -/
theorem pfaIterPoset_preserves_aleph1 (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (pfaIterPoset M hκM hκOrd hfM) G) :
    aleph1In (M.extend (pfaIterPoset M hκM hκOrd hfM) hG).carrier = aleph1In M.carrier :=
  csIter_preserves_aleph1 (pfaIterSpec M hκM hκOrd hfM)
    (pfaIterSpec_allProper M hκM hκOrd hfM) hG

/-! ### Part 3C: `V_κ^M` Bounds and `κ`-cc for Supercompact `κ` -/

/-- When `κ` is supercompact in `M` and `f : κ → V_κ^M`, every proper initial stage
`(P_α, le_α)` (`α ∈ κ`) belongs to `V_κ^M`! -/
theorem pfaIter_stage_mem_vStageIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    ∀ α ∈ κ, csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∈ vStageIn M.carrier κ ∧
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∈ vStageIn M.carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκCard : IsCardinalIn M.carrier κ := hκReg.1
  have hκOrd : ZFSet.IsOrdinal κ := hκCard.1
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hακ
    have hαM : α ∈ M.carrier := hTrans hκM hακ
    have hαV : α ∈ vStageIn M.carrier κ :=
      (mem_vStageIn_iff hκM hκOrd).mpr ⟨hαM, ZFSet.rank_lt_of_mem hακ⟩
    -- First show `U_α := ⋃ { stageB β P_β le_β | β ∈ α } ∈ vStageIn M κ`.
    let gr := wfRecGraph (csIterStep M spec) α
    have hgrM : gr ∈ M.carrier :=
      wfRecGraph_mem (fun _ ha _ hr => csIterStep_mem spec ha hr) (definable3_csIterStep spec) hαM
    have hgrFn : IsFunction gr :=
      ⟨fun pr hpr => let ⟨β, _, hEq⟩ := mem_wfRecGraph.mp hpr; ⟨β, _, hEq⟩,
       fun x y₁ y₂ h1 h2 => by
         obtain ⟨_, _, hE1⟩ := mem_wfRecGraph.mp h1
         obtain ⟨_, _, hE2⟩ := mem_wfRecGraph.mp h2
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
         obtain ⟨hEqX, hEqY⟩ := ZFSet.pair_inj.mp hE2
         rw [hEqY, hEqX]⟩
    obtain ⟨U, hUM, hUSpec⟩ := exists_csIterStepU spec hαM hgrM
    -- Build `Fam := { stageB β P_β le_β | β ∈ α } ⊆ V_κ^M`, show `|Fam| ≤ |α| < κ`, hence
    -- `Fam ∈ V_κ^M`, hence `U = ⋃ Fam ∈ V_κ^M`!
    have hNe := TransitiveModel.nonempty (M := M.carrier)
    have hStageBAtDef : Definable2 M.carrier (fun β B =>
        ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
          ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ) :=
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        (((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hNe hgrM 3 0).toDefinable).and
          (spec.stageB_def.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 4)))))).of_iff
        fun ρ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          refine exists_congr fun Pβ => and_congr_right fun h1 =>
            exists_congr fun leβ => and_congr_right fun h2 => ?_
          exact ⟨fun ⟨pr, _, ⟨hEqPr, hIn⟩, hEq⟩ => ⟨hEqPr ▸ hIn, hEq⟩,
            fun ⟨hIn, hEq⟩ => ⟨ZFSet.pair Pβ leβ, TransitiveModel.pair_mem h1 h2, ⟨rfl, hIn⟩, hEq⟩⟩
    let Fam := ZFSet.sep (fun B => ∃ β ∈ α, ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
        ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ)
      (TransitiveModel.powersetIn M.carrier U)
    have hFamM : Fam ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hαM hStageBAtDef).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem hUM)
    have hBAtV : ∀ β ∈ α,
        spec.stageB β (csIterP M spec β) (csIterLe M spec β) ∈ vStageIn M.carrier κ := by
      intro β hβα
      have hβκ : β ∈ κ := hκOrd.isTransitive.mem_trans hβα hακ
      have hPV : csIterP M spec β ∈ vStageIn M.carrier κ := (ih β hβα hβκ).1
      by_cases hG : PFAStageGood M.carrier f β (csIterP M spec β) (csIterLe M spec β)
      · obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
        rw [show spec.stageB β _ _ = insert Qone (niceNamePool M.carrier (csIterP M spec β) QP)
          from (pfaStageGood_eq hfFn hMem hGood).2.2.2]
        have htV : ZFSet.pair (ZFSet.pair QP Qle) Qone ∈ vStageIn M.carrier κ :=
          (ZFSet.pair_mem_prod.mp (hfFunc.1 hMem)).2
        have hwV : ZFSet.pair QP Qle ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd htV (ZFSet.mem_pair.mpr (Or.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
        have hQPV : QP ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd hwV (ZFSet.mem_pair.mpr (Or.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
        have hQoneV : Qone ∈ vStageIn M.carrier κ :=
          vStageIn_trans hκM hκOrd (vStageIn_trans hκM hκOrd htV (ZFSet.mem_pair.mpr (Or.inr rfl)))
            (ZFSet.mem_pair.mpr (Or.inr rfl))
        exact insert_mem_vStageIn hκM hWκ hκCard hQoneV
          (niceNamePool_mem_vStageIn hκM hWκ hκCard hPV hQPV)
      · rw [show spec.stageB β _ _ = trivB from (pfaStageNotGood_eq hG).2.2.2]
        exact singleton_mem_vStageIn hκM hWκ hκCard (empty_mem_vStageIn hκM hWκ hκOrd)
    have hGrEq : ∀ β ∈ α, ∀ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr →
        Pβ = csIterP M spec β ∧ leβ = csIterLe M spec β := by
      intro β _ Pβ leβ hIn
      obtain ⟨_, _, hEq⟩ := mem_wfRecGraph.mp hIn
      obtain ⟨rfl, hPrEq⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.pair_inj.mp (hPrEq.trans (wfRec_csIterStep M spec β))
    have hFamSubV : Fam ⊆ vStageIn M.carrier κ := fun B hB => by
      obtain ⟨_, β, hβα, Pβ, _, leβ, _, hIn, rfl⟩ := ZFSet.mem_sep.mp hB
      obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ leβ hIn
      exact hBAtV β hβα
    have hFamSmall : ∃ μ ∈ κ, HasInjectionIn M.carrier Fam μ := by
      let g := ZFSet.sep (fun pr => ∃ β ∈ α, ∃ B ∈ Fam, pr = ZFSet.pair β B ∧
          ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
            ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ gr ∧ B = spec.stageB β Pβ leβ)
        (ZFSet.prod α Fam)
      have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hαM (DefinablePred.bex_const hTrans hFamM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hStageBAtDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hαM hFamM)
      have hSurj : HasSurjectionIn M.carrier α Fam := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun β hβα => ?_⟩, fun B hB => ?_⟩
        · have hβM := hTrans hαM hβα
          have hPβM := csIterP_mem spec hβM
          have hLeβM := csIterLe_mem spec hβM
          have hGrIn : ZFSet.pair β (ZFSet.pair (csIterP M spec β) (csIterLe M spec β)) ∈ gr :=
            (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβα, rfl, rfl⟩
          let Bβ := spec.stageB β (csIterP M spec β) (csIterLe M spec β)
          have hBβM : Bβ ∈ M.carrier := spec.stageB_mem β _ _ hβM hPβM hLeβM
          have hBβSubU : Bβ ⊆ U := fun x hx =>
            (hUSpec x).mpr ⟨hgrFn, β, hβα, _, _, hGrIn, hx⟩
          have hBβFam : Bβ ∈ Fam := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn hUM).mpr ⟨hBβM, hBβSubU⟩,
             β, hβα, _, hPβM, _, hLeβM, hGrIn, rfl⟩
          refine ⟨Bβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hBβFam⟩,
            β, hβα, Bβ, hBβFam, rfl, _, hPβM, _, hLeβM, hGrIn, rfl⟩, fun B' hB' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, Pβ', _, leβ', _, hIn', hEq'⟩ := ZFSet.mem_sep.mp hB'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ' leβ' hIn'
          exact hEq'
        · obtain ⟨_, β, hβα, Pβ, h1, leβ, h2, hIn, hEq⟩ := ZFSet.mem_sep.mp hB
          exact ⟨β, hβα, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hβα, hB⟩, β, hβα, B, hB, rfl, Pβ, h1, leβ, h2, hIn, hEq⟩⟩
      exact ⟨α, hακ, hasInjectionIn_of_hasSurjectionIn hFamM hαM hSurj⟩
    have hFamV : Fam ∈ vStageIn M.carrier κ :=
      mem_vStageIn_of_subset_and_small hκM hWκ hκReg hFamM hFamSubV hFamSmall
    have hUSubUnion : U ⊆ ZFSet.sUnion Fam := fun x hxU => by
      obtain ⟨_, β, hβα, Pβ, leβ, hIn, hxB⟩ := (hUSpec x).mp hxU
      obtain ⟨rfl, rfl⟩ := hGrEq β hβα Pβ leβ hIn
      have hβM := hTrans hαM hβα
      have hPβM := csIterP_mem spec hβM
      have hLeβM := csIterLe_mem spec hβM
      have hBSubU : spec.stageB β (csIterP M spec β) (csIterLe M spec β) ⊆ U := fun z hz =>
        (hUSpec z).mpr ⟨hgrFn, β, hβα, _, _, hIn, hz⟩
      exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hUM).mpr
          ⟨spec.stageB_mem β _ _ hβM hPβM hLeβM, hBSubU⟩,
         β, hβα, _, hPβM, _, hLeβM, hIn, rfl⟩, hxB⟩
    have hUV : U ∈ vStageIn M.carrier κ := by
      obtain ⟨_, hFamRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hFamV
      refine (mem_vStageIn_iff hκM hκOrd).mpr ⟨hUM, lt_of_le_of_lt
        (ZFSet.rank_le_iff.mpr fun x hxU => ?_) hFamRk⟩
      obtain ⟨B, hBFam, hxB⟩ := ZFSet.mem_sUnion.mp (hUSubUnion hxU)
      exact (ZFSet.rank_lt_of_mem hxB).trans (ZFSet.rank_lt_of_mem hBFam)
    have hPSub : csIterP M spec α ⊆ TransitiveModel.powersetIn M.carrier (ZFSet.prod α U) := by
      intro p hp
      obtain ⟨hpM, hpFn, hDomSub, _, hCoords⟩ := (mem_csIterP_raw spec hαM).mp hp
      refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hαM hUM)).mpr
        ⟨hpM, fun pr hpr => ?_⟩
      obtain ⟨β, τ, rfl⟩ := hpFn.1 pr hpr
      have hβd : β ∈ dom p := mem_dom.mpr ⟨τ, hpr⟩
      have hβα : β ∈ α := hDomSub hβd
      have hτEq : τ = apply p β := (apply_eq_of_mem hpFn hpr).symm
      have hτB := (hCoords β hβd).1
      have hGrIn : ZFSet.pair β (ZFSet.pair (csIterP M spec β) (csIterLe M spec β)) ∈ gr :=
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβα, rfl, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨hβα, (hUSpec τ).mpr
        ⟨hgrFn, β, hβα, _, _, hGrIn, hτEq ▸ hτB⟩⟩
    have hPV : csIterP M spec α ∈ vStageIn M.carrier κ :=
      subset_mem_vStageIn hκM hκCard (csIterP_mem spec hαM) hPSub
        (powersetIn_mem_vStageIn hκM hWκ hκCard (prod_mem_vStageIn hκM hWκ hκCard hαV hUV))
    have hLeSub : csIterLe M spec α ⊆ ZFSet.prod (csIterP M spec α) (csIterP M spec α) := by
      unfold csIterLe csIterStepLe; exact ZFSet.sep_subset
    have hLeV : csIterLe M spec α ∈ vStageIn M.carrier κ :=
      subset_mem_vStageIn hκM hκCard (csIterLe_mem spec hαM) hLeSub
        (prod_mem_vStageIn hκM hWκ hκCard hPV hPV)
    exact ⟨hPV, hLeV⟩

/-- Every supercompact cardinal `κ` in `M` satisfies `ω₁^M ∈ κ`. -/
theorem aleph1In_mem_of_isSupercompactIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) : aleph1In M ∈ κ := by
  obtain ⟨γ, hγκ, hPowInj⟩ :=
    (isStronglyInaccessibleIn_of_isSupercompactIn hSC).2.1 ZFSet.omega.{u} hSC.2.1
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hSC.2.2.1.1.1 with
    hlt | hEq | hgt
  · exact hlt
  · exfalso
    have hγCnt : IsCountableIn M γ := isCountableIn_of_mem_aleph1In (hEq ▸ hγκ)
    exact not_isCountableIn_powersetIn_omega (isCountableIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.trans hSC.1 hγκ) hPowInj hγCnt)
  · exfalso
    have hγCnt : IsCountableIn M γ :=
      isCountableIn_of_mem_aleph1In (isOrdinal_aleph1In.isTransitive.mem_trans hγκ hgt)
    exact not_isCountableIn_powersetIn_omega (isCountableIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.trans hSC.1 hγκ) hPowInj hγCnt)

/-- The length-`κ` Laver-guided CS iteration `pfaIterPoset` has the **`κ`-chain condition**! -/
theorem pfaIterPoset_hasKappaCC (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    HasKappaCC M.carrier (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) κ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκM : κ ∈ M.carrier := hSC.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκOrd : ZFSet.IsOrdinal κ := hκReg.1.1
  have h1κ : aleph1In M.carrier ∈ κ := aleph1In_mem_of_isSupercompactIn hSC
  refine csIter_hasKappaCC_of_inaccessible (pfaIterSpec M hκM hκOrd hfM) hκReg h1κ fun α hακ => ?_
  have hPV := (pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ).1
  obtain ⟨hPM, hPRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hPV
  let β := (csIterP M (pfaIterSpec M hκM hκOrd hfM) α).rank.toZFSet
  have hβκ : β ∈ κ := by
    rw [← hκOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨_, hPRk, rfl⟩
  have hβM : β ∈ M.carrier := hTrans hκM hβκ
  have hβOrd : ZFSet.IsOrdinal β := hκOrd.mem hβκ
  have hSubV : csIterP M (pfaIterSpec M hκM hκOrd hfM) α ⊆ vStageIn M.carrier β := fun x hx =>
    (mem_vStageIn_iff hβM hβOrd).mpr
      ⟨hTrans hPM hx, by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hx⟩
  obtain ⟨μ, hμκ, hVInj⟩ := exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hβκ
  exact ⟨μ, hμκ, hasInjectionIn_trans hPM (vStageIn_mem hβM) (hTrans hκM hμκ)
    (hasInjectionIn_of_subset hPM hSubV) hVInj⟩

/-- Every condition `p ∈ (pfaIterPoset M κ f).P` lies in `V_κ^M` (hence is fixed by every
ultrapower embedding `j_U`)! -/
theorem pfaIterPoset_subset_vStageIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P ⊆ vStageIn M.carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκOrd : ZFSet.IsOrdinal κ := hκReg.1.1
  let spec := pfaIterSpec M hκM hκOrd hfM
  intro p hp
  obtain ⟨hpM, hpFn, hDomSub, hDomCnt, hCoords⟩ :=
    (mem_csIterP spec (ZFSet.mem_insert κ κ)).mp hp
  obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
    ⟨ZFSet.omega.{u}, hWκ, hDomCnt⟩
  have hpα : p ∈ csIterP M spec α :=
    (mem_csIterP spec (ZFSet.mem_insert_of_mem κ hακ)).mpr
      ⟨hpM, hpFn, fun β hβd => hαBd β hβd, hDomCnt,
       fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
  exact vStageIn_trans hκM hκOrd (pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ).1 hpα

/-- The forcing poset `(pfaIterPoset M κ f).P` has size `≤ κ` inside `M`! -/
theorem hasInjectionIn_pfaIterPoset_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f) :
    HasInjectionIn M.carrier (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P κ :=
  haveI : TransitiveModel M.carrier := M.model
  hasInjectionIn_trans (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P_mem (vStageIn_mem hSC.1) hSC.1
    (hasInjectionIn_of_subset (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P_mem
      (pfaIterPoset_subset_vStageIn M hSC hfM hfFunc))
    (hasInjectionIn_vStageIn_kappa_of_isSupercompactIn hSC)

end LaverCSIteration

/-! ## Section 4: Ultrapower Transfer, Generic Lifting, and `PFAIn M[G_κ]` -/

section UltrapowerAndPFAReflection

/-! ### Part 4A: First-Order Characterization of the PFA Iteration Graph -/

/-- First-order formula expressing `ρ iw = upairName (ρ i0) (ρ ia) (ρ ib)`. -/
def ZFFormula.isUpairNameF (i0 ia ib iw : ℕ) : ZFFormula :=
  .ex (.and (isPair (ia + 1) (i0 + 1) 0)
    (.ex (.and (isPair (ib + 2) (i0 + 2) 0) (isUPair 1 0 (iw + 2)))))

theorem realize_isUpairNameF {M : Set ZFSet.{u}} [TransitiveModel M]
    {i0 ia ib iw : ℕ} {ρ : ℕ → ZFSet.{u}}
    (h0M : ρ i0 ∈ M) (haM : ρ ia ∈ M) (hbM : ρ ib ∈ M) (hwM : ρ iw ∈ M) :
    Realize M (ZFFormula.isUpairNameF i0 ia ib iw) ρ ↔
      ρ iw = upairName (ρ i0) (ρ ia) (ρ ib) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isUpairNameF upairName
  rw [realize_ex]
  constructor
  · rintro ⟨p1, hp1M, hR⟩
    rw [realize_and, realize_isPair hT hp1M, realize_ex] at hR
    obtain ⟨h1, p2, hp2M, h2, hU⟩ := hR
    have h2' : p2 = ZFSet.pair (ρ ib) (ρ i0) := (realize_isPair hT hp2M).mp h2
    have hU' := (realize_isUPair hT (by simpa only [envCons_succ] using hwM)).mp hU
    simp only [envCons_zero, envCons_succ, h1, h2'] at hU'
    exact hU'
  · intro hEq
    have hp1M := TransitiveModel.pair_mem haM h0M
    have hp2M := TransitiveModel.pair_mem hbM h0M
    refine ⟨ZFSet.pair (ρ ia) (ρ i0), hp1M, ?_⟩
    rw [realize_and, realize_isPair hT hp1M, realize_ex]
    refine ⟨rfl, ZFSet.pair (ρ ib) (ρ i0), hp2M, (realize_isPair hT hp2M).mpr rfl, ?_⟩
    exact (realize_isUPair hT (by simpa only [envCons_succ] using hwM)).mpr hEq

/-- First-order formula expressing `ρ iw = opairName ∅ (ρ ia) (ρ ib)`. -/
def ZFFormula.isOpairName0F (ia ib iw : ℕ) : ZFFormula :=
  .ex (.and (ZFFormula.isEmpty 0)
    (.ex (.and (isUpairNameF 1 (ia + 2) (ia + 2) 0)
      (.ex (.and (isUpairNameF 2 (ia + 3) (ib + 3) 0)
        (isUpairNameF 2 1 0 (iw + 3)))))))

theorem realize_isOpairName0F {M : Set ZFSet.{u}} [TransitiveModel M]
    {ia ib iw : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ ia ∈ M) (hbM : ρ ib ∈ M) (hwM : ρ iw ∈ M) :
    Realize M (ZFFormula.isOpairName0F ia ib iw) ρ ↔
      ρ iw = opairName ∅ (ρ ia) (ρ ib) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isOpairName0F opairName
  rw [realize_ex]
  constructor
  · rintro ⟨z, hzM, hR⟩
    rw [realize_and, realize_isEmpty hT (i := 0) (ρ := envCons z ρ) hzM, realize_ex] at hR
    obtain ⟨rfl, u1, hu1M, h1, hR2⟩ := hR
    have h1' : u1 = upairName ∅ (ρ ia) (ρ ia) :=
      (realize_isUpairNameF (by simpa using hzM) (by simpa using haM)
        (by simpa only [envCons_succ] using haM) hu1M).mp h1
    rw [realize_ex] at hR2
    obtain ⟨u2, hu2M, h2, h3⟩ := hR2
    have h2' : u2 = upairName ∅ (ρ ia) (ρ ib) :=
      (realize_isUpairNameF (by simpa using hzM) (by simpa using haM)
        (by simpa only [envCons_succ] using hbM) hu2M).mp h2
    have h3' := (realize_isUpairNameF (by simpa using hzM) (by simpa using hu1M)
      (by simpa only [envCons_zero] using hu2M) (by simpa only [envCons_succ] using hwM)).mp h3
    simp only [envCons_zero, envCons_succ, h1', h2'] at h3'
    exact h3'
  · intro hEq
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hu1M : upairName ∅ (ρ ia) (ρ ia) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.pair_mem haM h0M)
        (TransitiveModel.pair_mem haM h0M)
    have hu2M : upairName ∅ (ρ ia) (ρ ib) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.pair_mem haM h0M)
        (TransitiveModel.pair_mem hbM h0M)
    refine ⟨∅, h0M, ?_⟩
    rw [realize_and, realize_isEmpty hT (i := 0) (ρ := envCons ∅ ρ) h0M, realize_ex]
    refine ⟨rfl, upairName ∅ (ρ ia) (ρ ia), hu1M,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using haM)
        (by simpa only [envCons_succ] using haM) hu1M).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨upairName ∅ (ρ ia) (ρ ib), hu2M,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using haM)
        (by simpa only [envCons_succ] using hbM) hu2M).mpr rfl,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using hu1M)
        (by simpa only [envCons_zero] using hu2M) (by simpa only [envCons_succ] using hwM)).mpr hEq⟩

/-- Formula defining `pfaStageB M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageBF (if_ iβ iP iLe iB iTrivB : ℕ) : ZFFormula :=
  .or (.ex (.ex (.ex (.and (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)
        (isNicePoolInsertF (iP + 3) 2 0 (iB + 3))))))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iB iTrivB))

/-- Formula defining `pfaStageQP M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageQPF (if_ iβ iP iLe iQP iTrivQP : ℕ) : ZFFormula :=
  .or (.ex (.ex (isPfaStageTripleF (if_ + 2) (iβ + 2) (iP + 2) (iLe + 2) (iQP + 2) 1 0)))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iQP iTrivQP))

/-- Formula defining `pfaStageQle M f β P le` with parameter indices for
`f, β, P, le, out, trivConst`. -/
def ZFFormula.isPfaStageQleF (if_ iβ iP iLe iQle iTrivQle : ℕ) : ZFFormula :=
  .or (.ex (.ex (isPfaStageTripleF (if_ + 2) (iβ + 2) (iP + 2) (iLe + 2) 1 (iQle + 2) 0)))
    (.and (.not (.ex (.ex (.ex (isPfaStageTripleF (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))))
      (.eq iQle iTrivQle))

theorem realize_isPfaStageBF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iB iTrivB : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hBM : ρ iB ∈ M)
    (hTriv : ρ iTrivB = trivB) :
    Realize M (ZFFormula.isPfaStageBF if_ iβ iP iLe iB iTrivB) ρ ↔
      ρ iB = pfaStageB M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageBF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.2.2]
    constructor
    · rintro ⟨QP', h1', Qle', h2', Qone', h3', hR⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1' h2' h3',
        realize_isNicePoolInsertF (by simpa using hPM) h1' h3' (by simpa using hBM)] at hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR.1.2.1 hMem
      obtain ⟨h12, hEq3⟩ := ZFSet.pair_inj.mp hTEq
      obtain ⟨hEq1, _⟩ := ZFSet.pair_inj.mp h12
      have hB : ρ iB = insert Qone' (niceNamePool M (ρ iP) QP') := hR.2
      simp only [envCons_zero, envCons_succ] at hEq1 hEq3
      rw [hB, hEq1, hEq3]
    · intro hEq
      refine ⟨QP, h1, Qle, h2, Qone, h3, ?_⟩
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1 h2 h3,
        realize_isNicePoolInsertF (by simpa using hPM) h1 h3 (by simpa using hBM)]
      exact ⟨⟨hfFn, hMem, hGood⟩, hEq⟩
  · rw [(pfaStageNotGood_eq hG).2.2.2]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨QP', h1', Qle', h2', Qone', h3', hR⟩ => by
      exfalso; apply hG
      rw [realize_and, realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1' h2' h3'] at hR
      exact ⟨hR.1.1, QP', Qle', Qone', hR.1.2.1, hR.1.2.2⟩) id, Or.inr⟩

theorem realize_isPfaStageQPF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQP iTrivQP : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hQPM : ρ iQP ∈ M)
    (hTriv : ρ iTrivQP = trivQP) :
    Realize M (ZFFormula.isPfaStageQPF if_ iβ iP iLe iQP iTrivQP) ρ ↔
      ρ iQP = pfaStageQP M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageQPF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨_, h2, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).1]
    constructor
    · rintro ⟨Qle', h2', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2' h3').mp hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).1
    · intro hEq
      exact ⟨Qle, h2, Qone, h3, (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2 h3).mpr
        (by simpa only [envCons_succ, hEq, envCons_zero] using ⟨hfFn, hMem, hGood⟩)⟩
  · rw [(pfaStageNotGood_eq hG).1]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨Qle', h2', Qone', h3', hR⟩ => by
      exfalso; apply hG
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) (by simpa using hQPM) h2' h3').mp hR
      exact ⟨hR'.1, ρ iQP, Qle', Qone', hR'.2.1, hR'.2.2⟩) id, Or.inr⟩

theorem realize_isPfaStageQleF {M : Set ZFSet.{u}} [TransitiveModel M]
    {if_ iβ iP iLe iQle iTrivQle : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hPM : ρ iP ∈ M) (hLeM : ρ iLe ∈ M) (hQleM : ρ iQle ∈ M)
    (hTriv : ρ iTrivQle = trivQle) :
    Realize M (ZFFormula.isPfaStageQleF if_ iβ iP iLe iQle iTrivQle) ρ ↔
      ρ iQle = pfaStageQle M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
  have hGoodIff :
      Realize M (.ex (.ex (.ex (ZFFormula.isPfaStageTripleF
        (if_ + 3) (iβ + 3) (iP + 3) (iLe + 3) 2 1 0)))) ρ ↔
        PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe) := by
    simp only [realize_ex]
    constructor
    · rintro ⟨QP, h1, Qle, h2, Qone, h3, hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mp hR
      exact ⟨hR'.1, QP, Qle, Qone, hR'.2.1, hR'.2.2⟩
    · rintro ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩
      obtain ⟨h1, h2, h3⟩ := triple_components_mem hfM hMem
      exact ⟨QP, h1, Qle, h2, Qone, h3,
        (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
          (by simpa only [envCons_succ] using hLeM) h1 h2 h3).mpr ⟨hfFn, hMem, hGood⟩⟩
  unfold ZFFormula.isPfaStageQleF
  rw [realize_or, realize_and, realize_not, hGoodIff, realize_eq, hTriv]
  simp only [realize_ex]
  by_cases hG : PFAStageGood M (ρ if_) (ρ iβ) (ρ iP) (ρ iLe)
  · simp only [hG, not_true_eq_false, false_and, or_false]
    obtain ⟨hfFn, QP, Qle, Qone, hMem, hGood⟩ := hG
    obtain ⟨h1, _, h3⟩ := triple_components_mem hfM hMem
    rw [(pfaStageGood_eq hfFn hMem hGood).2.1]
    constructor
    · rintro ⟨QP', h1', Qone', h3', hR⟩
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1' (by simpa using hQleM) h3').mp hR
      have hTEq := hfFn.2 (ρ iβ) _ _ hR'.2.1 hMem
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).2
    · intro hEq
      exact ⟨QP, h1, Qone, h3, (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1 (by simpa using hQleM) h3).mpr
        (by simpa only [envCons_succ, envCons_zero, hEq] using ⟨hfFn, hMem, hGood⟩)⟩
  · rw [(pfaStageNotGood_eq hG).2.1]
    simp only [hG, not_false_eq_true, true_and]
    exact ⟨fun h => h.elim (fun ⟨QP', h1', Qone', h3', hR⟩ => by
      exfalso; apply hG
      have hR' := (realize_isPfaStageTripleF (by simpa using hfM) (by simpa using hPM)
        (by simpa using hLeM) h1' (by simpa using hQleM) h3').mp hR
      exact ⟨hR'.1, QP', ρ iQle, Qone', hR'.2.1, hR'.2.2⟩) id, Or.inr⟩

/-- Clause P of `isPfaIterGraphF`: at env `0=leα, 1=Pα, 2=α, 3=κ, 4=f, 5=g, 6=trivB, 7=trivQP,
8=trivQle, 9=ω`, expresses `Pα = csIterP M spec α` given `g` on `< α`. -/
def ZFFormula.isPfaIterPClauseF : ZFFormula :=
  .all ((ZFFormula.mem 0 2).iff
    (.and (isFunctionF 0)
      (.ex (.and (isDomF 1 0)
        (.and (subset 0 4)
          (.and (hasInjectionF 0 11)
            (ball 0 (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (isPair 6 5 0) (pairMemF 7 0 15)))
                (.and (pairMemF 6 3 8)
                  (.and (isRestrictF 8 6 2)
                    (.and (isPfaStageBF 13 6 5 4 1 15)
                      (.and (isPfaStageQPF 13 6 5 4 0 16)
                        (.and (ZFFormula.mem 3 1)
                          (forcesMemF 5 4 2 3 0))))))))))))))))))))

/-- Clause Le of `isPfaIterGraphF`: at env `0=leα, 1=Pα, 2=α, 3=κ, 4=f, 5=g, 6=trivB, 7=trivQP,
8=trivQle, 9=ω`, expresses `leα = csIterLe M spec α` given `Pα = csIterP M spec α` and `g` on
`< α`. -/
def ZFFormula.isPfaIterLeClauseF : ZFFormula :=
  .all ((ZFFormula.mem 0 1).iff
    (bex 2 (bex 3 (.and (isPair 1 0 2)
      (.ex (.and (isDomF 2 0)
        (.ex (.and (isDomF 2 0)
          (.and (subset 0 1)
            (ball 0 (.ex (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (isPair 7 6 0) (pairMemF 8 0 19)))
                (.and (pairMemF 7 4 11)
                  (.and (pairMemF 7 3 10)
                    (.and (isRestrictF 11 7 2)
                      (.and (isOpairName0F 4 3 1)
                        (.and (isPfaStageQleF 17 7 6 5 0 21)
                          (forcesMemF 6 5 2 1 0))))))))))))))))))))))))

/-- First-order formula characterizing the PFA iteration graph `g` on `insert κ κ`:
variables are `0=κ, 1=f, 2=g, 3=trivB, 4=trivQP, 5=trivQle, 6=ω`. -/
def ZFFormula.isPfaIterGraphF : ZFFormula :=
  .and (isFunctionF 2)
    (.and (.ex (.and (isDomF 3 0)
        (.all ((ZFFormula.mem 0 1).iff (.or (.eq 0 2) (.mem 0 2))))))
      (.all (ZFFormula.imp (.or (.eq 0 1) (.mem 0 1))
        (.ex (.ex (.and (.ex (.and (isPair 2 1 0) (pairMemF 3 0 6)))
          (.and isPfaIterPClauseF isPfaIterLeClauseF)))))))

/-- The graph `g_M = { (α, (csIterP M spec α, csIterLe M spec α)) | α ∈ insert κ κ } ∈ M`. -/
def pfaIterFullGraph (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) : ZFSet.{u} :=
  let spec := pfaIterSpec M hκM hκOrd hfM
  insert (ZFSet.pair κ (ZFSet.pair (csIterP M spec κ) (csIterLe M spec κ)))
    (wfRecGraph (csIterStep M spec) κ)

theorem pfaIterFullGraph_mem (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    pfaIterFullGraph M hκM hκOrd hfM ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  let spec := pfaIterSpec M hκM hκOrd hfM
  exact TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hκM
      (TransitiveModel.pair_mem (csIterP_mem spec hκM) (csIterLe_mem spec hκM)))
    (wfRecGraph_mem (fun _ ha _ hr => csIterStep_mem spec ha hr) (definable3_csIterStep spec) hκM)

theorem mem_pfaIterFullGraph {M : CTM.{u}} {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) {pr : ZFSet.{u}} :
    pr ∈ pfaIterFullGraph M hκM hκOrd hfM ↔
      ∃ α ∈ insert κ κ, pr = ZFSet.pair α
        (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) α)
          (csIterLe M (pfaIterSpec M hκM hκOrd hfM) α)) := by
  unfold pfaIterFullGraph
  rw [ZFSet.mem_insert_iff, mem_wfRecGraph]
  constructor
  · rintro (rfl | ⟨α, hακ, rfl⟩)
    · exact ⟨κ, ZFSet.mem_insert κ κ, rfl⟩
    · exact ⟨α, ZFSet.mem_insert_of_mem κ hακ, congrArg (ZFSet.pair α) (wfRec_csIterStep M _ α)⟩
  · rintro ⟨α, hα, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
    · exact Or.inl rfl
    · exact Or.inr ⟨α, hακ, (congrArg (ZFSet.pair α) (wfRec_csIterStep M _ α)).symm⟩

private theorem realize_isPfaIterPClauseF (M : CTM.{u}) {κ f g α Pα leα : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    (hgM : g ∈ M.carrier) (hgFn : IsFunction g)
    (hα : α ∈ insert κ κ) (hPαM : Pα ∈ M.carrier)
    (hgLt : ∀ β ∈ α, ZFSet.pair β (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) β)
      (csIterLe M (pfaIterSpec M hκM hκOrd hfM) β)) ∈ g) :
    Realize M.carrier ZFFormula.isPfaIterPClauseF
      (envCons leα (envCons Pα (envCons α (envCons κ (envCons f (envCons g
        (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅))))))))))) ↔
      Pα = csIterP M (pfaIterSpec M hκM hκOrd hfM) α := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  have hαM : α ∈ M.carrier := csIter_mem_M spec hα
  unfold ZFFormula.isPfaIterPClauseF
  rw [realize_all]
  have hOne : ∀ p ∈ M.carrier,
      Realize M.carrier (.and (ZFFormula.isFunctionF 0)
        (.ex (.and (ZFFormula.isDomF 1 0) (.and (ZFFormula.subset 0 4)
          (.and (ZFFormula.hasInjectionF 0 11) (ZFFormula.ball 0
            (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (ZFFormula.isPair 6 5 0) (ZFFormula.pairMemF 7 0 15)))
                (.and (ZFFormula.pairMemF 6 3 8) (.and (ZFFormula.isRestrictF 8 6 2)
                  (.and (ZFFormula.isPfaStageBF 13 6 5 4 1 15)
                    (.and (ZFFormula.isPfaStageQPF 13 6 5 4 0 16)
                      (.and (ZFFormula.mem 3 1) (ZFFormula.forcesMemF 5 4 2 3 0)))))))))))))))))))
        (envCons p (envCons leα (envCons Pα (envCons α (envCons κ (envCons f (envCons g
          (envCons trivB (envCons trivQP (envCons trivQle
            (envCons ZFSet.omega.{u} (fun _ => ∅)))))))))))) ↔
        p ∈ csIterP M spec α := by
    intro p hpM
    rw [realize_and, realize_isFunctionF hpM, realize_ex,
      show (p ∈ csIterP M spec α) ↔ p ∈ (csIterPoset M spec hα).P from Iff.rfl, mem_csIterP spec hα]
    constructor
    · rintro ⟨hpFn, d, hdM, hR⟩
      rw [realize_and, realize_isDomF hpM hdM, realize_and, realize_subset hT hdM, realize_and,
        realize_hasInjectionF hT hdM TransitiveModel.omega_mem,
        realize_ball_of_transitive hT hdM] at hR
      obtain ⟨hdEq, hDomSub, hDomCnt, hAllβ⟩ := hR
      simp only [envCons_zero, envCons_succ] at hdEq hDomSub hDomCnt; subst hdEq
      refine ⟨hpM, hpFn, hDomSub, hDomCnt, fun β hβα hβd => ?_⟩
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hC := hAllβ β hβd; simp only [realize_ex, realize_and] at hC
      obtain ⟨Pβ, hPβM, leβ, hLeβM, τ, hτM, r, hrM, Bβ, hBM, QPβ, hQPM,
        ⟨w, hwM, hwP, hwG⟩, hβτ, hrEq, hBEq, hQPEq, hτB, hFM⟩ := hC
      have hwP' : w = ZFSet.pair Pβ leβ := (realize_isPair hT hwM).mp hwP
      have hEqG := hgFn.2 β w _ ((realize_pairMemF hgM).mp hwG) (hgLt β hβα)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hwP'.symm.trans hEqG)
      have hβτ' : ZFSet.pair β τ ∈ p := by
        rw [realize_pairMemF (by simpa using hpM)] at hβτ; exact hβτ
      have hτApp : τ = apply p β := (apply_eq_of_mem hpFn hβτ').symm
      have hrEq' : r = restrict p β :=
        (realize_isRestrictF (by simpa using hpM) (by simpa using hβM) (by simpa using hrM)).mp hrEq
      have hBEq' : Bβ = spec.stageB β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageBF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa only [envCons_succ, envCons_zero] using hBM) rfl).mp hBEq
      have hQPEq' : QPβ = spec.stageQP β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageQPF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa only [envCons_zero] using hQPM) rfl).mp hQPEq
      have hFM' := (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl
        (by simpa using hτM) (by simpa using hQPM)).mp hFM
      dsimp only
      rw [csIterStageQ_B, csIterStageQ_QP, ← hτApp, ← hrEq', ← hBEq', ← hQPEq']
      exact ⟨hτB, hFM'⟩
    · rintro ⟨_, hpFn, hDomSub, hDomCnt, hCoords⟩
      refine ⟨hpFn, dom p, dom_mem hpM, ?_⟩
      rw [realize_and, realize_isDomF hpM (dom_mem hpM), realize_and,
        realize_subset hT (dom_mem hpM), realize_and,
        realize_hasInjectionF hT (dom_mem hpM) TransitiveModel.omega_mem,
        realize_ball_of_transitive hT (dom_mem hpM)]
      refine ⟨rfl, hDomSub, hDomCnt, fun β hβd => ?_⟩
      have hβα : β ∈ α := hDomSub hβd
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hPβM := csIterP_mem spec hβM; have hLeβM := csIterLe_mem spec hβM
      have hτM := apply_mem hpM hβM; have hrM := restrict_mem hpM hβM
      have hBM := spec.stageB_mem β _ _ hβM hPβM hLeβM
      have hQPM := spec.stageQP_mem β _ _ hβM hPβM hLeβM
      obtain ⟨hτB, hFM⟩ := hCoords β hβα hβd
      rw [csIterStageQ_B] at hτB; rw [csIterStageQ_QP] at hFM
      simp only [realize_ex]
      refine ⟨csIterP M spec β, hPβM, csIterLe M spec β, hLeβM, apply p β, hτM,
        restrict p β, hrM, spec.stageB β (csIterP M spec β) (csIterLe M spec β), hBM,
        spec.stageQP β (csIterP M spec β) (csIterLe M spec β), hQPM, ?_⟩
      simp only [realize_and]
      refine ⟨?_, (realize_pairMemF hpM).mpr (pair_apply_mem hpFn hβd),
        (realize_isRestrictF hpM hβM hrM).mpr rfl,
        (realize_isPfaStageBF hfM hPβM hLeβM hBM rfl).mpr rfl,
        (realize_isPfaStageQPF hfM hPβM hLeβM hQPM rfl).mpr rfl,
        hτB, (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl hτM hQPM).mpr hFM⟩
      rw [realize_ex]
      exact ⟨ZFSet.pair (csIterP M spec β) (csIterLe M spec β),
        TransitiveModel.pair_mem hPβM hLeβM,
        (realize_isPair hT (TransitiveModel.pair_mem hPβM hLeβM)).mpr rfl,
        (realize_pairMemF hgM).mpr (hgLt β hβα)⟩
  constructor
  · intro hall; ext p
    constructor
    · intro hp
      have h := hall p (hT hPαM hp); rw [realize_iff, realize_mem] at h
      exact (hOne p (hT hPαM hp)).mp (h.mp hp)
    · intro hp
      have h := hall p (hT (csIterP_mem spec hαM) hp); rw [realize_iff, realize_mem] at h
      exact h.mpr ((hOne p (hT (csIterP_mem spec hαM) hp)).mpr hp)
  · rintro rfl p hpM
    rw [realize_iff, realize_mem]; exact (hOne p hpM).symm

private theorem realize_isPfaIterLeClauseF (M : CTM.{u}) {κ f g α leα : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier)
    (hgM : g ∈ M.carrier) (hgFn : IsFunction g)
    (hα : α ∈ insert κ κ) (hLeαM : leα ∈ M.carrier)
    (hgLt : ∀ β ∈ α, ZFSet.pair β (ZFSet.pair (csIterP M (pfaIterSpec M hκM hκOrd hfM) β)
      (csIterLe M (pfaIterSpec M hκM hκOrd hfM) β)) ∈ g) :
    Realize M.carrier ZFFormula.isPfaIterLeClauseF
      (envCons leα (envCons (csIterP M (pfaIterSpec M hκM hκOrd hfM) α) (envCons α
        (envCons κ (envCons f (envCons g (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅))))))))))) ↔
      leα = csIterLe M (pfaIterSpec M hκM hκOrd hfM) α := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  have hαM : α ∈ M.carrier := csIter_mem_M spec hα
  have hPαM : csIterP M spec α ∈ M.carrier := csIterP_mem spec hαM
  unfold ZFFormula.isPfaIterLeClauseF
  rw [realize_all]
  have hOne : ∀ pr ∈ M.carrier,
      Realize M.carrier (ZFFormula.bex 2 (ZFFormula.bex 3 (.and (ZFFormula.isPair 1 0 2)
        (.ex (.and (ZFFormula.isDomF 2 0) (.ex (.and (ZFFormula.isDomF 2 0)
          (.and (ZFFormula.subset 0 1) (ZFFormula.ball 0
            (.ex (.ex (.ex (.ex (.ex (.ex (.ex
              (.and (.ex (.and (ZFFormula.isPair 7 6 0) (ZFFormula.pairMemF 8 0 19)))
                (.and (ZFFormula.pairMemF 7 4 11) (.and (ZFFormula.pairMemF 7 3 10)
                  (.and (ZFFormula.isRestrictF 11 7 2) (.and (ZFFormula.isOpairName0F 4 3 1)
                    (.and (ZFFormula.isPfaStageQleF 17 7 6 5 0 21)
                      (ZFFormula.forcesMemF 6 5 2 1 0)))))))))))))))))))))))
        (envCons pr (envCons leα (envCons (csIterP M spec α) (envCons α (envCons κ (envCons f
          (envCons g (envCons trivB (envCons trivQP (envCons trivQle
            (envCons ZFSet.omega.{u} (fun _ => ∅)))))))))))) ↔
        pr ∈ csIterLe M spec α := by
    intro pr hprM
    rw [realize_bex_of_transitive hT hPαM]
    constructor
    · rintro ⟨p', hp', hR1⟩
      have hp'M := hT hPαM hp'
      rw [realize_bex_of_transitive hT hPαM] at hR1
      obtain ⟨p, hp, hR2⟩ := hR1
      have hpM := hT hPαM hp
      rw [realize_and, realize_isPair hT hprM, realize_ex] at hR2
      obtain ⟨hPrEq, dp', hdp'M, hR3⟩ := hR2
      simp only [envCons_zero, envCons_succ] at hPrEq; subst hPrEq
      rw [realize_and, realize_isDomF hp'M hdp'M, realize_ex] at hR3
      obtain ⟨hdp'Eq, dp, hdpM, hR4⟩ := hR3
      simp only [envCons_zero, envCons_succ] at hdp'Eq; subst hdp'Eq
      rw [realize_and, realize_isDomF hpM hdpM, realize_and, realize_subset hT hdpM,
        realize_ball_of_transitive hT hdpM] at hR4
      obtain ⟨hdpEq, hDomSub, hAllβ⟩ := hR4
      simp only [envCons_zero, envCons_succ] at hdpEq hDomSub; subst hdpEq
      refine (csIterPoset_le_iff spec hα).mpr ⟨hp', hp, hDomSub, fun β hβα hβd => ?_⟩
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hC := hAllβ β hβd; simp only [realize_ex, realize_and] at hC
      obtain ⟨Pβ, hPβM, leβ, hLeβM, τ', hτ'M, τ, hτM, r', hr'M, op, hopM, Qleβ, hQleM,
        ⟨w, hwM, hwP, hwG⟩, hβτ', hβτ, hr'Eq, hopEq, hQleEq, hFM⟩ := hC
      have hwP' : w = ZFSet.pair Pβ leβ := (realize_isPair hT hwM).mp hwP
      have hEqG := hgFn.2 β w _ ((realize_pairMemF hgM).mp hwG) (hgLt β hβα)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hwP'.symm.trans hEqG)
      have hτ'App : τ' = apply p' β := (apply_eq_of_mem ((mem_csIterP spec hα).mp hp').2.1
        ((realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hp'M)).mp hβτ')).symm
      have hτApp : τ = apply p β := (apply_eq_of_mem ((mem_csIterP spec hα).mp hp).2.1
        ((realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hpM)).mp hβτ)).symm
      have hr'Eq' : r' = restrict p' β :=
        (realize_isRestrictF (by simpa using hp'M) (by simpa using hβM) (by simpa using hr'M)).mp
          hr'Eq
      have hopEq' : op = opairName ∅ τ' τ :=
        (realize_isOpairName0F (by simpa using hτ'M) (by simpa using hτM) (by simpa using hopM)).mp
          hopEq
      have hQleEq' : Qleβ = spec.stageQle β (csIterP M spec β) (csIterLe M spec β) :=
        (realize_isPfaStageQleF (by simpa using hfM) (by simpa using hPβM) (by simpa using hLeβM)
          (by simpa only [envCons_zero] using hQleM) rfl).mp hQleEq
      have hFM' := (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl
        (by simpa using hopM) (by simpa using hQleM)).mp hFM
      dsimp only
      rw [csIterStageQ_Qle, ← hτ'App, ← hτApp, ← hr'Eq', ← hopEq', ← hQleEq']
      exact hFM'
    · intro hprLe
      obtain ⟨p', hp', p, hp, rfl⟩ := ZFSet.mem_prod.mp ((csIterPoset M spec hα).le_subset hprLe)
      have hp'M := hT hPαM hp'; have hpM := hT hPαM hp
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff spec hα).mp hprLe
      refine ⟨p', hp', ?_⟩
      rw [realize_bex_of_transitive hT hPαM]; refine ⟨p, hp, ?_⟩
      rw [realize_and, realize_isPair hT hprM, realize_ex]
      refine ⟨rfl, dom p', dom_mem hp'M, ?_⟩
      rw [realize_and, realize_isDomF hp'M (dom_mem hp'M), realize_ex]
      refine ⟨rfl, dom p, dom_mem hpM, ?_⟩
      rw [realize_and, realize_isDomF hpM (dom_mem hpM), realize_and,
        realize_subset hT (dom_mem hpM), realize_ball_of_transitive hT (dom_mem hpM)]
      refine ⟨rfl, hDomSub, fun β hβd => ?_⟩
      have hβα : β ∈ α := ((mem_csIterP spec hα).mp hp).2.2.1 hβd
      have hβκ : β ∈ κ := csIter_subset_kappa spec hα hβα
      have hβIn : β ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβκ
      have hβM : β ∈ M.carrier := hT hαM hβα
      have hPβM := csIterP_mem spec hβM; have hLeβM := csIterLe_mem spec hβM
      have hτ'M := apply_mem hp'M hβM; have hτM := apply_mem hpM hβM
      have hr'M := restrict_mem hp'M hβM
      have hopM := opairName_mem (TransitiveModel.empty_mem M.carrier) hτ'M hτM
      have hQleM := spec.stageQle_mem β _ _ hβM hPβM hLeβM
      have hFM : ForcesMem (csIterPoset M spec hβIn) (restrict p' β)
          (opairName ∅ (apply p' β) (apply p β))
          (spec.stageQle β (csIterP M spec β) (csIterLe M spec β)) := by
        have h := hAllβ β hβα hβd; dsimp only at h; rwa [csIterStageQ_Qle] at h
      simp only [realize_ex]
      refine ⟨csIterP M spec β, hPβM, csIterLe M spec β, hLeβM, apply p' β, hτ'M,
        apply p β, hτM, restrict p' β, hr'M, opairName ∅ (apply p' β) (apply p β), hopM,
        spec.stageQle β (csIterP M spec β) (csIterLe M spec β), hQleM, ?_⟩
      simp only [realize_and]
      refine ⟨?_,
        (realize_pairMemF hp'M).mpr
          (pair_apply_mem ((mem_csIterP spec hα).mp hp').2.1 (hDomSub hβd)),
        (realize_pairMemF hpM).mpr (pair_apply_mem ((mem_csIterP spec hα).mp hp).2.1 hβd),
        (realize_isRestrictF hp'M hβM hr'M).mpr rfl,
        (realize_isOpairName0F hτ'M hτM hopM).mpr rfl,
        (realize_isPfaStageQleF hfM hPβM hLeβM hQleM rfl).mpr rfl,
        (realize_forcesMemF (csIterPoset M spec hβIn) rfl rfl hopM hQleM).mpr hFM⟩
      rw [realize_ex]
      exact ⟨ZFSet.pair (csIterP M spec β) (csIterLe M spec β),
        TransitiveModel.pair_mem hPβM hLeβM,
        (realize_isPair hT (TransitiveModel.pair_mem hPβM hLeβM)).mpr rfl,
        (realize_pairMemF hgM).mpr (hgLt β hβα)⟩
  constructor
  · intro hall; ext pr
    constructor
    · intro hpr
      have h := hall pr (hT hLeαM hpr); rw [realize_iff, realize_mem] at h
      exact (hOne pr (hT hLeαM hpr)).mp (h.mp hpr)
    · intro hpr
      have h := hall pr (hT (csIterLe_mem spec hαM) hpr); rw [realize_iff, realize_mem] at h
      exact h.mpr ((hOne pr (hT (csIterLe_mem spec hαM) hpr)).mpr hpr)
  · rintro rfl pr hprM
    rw [realize_iff, realize_mem]; exact (hOne pr hprM).symm

theorem realize_isPfaIterGraphF_self (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) :
    Realize M.carrier ZFFormula.isPfaIterGraphF
      (envCons κ (envCons f (envCons (pfaIterFullGraph M hκM hκOrd hfM)
        (envCons trivB (envCons trivQP (envCons trivQle
          (envCons ZFSet.omega.{u} (fun _ => ∅)))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  let g := pfaIterFullGraph M hκM hκOrd hfM
  have hgM : g ∈ M.carrier := pfaIterFullGraph_mem M hκM hκOrd hfM
  have hgFn : IsFunction g :=
    ⟨fun pr hpr => let ⟨α, _, hEq⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp hpr; ⟨α, _, hEq⟩,
     fun α y₁ y₂ h1 h2 => by
       obtain ⟨α₁, _, hE1⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp h1
       obtain ⟨α₂, _, hE2⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
       obtain ⟨hA, hY⟩ := ZFSet.pair_inj.mp hE2; rw [hY, hA]⟩
  have hDomG : dom g = insert κ κ := by
    ext α; rw [mem_dom, ZFSet.mem_insert_iff]
    exact ⟨fun ⟨_, hy⟩ => let ⟨_, hα', hEq⟩ := (mem_pfaIterFullGraph hκM hκOrd hfM).mp hy
        (ZFSet.pair_inj.mp hEq).1 ▸ ZFSet.mem_insert_iff.mp hα',
      fun hα => ⟨_, (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, ZFSet.mem_insert_iff.mpr hα, rfl⟩⟩⟩
  have hInG : ∀ α ∈ insert κ κ,
      ZFSet.pair α (ZFSet.pair (csIterP M spec α) (csIterLe M spec α)) ∈ g := fun α hα =>
    (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, hα, rfl⟩
  unfold ZFFormula.isPfaIterGraphF
  rw [realize_and, realize_isFunctionF hgM, realize_and, realize_ex, realize_all]
  refine ⟨hgFn, ⟨insert κ κ, TransitiveModel.insert_mem hκM hκM, ?_⟩, fun α hαM => ?_⟩
  · rw [realize_and, realize_isDomF (by simpa using hgM) (TransitiveModel.insert_mem hκM hκM),
      realize_all]
    refine ⟨hDomG.symm, fun x _ => ?_⟩
    rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem]
    exact ZFSet.mem_insert_iff
  · rw [realize_imp, realize_or, realize_eq, realize_mem]
    intro hαIn
    have hα : α ∈ insert κ κ := ZFSet.mem_insert_iff.mpr hαIn
    have hPαM := csIterP_mem spec hαM; have hLeαM := csIterLe_mem spec hαM
    rw [realize_ex]; refine ⟨csIterP M spec α, hPαM, ?_⟩
    rw [realize_ex]; refine ⟨csIterLe M spec α, hLeαM, ?_⟩
    rw [realize_and, realize_ex, realize_and]
    refine ⟨⟨ZFSet.pair (csIterP M spec α) (csIterLe M spec α),
        TransitiveModel.pair_mem hPαM hLeαM,
        (realize_isPair hT (TransitiveModel.pair_mem hPαM hLeαM)).mpr rfl,
        (realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hgM)).mpr (hInG α hα)⟩,
      (realize_isPfaIterPClauseF M hκM hκOrd hfM hgM hgFn hα hPαM (fun β hβα =>
        hInG β (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα)))).mpr rfl,
      (realize_isPfaIterLeClauseF M hκM hκOrd hfM hgM hgFn hα hLeαM (fun β hβα =>
        hInG β (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα)))).mpr rfl⟩

/-- Uniqueness of `isPfaIterGraphF`: any `g ∈ M` satisfying `isPfaIterGraphF` equals
`pfaIterFullGraph M hκM hκOrd hfM`! -/
theorem eq_pfaIterFullGraph_of_realize (M : CTM.{u}) {κ f g : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ) (hfM : f ∈ M.carrier) (hgM : g ∈ M.carrier)
    (hReal : Realize M.carrier ZFFormula.isPfaIterGraphF
      (envCons κ (envCons f (envCons g (envCons trivB (envCons trivQP (envCons trivQle
        (envCons ZFSet.omega.{u} (fun _ => ∅))))))))) :
    g = pfaIterFullGraph M hκM hκOrd hfM := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  let spec := pfaIterSpec M hκM hκOrd hfM
  unfold ZFFormula.isPfaIterGraphF at hReal
  rw [realize_and, realize_isFunctionF hgM, realize_and, realize_ex, realize_all] at hReal
  obtain ⟨hgFn, ⟨d, hdM, hdR⟩, hAllα⟩ := hReal
  rw [realize_and, realize_isDomF hgM hdM, realize_all] at hdR
  obtain ⟨hdEq, hdAll⟩ := hdR
  simp only [envCons_zero, envCons_succ] at hdEq; subst hdEq
  have hDomG : dom g = insert κ κ := by
    ext x; rw [ZFSet.mem_insert_iff]
    constructor
    · intro hx
      have h := hdAll x (hT (dom_mem hgM) hx)
      rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h; exact h.mp hx
    · rintro (hEq | hxκ)
      · subst hEq; have h := hdAll x hκM
        rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h
        exact h.mpr (Or.inl rfl)
      · have h := hdAll x (hT hκM hxκ)
        rw [realize_iff, realize_mem, realize_or, realize_eq, realize_mem] at h
        exact h.mpr (Or.inr hxκ)
  have hAt : ∀ α, α ∈ insert κ κ →
      ZFSet.pair α (ZFSet.pair (csIterP M spec α) (csIterLe M spec α)) ∈ g := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      have hαM : α ∈ M.carrier := csIter_mem_M spec hα
      have hαR := hAllα α hαM
      rw [realize_imp, realize_or, realize_eq, realize_mem] at hαR
      have hEx := hαR (ZFSet.mem_insert_iff.mp hα)
      rw [realize_ex] at hEx; obtain ⟨Pα, hPαM, hEx2⟩ := hEx
      rw [realize_ex] at hEx2; obtain ⟨leα, hLeαM, hBody⟩ := hEx2
      rw [realize_and, realize_ex, realize_and] at hBody
      obtain ⟨⟨w, hwM, hwR⟩, hPR, hLeR⟩ := hBody
      rw [realize_and, realize_isPair hT hwM, realize_pairMemF hgM] at hwR
      obtain ⟨hwEq, hwG⟩ := hwR
      simp only [envCons_zero, envCons_succ] at hwEq; subst hwEq
      have hgLt := fun β hβα =>
        ih β hβα (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hβα))
      have hPαEq : Pα = csIterP M spec α :=
        (realize_isPfaIterPClauseF M hκM hκOrd hfM hgM hgFn hα hPαM hgLt).mp hPR
      subst hPαEq
      have hLeαEq : leα = csIterLe M spec α :=
        (realize_isPfaIterLeClauseF M hκM hκOrd hfM hgM hgFn hα hLeαM hgLt).mp hLeR
      exact hLeαEq ▸ hwG
  ext pr; rw [mem_pfaIterFullGraph hκM hκOrd hfM]
  exact ⟨fun hpr => let ⟨α, y, hEq⟩ := hgFn.1 pr hpr
      have hα : α ∈ insert κ κ := hDomG ▸ mem_dom.mpr ⟨y, hEq ▸ hpr⟩
      ⟨α, hα, hEq.trans (congrArg (ZFSet.pair α) (hgFn.2 α y _ (hEq ▸ hpr) (hAt α hα)))⟩,
    fun ⟨α, hα, hEq⟩ => hEq ▸ hAt α hα⟩

private theorem pfaIter_stage_kappa_eq_of_lt (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hlamM : lam ∈ M.carrier)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hκLt : κ ∈ ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ)
    (hStageLt : ∀ α ∈ κ,
      csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) α =
        csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∧
      csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) α =
        csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α) :
    csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  let specM := pfaIterSpec M hκM hκOrd hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  have hκIn' : κ ∈ insert (j_U κ) (j_U κ) := ZFSet.mem_insert_of_mem (j_U κ) hκLt
  have hκN : κ ∈ N_U.carrier := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκOrd
  have hStageκP : csIterP N_U specN κ = csIterP M specM κ := by
    ext p
    constructor
    · intro hp
      obtain ⟨hpN, hpFn, hDomSub, hDomCntN, hCoords⟩ := (mem_csIterP specN hκIn').mp hp
      have hpM : p ∈ M.carrier := ultrapowerCarrier_subset hκM hWκ hlamM hU hpN
      have hDomCntM : IsCountableIn M.carrier (dom p) :=
        let ⟨e, heN, heInj⟩ := hDomCntN
        ⟨e, ultrapowerCarrier_subset hκM hWκ hlamM hU heN, heInj⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
        ⟨ZFSet.omega.{u}, hWκ, hDomCntM⟩
      have hαIn' : α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hακ hκLt)
      have hpNα : p ∈ csIterP N_U specN α :=
        (mem_csIterP specN hαIn').mpr ⟨hpN, hpFn, fun β hβd => hαBd β hβd, hDomCntN,
          fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
      exact csIterP_mono specM (TransitiveModel.trans hκM hακ) hκM
        (fun z hz => hκOrd.isTransitive.mem_trans hz hακ) ((hStageLt α hακ).1 ▸ hpNα)
    · intro hp
      obtain ⟨hpM, hpFn, hDomSub, hDomCnt, hCoords⟩ :=
        (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
        ⟨ZFSet.omega.{u}, hWκ, hDomCnt⟩
      have hpMα : p ∈ csIterP M specM α :=
        (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hακ)).mpr
          ⟨hpM, hpFn, fun β hβd => hαBd β hβd, hDomCnt,
           fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
      have hpNα : p ∈ csIterP N_U specN α := (hStageLt α hακ).1.symm ▸ hpMα
      exact csIterP_mono specN (TransitiveModel.trans (M := N_U.carrier) hκN hακ) hκN
        (fun z hz => hκOrd.isTransitive.mem_trans hz hακ) hpNα
  have hOrdMax : ∀ α' ∈ κ, ∀ α ∈ κ, α' ∪ α ∈ κ := fun α' hα'κ α hακ => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hα'κ) (hκOrd.mem hακ) with hlt | hEq | hgt
    · have hE : α' ∪ α = α := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => (hκOrd.mem hακ).isTransitive.mem_trans hz hlt) id, Or.inr⟩
      rw [hE]; exact hακ
    · have hE : α' ∪ α = α' := by subst hEq; ext z; simp only [ZFSet.mem_union, or_self]
      rw [hE]; exact hα'κ
    · have hE : α' ∪ α = α' := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (hκOrd.mem hα'κ).isTransitive.mem_trans hz hgt),
          Or.inl⟩
      rw [hE]; exact hα'κ
  have hStageκLe : csIterLe N_U specN κ = csIterLe M specM κ := by
    ext pr
    constructor
    · intro hpr
      obtain ⟨p', hp', p, hp, rfl⟩ :=
        ZFSet.mem_prod.mp ((csIterPoset N_U specN hκIn').le_subset hpr)
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff specN hκIn').mp hpr
      have hp'M : p' ∈ csIterP M specM κ := hStageκP ▸ hp'
      have hpM : p ∈ csIterP M specM κ := hStageκP ▸ hp
      obtain ⟨hp'MM, _, hDom'Sub, hDom'Cnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'M
      obtain ⟨hpMM, _, hDomPSub, hDomPCnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hpM
      obtain ⟨α', hα'κ, hα'Bd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hp'MM)
        hDom'Sub ⟨ZFSet.omega.{u}, hWκ, hDom'Cnt⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpMM)
        hDomPSub ⟨ZFSet.omega.{u}, hWκ, hDomPCnt⟩
      have hγκ := hOrdMax α' hα'κ α hακ
      have hγIn' : α' ∪ α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hγκ hκLt)
      have hp'Nγ : p' ∈ csIterP N_U specN (α' ∪ α) := by
        have hS := (mem_csIterP specN hκIn').mp hp'
        exact (mem_csIterP specN hγIn').mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inl (hα'Bd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hpNγ : p ∈ csIterP N_U specN (α' ∪ α) := by
        have hS := (mem_csIterP specN hκIn').mp hp
        exact (mem_csIterP specN hγIn').mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inr (hαBd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeMγ : ZFSet.pair p' p ∈ csIterLe M specM (α' ∪ α) :=
        (hStageLt (α' ∪ α) hγκ).2 ▸ (csIterPoset_le_iff specN hγIn').mpr ⟨hp'Nγ, hpNγ, hDomSub,
          fun β hβγ hβd => hAllβ β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeMγ' := (csIterPoset_le_iff specM (ZFSet.mem_insert_of_mem κ hγκ)).mp hLeMγ
      exact (csIterPoset_le_iff specM (ZFSet.mem_insert κ κ)).mpr ⟨hp'M, hpM, hDomSub,
        fun β _ hβd => hLeMγ'.2.2.2 β (ZFSet.mem_union.mpr (Or.inr (hαBd β hβd))) hβd⟩
    · intro hpr
      obtain ⟨p', hp', p, hp, rfl⟩ :=
        ZFSet.mem_prod.mp ((csIterPoset M specM (ZFSet.mem_insert κ κ)).le_subset hpr)
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff specM (ZFSet.mem_insert κ κ)).mp hpr
      obtain ⟨hp'MM, _, hDom'Sub, hDom'Cnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'
      obtain ⟨hpMM, _, hDomPSub, hDomPCnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
      obtain ⟨α', hα'κ, hα'Bd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hp'MM)
        hDom'Sub ⟨ZFSet.omega.{u}, hWκ, hDom'Cnt⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpMM)
        hDomPSub ⟨ZFSet.omega.{u}, hWκ, hDomPCnt⟩
      have hγκ := hOrdMax α' hα'κ α hακ
      have hp'Mγ : p' ∈ csIterP M specM (α' ∪ α) := by
        have hS := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'
        exact (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inl (hα'Bd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hpMγ : p ∈ csIterP M specM (α' ∪ α) := by
        have hS := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
        exact (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inr (hαBd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hγIn' : α' ∪ α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hγκ hκLt)
      have hLeNγ : ZFSet.pair p' p ∈ csIterLe N_U specN (α' ∪ α) :=
        (hStageLt (α' ∪ α) hγκ).2.symm ▸
          (csIterPoset_le_iff specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr
            ⟨hp'Mγ, hpMγ, hDomSub,
              fun β hβγ hβd => hAllβ β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeNγ' := (csIterPoset_le_iff specN hγIn').mp hLeNγ
      exact (csIterPoset_le_iff specN hκIn').mpr
        ⟨show p' ∈ csIterP N_U specN κ from hStageκP.symm ▸ hp',
         show p ∈ csIterP N_U specN κ from hStageκP.symm ▸ hp, hDomSub,
         fun β _ hβd => hLeNγ'.2.2.2 β (ZFSet.mem_union.mpr (Or.inr (hαBd β hβd))) hβd⟩
  exact ⟨hStageκP, hStageκLe⟩

/-- **Ultrapower Agreement Theorem (`pfaIter_ultrapower_eq`)**:
for any normal fine `κ`-complete ultrafilter `U` on `P_κ(λ)` (`κ ⊆ λ`), the ultrapower embedding
`j_U : M ≺ N_U` maps `pfaIterPoset M κ f` to `pfaIterPoset N_U (j_U κ) (j_U f)`, fixes every
condition `p ∈ P_κ`, and the length-`κ` initial segment of `pfaIterSpec N_U (j_U κ) (j_U f)`
IS literally `pfaIterPoset M κ f`! -/
theorem pfaIter_ultrapower_eq (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) :
    κ ∈ ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ ∧
    ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
        (csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ) =
      csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ) ∧
    ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
        (csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ) =
      csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ) ∧
    csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    (∀ p ∈ csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ,
      ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU p = p) := by
  have : TransitiveModel M.carrier := M.model
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκCard : IsCardinalIn M.carrier κ := hκReg.1
  have hκOrd : ZFSet.IsOrdinal κ := hκCard.1
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N : j_U κ ∈ N_U.carrier := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord : ZFSet.IsOrdinal (j_U κ) := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N : j_U f ∈ N_U.carrier := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M.carrier (vStageIn M.carrier α) γ :=
    fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  have hjFix : ∀ x ∈ vStageIn M.carrier κ, j_U x = x := fun x hx =>
    j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU hx
  have hLamLt : lam ∈ j_U κ := j_U_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU
  have hκLt : κ ∈ j_U κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlamOrd with hlt | rfl | hgt
    · exact hκ'Ord.isTransitive.mem_trans hlt hLamLt
    · exact hLamLt
    · exact (ZFSet.mem_irrefl lam (hκLam hgt)).elim
  let specM := pfaIterSpec M hκM hκOrd hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  have h0V : (∅ : ZFSet.{u}) ∈ vStageIn M.carrier κ := empty_mem_vStageIn hκM hWκ hκOrd
  have hTrivBV : trivB ∈ vStageIn M.carrier κ := singleton_mem_vStageIn hκM hWκ hκCard h0V
  have hTrivQPV : trivQP ∈ vStageIn M.carrier κ := by
    have hEq : trivQP = {ZFSet.pair ∅ ∅} := by
      ext z; change z ∈ check (∅ : ZFSet.{u}) {∅} ↔ _; rw [mem_check, ZFSet.mem_singleton]
      have h0 : check (∅ : ZFSet.{u}) ∅ = ∅ := by ext w; simp only [mem_check, ZFSet.notMem_empty,
          false_and, exists_const]
      refine ⟨fun ⟨y, hy, hE⟩ => ?_, fun hE => ⟨∅, ZFSet.mem_singleton.mpr rfl, ?_⟩⟩
      · rw [ZFSet.mem_singleton.mp hy, h0] at hE; exact hE
      · rw [h0]; exact hE
    rw [hEq]; exact singleton_mem_vStageIn hκM hWκ hκCard (pair_mem_vStageIn hκM hWκ hκCard h0V h0V)
  have hTrivQleV : trivQle ∈ vStageIn M.carrier κ := by
    have hChk0 : check (∅ : ZFSet.{u}) ∅ = ∅ := by ext w; simp only [mem_check, ZFSet.notMem_empty,
        false_and, exists_const]
    have hChkSing : ∀ a, check (∅ : ZFSet.{u}) {a} = {ZFSet.pair (check ∅ a) ∅} := fun a => by
      ext z; rw [mem_check, ZFSet.mem_singleton]
      exact ⟨fun ⟨y, hy, hE⟩ => (ZFSet.mem_singleton.mp hy) ▸ hE,
        fun hE => ⟨a, ZFSet.mem_singleton.mpr rfl, hE⟩⟩
    have hPair0 : ZFSet.pair (∅ : ZFSet.{u}) ∅ = { {∅} } := by ext z; simp only [ZFSet.pair,
        ZFSet.pair_eq_singleton, ZFSet.mem_singleton]
    unfold trivQle; rw [hChkSing, hPair0, hChkSing, hChkSing, hChk0]
    have h1 := pair_mem_vStageIn hκM hWκ hκCard h0V h0V
    have h2 := pair_mem_vStageIn hκM hWκ hκCard (singleton_mem_vStageIn hκM hWκ hκCard h1) h0V
    have h3 := pair_mem_vStageIn hκM hWκ hκCard (singleton_mem_vStageIn hκM hWκ hκCard h2) h0V
    exact singleton_mem_vStageIn hκM hWκ hκCard h3
  have hWV : ZFSet.omega.{u} ∈ vStageIn M.carrier κ :=
    (mem_vStageIn_iff hκM hκOrd).mpr ⟨TransitiveModel.omega_mem, ZFSet.rank_lt_of_mem hWκ⟩
  let gM := pfaIterFullGraph M hκM hκOrd hfM
  have hgMM : gM ∈ M.carrier := pfaIterFullGraph_mem M hκM hκOrd hfM
  have hRealM := realize_isPfaIterGraphF_self M hκM hκOrd hfM
  have hRealN := (ultrapowerEmb_elementary hκM hWκ hlamM hU ZFFormula.isPfaIterGraphF
    (envCons κ (envCons f (envCons gM (envCons trivB (envCons trivQP (envCons trivQle
      (envCons ZFSet.omega.{u} (fun _ => ∅))))))))
    (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ | i
      · exact hκM
      · exact hfM
      · exact hgMM
      · exact trivB_mem
      · exact trivQP_mem
      · exact trivQle_mem
      · exact TransitiveModel.omega_mem
      · exact TransitiveModel.empty_mem M.carrier)).mp hRealM
  have hEnvN : (j_U ∘ envCons κ (envCons f (envCons gM (envCons trivB (envCons trivQP
      (envCons trivQle (envCons ZFSet.omega.{u} (fun _ => ∅)))))))) =
      envCons (j_U κ) (envCons (j_U f) (envCons (j_U gM) (envCons trivB (envCons trivQP
        (envCons trivQle (envCons ZFSet.omega.{u} (fun _ => ∅))))))) := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | i
    · rfl
    · rfl
    · rfl
    · exact hjFix trivB hTrivBV
    · exact hjFix trivQP hTrivQPV
    · exact hjFix trivQle hTrivQleV
    · exact hjFix ZFSet.omega.{u} hWV
    · exact hjFix ∅ h0V
  rw [hEnvN] at hRealN
  have hjgEq : j_U gM = pfaIterFullGraph N_U hκ'N hκ'Ord hf'N :=
    eq_pfaIterFullGraph_of_realize N_U hκ'N hκ'Ord hf'N
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hgMM) hRealN
  have hjPair : ∀ a b, a ∈ M.carrier → b ∈ M.carrier →
      j_U (ZFSet.pair a b) = ZFSet.pair (j_U a) (j_U b) := fun a b haM hbM => by
    have hR := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isPair 0 1 2)
      (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
      (fun i => by rcases i with _ | _ | _ | i <;>
        [exact haM; exact hbM; exact TransitiveModel.pair_mem haM hbM;
         exact TransitiveModel.empty_mem M.carrier])).mp
      ((realize_isPair (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.pair_mem haM hbM)).mpr rfl)
    exact (realize_isPair (TransitiveModel.trans (M := N_U.carrier))
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU (TransitiveModel.pair_mem haM hbM))).mp hR
  have hκInG : ZFSet.pair κ (ZFSet.pair (csIterP M specM κ) (csIterLe M specM κ)) ∈ gM :=
    (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨κ, ZFSet.mem_insert κ κ, rfl⟩
  have hjκInG : ZFSet.pair (j_U κ) (ZFSet.pair (j_U (csIterP M specM κ))
      (j_U (csIterLe M specM κ))) ∈ pfaIterFullGraph N_U hκ'N hκ'Ord hf'N := by
    rw [← hjgEq, ← hjPair _ _ (csIterP_mem specM hκM) (csIterLe_mem specM hκM),
      ← hjPair _ _ hκM (TransitiveModel.pair_mem (csIterP_mem specM hκM) (csIterLe_mem specM hκM))]
    exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
      (TransitiveModel.pair_mem hκM
        (TransitiveModel.pair_mem (csIterP_mem specM hκM) (csIterLe_mem specM hκM))) hgMM).mpr hκInG
  obtain ⟨α', _, hEqκ'⟩ := (mem_pfaIterFullGraph hκ'N hκ'Ord hf'N).mp hjκInG
  obtain ⟨hα'Eq, hPLeEq⟩ := ZFSet.pair_inj.mp hEqκ'
  rw [← hα'Eq] at hPLeEq
  obtain ⟨hjP, hjLe⟩ := ZFSet.pair_inj.mp hPLeEq
  have hStageLt : ∀ α ∈ κ, csIterP N_U specN α = csIterP M specM α ∧
      csIterLe N_U specN α = csIterLe M specM α := by
    intro α hακ
    have hαM := TransitiveModel.trans hκM hακ
    have hαV : α ∈ vStageIn M.carrier κ :=
      (mem_vStageIn_iff hκM hκOrd).mpr ⟨hαM, ZFSet.rank_lt_of_mem hακ⟩
    obtain ⟨hPαV, hLeαV⟩ := pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ
    have hIn : ZFSet.pair α (ZFSet.pair (csIterP M specM α) (csIterLe M specM α)) ∈ gM :=
      (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, ZFSet.mem_insert_of_mem κ hακ, rfl⟩
    have hjIn : ZFSet.pair α (ZFSet.pair (csIterP M specM α) (csIterLe M specM α)) ∈
        pfaIterFullGraph N_U hκ'N hκ'Ord hf'N := by
      have hPrV := pair_mem_vStageIn hκM hWκ hκCard hαV
        (pair_mem_vStageIn hκM hWκ hκCard hPαV hLeαV)
      rw [← hjgEq, ← hjFix _ hPrV]
      exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
        ((mem_vStageIn_iff hκM hκOrd).mp hPrV).1 hgMM).mpr hIn
    obtain ⟨α'', _, hEq⟩ := (mem_pfaIterFullGraph hκ'N hκ'Ord hf'N).mp hjIn
    obtain ⟨hA, hPL⟩ := ZFSet.pair_inj.mp hEq
    rw [← hA] at hPL
    exact (ZFSet.pair_inj.mp hPL).imp Eq.symm Eq.symm
  obtain ⟨hStageκP, hStageκLe⟩ :=
    pfaIter_stage_kappa_eq_of_lt M hSC hfM hlamM hU hκLt hStageLt
  exact ⟨hκLt, hjP, hjLe, hStageκP, hStageκLe, fun p hp =>
    hjFix p (pfaIterPoset_subset_vStageIn M hSC hfM hfFunc hp)⟩

/-! ### Part 4B: `κ`-cc Cardinal Preservation, Two-Way Name Mixing, and Ultrapower Properness -/

/-- Two-way name mixing: given `p₀ ∈ P` and two `P`-names `σ, τ`, `mixTwo poset p₀ σ τ` is a
`P`-name that evaluates to `val G σ` when `p₀ ∈ G` and to `val G τ` when `p₀ ∉ G`! -/
def mixTwo {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (p₀ σ τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ x ∈ dom σ, ∃ r ∈ poset.P, poset.Le r p₀ ∧
      ∃ s ∈ poset.P, ZFSet.pair x s ∈ σ ∧ poset.Le r s ∧ pr = ZFSet.pair x r)
    (ZFSet.prod (dom σ) poset.P) ∪
  ZFSet.sep (fun pr => ∃ x ∈ dom τ, ∃ r ∈ poset.P,
      (¬ ∃ w ∈ poset.P, poset.Le w r ∧ poset.Le w p₀) ∧
      ∃ s ∈ poset.P, ZFSet.pair x s ∈ τ ∧ poset.Le r s ∧ pr = ZFSet.pair x r)
    (ZFSet.prod (dom τ) poset.P)

theorem mixTwo_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}}
    (hp₀M : p₀ ∈ M) (hσM : σ ∈ M) (hτM : τ ∈ M) :
    mixTwo poset p₀ σ τ ∈ M := by
  have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ x ∈ ρ 1, ∃ r ∈ ρ 2, ZFSet.pair r (ρ 3) ∈ ρ 4 ∧
        ∃ s ∈ ρ 2, ZFSet.pair x s ∈ ρ 5 ∧ ZFSet.pair r s ∈ ρ 4 ∧ ρ 0 = ZFSet.pair x r) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 5 6).and
      (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 8).and
        ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.isPair 2 1 3))))))
  have hD1 := hRaw1.toDefinable1 (M := M) [dom σ, poset.P, p₀, poset.le, σ] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact dom_mem hσM
    · exact poset.P_mem
    · exact hp₀M
    · exact poset.le_mem
    · exact hσM)
  have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ x ∈ ρ 1, ∃ r ∈ ρ 2, (¬ ∃ w ∈ ρ 2, ZFSet.pair w r ∈ ρ 4 ∧ ZFSet.pair w (ρ 3) ∈ ρ 4) ∧
        ∃ s ∈ ρ 2, ZFSet.pair x s ∈ ρ 5 ∧ ZFSet.pair r s ∈ ρ 4 ∧ ρ 0 = ZFSet.pair x r) :=
    PureDelta0.bex 1 (PureDelta0.bex 3
      (((PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.pair_mem 0 6 7))).not).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 8).and
          ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.isPair 2 1 3))))))
  have hD2 := hRaw2.toDefinable1 (M := M) [dom τ, poset.P, p₀, poset.le, τ] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact dom_mem hτM
    · exact poset.P_mem
    · exact hp₀M
    · exact poset.le_mem
    · exact hτM)
  exact TransitiveModel.union_mem
    (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) (TransitiveModel.prod_mem (dom_mem hσM) poset.P_mem))
    (TransitiveModel.sep_mem_of_definable (hD2.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem))

theorem isName_mixTwo {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}}
    (hσN : IsName poset.P σ) (hτN : IsName poset.P τ) :
    IsName poset.P (mixTwo poset p₀ σ τ) := by
  rw [isName_iff]
  intro pr hpr
  rcases ZFSet.mem_union.mp hpr with h1 | h2
  · obtain ⟨_, x, _, r, hrP, _, s, _, hxs, _, rfl⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨x', s', hEq, _, hxN⟩ := (isName_iff.mp hσN) _ hxs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨x, r, rfl, hrP, hxN⟩
  · obtain ⟨_, x, _, r, hrP, _, s, _, hxs, _, rfl⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨x', s', hEq, _, hxN⟩ := (isName_iff.mp hτN) _ hxs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨x, r, rfl, hrP, hxN⟩

theorem val_mixTwo_of_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (hp₀G : p₀ ∈ G) :
    val G (mixTwo poset p₀ σ τ) = val G σ := by
  ext y; rw [mem_val, mem_val]
  constructor
  · rintro ⟨x, r, hxr, hrG, rfl⟩
    rcases ZFSet.mem_union.mp hxr with h1 | h2
    · obtain ⟨_, x', _, r', _, _, s, hsP, hxs, hrs, hEq⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact ⟨x, s, hxs, hG.upward hrG hsP hrs, rfl⟩
    · obtain ⟨_, _, _, r', _, hIncomp, _, _, _, _, hEq⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
      exact (hIncomp ⟨w, hG.subset hwG, hwr, hwp₀⟩).elim
  · rintro ⟨x, s, hxs, hsG, rfl⟩
    obtain ⟨r, hrG, hrp₀, hrs⟩ := hG.directed hp₀G hsG
    have hxDom : x ∈ dom σ := mem_dom.mpr ⟨s, hxs⟩
    exact ⟨x, r, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hG.subset hrG⟩, x, hxDom, r, hG.subset hrG, hrp₀,
       s, hG.subset hsG, hxs, hrs, rfl⟩)), hrG, rfl⟩

theorem val_mixTwo_of_notMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hp₀P : p₀ ∈ poset.P) (hG : IsGeneric poset G) (hp₀Not : p₀ ∉ G) :
    val G (mixTwo poset p₀ σ τ) = val G τ := by
  have hp₀M : p₀ ∈ M := TransitiveModel.trans poset.P_mem hp₀P
  -- Show there exists `r₀ ∈ G` incompatible with `p₀`.
  let D := ZFSet.sep (fun q => poset.Le q p₀ ∨ ¬ ∃ w ∈ poset.P, poset.Le w q ∧ poset.Le w p₀)
    poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨
        ¬ ∃ w ∈ ρ 3, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w (ρ 1) ∈ ρ 2) :=
      (PureDelta0.pair_mem 0 1 2).or
        ((PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))).not)
    have hD := hRaw.toDefinable1 (M := M) [p₀, poset.le, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> [exact hp₀M; exact poset.le_mem; exact poset.P_mem])
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  have hDDense : poset.IsDense D := fun q hqP => by
    by_cases hC : ∃ w ∈ poset.P, poset.Le w q ∧ poset.Le w p₀
    · obtain ⟨w, hwP, hwq, hwp₀⟩ := hC
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl hwp₀⟩, hwq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr hC⟩, poset.le_refl q hqP⟩
  obtain ⟨r₀, hr₀G, hr₀D⟩ := hG.meets_dense D hDM hDDense
  have hr₀Incomp : ¬ ∃ w ∈ poset.P, poset.Le w r₀ ∧ poset.Le w p₀ := by
    rcases (ZFSet.mem_sep.mp hr₀D).2 with hle | hInc
    · exact (hp₀Not (hG.upward hr₀G hp₀P hle)).elim
    · exact hInc
  ext y; rw [mem_val, mem_val]
  constructor
  · rintro ⟨x, r, hxr, hrG, rfl⟩
    rcases ZFSet.mem_union.mp hxr with h1 | h2
    · obtain ⟨_, _, _, r', _, hrp₀, _, _, _, _, hEq⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (hp₀Not (hG.upward hrG hp₀P hrp₀)).elim
    · obtain ⟨_, x', _, r', _, _, s, hsP, hxs, hrs, hEq⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact ⟨x, s, hxs, hG.upward hrG hsP hrs, rfl⟩
  · rintro ⟨x, s, hxs, hsG, rfl⟩
    obtain ⟨r, hrG, hrr₀, hrs⟩ := hG.directed hr₀G hsG
    have hrIncomp : ¬ ∃ w ∈ poset.P, poset.Le w r ∧ poset.Le w p₀ := fun ⟨w, hwP, hwr, hwp₀⟩ =>
      hr₀Incomp ⟨w, hwP, hwr.trans hrr₀, hwp₀⟩
    have hxDom : x ∈ dom τ := mem_dom.mpr ⟨s, hxs⟩
    exact ⟨x, r, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hG.subset hrG⟩, x, hxDom, r, hG.subset hrG, hrIncomp,
       s, hG.subset hsG, hxs, hrs, rfl⟩)), hrG, rfl⟩

/-- **Mixing Proper Poset Names**: given any proper forcing poset `Q` in `M[G]` (for `P` with
`P.one = ∅`), there exist `P`-names `QP', Qle', Qone' ∈ M` forced by `∅` to be a proper forcing
poset (`IsGoodStageTriple M P.P P.le QP' Qle' Qone'`) whose `G`-evaluations equal `Q.P, Q.le,
Q.one`! -/
theorem mixProperPosetNames (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hOne : poset.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (Q : ForcingPoset (M.extend poset hG).carrier)
    (hProper : IsProperIn (M.extend poset hG).carrier Q) :
    ∃ QP' Qle' Qone', QP' ∈ M.carrier ∧ Qle' ∈ M.carrier ∧ Qone' ∈ M.carrier ∧
      IsGoodStageTriple M.carrier poset.P poset.le QP' Qle' Qone' ∧
      val G QP' = Q.P ∧ val G Qle' = Q.le ∧ val G Qone' = Q.one := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  obtain ⟨σP, hσPM, hσPN, hValP⟩ := Q.P_mem
  obtain ⟨σLe, hσLeM, hσLeN, hValLe⟩ := Q.le_mem
  obtain ⟨σOne, hσOneM, hσOneN, hValOne⟩ := Q.one_mem
  let ρ : ℕ → ZFSet.{u} := envCons σP (envCons σLe (envCons σOne (fun _ => ∅)))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσPM | 1 => hσLeM | 2 => hσOneM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hσPN | 1 => hσLeN | 2 => hσOneN | _ + 3 => isName_empty poset.P
  have hRealG : Realize (M.extend poset hG).carrier
      (ZFFormula.isProperPosetF 0 1 2) (val G ∘ ρ) := by
    rw [realize_isProperPosetF (by simpa [ρ, hValP] using Q.P_mem)
      (by simpa [ρ, hValLe] using Q.le_mem) (by simpa [ρ, hValOne] using Q.one_mem)]
    have hRawQ : IsRawForcingPoset ((val G ∘ ρ) 0) ((val G ∘ ρ) 1) ((val G ∘ ρ) 2) := by
      simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, hValP, hValLe, hValOne]
      exact ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
        fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2, Q.le_one⟩
    refine ⟨hRawQ, ?_⟩
    have hQEq : mkForcingPosetOfRaw (by simpa [ρ, hValP] using Q.P_mem)
        (by simpa [ρ, hValLe] using Q.le_mem) (by simpa [ρ, hValOne] using Q.one_mem) hRawQ = Q :=
      forcingPoset_ext hValP hValLe hValOne
    rw [hQEq]; exact hProper
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isProperPosetF 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h0P : (∅ : ZFSet.{u}) ∈ poset.P := hOne ▸ poset.one_mem_P
  let QP' := mixTwo poset p₀ σP trivQP
  let Qle' := mixTwo poset p₀ σLe trivQle
  let Qone' := mixTwo poset p₀ σOne trivQone
  have hQP'M : QP' ∈ M.carrier := mixTwo_mem poset hp₀M hσPM trivQP_mem
  have hQle'M : Qle' ∈ M.carrier := mixTwo_mem poset hp₀M hσLeM trivQle_mem
  have hQone'M : Qone' ∈ M.carrier := mixTwo_mem poset hp₀M hσOneM (TransitiveModel.empty_mem _)
  have hQP'N : IsName poset.P QP' := isName_mixTwo poset hσPN (isName_check h0P _)
  have hQle'N : IsName poset.P Qle' := isName_mixTwo poset hσLeN (isName_check h0P _)
  have hQone'N : IsName poset.P Qone' := isName_mixTwo poset hσOneN (isName_empty poset.P)
  have hRawP : IsRawForcingPoset poset.P poset.le ∅ :=
    ⟨h0P, poset.le_subset, poset.le_refl, fun _ _ _ _ _ _ h1 h2 => poset.le_trans h1 h2,
     hOne ▸ poset.le_one⟩
  have hPEq : mkForcingPosetOfRaw poset.P_mem poset.le_mem (TransitiveModel.empty_mem M.carrier)
      hRawP = poset := forcingPoset_ext rfl rfl hOne.symm
  refine ⟨QP', Qle', Qone', hQP'M, hQle'M, hQone'M,
    ⟨poset.P_mem, poset.le_mem, hRawP, hQP'N, hQle'N, hQone'N, ?_⟩,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValP,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValLe,
    (val_mixTwo_of_mem poset hG hp₀G).trans hValOne⟩
  rw [hPEq]
  let ρ' : ℕ → ZFSet.{u} := envCons QP' (envCons Qle' (envCons Qone' (fun _ => ∅)))
  have hρ'M : ∀ i, ρ' i ∈ M.carrier := fun
    | 0 => hQP'M | 1 => hQle'M | 2 => hQone'M | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρ'N : ∀ i, IsName poset.P (ρ' i) := fun
    | 0 => hQP'N | 1 => hQle'N | 2 => hQone'N | _ + 3 => isName_empty poset.P
  refine (forces_iff_forall_generic M poset (ZFFormula.isProperPosetF 0 1 2) h0P hρ'M hρ'N).mpr ?_
  intro H hH _
  have : TransitiveModel (genericExtension M.carrier poset.P H) := (M.extend poset hH).model
  by_cases hp₀H : p₀ ∈ H
  · have hEnv : (val H ∘ ρ') = (val H ∘ ρ) := by
      funext i; rcases i with _ | _ | _ | i
      · exact val_mixTwo_of_mem poset hH hp₀H
      · exact val_mixTwo_of_mem poset hH hp₀H
      · exact val_mixTwo_of_mem poset hH hp₀H
      · rfl
    rw [hEnv]
    exact (truth_lemma hH (ZFFormula.isProperPosetF 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
  · have hEnv : (val H ∘ ρ') = envCons ({∅} : ZFSet.{u})
        (envCons ({ZFSet.pair ∅ ∅} : ZFSet.{u}) (envCons (∅ : ZFSet.{u}) (fun _ => ∅))) := by
      funext i; rcases i with _ | _ | _ | i
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans
          (val_check (hOne ▸ hH.one_mem) _)
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans
          (val_check (hOne ▸ hH.one_mem) _)
      · exact (val_mixTwo_of_notMem poset hp₀P hH hp₀H).trans (val_empty H)
      · exact val_empty H
    rw [hEnv]
    have h0MH : (∅ : ZFSet.{u}) ∈ (M.extend poset hH).carrier := TransitiveModel.empty_mem _
    have hPMH : ({∅} : ZFSet.{u}) ∈ (M.extend poset hH).carrier :=
      TransitiveModel.singleton_mem h0MH
    have hLeMH : ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∈ (M.extend poset hH).carrier :=
      TransitiveModel.singleton_mem (TransitiveModel.pair_mem h0MH h0MH)
    rw [realize_isProperPosetF hPMH hLeMH h0MH]
    have hRawT : IsRawForcingPoset ({∅} : ZFSet.{u}) ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ∅ :=
      ⟨ZFSet.mem_singleton.mpr rfl,
       fun z hz => by
          rw [ZFSet.mem_singleton.mp hz]
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩,
       fun p hp => by rw [ZFSet.mem_singleton.mp hp]; exact ZFSet.mem_singleton.mpr rfl,
       fun p hp q _ r hr _ _ => by
         rw [ZFSet.mem_singleton.mp hp, ZFSet.mem_singleton.mp hr]
         exact ZFSet.mem_singleton.mpr rfl,
       fun p hp => by rw [ZFSet.mem_singleton.mp hp]; exact ZFSet.mem_singleton.mpr rfl⟩
    refine ⟨hRawT, isProperIn_of_hasCCC (M := genericExtension M.carrier poset.P H)
      (mkForcingPosetOfRaw hPMH hLeMH h0MH hRawT) (fun A hAM hAnti =>
        hasInjectionIn_trans hAM hPMH TransitiveModel.omega_mem
          (hasInjectionIn_of_subset hAM hAnti.1)
          (hasInjectionIn_of_subset hPMH fun z hz => by
            rw [ZFSet.mem_singleton.mp hz]; exact zfNat_mem_omega 0))⟩

/-! #### Part 4B.3: Ultrapower Extension Closure (`H(λ^+)^{M[G']} ⊆ N_U[G']`) -/

private theorem check_inj_pfa {one x y : ZFSet.{u}} (h : check one x = check one y) : x = y := by
  have h1 := val_check (G := ({one} : Set ZFSet.{u})) (Set.mem_singleton one) x
  have h2 := val_check (G := ({one} : Set ZFSet.{u})) (Set.mem_singleton one) y
  rw [← h1, h, h2]

theorem subCheckPool_subset_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ A : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPH : poset.P ∈ heredCardLtIn M θ) (hAH : A ∈ heredCardLtIn M θ) :
    ∀ τ ∈ subCheckPool poset A, τ ∈ heredCardLtIn M θ := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  have hOneH : poset.one ∈ heredCardLtIn M θ := hHTrans _ hPH poset.one_mem_P
  have hCkH : check poset.one A ∈ heredCardLtIn M θ :=
    check_mem_heredCardLtIn hθM hθReg hWθ hOneH hAH
  have hDomH : dom (check poset.one A) ∈ heredCardLtIn M θ := by
    have hDomM := dom_mem (check_mem poset.one_mem hAM)
    have hDomSub : dom (check poset.one A) ⊆ heredCardLtIn M θ := fun π hπ => by
      obtain ⟨p, hπp⟩ := mem_dom.mp hπ
      have hPrH := hHTrans _ hCkH hπp
      have hSingH : {π} ∈ heredCardLtIn M θ :=
        hHTrans _ hPrH (ZFSet.mem_insert {π} { {π, p} })
      exact hHTrans _ hSingH (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨μ, hμθ, hAμ⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hAH
    have hDomInj : HasInjectionIn M (dom (check poset.one A)) A := by
      have hCkDef := definable2_check (M := M) poset.one_mem
      let proj := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ π ∈ dom (check poset.one A),
          π = check poset.one a ∧ pr = ZFSet.pair π a) (ZFSet.prod (dom (check poset.one A)) A)
      have hProjM : proj ∈ M := by
        have hP : Definable1 M (fun pr => ∃ a ∈ A, ∃ π ∈ dom (check poset.one A),
            π = check poset.one a ∧ pr = ZFSet.pair π a) :=
          (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hAM
            (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hDomM
              ((hCkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (Delta0Pred.isPair (TransitiveModel.trans (M := M))
                  (TransitiveModel.nonempty (M := M)) 0 1 2).toDefinable))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hDomM hAM)
      refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun π hπ => ?_⟩, fun π₁ _ π₂ _ a _ h1 h2 => ?_⟩
      · obtain ⟨a, haA, rfl⟩ := mem_dom_check_iff.mp hπ
        refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hπ, haA⟩, a, haA, _, hπ, rfl, rfl⟩,
          fun a' ha' => ?_⟩
        obtain ⟨_, a'', _, π', _, hEq, hPr⟩ := ZFSet.mem_sep.mp ha'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
        exact check_inj_pfa hEq.symm
      · obtain ⟨_, a₁, _, _, _, hE1, hP1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, a₂, _, _, _, hE2, hP2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
        exact hE1.trans hE2.symm
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hDomM hDomSub
      ⟨μ, hμθ, hasInjectionIn_trans hDomM hAM (TransitiveModel.trans hθM hμθ) hDomInj hAμ⟩
  have hProdH := prod_mem_heredCardLtIn hθM hθReg hWθ hDomH hPH
  intro τ hτ
  obtain ⟨hτM, hτSub⟩ := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem
    (dom_mem (check_mem poset.one_mem hAM)) poset.P_mem)).mp hτ
  exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hτM hProdH hτSub

/-- If `poset.P, poset.le ∈ H(λ^+)^M`, then every `N_U`-generic filter `G'` for `poset` is also
`M`-generic for `poset`. -/
theorem isGeneric_of_ultrapower_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG' : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G') :
    IsGeneric poset G' := by
  have : TransitiveModel M.carrier := M.model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCard := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  refine ⟨⟨hG'.subset, hG'.one_mem, hG'.upward, hG'.directed⟩, fun D hDM hDense => ?_⟩
  have hDH : D ∩ poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subset_mem_heredCardLtIn_of_mem hθM hθCard
      (TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.mem_const poset.P_mem 0).toDefinable.of_iff fun _ _ => Iff.rfl) hDM)
      hPH (fun z hz => (ZFSet.mem_sep.mp hz).2)
  have hDN : D ∩ poset.P ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hDH
  have hDense' :
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier).IsDense (D ∩ poset.P) := by
    intro p hp
    obtain ⟨q, hqD, hqp⟩ := hDense p hp
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqD, hqp.mem_left⟩, hqp⟩
  obtain ⟨q, hqG, hqDP⟩ := hG'.meets_dense (D ∩ poset.P) hDN hDense'
  exact ⟨q, hqG, (ZFSet.mem_sep.mp hqDP).1⟩

/-- If `A, poset.P ∈ H(λ^+)^M` (`λ` infinite cardinal in `M`), then every subset `Y ⊆ A` in `M[G']`
already belongs to `N_U[G']`! -/
theorem subset_mem_ultrapower_extension (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U A Y : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hAH : A ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}} (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G')
    (hYMG : Y ∈ genericExtension M.carrier poset.P G') (hYSub : Y ⊆ A) :
    Y ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  have : TransitiveModel M.carrier := M.model
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  obtain ⟨σ, hσM, hσN, rfl⟩ := hYMG
  let ρ : ℕ → ZFSet.{u} := envCons σ (envCons (check poset.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem poset.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check poset.one_mem_P A | _ + 2 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G') (ZFFormula.subset 0 1)
      (val G' ∘ ρ) := by
    rw [realize_subset (isTransitiveClass_genericExtension (TransitiveModel.trans (M := M.carrier))
      poset.P G') ⟨σ, hσM, hσN, rfl⟩]
    simpa [ρ, val_check hG'_M.one_mem] using hYSub
  obtain ⟨r, hrG', hrF⟩ := (truth_lemma hG'_M (ZFFormula.subset 0 1) hρM hρN).mp hRealG
  have hrSub : ∀ (H : Set ZFSet.{u}), IsGeneric poset H → r ∈ H → val H σ ⊆ A := fun H hH hrH => by
    have hR := (truth_lemma hH (ZFFormula.subset 0 1) hρM hρN).mpr ⟨r, hrH, hrF⟩
    rw [realize_subset (isTransitiveClass_genericExtension (TransitiveModel.trans (M := M.carrier))
      poset.P H) ⟨σ, hσM, hσN, rfl⟩] at hR
    simpa only [ge_iff_le, Function.comp_apply, envCons_zero, envCons_succ, val_check hH.one_mem,
        ρ] using hR
  obtain ⟨τ, hτPool, hτEq⟩ := exists_subCheckPool_eq M poset hAM (hG'_M.subset hrG') hσM hσN hrSub
  have hτH : τ ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subCheckPool_subset_heredCardLtIn poset hθM hθReg hWθ hPH hAH τ hτPool
  have hτN : τ ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU τ hτH
  have hτName : IsName poset.P τ := isName_of_mem_subCheckPool poset hAM hτPool
  have hValEq : val G' τ = val G' σ :=
    (truth_eq hG'_M ((mem_heredCardLtIn hθM hθReg.1).mp hτH).1 hσM hτName hσN).mpr ⟨r, hrG', hτEq⟩
  exact ⟨τ, hτN, hτName, hValEq⟩

/-- Well-founded rank collapse step for a relation `(S, E)` inside a transitive model `N`. -/
private def relCollapseStep (N : Set ZFSet.{u}) [TransitiveModel N] (S E : ZFSet.{u})
    (_α r : ZFSet.{u}) : ZFSet.{u} :=
  let U := ZFSet.sUnion (ran r)
  ZFSet.sep (fun pr => ∃ a ∈ S, ∃ z ∈ TransitiveModel.powersetIn N (ran U),
      pr = ZFSet.pair a z ∧
      (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ ran U, ZFSet.pair b w ∈ U) ∧
      (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ U) ∧
      (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ ran U, ZFSet.pair b w ∈ U → w ∈ z))
    (ZFSet.prod S (TransitiveModel.powersetIn N (ran U)))

private theorem relCollapseStep_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {S E α r : ZFSet.{u}} (hSN : S ∈ N) (hEN : E ∈ N) (hrN : r ∈ N) :
    relCollapseStep N S E α r ∈ N := by
  unfold relCollapseStep
  let U := ZFSet.sUnion (ran r)
  have hUN : U ∈ N := TransitiveModel.sUnion_mem (ran_mem hrN)
  have hRanUN : ran U ∈ N := ran_mem hUN
  have hPowN : TransitiveModel.powersetIn N (ran U) ∈ N := TransitiveModel.powersetIn_mem hRanUN
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∃ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5) ∧
        (∀ w ∈ z, ∃ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 ∧ ZFSet.pair b w ∈ ρ 5) ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∀ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5 → w ∈ z)) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
          (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 9)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 9)))).and
          (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 0 2)))))))))
  have hD := hRaw.toDefinable1 (M := N) [S, TransitiveModel.powersetIn N (ran U), E, ran U, U]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact Iff.rfl) (TransitiveModel.prod_mem hSN hPowN)

private theorem definable3_relCollapseStep {N : Set ZFSet.{u}} [TransitiveModel N]
    {S E : ZFSet.{u}} (hSN : S ∈ N) (hEN : E ∈ N) :
    Definable3 N (fun α r y => y = relCollapseStep N S E α r) := by
  have hT := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  have hUDef : Definable2 N (fun r U => U = ZFSet.sUnion (ran r)) := by
    have hMemU : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pr ∈ ρ 1, ∃ a b, pr = ZFSet.pair a b ∧ ρ 0 ∈ b) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 0))
    have hAll : Definable2 N (fun r U =>
        ∀ u ∈ N, u ∈ U ↔ ∃ pr ∈ r, ∃ a b, pr = ZFSet.pair a b ∧ u ∈ b) :=
      (DefinablePred.all
        ((Delta0Pred.mem hNe 0 2).toDefinable.iff
          (hMemU.toDefinablePred (M := N)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine hAll.of_iff fun ρ hρ => ?_
    constructor
    · intro h; ext u; rw [ZFSet.mem_sUnion]
      constructor
      · intro hu
        obtain ⟨pr, hpr, a, b, hEq, hub⟩ := (h u (hT (hρ 1) hu)).mp hu
        exact ⟨b, mem_ran.mpr ⟨a, hEq ▸ hpr⟩, hub⟩
      · rintro ⟨b, hb, hub⟩
        have huN := hT (hT (ran_mem (hρ 0)) hb) hub
        obtain ⟨a, hab⟩ := mem_ran.mp hb
        exact (h u huN).mpr ⟨ZFSet.pair a b, hab, a, b, rfl, hub⟩
    · intro hEq u _; dsimp only at hEq; rw [hEq, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, hb, hub⟩ => let ⟨a, hab⟩ := mem_ran.mp hb; ⟨_, hab, a, b, rfl, hub⟩,
        fun ⟨pr, hpr, a, b, hEq, hub⟩ => ⟨b, mem_ran.mpr ⟨a, hEq ▸ hpr⟩, hub⟩⟩
  have hRDef : Definable2 N (fun U R => R = ran U) := by
    have hMemR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pr ∈ ρ 1, ∃ a b, pr = ZFSet.pair a b ∧ ρ 0 = b) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.eq 3 0))
    have hAll : Definable2 N (fun U R =>
        ∀ w ∈ N, w ∈ R ↔ ∃ pr ∈ U, ∃ a b, pr = ZFSet.pair a b ∧ w = b) :=
      (DefinablePred.all
        ((Delta0Pred.mem hNe 0 2).toDefinable.iff
          (hMemR.toDefinablePred (M := N)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine hAll.of_iff fun ρ hρ => ?_
    constructor
    · intro h; ext w; rw [mem_ran]
      exact ⟨fun hw => let ⟨pr, hpr, a, b, hEq, hwEq⟩ := (h w (hT (hρ 1) hw)).mp hw
          ⟨a, hwEq.symm ▸ hEq ▸ hpr⟩,
        fun ⟨a, haw⟩ => (h w (hT (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, haw⟩))).mpr
          ⟨_, haw, a, w, rfl, rfl⟩⟩
    · intro hEq w _; dsimp only at hEq; rw [hEq, mem_ran]
      exact ⟨fun ⟨a, haw⟩ => ⟨_, haw, a, w, rfl, rfl⟩,
        fun ⟨pr, hpr, a, b, hEq, hwEq⟩ => ⟨a, hwEq.symm ▸ hEq ▸ hpr⟩⟩
  have hPowDef : Definable2 N (fun R P => P = TransitiveModel.powersetIn N R) := by
    refine ⟨ZFFormula.isPowersetF 0 2, fun _ => ∅, fun _ => TransitiveModel.empty_mem N,
      fun ρ hρ => ?_⟩
    have h0 : interleave ρ (fun _ => ∅) 0 = ρ 0 := interleave_even ρ _ 0
    have h2 : interleave ρ (fun _ => ∅) 2 = ρ 1 := interleave_even ρ _ 1
    rw [realize_isPowersetF (h0.symm ▸ hρ 0) (h2.symm ▸ hρ 1), h0, h2]
  have hClause : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∃ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5) ∧
        (∀ w ∈ z, ∃ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 ∧ ZFSet.pair b w ∈ ρ 5) ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∀ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5 → w ∈ z)) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
          (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 9)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 9)))).and
          (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 0 2)))))))))
  have hClauseSE : DefinablePred N (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ S, ∃ z ∈ ρ 1, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ ρ 2, ZFSet.pair b w ∈ ρ 3) ∧
        (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ ρ 3) ∧
        (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ ρ 2, ZFSet.pair b w ∈ ρ 3 → w ∈ z)) :=
    (((hClause.toDefinablePred (M := N)).reindex
      (fun | 0 => 2 | 1 => 0 | 2 => 3 | 3 => 1 | 4 => 4 | 5 => 5 | n => n)).spec hSN |>.spec
      hEN).of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hBody : DefinablePred N (fun ρ : ℕ → ZFSet.{u} =>
      ∃ U ∈ N, U = ZFSet.sUnion (ran (ρ 1)) ∧
      ∃ R ∈ N, R = ran U ∧
      ∃ P ∈ N, P = TransitiveModel.powersetIn N R ∧
      ∀ pr ∈ N, pr ∈ ρ 2 ↔
        (∃ a ∈ S, ∃ z ∈ P, pr = ZFSet.pair a z ∧
          (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ R, ZFSet.pair b w ∈ U) ∧
          (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ U) ∧
          (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ R, ZFSet.pair b w ∈ U → w ∈ z))) :=
    (DefinablePred.ex
      ((hUDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hPowDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (DefinablePred.all
                  ((Delta0Pred.mem hNe 0 6).toDefinable.iff
                    (hClauseSE.reindex
                      (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hBody.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨U, _, rfl, R, _, rfl, P, _, rfl, hAll⟩
    ext pr
    constructor
    · intro hpr
      obtain ⟨a, haS, z, hzP, rfl, h1, h2, h3⟩ := (hAll pr (hT (hρ 2) hpr)).mp hpr
      unfold relCollapseStep
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haS, hzP⟩, a, haS, z, hzP, rfl, h1, h2, h3⟩
    · intro hpr
      have hStepN := relCollapseStep_mem (α := ρ 0) hSN hEN (hρ 1)
      unfold relCollapseStep at hpr
      obtain ⟨_, a, haS, z, hzP, rfl, h1, h2, h3⟩ := ZFSet.mem_sep.mp hpr
      exact (hAll _ (hT hStepN hpr)).mpr ⟨a, haS, z, hzP, rfl, h1, h2, h3⟩
  · intro hEq; dsimp only at hEq ⊢
    have hUN := TransitiveModel.sUnion_mem (ran_mem (hρ 1))
    have hRN := ran_mem hUN
    have hPN := TransitiveModel.powersetIn_mem hRN
    refine ⟨ZFSet.sUnion (ran (ρ 1)), hUN, rfl, ran (ZFSet.sUnion (ran (ρ 1))), hRN, rfl,
      TransitiveModel.powersetIn N (ran (ZFSet.sUnion (ran (ρ 1)))), hPN, rfl, fun pr _ => ?_⟩
    rw [hEq]; unfold relCollapseStep; rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, rest⟩ => rest,
      fun ⟨a, haS, z, hzP, hE, h1, h2, h3⟩ =>
        ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨haS, hzP⟩, a, haS, z, hzP, hE, h1, h2, h3⟩⟩

theorem val_rank_le (G : Set ZFSet.{u}) : ∀ τ : ZFSet.{u}, (val G τ).rank ≤ τ.rank := by
  intro τ
  induction τ using (InvImage.wf ZFSet.rank wellFounded_lt).induction with
  | h τ ih =>
    rw [ZFSet.rank_le_iff]
    intro y hy
    obtain ⟨σ, p, hσp, _, rfl⟩ := mem_val.mp hy
    have hστ : σ.rank < τ.rank :=
      (ZFSet.rank_lt_of_mem (ZFSet.mem_singleton.mpr rfl : σ ∈ ({σ} : ZFSet.{u}))).trans
        ((ZFSet.rank_lt_of_mem (ZFSet.mem_insert {σ} { {σ, p} } : {σ} ∈ ZFSet.pair σ p)).trans
          (ZFSet.rank_lt_of_mem hσp))
    exact lt_of_le_of_lt (ih σ hστ) hστ

private theorem relCollapse_mem_of_iso {N : Set ZFSet.{u}} [TransitiveModel N]
    {T S₀ E ι lam : ZFSet.{u}} (hTTrans : T.IsTransitive)
    (hS₀N : S₀ ∈ N) (hEN : E ∈ N) (hιInj : IsInjection T lam ι) (hS₀Eq : S₀ = ran ι)
    (hMemE : ∀ y ∈ T, ∀ z ∈ T, ZFSet.pair (apply ι y) (apply ι z) ∈ E ↔ y ∈ z)
    (hRkN : ∀ y ∈ T, y.rank.toZFSet ∈ N) :
    ∀ y ∈ T, y ∈ N := by
  have hιFn : IsFunction ι := isFunction_of_isFunc hιInj.1
  have hιDom : dom ι = T := dom_eq_of_isFunc hιInj.1
  let F := wfRec (relCollapseStep N S₀ E)
  have hFUniq : ∀ α, ∀ y ∈ T, ∀ z, ZFSet.pair (apply ι y) z ∈ F α → z = y := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro y hyT z hyz
      rw [show F α = relCollapseStep N S₀ E α (wfRecGraph (relCollapseStep N S₀ E) α) from
        wfRec_eq _ α] at hyz
      unfold relCollapseStep at hyz
      obtain ⟨_, a, _, z', _, hPrEq, _, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hyz
      obtain ⟨haEq, rfl⟩ := ZFSet.pair_inj.mp hPrEq
      ext w
      constructor
      · intro hwz
        obtain ⟨b, hbS, hba, hbwU⟩ := hFwd w hwz
        obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', hβα, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [ih β hβα u huT w (hbEq ▸ hbwS)]
        exact (hMemE u huT y hyT).mp (hbEq ▸ haEq ▸ hba)
      · intro hwy
        have hwT : w ∈ T := hTTrans y hyT hwy
        have hba : ZFSet.pair (apply ι w) (apply ι y) ∈ E := (hMemE w hwT y hyT).mpr hwy
        have hwaS : apply ι w ∈ S₀ :=
          hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩
        obtain ⟨_, a', _, _, _, hPrEq', hPred, _, _⟩ := ZFSet.mem_sep.mp hyz
        obtain ⟨ha'Eq, _⟩ := ZFSet.pair_inj.mp hPrEq'
        obtain ⟨w', hw'Ran, hww'U⟩ := hPred (apply ι w) hwaS (ha'Eq ▸ hba)
        obtain ⟨S, hSRan, hww'S⟩ := ZFSet.mem_sUnion.mp hww'U
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', hβα, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ih β hβα w hwT w' hww'S) ▸ hBwd (apply ι w) hwaS (haEq ▸ hba) w' hw'Ran hww'U
  have hFHit : ∀ y ∈ T, y ∈ N ∧ ZFSet.pair (apply ι y) y ∈ F y.rank.toZFSet := by
    intro y; induction y using ZFSet.inductionOn with
    | h y ih =>
      intro hyT
      have hGrN := wfRecGraph_mem (fun _ _ _ hr => relCollapseStep_mem hS₀N hEN hr)
        (definable3_relCollapseStep hS₀N hEN) (hRkN y hyT)
      let U := ZFSet.sUnion (ran (wfRecGraph (relCollapseStep N S₀ E) y.rank.toZFSet))
      have hUN : U ∈ N := TransitiveModel.sUnion_mem (ran_mem hGrN)
      have hySubRanU : y ⊆ ran U := fun w hwy => by
        have hwT : w ∈ T := hTTrans y hyT hwy
        have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
        exact mem_ran.mpr ⟨apply ι w, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
          mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
          (ih w hwy hwT).2⟩⟩
      have hyaS : apply ι y ∈ S₀ :=
        hS₀Eq.symm ▸ mem_ran.mpr ⟨y, pair_apply_mem hιFn (hιDom.symm ▸ hyT)⟩
      have hyN : y ∈ N := by
        have hyEqSep : y = ZFSet.sep (fun w => ∃ b ∈ S₀,
            ZFSet.pair b (apply ι y) ∈ E ∧ ZFSet.pair b w ∈ U) (ran U) := by
          ext w; rw [ZFSet.mem_sep]
          constructor
          · intro hwy
            have hwT : w ∈ T := hTTrans y hyT hwy
            have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
              Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
            exact ⟨hySubRanU hwy, apply ι w,
              hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩,
              (hMemE w hwT y hyT).mpr hwy, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
                mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
                (ih w hwy hwT).2⟩⟩
          · rintro ⟨_, b, hbS, hba, hbwU⟩
            obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
            have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
            have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
            obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
            obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
            obtain ⟨β', _, hEq⟩ := mem_wfRecGraph.mp hβS
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
            exact (hFUniq β u huT w (hbEq ▸ hbwS)) ▸ (hMemE u huT y hyT).mp (hbEq ▸ hba)
        rw [hyEqSep]
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ b ∈ ρ 1, ZFSet.pair b (ρ 2) ∈ ρ 3 ∧ ZFSet.pair b (ρ 0) ∈ ρ 4) :=
          PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 5))
        have hD := hRaw.toDefinable1 (M := N) [S₀, apply ι y, E, U] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hS₀N
          · exact TransitiveModel.trans hS₀N hyaS
          · exact hEN
          · exact hUN)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (ran_mem hUN)
      refine ⟨hyN, ?_⟩
      rw [show F y.rank.toZFSet = relCollapseStep N S₀ E y.rank.toZFSet
        (wfRecGraph (relCollapseStep N S₀ E) y.rank.toZFSet) from wfRec_eq _ _]
      unfold relCollapseStep
      have hyPow : y ∈ TransitiveModel.powersetIn N (ran U) :=
        (TransitiveModel.mem_powersetIn (ran_mem hUN)).mpr ⟨hyN, hySubRanU⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyaS, hyPow⟩, apply ι y, hyaS, y, hyPow,
        rfl, fun b hbS hba => ?_, fun w hwy => ?_, fun b hbS hba w _ hbwU => ?_⟩
      · obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        have huy : u ∈ y := (hMemE u huT y hyT).mp (hbEq ▸ hba)
        have huRkMem : u.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨u.rank, ZFSet.rank_lt_of_mem huy, rfl⟩
        have hbuU : ZFSet.pair b u ∈ U := hbEq.symm ▸ ZFSet.mem_sUnion.mpr ⟨F u.rank.toZFSet,
          mem_ran.mpr ⟨u.rank.toZFSet, mem_wfRecGraph.mpr ⟨u.rank.toZFSet, huRkMem, rfl⟩⟩,
          (ih u huy huT).2⟩
        exact ⟨u, mem_ran.mpr ⟨b, hbuU⟩, hbuU⟩
      · have hwT : w ∈ T := hTTrans y hyT hwy
        have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
        exact ⟨apply ι w,
          hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩,
          (hMemE w hwT y hyT).mpr hwy, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
            mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
            (ih w hwy hwT).2⟩⟩
      · obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', _, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (hFUniq β u huT w (hbEq ▸ hbwS)) ▸ (hMemE u huT y hyT).mp (hbEq ▸ hba)
  exact fun y hyT => (hFHit y hyT).1

/-- Every set `x ∈ M[G']` whose transitive closure `tc {x}` injects into `λ` inside `M[G']`
already belongs to the ultrapower generic extension `N_U[G']`! -/
theorem mem_ultrapower_extension_of_hasInjectionIn_tc (M : CTM.{u})
    (poset : ForcingPoset M.carrier) {κ lam U x : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G')
    (hxMG : x ∈ genericExtension M.carrier poset.P G')
    (hTcInj : HasInjectionIn (genericExtension M.carrier poset.P G') (tc {x}) lam) :
    x ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  have : TransitiveModel M.carrier := M.model
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
  let MG := (M.extend poset hG'_M).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  let posetN : ForcingPoset N_U.carrier :=
    ⟨poset.P, poset.le, poset.one,
      heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
      heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
      TransitiveModel.trans (M := N_U.carrier)
        (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
        poset.one_mem_P,
      poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩
  let NG := (N_U.extend posetN hG'_N).carrier
  have : TransitiveModel NG := (N_U.extend posetN hG'_N).model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hlamθ : lam ∈ cardSuccIn M.carrier lam := mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1
  have hlamH : lam ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    ordinal_mem_heredCardLtIn hθM hθReg.1 hlamθ
  have hLamProdH := prod_mem_heredCardLtIn hθM hθReg hWθ hlamH hlamH
  let T := tc ({x} : ZFSet.{u})
  have hTMG : T ∈ MG := tc_mem (TransitiveModel.singleton_mem hxMG)
  have hxT : x ∈ T := subset_tc _ (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨ι, hιMG, hιInj⟩ := hTcInj
  have hιFn : IsFunction ι := isFunction_of_isFunc hιInj.1
  have hιDom : dom ι = T := dom_eq_of_isFunc hιInj.1
  let S₀ := ran ι
  have hS₀MG : S₀ ∈ MG := ran_mem hιMG
  have hS₀Sub : S₀ ⊆ lam := fun a ha =>
    let ⟨y, hya⟩ := mem_ran.mp ha; (ZFSet.pair_mem_prod.mp (hιInj.1.1 hya)).2
  have hS₀NG : S₀ ∈ NG :=
    subset_mem_ultrapower_extension M poset hSC hlamM hlamCard hWlam hU hPH hLeH hlamH hG'_N
      hS₀MG hS₀Sub
  let E := ZFSet.sep (fun pr => ∃ y ∈ T, ∃ z ∈ T, y ∈ z ∧
      pr = ZFSet.pair (apply ι y) (apply ι z)) (ZFSet.prod S₀ S₀)
  have hEMG : E ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ y ∈ ρ 1, ∃ z ∈ ρ 1, y ∈ z ∧
          ∃ a ∈ ρ 2, ZFSet.pair y a ∈ ρ 3 ∧ ∃ b ∈ ρ 2, ZFSet.pair z b ∈ ρ 3 ∧
            ρ 0 = ZFSet.pair a b) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.mem 1 0).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 1 0 4)))))))
    have hD := hRaw.toDefinable1 (M := MG) [T, S₀, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
      (TransitiveModel.prod_mem hS₀MG hS₀MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun y => and_congr_right fun hyT =>
      exists_congr fun z => and_congr_right fun hzT => and_congr_right fun _ => ?_
    have hyApp := pair_apply_mem hιFn (hιDom.symm ▸ hyT)
    have hzApp := pair_apply_mem hιFn (hιDom.symm ▸ hzT)
    exact ⟨fun ⟨a, _, hya, b, _, hzb, hEq⟩ => by
        rw [← apply_eq_of_mem hιFn hya, ← apply_eq_of_mem hιFn hzb] at hEq; exact hEq,
      fun hEq => ⟨apply ι y, mem_ran.mpr ⟨y, hyApp⟩, hyApp, apply ι z, mem_ran.mpr ⟨z, hzApp⟩,
        hzApp, hEq⟩⟩
  have hESub : E ⊆ ZFSet.prod lam lam := fun pr hpr => by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hS₀Sub ha, hS₀Sub hb⟩
  have hENG : E ∈ NG :=
    subset_mem_ultrapower_extension M poset hSC hlamM hlamCard hWlam hU hPH hLeH hLamProdH hG'_N
      hEMG hESub
  have hMemE : ∀ y ∈ T, ∀ z ∈ T,
      ZFSet.pair (apply ι y) (apply ι z) ∈ E ↔ y ∈ z := fun y hyT z hzT => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    have hya : apply ι y ∈ S₀ := mem_ran.mpr ⟨y, pair_apply_mem hιFn (hιDom.symm ▸ hyT)⟩
    have hza : apply ι z ∈ S₀ := mem_ran.mpr ⟨z, pair_apply_mem hιFn (hιDom.symm ▸ hzT)⟩
    refine ⟨fun ⟨_, y', hy'T, z', hz'T, hy'z', hEq⟩ => ?_,
      fun hyz => ⟨⟨hya, hza⟩, y, hyT, z, hzT, hyz, rfl⟩⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    exact (hιInj.apply_inj hyT hy'T h1) ▸ (hιInj.apply_inj hzT hz'T h2) ▸ hy'z'
  have hRkNG : ∀ y ∈ T, y.rank.toZFSet ∈ NG := fun y hyT => by
    obtain ⟨τy, hτyM, _, hValy⟩ := TransitiveModel.trans (M := MG) hTMG hyT
    have hyRkM : y.rank.toZFSet ∈ M.carrier := by
      rcases lt_or_eq_of_le (hValy ▸ val_rank_le G' τy) with hlt | hEq
      · exact TransitiveModel.trans (rank_toZFSet_mem hτyM)
          (Ordinal.mem_toZFSet_iff.mpr ⟨y.rank, hlt, rfl⟩)
      · rw [hEq]; exact rank_toZFSet_mem hτyM
    exact subset_genericExtension posetN hG'_N.one_mem
      (ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hyRkM (ZFSet.isOrdinal_toZFSet _))
  exact relCollapse_mem_of_iso (isTransitive_tc _) hS₀NG hENG hιInj rfl hMemE hRkNG x hxT

/-! #### Part 4B.4: Ultrapower Transfer of Properness (`isProperIn_ultrapower_transfer`) -/

/-- If `S ∈ M` consists of `P`-names and `Y ∈ M[G]` satisfies `Y ⊆ { val G σ | σ ∈ S }`, then
`HasInjectionIn M[G] Y S`. -/
theorem hasInjectionIn_of_subset_val_image (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {S Y : ZFSet.{u}}
    (hSM : S ∈ M.carrier) (hSNames : ∀ σ ∈ S, IsName poset.P σ)
    (hYMG : Y ∈ (M.extend poset hG).carrier) (hYSub : ∀ y ∈ Y, ∃ σ ∈ S, val G σ = y) :
    HasInjectionIn (M.extend poset hG).carrier Y S := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub := subset_genericExtension poset hG.one_mem
  have hSMG : S ∈ MG := hSub hSM
  rcases ZFSet.eq_empty_or_nonempty Y with rfl | ⟨y₀, hy₀⟩
  · exact ⟨∅, TransitiveModel.empty_mem MG,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩,
      fun x hx => (ZFSet.notMem_empty _ hx).elim⟩
  · -- Construct the `P`-name `E_S = { (opairName one (check one σ) σ, one) | σ ∈ S } ∈ M`.
    have hCkDef := definable2_check (M := M.carrier) poset.one_mem
    have hOpDef := definable3_opairName (M := M.carrier) poset.one_mem
    have hDef : Definable2 M.carrier (fun σ pr =>
        pr = ZFSet.pair (opairName poset.one (check poset.one σ) σ) poset.one) := by
      have hT := TransitiveModel.trans (M := M.carrier)
      have hNe := TransitiveModel.nonempty (M := M.carrier)
      have hEx : DefinablePred M.carrier (fun ρ =>
          ∃ c ∈ M.carrier, c = check poset.one (ρ 0) ∧
          ∃ op ∈ M.carrier, op = opairName poset.one c (ρ 0) ∧
          ρ 1 = ZFSet.pair op poset.one) :=
        (DefinablePred.ex
          ((hCkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hOpDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
                (((Delta0Pred.isPair hT hNe 0 1 2).reindex
                  (fun | 0 => 1 | 1 => 0 | 2 => 4 | n => n)).spec
                    poset.one_mem).toDefinable)))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact hEx.of_iff fun ρ hρ =>
        ⟨fun ⟨_, _, rfl, _, _, rfl, hE⟩ => hE, fun hE =>
          ⟨_, check_mem poset.one_mem (hρ 0), rfl, _,
           opairName_mem poset.one_mem (check_mem poset.one_mem (hρ 0)) (hρ 0), rfl, hE⟩⟩
    obtain ⟨ES, hESM, hESMem⟩ := TransitiveModel.replacement_of_definable hDef hSM
      (fun σ hσ => let hσM := TransitiveModel.trans hSM hσ
        ⟨_, ⟨TransitiveModel.pair_mem
          (opairName_mem poset.one_mem (check_mem poset.one_mem hσM) hσM) poset.one_mem, rfl⟩,
         fun _ ⟨_, hEq⟩ => hEq⟩)
    have hESName : IsName poset.P ES := by
      rw [isName_iff]; intro pr hpr
      obtain ⟨_, σ, hσS, rfl⟩ := (hESMem pr).mp hpr
      exact ⟨_, poset.one, rfl, poset.one_mem_P,
        isName_opairName poset.one_mem_P (isName_check poset.one_mem_P σ) (hSNames σ hσS)⟩
    let ev := val G ES
    have hevMG : ev ∈ MG := ⟨ES, hESM, hESName, rfl⟩
    have hevMem : ∀ pr, pr ∈ ev ↔ ∃ σ ∈ S, pr = ZFSet.pair σ (val G σ) := fun pr => by
      change pr ∈ val G ES ↔ _; rw [mem_val]
      constructor
      · rintro ⟨τ, p, hτp, _, rfl⟩
        obtain ⟨_, σ, hσS, hEq⟩ := (hESMem _).mp hτp
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨σ, hσS, (val_opairName hG.one_mem).trans (by rw [val_check hG.one_mem])⟩
      · rintro ⟨σ, hσS, rfl⟩
        exact ⟨opairName poset.one (check poset.one σ) σ, poset.one,
          (hESMem _).mpr ⟨TransitiveModel.pair_mem
            (opairName_mem poset.one_mem (check_mem poset.one_mem (TransitiveModel.trans hSM hσS))
              (TransitiveModel.trans hSM hσS)) poset.one_mem, σ, hσS, rfl⟩,
          hG.one_mem, (val_opairName hG.one_mem).trans (by rw [val_check hG.one_mem])⟩
    let g := ZFSet.sep (fun pr => ∃ σ ∈ S, ∃ y ∈ Y, pr = ZFSet.pair σ y ∧
        (ZFSet.pair σ y ∈ ev ∨ (y = y₀ ∧ ∀ z ∈ Y, ZFSet.pair σ z ∉ ev))) (ZFSet.prod S Y)
    have hgMG : g ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ σ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair σ y ∧
            (ZFSet.pair σ y ∈ ρ 3 ∨ (y = ρ 4 ∧ ∀ z ∈ ρ 2, ZFSet.pair σ z ∉ ρ 3))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 0 5).or
            ((PureDelta0.eq 0 6).and (PureDelta0.ball 4 (PureDelta0.pair_mem 2 0 6).not)))))
      have hD := hRaw.toDefinable1 (M := MG) [S, Y, ev, y₀] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSMG
        · exact hYMG
        · exact hevMG
        · exact TransitiveModel.trans hYMG hy₀)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hSMG hYMG)
    have hSurj : HasSurjectionIn MG S Y := by
      refine ⟨g, hgMG, ⟨ZFSet.sep_subset, fun σ hσS => ?_⟩, fun y hyY => ?_⟩
      · by_cases hIn : val G σ ∈ Y
        · refine ⟨val G σ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hIn⟩,
              σ, hσS, val G σ, hIn, rfl, Or.inl ((hevMem _).mpr ⟨σ, hσS, rfl⟩)⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hOr⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hOr with hEv | ⟨_, hNone⟩
          · obtain ⟨σ', _, hE⟩ := (hevMem _).mp hEv
            obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE; exact hY
          · exact (hNone (val G σ) hIn ((hevMem _).mpr ⟨σ, hσS, rfl⟩)).elim
        · have hNone : ∀ z ∈ Y, ZFSet.pair σ z ∉ ev := fun z hzY hEv => by
            obtain ⟨σ', _, hE⟩ := (hevMem _).mp hEv
            obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE
            exact hIn (hY ▸ hzY)
          refine ⟨y₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hy₀⟩,
              σ, hσS, y₀, hy₀, rfl, Or.inr ⟨rfl, hNone⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, y'', hy''Y, hEq, hOr⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hOr with hEv | ⟨rfl, _⟩
          · exact (hNone y' hy''Y hEv).elim
          · rfl
      · obtain ⟨σ, hσS, rfl⟩ := hYSub y hyY
        exact ⟨σ, hσS, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hyY⟩,
          σ, hσS, val G σ, hyY, rfl, Or.inl ((hevMem _).mpr ⟨σ, hσS, rfl⟩)⟩⟩
    exact hasInjectionIn_of_hasSurjectionIn hYMG hSMG hSurj

private theorem tc_val_subset_image {P : ZFSet.{u}} (G : Set ZFSet.{u}) :
    ∀ τ : ZFSet.{u}, IsName P τ →
      ∀ y ∈ tc (val G τ), ∃ σ ∈ tc τ, IsName P σ ∧ val G σ = y := by
  intro τ
  induction τ using (InvImage.wf ZFSet.rank wellFounded_lt).induction with
  | h τ ih =>
    intro hτN y hy
    have hSub : ∀ w ∈ tc (val G τ), ∃ σ ∈ tc τ, IsName P σ ∧ val G σ = w := by
      let A := ZFSet.sep (fun w => ∃ σ ∈ tc τ, IsName P σ ∧ val G σ = w) (tc (val G τ))
      have hSubA : val G τ ⊆ A := fun w hw => by
        obtain ⟨σ, p, hσp, _, rfl⟩ := mem_val.mp hw
        obtain ⟨σ', p', hEq, _, hσN⟩ := (isName_iff.mp hτN) _ hσp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hσTc : σ ∈ tc τ :=
          isTransitive_tc τ _ (isTransitive_tc τ _ (subset_tc τ hσp)
            (ZFSet.mem_insert {σ} { {σ, p} })) (ZFSet.mem_singleton.mpr rfl)
        exact ZFSet.mem_sep.mpr ⟨subset_tc _ hw, σ, hσTc, hσN, rfl⟩
      have hATrans : A.IsTransitive := fun w hw u huw => by
        obtain ⟨hwTc, σ, hσTc, hσN, rfl⟩ := ZFSet.mem_sep.mp hw
        have huTc : u ∈ tc (val G σ) := subset_tc _ huw
        obtain ⟨ρ, hρTc, hρN, rfl⟩ := ih σ (rank_lt_of_mem_tc hσTc) hσN u huTc
        have hρTau : ρ ∈ tc τ := tc_subset_of_isTransitive (isTransitive_tc τ σ hσTc)
          (isTransitive_tc τ) hρTc
        exact ZFSet.mem_sep.mpr ⟨isTransitive_tc _ _ hwTc huw, ρ, hρTau, hρN, rfl⟩
      exact fun w hw => (ZFSet.mem_sep.mp (tc_subset_of_isTransitive hSubA hATrans hw)).2
    exact hSub y hy

/-- **Full `H(λ^+)` Closure of the Ultrapower Extension**: if `poset` has `κ`-cc, `λ ≥ κ` is a
cardinal in `M`, and `poset.P, poset.le ∈ H(λ^+)^M`, then
`heredCardLtIn M[G'] (cardSuccIn M[G'] lam) ⊆ N_U[G']`! -/
theorem heredCardLtIn_extension_subset_ultrapower (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G') :
    let hG'_M := isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
    ∀ x ∈ @heredCardLtIn (M.extend poset hG'_M).carrier (M.extend poset hG'_M).model
        (@cardSuccIn (M.extend poset hG'_M).carrier (M.extend poset hG'_M).model lam),
      x ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  intro hG'_M x hxH
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG'_M).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  have hSub := subset_genericExtension poset hG'_M.one_mem
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hlamMG : lam ∈ MG := hSub hlamM
  have hlamCardMG : IsCardinalIn MG lam :=
    hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG'_M hlamM hlamCard
      hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hxSingH : ({x} : ZFSet.{u}) ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    singleton_mem_heredCardLtIn hθMG hθRegMG hWθMG hxH
  obtain ⟨hxMG, _⟩ := (mem_heredCardLtIn hθMG hθRegMG.1).mp hxH
  obtain ⟨_, α, hαθ, hTcInjα⟩ := (mem_heredCardLtIn hθMG hθRegMG.1).mp hxSingH
  have hTcInjLam : HasInjectionIn MG (tc {x}) lam :=
    hasInjectionIn_trans (tc_mem (TransitiveModel.singleton_mem hxMG))
      (TransitiveModel.trans hθMG hαθ) hlamMG hTcInjα
      (hasInjectionIn_of_mem_cardSuccIn hlamMG hαθ)
  exact mem_ultrapower_extension_of_hasInjectionIn_tc M poset hSC hlamM hlamCard hWlam hU hPH hLeH
    hG'_N hxMG hTcInjLam

/-- If `QP' ∈ H(λ^+)^M` is a `P`-name and `𝒫^M(dom QP' × P.P)` injects into `λ`, then both
`val G' QP'` and `𝒫^{M[G']}(val G' QP')` lie in `H(λ^+)^{M[G']}`! -/
theorem val_and_powerset_mem_heredCardLtIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam QP' : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hQP'N : IsName poset.P QP')
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hPowDom : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)) lam)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G') :
    val G' QP' ∈ @heredCardLtIn (M.extend poset hG').carrier (M.extend poset hG').model
        (@cardSuccIn (M.extend poset hG').carrier (M.extend poset hG').model lam) ∧
    @TransitiveModel.powersetIn (M.extend poset hG').carrier (M.extend poset hG').model
        (val G' QP') ∈
      @heredCardLtIn (M.extend poset hG').carrier (M.extend poset hG').model
        (@cardSuccIn (M.extend poset hG').carrier (M.extend poset hG').model lam) := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG').carrier
  have : TransitiveModel MG := (M.extend poset hG').model
  have hSub := subset_genericExtension poset hG'.one_mem
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCardM := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  obtain ⟨hQP'M, μ₀, hμ₀θ, hTcQP'Inj⟩ := (mem_heredCardLtIn hθM hθCardM).mp hQP'H
  have hTcQP'Lam : HasInjectionIn M.carrier (tc QP') lam :=
    hasInjectionIn_trans (tc_mem hQP'M) (TransitiveModel.trans hθM hμ₀θ) hlamM hTcQP'Inj
      (hasInjectionIn_of_mem_cardSuccIn hlamM hμ₀θ)
  have hlamMG : lam ∈ MG := hSub hlamM
  have hlamCardMG : IsCardinalIn MG lam :=
    hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG' hlamM hlamCard
      hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hlamθMG : lam ∈ cardSuccIn MG lam := mem_cardSuccIn_of_isOrdinal hlamMG hlamCardMG.1
  -- 1. `val G' QP' ∈ H(λ^+)^{M[G']}` via `tc_val_subset_image` on `Stc`.
  let Stc := ZFSet.sep (IsName poset.P) (tc QP')
  have hStcM : Stc ∈ M.carrier := by
    have hD : Definable1 M.carrier (IsName poset.P) :=
      ⟨ZFFormula.isNameF 1 0, fun _ => poset.P, fun _ => poset.P_mem, fun ρ hρ => by
        have h1 : interleave ρ (fun _ => poset.P) 1 = poset.P := interleave_odd ρ _ 0
        have h0 : interleave ρ (fun _ => poset.P) 0 = ρ 0 := interleave_even ρ _ 0
        rw [realize_isNameF (h1.symm ▸ poset.P_mem) (h0.symm ▸ hρ 0), h1, h0]⟩
    exact TransitiveModel.sep_mem_of_definable hD (tc_mem hQP'M)
  have hValMG : val G' QP' ∈ MG := ⟨QP', hQP'M, hQP'N, rfl⟩
  have hTcValInj : HasInjectionIn MG (tc (val G' QP')) lam := by
    have h1 : HasInjectionIn MG (tc (val G' QP')) Stc :=
      hasInjectionIn_of_subset_val_image M poset hG' hStcM (fun σ hσ => (ZFSet.mem_sep.mp hσ).2)
        (tc_mem hValMG) (fun y hy =>
          let ⟨σ, hσTc, hσN, hEq⟩ := tc_val_subset_image G' QP' hQP'N y hy
          ⟨σ, ZFSet.mem_sep.mpr ⟨hσTc, hσN⟩, hEq⟩)
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_trans hStcM (tc_mem hQP'M) hlamM
      (hasInjectionIn_of_subset hStcM ZFSet.sep_subset) hTcQP'Lam
    exact hasInjectionIn_trans (tc_mem hValMG) (hSub hStcM) hlamMG h1 ⟨f, hSub hfM, hfI⟩
  have hValH : val G' QP' ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    (mem_heredCardLtIn hθMG hθRegMG.1).mpr ⟨hValMG, lam, hlamθMG, hTcValInj⟩
  -- 2. `𝒫^{M[G']}(val G' QP') ∈ H(λ^+)^{M[G']}` via `niceNamePool`!
  let Pool := TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)
  have hPoolM : Pool ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)
  have hPoolNames : ∀ τ ∈ Pool, IsName poset.P τ := fun τ hτ => by
    have hτSub := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem (dom_mem hQP'M)
      poset.P_mem)).mp hτ).2
    rw [isName_iff]; intro pr hpr
    obtain ⟨σ, hσDom, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hτSub hpr)
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hEq, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨σ, p, rfl, hpP, hσN⟩
  have hPowSubVal : ∀ D ∈ TransitiveModel.powersetIn MG (val G' QP'),
      ∃ τ ∈ Pool, val G' τ = D := fun D hD => by
    obtain ⟨hDMG, hDSub⟩ := (TransitiveModel.mem_powersetIn hValMG).mp hD
    obtain ⟨σD, hσDM, hσDN, rfl⟩ := hDMG
    let τ := ZFSet.sep (fun pr => ∃ σ ∈ dom QP', ∃ p ∈ poset.P,
        pr = ZFSet.pair σ p ∧ ForcesMem poset p σ σD) (ZFSet.prod (dom QP') poset.P)
    have hτM : τ ∈ M.carrier := by
      have hFM : Definable2 M.carrier (fun p σ => ForcesMem poset p σ σD) := by
        let params : ℕ → ZFSet.{u} := fun | 0 => poset.P | 1 => poset.le | _ => σD
        refine ⟨ZFFormula.forcesMemF 1 3 0 2 5, params, fun i => by
            rcases i with _ | _ | i <;> [exact poset.P_mem; exact poset.le_mem; exact hσDM],
          fun ρ hρ => ?_⟩
        exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
          (iσ := 2) (iτ := 5) poset
          (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
          (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
          (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
          (by change interleave ρ params (2 * 2 + 1) ∈ _; rw [interleave_odd]; exact hσDM)).symm
      have hP : Definable1 M.carrier (fun pr => ∃ σ ∈ dom QP', ∃ p ∈ poset.P,
          pr = ZFSet.pair σ p ∧ ForcesMem poset p σ σD) :=
        (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) (dom_mem hQP'M)
          (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) poset.P_mem
            ((Delta0Pred.isPair (TransitiveModel.trans (M := M.carrier))
              (TransitiveModel.nonempty (M := M.carrier)) 1 0 2).toDefinable.and
              (hFM.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP
        (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)
    have hτPool : τ ∈ Pool := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)).mpr ⟨hτM, ZFSet.sep_subset⟩
    refine ⟨τ, hτPool, ?_⟩
    ext x; rw [mem_val]
    constructor
    · rintro ⟨σ, p, hσp, hpG', rfl⟩
      obtain ⟨_, σ', hσ'D, p', _, hEq, hFM⟩ := ZFSet.mem_sep.mp hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hσM := TransitiveModel.trans (dom_mem hQP'M) hσ'D
      obtain ⟨q, hσq⟩ := mem_dom.mp hσ'D
      obtain ⟨σ'', q'', hE, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      exact (truth_mem hG' hσM hσDM hσN hσDN).mpr ⟨p, hpG', hFM⟩
    · intro hxD
      obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp (hDSub hxD)
      have hσD : σ ∈ dom QP' := mem_dom.mpr ⟨q, hσq⟩
      have hσM := TransitiveModel.trans (dom_mem hQP'M) hσD
      obtain ⟨σ', q', hE, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      obtain ⟨p, hpG', hFM⟩ := (truth_mem hG' hσM hσDM hσN hσDN).mp hxD
      exact ⟨σ, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσD, hG'.subset hpG'⟩,
        σ, hσD, p, hG'.subset hpG', rfl, hFM⟩, hpG', rfl⟩
  have hPowInjLam : HasInjectionIn MG (TransitiveModel.powersetIn MG (val G' QP')) lam := by
    have h1 := hasInjectionIn_of_subset_val_image M poset hG' hPoolM hPoolNames
      (TransitiveModel.powersetIn_mem hValMG) hPowSubVal
    obtain ⟨f, hfM, hfI⟩ := hPowDom
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hValMG) (hSub hPoolM) hlamMG h1
      ⟨f, hSub hfM, hfI⟩
  have hPowH : TransitiveModel.powersetIn MG (val G' QP') ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    mem_heredCardLtIn_of_subset hθMG hθRegMG hWθMG (TransitiveModel.powersetIn_mem hValMG)
      (fun D hD => let ⟨hDMG, hDSub⟩ := (TransitiveModel.mem_powersetIn hValMG).mp hD
        subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 hDMG hValH hDSub)
      ⟨lam, hlamθMG, hPowInjLam⟩
  exact ⟨hValH, hPowH⟩

/-- **Ultrapower Properness Transfer (`isProperIn_ultrapower_transfer`)**:
if `(QP', Qle', Qone')` is forced by `∅` over `(poset, M)` to be a proper forcing poset, `poset` has
`κ`-cc, and `λ ≥ κ` is a cardinal in `M` large enough to capture `poset`, `QP', Qle', Qone'`, and
`𝒫^M(dom QP' × poset.P)`, then `(QP', Qle', Qone')` is ALSO forced by `∅` over `(poset, N_U)` to be
a proper forcing poset! -/
theorem isProperIn_ultrapower_transfer (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U QP' Qle' Qone' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hOne : poset.one = ∅)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQle'H : Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQone'H : Qone' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hPowDom : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)) lam)
    (hGood : IsGoodStageTriple M.carrier poset.P poset.le QP' Qle' Qone') :
    IsGoodStageTriple (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier
      poset.P poset.le QP' Qle' Qone' := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCardM := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  have hPN : poset.P ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH
  have hLeN : poset.le ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH
  have hQP'N_mem : QP' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQP'H
  have hQle'N_mem : Qle' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQle'H
  have hQone'N_mem : Qone' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQone'H
  obtain ⟨hPM, hLeM, hRawP, hQP'N, hQle'N, hQone'N, hForcM⟩ := hGood
  refine ⟨hPN, hLeN, hRawP, hQP'N, hQle'N, hQone'N, ?_⟩
  let posetN := mkForcingPosetOfRaw hPN hLeN (TransitiveModel.empty_mem N_U.carrier) hRawP
  let ρ : ℕ → ZFSet.{u} := envCons QP' (envCons Qle' (envCons Qone' (fun _ => ∅)))
  have hρN_mem : ∀ i, ρ i ∈ N_U.carrier := fun
    | 0 => hQP'N_mem | 1 => hQle'N_mem | 2 => hQone'N_mem
    | _ + 3 => TransitiveModel.empty_mem N_U.carrier
  have hρM : ∀ i, ρ i ∈ M.carrier := fun i =>
    ultrapowerCarrier_subset hSC.1 hSC.2.1 hlamM hU (hρN_mem i)
  have hρName : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hQP'N | 1 => hQle'N | 2 => hQone'N | _ + 3 => isName_empty poset.P
  refine (forces_iff_forall_generic N_U posetN (ZFFormula.isProperPosetF 0 1 2)
    hRawP.1 hρN_mem hρName).mpr ?_
  intro G' hG'_N h0G'
  have hPosetN_eq : posetN = ⟨poset.P, poset.le, poset.one, hPN, hLeN,
      TransitiveModel.trans hPN poset.one_mem_P, poset.one_mem_P, poset.le_subset,
      poset.le_refl, poset.le_trans, poset.le_one⟩ := forcingPoset_ext rfl rfl hOne.symm
  have hG'_N' : IsGeneric
      (⟨poset.P, poset.le, poset.one, hPN, hLeN, TransitiveModel.trans hPN poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset N_U.carrier) G' := hPosetN_eq ▸ hG'_N
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N'
  let MG := (M.extend poset hG'_M).carrier
  let NG := (N_U.extend posetN hG'_N).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  have : TransitiveModel NG := (N_U.extend posetN hG'_N).model
  have hNGSubMG : NG ⊆ MG := fun z hz => by
    obtain ⟨τ, hτN, hτName, hEq⟩ := hz
    exact ⟨τ, ultrapowerCarrier_subset hSC.1 hSC.2.1 hlamM hU hτN, hτName, hEq⟩
  -- Pull properness in `MG` from `hForcM`:
  have hPosetM_eq : mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M.carrier) hRawP =
      poset := forcingPoset_ext rfl rfl hOne.symm
  have hRealMG : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G' ∘ ρ) :=
    (truth_lemma hG'_M (ZFFormula.isProperPosetF 0 1 2) hρM hρName).mpr
      ⟨∅, h0G', hPosetM_eq ▸ hForcM⟩
  have hQPMG : val G' QP' ∈ MG := ⟨QP', hρM 0, hQP'N, rfl⟩
  have hQleMG : val G' Qle' ∈ MG := ⟨Qle', hρM 1, hQle'N, rfl⟩
  have hQoneMG : val G' Qone' ∈ MG := ⟨Qone', hρM 2, hQone'N, rfl⟩
  have hQPNG : val G' QP' ∈ NG := ⟨QP', hQP'N_mem, hQP'N, rfl⟩
  have hQleNG : val G' Qle' ∈ NG := ⟨Qle', hQle'N_mem, hQle'N, rfl⟩
  have hQoneNG : val G' Qone' ∈ NG := ⟨Qone', hQone'N_mem, hQone'N, rfl⟩
  rw [realize_isProperPosetF hQPMG hQleMG hQoneMG] at hRealMG
  obtain ⟨hRawQ, hPropMG⟩ := hRealMG
  change Realize NG (ZFFormula.isProperPosetF 0 1 2) (val G' ∘ ρ)
  rw [realize_isProperPosetF hQPNG hQleNG hQoneNG]
  refine ⟨hRawQ, ?_⟩
  let Q_MG := mkForcingPosetOfRaw hQPMG hQleMG hQoneMG hRawQ
  let Q_NG := mkForcingPosetOfRaw hQPNG hQleNG hQoneNG hRawQ
  -- Get club-proper witness `g ∈ MG` and show `g ∈ NG` and `IsClubProperWitness NG Q_NG g`!
  obtain ⟨g, hgMG, hgWitMG⟩ := (isProperIn_iff_exists_clubProperWitness Q_MG).mp hPropMG
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hlamMG : lam ∈ MG := subset_genericExtension poset hG'_M.one_mem hlamM
  have hlamCardMG := hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG'_M
    hlamM hlamCard hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hHSubNG : ∀ z ∈ heredCardLtIn MG (cardSuccIn MG lam), z ∈ NG := fun z hz =>
    heredCardLtIn_extension_subset_ultrapower M poset hSC hKcc hlamM hlamCard hκLam hU hPH hLeH
      hG'_N' z hz
  obtain ⟨hValH, hPowH⟩ := val_and_powerset_mem_heredCardLtIn M poset hSC hKcc hlamM hlamCard hκLam
    hQP'N hQP'H hPowDom hG'_M
  have hgH : g ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    clubProperWitness_mem_heredCardLtIn Q_MG hθMG hθRegMG hWθMG hValH hPowH hgMG hgWitMG
  have hgNG : g ∈ NG := hHSubNG g hgH
  have hPowEq : TransitiveModel.powersetIn NG (val G' QP') =
      TransitiveModel.powersetIn MG (val G' QP') := by
    ext D
    rw [TransitiveModel.mem_powersetIn hQPNG, TransitiveModel.mem_powersetIn hQPMG]
    exact ⟨fun ⟨hDNG, hDSub⟩ => ⟨hNGSubMG hDNG, hDSub⟩,
      fun ⟨hDMG, hDSub⟩ => ⟨hHSubNG D (subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 hDMG
        hValH hDSub), hDSub⟩⟩
  refine (isProperIn_iff_exists_clubProperWitness Q_NG).mpr ⟨g, hgNG, ?_⟩
  obtain ⟨hgFn, hgDom, hgVals, hgClose⟩ := hgWitMG
  have hHTransMG := heredCardLtIn_isTransitive hθMG hθRegMG.1
  have hμH := union_mem_heredCardLtIn hθMG hθRegMG hWθMG hValH hPowH
  have hFSμH := finSeqs_mem_heredCardLtIn hθMG hθRegMG hWθMG hμH
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    omega_mem_heredCardLtIn hθMG hθRegMG.1 hWθMG
  refine ⟨hgFn, by simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hgDom, fun s hs => ?_,
    fun X hXNG hXSub hXCnt hXCl p hpP hpX => ?_⟩
  · have hs' : s ∈ finSeqs (Q_MG.P ∪ TransitiveModel.powersetIn MG Q_MG.P) := by
      simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hs
    obtain ⟨hSubμ, e, heMG, heInj⟩ := hgVals s hs'
    have hAppH : apply g s ∈ heredCardLtIn MG (cardSuccIn MG lam) := by
      have hPrH : ZFSet.pair s (apply g s) ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
        hHTransMG g hgH (pair_apply_mem hgFn (hgDom.symm ▸ hs'))
      have hUPH : {s, apply g s} ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
        hHTransMG _ hPrH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact hHTransMG _ hUPH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have heH : e ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
      subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 heMG
        (prod_mem_heredCardLtIn hθMG hθRegMG hWθMG hAppH hWH) heInj.1.1
    exact ⟨by simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hSubμ, e, hHSubNG e heH, heInj⟩
  · have hXSub' : X ⊆ Q_MG.P ∪ TransitiveModel.powersetIn MG Q_MG.P := by
      simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hXSub
    have hXCnt' : IsCountableIn MG X := let ⟨e, heNG, heInj⟩ := hXCnt; ⟨e, hNGSubMG heNG, heInj⟩
    exact hgClose X (hNGSubMG hXNG) hXSub' hXCnt' hXCl p hpP hpX

/-! ### Part 4C: Extending Generic Filters in a Countable-Support Iteration -/

/-- Helper: inserting a single coordinate `(κ, τ)` into `w ∈ P_κ` produces a valid condition in
`P_{κ+1}` extending `w` with restriction `w`. -/
private theorem csIterInsertCoord_props {N : CTM.{u}} {κ' κ w τ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    (hw : w ∈ (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)).P)
    (hτB : τ ∈ (csIterStageQ N spec hκ).B)
    (hFM : ForcesMem (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) w τ
      (csIterStageQ N spec hκ).qP) :
    let hκSucc : insert κ κ ∈ insert κ' κ' := by
      have hκ'Ord := spec.κ_ord
      rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hκ'Ord.mem hκ)) hκ'Ord with
        hlt | hEq | hgt
      · exact ZFSet.mem_insert_of_mem κ' hlt
      · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
      · exact (ZFSet.mem_irrefl κ' (by
          rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
          · exact hκ
          · exact hκ'Ord.isTransitive.mem_trans hκ'κ hκ)).elim
    let w' := insert (ZFSet.pair κ τ) w
    w' ∈ (csIterPoset N spec hκSucc).P ∧
    restrict w' κ = w ∧
    κ ∈ dom w' ∧
    apply w' κ = τ ∧
    (csIterPoset N spec hκSucc).Le w' w := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκSucc : insert κ κ ∈ insert κ' κ' := by
    have hκ'Ord := spec.κ_ord
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hκ'Ord.mem hκ)) hκ'Ord with
      hlt | hEq | hgt
    · exact ZFSet.mem_insert_of_mem κ' hlt
    · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
    · exact (ZFSet.mem_irrefl κ' (by
        rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
        · exact hκ
        · exact hκ'Ord.isTransitive.mem_trans hκ'κ hκ)).elim
  obtain ⟨hwN, hwFn, hwSub, hwCnt, hwCoords⟩ := (mem_csIterP spec hκIn).mp hw
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hτN : τ ∈ N.carrier := TransitiveModel.trans (csIterStageQ N spec hκ).B_mem hτB
  let w' := insert (ZFSet.pair κ τ) w
  have hw'N : w' ∈ N.carrier := TransitiveModel.insert_mem (TransitiveModel.pair_mem hκN hτN) hwN
  have hκNotDom : κ ∉ dom w := fun h => ZFSet.mem_irrefl κ (hwSub h)
  have hw'Fn : IsFunction w' := by
    refine ⟨fun pr hpr => ?_, fun a y₁ y₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hpr with rfl | hprW
      · exact ⟨κ, τ, rfl⟩
      · exact hwFn.1 pr hprW
    · rcases ZFSet.mem_insert_iff.mp h1 with h1E | h1W <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2E | h2W
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h1E
        obtain ⟨_, hEq⟩ := ZFSet.pair_inj.mp h2E; exact hEq.symm
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1E
        exact (hκNotDom (mem_dom.mpr ⟨y₂, h2W⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2E
        exact (hκNotDom (mem_dom.mpr ⟨y₁, h1W⟩)).elim
      · exact hwFn.2 a y₁ y₂ h1W h2W
  have hDomW' : dom w' = insert κ (dom w) := by
    ext a; rw [mem_dom, ZFSet.mem_insert_iff, mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with hE | hyW
      · exact Or.inl (ZFSet.pair_inj.mp hE).1
      · exact Or.inr ⟨y, hyW⟩
    · rintro (rfl | ⟨y, hyW⟩)
      · exact ⟨τ, ZFSet.mem_insert _ _⟩
      · exact ⟨y, ZFSet.mem_insert_of_mem _ hyW⟩
  have hRestr : restrict w' κ = w := by
    ext pr; rw [mem_restrict]
    constructor
    · rintro ⟨hpr, a, haκ, y, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hpr with hE | hW
      · obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.mem_irrefl κ (haEq ▸ haκ)).elim
      · exact hW
    · intro hpr
      obtain ⟨a, y, rfl⟩ := hwFn.1 pr hpr
      exact ⟨ZFSet.mem_insert_of_mem _ hpr, a, hwSub (mem_dom.mpr ⟨y, hpr⟩), y, rfl⟩
  have hAppκ : apply w' κ = τ := apply_eq_of_mem hw'Fn (ZFSet.mem_insert _ _)
  have hDomCnt : IsCountableIn N.carrier (dom w') := by
    rw [hDomW']; exact isCountableIn_insert hκN (dom_mem hwN) hwCnt
  have hw'P : w' ∈ (csIterPoset N spec hκSucc).P := by
    refine (mem_csIterP spec hκSucc).mpr ⟨hw'N, hw'Fn, fun β hβ => ?_, hDomCnt, fun β hβS hβd => ?_⟩
    · rw [hDomW', ZFSet.mem_insert_iff] at hβ
      rcases hβ with hEq | hβw
      · exact hEq.symm ▸ ZFSet.mem_insert κ κ
      · exact ZFSet.mem_insert_of_mem κ (hwSub hβw)
    · rw [hDomW', ZFSet.mem_insert_iff] at hβd
      rcases hβd with hEq | hβw
      · subst hEq; rw [hAppκ, hRestr]; exact ⟨hτB, hFM⟩
      · have hβκ : β ∈ κ := hwSub hβw
        have hAppβ : apply w' β = apply w β :=
          apply_eq_of_mem hw'Fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hwFn hβw))
        have hRestrβ : restrict w' β = restrict w β := by
          rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
        rw [hAppβ, hRestrβ]; exact hwCoords β hβκ hβw
  have hWInSucc : w ∈ (csIterPoset N spec hκSucc).P :=
    csIterP_mono spec hκN (TransitiveModel.insert_mem hκN hκN)
      (fun z hz => ZFSet.mem_insert_of_mem κ hz) hw
  have hLe : (csIterPoset N spec hκSucc).Le w' w := by
    have hRefl := (csIterPoset N spec hκIn).le_refl w hw
    have hRefl' := (csIterPoset_le_iff spec hκIn).mp hRefl
    refine (csIterPoset_le_iff spec hκSucc).mpr ⟨hw'P, hWInSucc,
      fun β hβw => hDomW'.symm ▸ ZFSet.mem_insert_of_mem κ hβw, fun β _ hβw => ?_⟩
    have hβκ : β ∈ κ := hwSub hβw
    have hAppβ : apply w' β = apply w β :=
      apply_eq_of_mem hw'Fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hwFn hβw))
    have hRestrβ : restrict w' β = restrict w β := by
      rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
    rw [hAppβ, hRestrβ]; exact hRefl'.2.2.2 β hβκ hβw
  exact ⟨hw'P, hRestr, hDomW'.symm ▸ ZFSet.mem_insert κ (dom w), hAppκ, hLe⟩

theorem csIter_succ_mem_insert {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') : insert κ κ ∈ insert κ' κ' := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (spec.κ_ord.mem hκ))
    spec.κ_ord with hlt | hEq | hgt
  · exact ZFSet.mem_insert_of_mem κ' hlt
  · exact ZFSet.mem_insert_iff.mpr (Or.inl hEq)
  · exact (ZFSet.mem_irrefl κ' (by
      rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκ'κ
      · exact hκ
      · exact spec.κ_ord.isTransitive.mem_trans hκ'κ hκ)).elim

/-- Combined filter `G_{κ+1}` on `P_{κ+1}` induced by `G_κ` on `P_κ` and `H` on `Q_κ`. -/
def csIterSuccFilter {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') (G_κ H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ (csIterPoset N spec (csIter_succ_mem_insert spec hκ)).P ∧
    restrict p κ ∈ G_κ ∧ (κ ∈ dom p → val G_κ (apply p κ) ∈ H) }

private theorem csIter_extend_succ_tauDH_mem {N : CTM.{u}} {κ' κ D : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ') (hDN : D ∈ N.carrier) :
    let Pκ := csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)
    let P₁ := csIterPoset N spec (csIter_succ_mem_insert spec hκ)
    let Qdata := csIterStageQ N spec hκ
    ZFSet.sep (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
        ForcesMem Pκ r τ Qdata.qP ∧
        ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
          (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe))
      (ZFSet.prod Qdata.B Pκ.P) ∈ N.carrier := by
  have : TransitiveModel N.carrier := N.model
  have hT := TransitiveModel.trans (M := N.carrier)
  have hNe := TransitiveModel.nonempty (M := N.carrier)
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  have hFMP := definable3_forcesMem Pκ
  have hFMQ : Definable2 N.carrier (fun r τ => ForcesMem Pκ r τ Qdata.qP) :=
    ((hFMP.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_P_mem).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFMLe : Definable2 N.carrier (fun r op => ForcesMem Pκ r op Qdata.qLe) :=
    ((hFMP.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_le_mem).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hOp0 := definable3_opairName (M := N.carrier) h0N
  have hRestrDef : Definable2 N.carrier (fun p s => s = restrict p κ) :=
    ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκN, fun ρ hρ => by
      have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
      have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
      have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
      rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκN) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
  have hCond : DefinablePred N.carrier (fun ρ =>
      ∃ p ∈ D, p ∈ P₁.P ∧
        (∃ s ∈ N.carrier, s = restrict p κ ∧ Pκ.Le (ρ 0) s) ∧
        ∀ v ∈ N.carrier, ZFSet.pair κ v ∈ p →
          ∃ op ∈ N.carrier, op = opairName ∅ (ρ 1) v ∧ ForcesMem Pκ (ρ 0) op Qdata.qLe) :=
    (DefinablePred.bex_const hT hDN
      ((Delta0Pred.mem_const P₁.P_mem 0).toDefinable.and
        ((DefinablePred.ex
          ((hRestrDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Pκ.delta0_le 2 0).toDefinable)).and
          (DefinablePred.all
            ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
                (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκN).toDefinable.imp
              (DefinablePred.ex
                ((hOp0.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).and
                  (hFMLe.reindex (fun | 0 => 3 | 1 => 0 | n => n))))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP : Definable1 N.carrier (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
      ForcesMem Pκ r τ Qdata.qP ∧
      ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
        (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe)) := by
    have hFull := DefinablePred.bex_const hT Qdata.B_mem
      (DefinablePred.bex_const hT Pκ.P_mem
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFMQ.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and hCond)))
    refine hFull.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine exists_congr fun τ => and_congr_right fun hτB =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => exists_congr fun p => and_congr_right fun hpD =>
      and_congr_right fun hpP => ?_
    have hpN := hT hDN hpD
    have hpFn := ((mem_csIterP spec hκSucc).mp hpP).2.1
    refine and_congr
      ⟨fun ⟨_, _, hEq, hLe⟩ => hEq ▸ hLe,
       fun hLe => ⟨restrict p κ, restrict_mem hpN hκN, rfl, hLe⟩⟩ ?_
    constructor
    · intro hAll hκd
      obtain ⟨op, _, rfl, hFM⟩ := hAll (apply p κ) (apply_mem hpN hκN) (pair_apply_mem hpFn hκd)
      exact hFM
    · intro hImp v hvN hκv
      have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
      exact ⟨opairName ∅ τ v, opairName_mem h0N (hT Qdata.B_mem hτB) hvN, rfl,
        hvEq.symm ▸ hImp (mem_dom.mpr ⟨v, hκv⟩)⟩
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem Qdata.B_mem Pκ.P_mem)

private theorem csIter_extend_succ_meets_dense {N : CTM.{u}} {κ' κ D : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    {G_κ H : Set ZFSet.{u}}
    (hG_κ : IsGeneric (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) G_κ)
    (hH : IsGeneric ((csIterStageQ N spec hκ).eval hG_κ) H)
    (hDN : D ∈ N.carrier)
    (hDDense : (csIterPoset N spec (csIter_succ_mem_insert spec hκ)).IsDense D) :
    ∃ p ∈ csIterSuccFilter spec hκ G_κ H, p ∈ D := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  let Q := Qdata.eval hG_κ
  let NGκ := (N.extend Pκ hG_κ).carrier
  have : TransitiveModel NGκ := (N.extend Pκ hG_κ).model
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
  have h0Pκ : (∅ : ZFSet.{u}) ∈ Pκ.P := Pκ.one_mem_P
  let τ_DH := ZFSet.sep (fun pr => ∃ τ ∈ Qdata.B, ∃ r ∈ Pκ.P, pr = ZFSet.pair τ r ∧
      ForcesMem Pκ r τ Qdata.qP ∧
      ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
        (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ τ (apply p κ)) Qdata.qLe))
    (ZFSet.prod Qdata.B Pκ.P)
  have hτ_DH_N : τ_DH ∈ N.carrier := csIter_extend_succ_tauDH_mem spec hκ hDN
  have hτ_DH_Name : IsName Pκ.P τ_DH := by
    rw [isName_iff]; intro pr hpr
    obtain ⟨_, τ, hτB, r, hrP, rfl, _⟩ := ZFSet.mem_sep.mp hpr
    exact ⟨τ, r, rfl, hrP, Qdata.B_names τ hτB⟩
  have hDH_NGκ : val G_κ τ_DH ∈ NGκ := ⟨τ_DH, hτ_DH_N, hτ_DH_Name, rfl⟩
  have hDH_Dense : Q.IsDense (val G_κ τ_DH) := by
    intro q hqQ
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem hqQ
    obtain ⟨r₀, hr₀G, hr₀FM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp
      (Qdata.eval_P hG_κ ▸ hqQ)
    obtain ⟨τ, hτB, hτEq⟩ := Qdata.B_full r₀ (hG_κ.subset hr₀G) σ hσN hσName hr₀FM
    have hτN := TransitiveModel.trans Qdata.B_mem hτB
    have hValτ : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₀, hr₀G, hτEq⟩
    have hFMτ : ForcesMem Pκ r₀ τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₀G) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hr₀G' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₀, hr₀G', hτEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr ⟨r₀, hr₀G', hr₀FM⟩
    let E := ZFSet.sep (fun r =>
        (Pκ.Le r r₀ ∧ ∃ p ∈ D, p ∈ P₁.P ∧ Pκ.Le r (restrict p κ) ∧
          (κ ∈ dom p → ForcesMem Pκ r (opairName ∅ (apply p κ) τ) Qdata.qLe)) ∨
        ¬ Pκ.Compat r r₀) Pκ.P
    have hEN : E ∈ N.carrier := by
      have hT := TransitiveModel.trans (M := N.carrier)
      have hNe := TransitiveModel.nonempty (M := N.carrier)
      have hr₀N := hT Pκ.P_mem (hG_κ.subset hr₀G)
      have hFMLe : Definable2 N.carrier (fun r op => ForcesMem Pκ r op Qdata.qLe) :=
        (((definable3_forcesMem Pκ).reindex
          (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec Qdata.Q_le_mem).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hOp0 := definable3_opairName (M := N.carrier) h0N
      have hRestrDef : Definable2 N.carrier (fun p s => s = restrict p κ) :=
        ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκN, fun ρ hρ => by
          have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
          have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
          have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
          rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκN) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
      have hIncomp : Definable1 N.carrier (fun r => ¬ Pκ.Compat r r₀) :=
        ((DefinablePred.bex_const hT Pκ.P_mem
          ((Pκ.delta0_le 0 1).toDefinable.and
            ((Pκ.delta0_le 1 0).spec hr₀N).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      have hBranch : Definable1 N.carrier (fun r =>
          Pκ.Le r r₀ ∧ ∃ p ∈ D, p ∈ P₁.P ∧
            (∃ s ∈ N.carrier, s = restrict p κ ∧ Pκ.Le r s) ∧
            ∀ v ∈ N.carrier, ZFSet.pair κ v ∈ p →
              ∃ op ∈ N.carrier, op = opairName ∅ v τ ∧ ForcesMem Pκ r op Qdata.qLe) :=
        (((Pκ.delta0_le 1 0).spec hr₀N).toDefinable.and
          (DefinablePred.bex_const hT hDN
            ((Delta0Pred.mem_const P₁.P_mem 0).toDefinable.and
              ((DefinablePred.ex
                ((hRestrDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                  (Pκ.delta0_le 2 0).toDefinable)).and
                (DefinablePred.all
                  ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
                      (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκN).toDefinable.imp
                    (DefinablePred.ex
                      ((((hOp0.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec
                          hτN).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                        (hFMLe.reindex (fun | 0 => 3 | 1 => 0 | n => n)))))))))).of_iff
          fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine TransitiveModel.sep_mem_of_definable
        ((hBranch.or hIncomp).of_iff fun ρ _ => ?_) Pκ.P_mem
      refine or_congr (and_congr_right fun _ =>
        exists_congr fun p => and_congr_right fun hpD => and_congr_right fun hpP => ?_) Iff.rfl
      have hpN := hT hDN hpD
      have hpFn := ((mem_csIterP spec hκSucc).mp hpP).2.1
      refine and_congr
        ⟨fun ⟨_, _, hEq, hLe⟩ => hEq ▸ hLe,
         fun hLe => ⟨restrict p κ, restrict_mem hpN hκN, rfl, hLe⟩⟩ ?_
      constructor
      · intro hAll hκd
        obtain ⟨op, _, rfl, hFM⟩ := hAll (apply p κ) (apply_mem hpN hκN) (pair_apply_mem hpFn hκd)
        exact hFM
      · intro hImp v hvN hκv
        have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
        exact ⟨opairName ∅ v τ, opairName_mem h0N hvN hτN, rfl,
          hvEq.symm ▸ hImp (mem_dom.mpr ⟨v, hκv⟩)⟩
    have hEDense : Pκ.IsDense E := fun r hrP => by
      by_cases hC : Pκ.Compat r r₀
      · obtain ⟨w, hwP, hwr, hwr₀⟩ := hC
        obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
          csIterInsertCoord_props spec hκ hwP hτB (ForcesMem.mono hFMτ hwr₀)
        obtain ⟨p, hpD, hpw'⟩ := hDDense _ hw'P
        have hpP : p ∈ P₁.P := hpw'.mem_left
        have hrpLe : Pκ.Le (restrict p κ) w := hRestr ▸ csIter_le_restrict spec hκIn hκSucc hpw'
        have hκp : κ ∈ dom p := ((csIterPoset_le_iff spec hκSucc).mp hpw').2.2.1 hκDom
        have hRestr : restrict p κ ∈ Pκ.P := hrpLe.mem_left
        have hFMp : ForcesMem Pκ (restrict p κ) (opairName ∅ (apply p κ) τ) Qdata.qLe := by
          have h := ((csIterPoset_le_iff spec hκSucc).mp hpw').2.2.2 κ (ZFSet.mem_insert κ κ) hκDom
          rwa [hAppκ] at h
        exact ⟨restrict p κ, ZFSet.mem_sep.mpr ⟨hRestr,
          Or.inl ⟨hrpLe.trans hwr₀, p, hpD, hpP, Pκ.le_refl _ hRestr, fun _ => hFMp⟩⟩,
          hrpLe.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr hC⟩, Pκ.le_refl r hrP⟩
    obtain ⟨r, hrG, hrE⟩ := hG_κ.meets_dense E hEN hEDense
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨hrr₀, p, hpD, hpP, hrpLe, hFMS⟩ | hInc
    · by_cases hκp : κ ∈ dom p
      · have hτpB := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.1
        have hτpFM := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.2
        have hτpN := TransitiveModel.trans Qdata.B_mem hτpB
        have hReflFM : ForcesMem Pκ r (opairName ∅ (apply p κ) (apply p κ)) Qdata.qLe :=
          (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hrG) (opairName_mem h0N hτpN hτpN)
            Qdata.Q_le_mem (isName_opairName h0Pκ (Qdata.B_names _ hτpB) (Qdata.B_names _ hτpB))
            Qdata.Q_le_name).mpr fun G' hG' hrG' => by
            have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
            rw [val_opairName h0G', ← Qdata.eval_le hG']
            refine (Qdata.eval hG').le_refl _ ?_
            rw [Qdata.eval_P hG']
            exact (truth_mem hG' hτpN Qdata.Q_P_mem (Qdata.B_names _ hτpB) Qdata.Q_P_name).mpr
              ⟨r, hrG', ForcesMem.mono hτpFM hrpLe⟩
        have hInDH : val G_κ (apply p κ) ∈ val G_κ τ_DH := mem_val.mpr
          ⟨apply p κ, r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτpB, hG_κ.subset hrG⟩,
            apply p κ, hτpB, r, hG_κ.subset hrG, rfl, ForcesMem.mono hτpFM hrpLe,
            p, hpD, hpP, hrpLe, fun _ => hReflFM⟩, hrG, rfl⟩
        have hLeQ : Q.Le (val G_κ (apply p κ)) (val G_κ σ) := by
          rw [← hValτ, ForcingPoset.Le, Qdata.eval_le hG_κ, ← val_opairName h0Gκ]
          exact (truth_mem hG_κ (opairName_mem h0N hτpN hτN) Qdata.Q_le_mem
            (isName_opairName h0Pκ (Qdata.B_names _ hτpB) (Qdata.B_names τ hτB))
            Qdata.Q_le_name).mpr ⟨r, hrG, hFMS hκp⟩
        exact ⟨val G_κ (apply p κ), hInDH, hLeQ⟩
      · have hInDH : val G_κ τ ∈ val G_κ τ_DH := mem_val.mpr
          ⟨τ, r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτB, hG_κ.subset hrG⟩,
            τ, hτB, r, hG_κ.subset hrG, rfl, ForcesMem.mono hFMτ hrr₀,
            p, hpD, hpP, hrpLe, fun h => (hκp h).elim⟩, hrG, rfl⟩
        exact ⟨val G_κ σ, hValτ ▸ hInDH, Q.le_refl _ hqQ⟩
    · obtain ⟨w, hwG, hwr, hwr₀⟩ := hG_κ.directed hrG hr₀G
      exact (hInc ⟨w, hG_κ.subset hwG, hwr, hwr₀⟩).elim
  obtain ⟨q', hq'H, hq'DH⟩ := hH.meets_dense (val G_κ τ_DH) hDH_NGκ hDH_Dense
  obtain ⟨τ', r, hτ'r, hrG, rfl⟩ := mem_val.mp hq'DH
  obtain ⟨_, τ'', hτ'B, r', _, hEq, _, p, hpD, hpP, hrpLe, hFMS⟩ := ZFSet.mem_sep.mp hτ'r
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  refine ⟨p, ⟨hpP, hG_κ.upward hrG (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
      (TransitiveModel.insert_mem hκN hκN) hpP) hrpLe, fun hκp => ?_⟩, hpD⟩
  have hτpB := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.1
  have hτpFM := ((mem_csIterP spec hκSucc).mp hpP).2.2.2.2 κ (ZFSet.mem_insert κ κ) hκp |>.2
  have hValP : val G_κ (apply p κ) ∈ Q.P := by
    rw [Qdata.eval_P hG_κ]
    exact (truth_mem hG_κ (TransitiveModel.trans Qdata.B_mem hτpB) Qdata.Q_P_mem
      (Qdata.B_names _ hτpB) Qdata.Q_P_name).mpr ⟨r, hrG, ForcesMem.mono hτpFM hrpLe⟩
  have hLeQ : Q.Le (val G_κ τ') (val G_κ (apply p κ)) := by
    rw [ForcingPoset.Le, Qdata.eval_le hG_κ, ← val_opairName h0Gκ]
    exact (truth_mem hG_κ (opairName_mem h0N (TransitiveModel.trans Qdata.B_mem hτ'B)
        (TransitiveModel.trans Qdata.B_mem hτpB)) Qdata.Q_le_mem
      (isName_opairName h0Pκ (Qdata.B_names τ' hτ'B) (Qdata.B_names _ hτpB))
      Qdata.Q_le_name).mpr ⟨r, hrG, hFMS hκp⟩
  exact hH.upward hq'H hValP hLeQ

/-- **One-Step Generic Extension in a CS Iteration (`csIter_extend_succ_generic`)**:
given `G_κ` generic for `P_κ` over `N` and `H` generic for `(csIterStageQ N spec hκ).eval hG_κ`
over `N[G_κ]`, the combined filter `G_{κ+1}` is `N`-generic for `P_{κ+1}`, extends `G_κ`, and
realizes every `q ∈ H`! -/
theorem csIter_extend_succ_generic {N : CTM.{u}} {κ' κ : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hκ : κ ∈ κ')
    {G_κ H : Set ZFSet.{u}}
    (hG_κ : IsGeneric (csIterPoset N spec (ZFSet.mem_insert_of_mem κ' hκ)) G_κ)
    (hH : IsGeneric ((csIterStageQ N spec hκ).eval hG_κ) H) :
    IsGeneric (csIterPoset N spec (csIter_succ_mem_insert spec hκ))
      (csIterSuccFilter spec hκ G_κ H) ∧
    (∀ p ∈ G_κ, p ∈ csIterSuccFilter spec hκ G_κ H) ∧
    (∀ q ∈ H, ∃ p ∈ csIterSuccFilter spec hκ G_κ H,
      κ ∈ dom p ∧ val G_κ (apply p κ) = q) := by
  have : TransitiveModel N.carrier := N.model
  have hκIn : κ ∈ insert κ' κ' := ZFSet.mem_insert_of_mem κ' hκ
  have hκN : κ ∈ N.carrier := csIter_mem_M spec hκIn
  have hκSucc := csIter_succ_mem_insert spec hκ
  let Pκ := csIterPoset N spec hκIn
  let P₁ := csIterPoset N spec hκSucc
  let Qdata := csIterStageQ N spec hκ
  let Q := Qdata.eval hG_κ
  let NGκ := (N.extend Pκ hG_κ).carrier
  have : TransitiveModel NGκ := (N.extend Pκ hG_κ).model
  let G₁ : Set ZFSet.{u} := csIterSuccFilter spec hκ G_κ H
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := TransitiveModel.empty_mem N.carrier
  have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
  have h0Pκ : (∅ : ZFSet.{u}) ∈ Pκ.P := Pκ.one_mem_P
  have hGκSubG₁ : ∀ p ∈ G_κ, p ∈ G₁ := fun p hpG => by
    have hpP := hG_κ.subset hpG
    have hpS := (mem_csIterP spec hκIn).mp hpP
    have hRestrEq : restrict p κ = p := by
      ext pr; rw [mem_restrict]
      exact ⟨fun ⟨h, _⟩ => h, fun h => let ⟨a, y, hE⟩ := hpS.2.1.1 pr h
        ⟨h, a, hpS.2.2.1 (mem_dom.mpr ⟨y, hE ▸ h⟩), y, hE⟩⟩
    have hκNot : κ ∉ dom p := fun h => ZFSet.mem_irrefl κ (hpS.2.2.1 h)
    exact ⟨csIterP_mono spec hκN (TransitiveModel.insert_mem hκN hκN)
        (fun z hz => ZFSet.mem_insert_of_mem κ hz) hpP, hRestrEq.symm ▸ hpG,
      fun h => (hκNot h).elim⟩
  have hRealizeH : ∀ q ∈ H, ∃ p ∈ G₁, κ ∈ dom p ∧ val G_κ (apply p κ) = q := fun q hqH => by
    have hqQ : q ∈ val G_κ Qdata.qP := Qdata.eval_P hG_κ ▸ hH.subset hqH
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem (hH.subset hqH)
    obtain ⟨r, hrG, hrFM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp hqQ
    obtain ⟨τ, hτB, hrEq⟩ := Qdata.B_full r (hG_κ.subset hrG) σ hσN hσName hrFM
    have hτN : τ ∈ N.carrier := TransitiveModel.trans Qdata.B_mem hτB
    have hValEq : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r, hrG, hrEq⟩
    have hFMτ : ForcesMem Pκ r τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hrG) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hrG' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r, hrG', hrEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr ⟨r, hrG', hrFM⟩
    obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
      csIterInsertCoord_props spec hκ (hG_κ.subset hrG) hτB hFMτ
    exact ⟨insert (ZFSet.pair κ τ) r,
      ⟨hw'P, hRestr.symm ▸ hrG, fun _ => hAppκ.symm ▸ hValEq.symm ▸ hqH⟩, hκDom,
      (congrArg (val G_κ) hAppκ).trans hValEq⟩
  refine ⟨⟨⟨fun _ hp => hp.1, hGκSubG₁ ∅ hG_κ.one_mem, ?_, ?_⟩,
    fun D hDN hDDense => csIter_extend_succ_meets_dense spec hκ hG_κ hH hDN hDDense⟩,
    hGκSubG₁, hRealizeH⟩
  · intro p' p hp'G hpP hLe
    refine ⟨hpP, hG_κ.upward hp'G.2.1 (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
        (TransitiveModel.insert_mem hκN hκN) hpP) (csIter_le_restrict spec hκIn hκSucc hLe),
      fun hκDom => ?_⟩
    obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff spec hκSucc).mp hLe
    have hκDom' : κ ∈ dom p' := hDomSub hκDom
    have hFM := hAllβ κ (ZFSet.mem_insert κ κ) hκDom
    have hp'S := (mem_csIterP spec hκSucc).mp hp'G.1
    have hpS := (mem_csIterP spec hκSucc).mp hpP
    have hτ'B := (hp'S.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom').1
    have hτB := (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom).1
    have hOpMem : val G_κ (opairName ∅ (apply p' κ) (apply p κ)) ∈ val G_κ Qdata.qLe :=
      (truth_mem hG_κ (opairName_mem h0N (TransitiveModel.trans Qdata.B_mem hτ'B)
          (TransitiveModel.trans Qdata.B_mem hτB)) Qdata.Q_le_mem
        (isName_opairName h0Pκ (Qdata.B_names _ hτ'B) (Qdata.B_names _ hτB))
        Qdata.Q_le_name).mpr ⟨restrict p' κ, hp'G.2.1, hFM⟩
    rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ] at hOpMem
    have hValP : val G_κ (apply p κ) ∈ Q.P := by
      rw [Qdata.eval_P hG_κ]
      exact (truth_mem hG_κ (TransitiveModel.trans Qdata.B_mem hτB) Qdata.Q_P_mem
        (Qdata.B_names _ hτB) Qdata.Q_P_name).mpr ⟨restrict p κ,
          hG_κ.upward hp'G.2.1 (csIterP_restrict_mem spec (spec.κ_ord.mem hκ) hκN
            (TransitiveModel.insert_mem hκN hκN) hpP) (csIter_le_restrict spec hκIn hκSucc hLe),
          (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hκDom).2⟩
    exact hH.upward (hp'G.2.2 hκDom') hValP hOpMem
  · intro p₁ p₂ hp₁ hp₂
    obtain ⟨r₀, hr₀G, hr₀1, hr₀2⟩ := hG_κ.directed hp₁.2.1 hp₂.2.1
    have hq₁ : ∃ q₁ ∈ H, κ ∈ dom p₁ → Q.Le q₁ (val G_κ (apply p₁ κ)) := by
      by_cases h1 : κ ∈ dom p₁
      · exact ⟨val G_κ (apply p₁ κ), hp₁.2.2 h1, fun _ => Q.le_refl _ (hH.subset (hp₁.2.2 h1))⟩
      · exact ⟨Q.one, hH.one_mem, fun h => (h1 h).elim⟩
    have hq₂ : ∃ q₂ ∈ H, κ ∈ dom p₂ → Q.Le q₂ (val G_κ (apply p₂ κ)) := by
      by_cases h2 : κ ∈ dom p₂
      · exact ⟨val G_κ (apply p₂ κ), hp₂.2.2 h2, fun _ => Q.le_refl _ (hH.subset (hp₂.2.2 h2))⟩
      · exact ⟨Q.one, hH.one_mem, fun h => (h2 h).elim⟩
    obtain ⟨q₁, hq₁H, hq₁Le⟩ := hq₁
    obtain ⟨q₂, hq₂H, hq₂Le⟩ := hq₂
    obtain ⟨q, hqH, hqq₁, hqq₂⟩ := hH.directed hq₁H hq₂H
    obtain ⟨σ, hσN, hσName, rfl⟩ := TransitiveModel.trans Q.P_mem (hH.subset hqH)
    obtain ⟨r₁, hr₁G, hr₁FM⟩ := (truth_mem hG_κ hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mp
      (Qdata.eval_P hG_κ ▸ hH.subset hqH)
    obtain ⟨r₂, hr₂G, hr₂0, hr₂1⟩ := hG_κ.directed hr₀G hr₁G
    have hr₃ : ∃ r₃ ∈ G_κ, Pκ.Le r₃ r₂ ∧
        (κ ∈ dom p₁ → ForcesMem Pκ r₃ (opairName ∅ σ (apply p₁ κ)) Qdata.qLe) := by
      by_cases h1 : κ ∈ dom p₁
      · have hτ₁B :=
          (((mem_csIterP spec hκSucc).mp hp₁.1).2.2.2.2 κ (ZFSet.mem_insert κ κ) h1).1
        have hLe1 : val G_κ (opairName ∅ σ (apply p₁ κ)) ∈ val G_κ Qdata.qLe := by
          rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ]
          exact Q.le_trans hqq₁ (hq₁Le h1)
        obtain ⟨ra, hraG, hraFM⟩ := (truth_mem hG_κ
          (opairName_mem h0N hσN (TransitiveModel.trans Qdata.B_mem hτ₁B)) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτ₁B)) Qdata.Q_le_name).mp hLe1
        obtain ⟨r₃, hr₃G, hr₃2, hr₃a⟩ := hG_κ.directed hr₂G hraG
        exact ⟨r₃, hr₃G, hr₃2, fun _ => ForcesMem.mono hraFM hr₃a⟩
      · exact ⟨r₂, hr₂G, Pκ.le_refl r₂ (hG_κ.subset hr₂G), fun h => (h1 h).elim⟩
    obtain ⟨r₃, hr₃G, hr₃2, hr₃Le1⟩ := hr₃
    have hr₄ : ∃ r₄ ∈ G_κ, Pκ.Le r₄ r₃ ∧
        (κ ∈ dom p₂ → ForcesMem Pκ r₄ (opairName ∅ σ (apply p₂ κ)) Qdata.qLe) := by
      by_cases h2 : κ ∈ dom p₂
      · have hτ₂B := ((mem_csIterP spec hκSucc).mp hp₂.1).2.2.2.2 κ (ZFSet.mem_insert κ κ) h2 |>.1
        have hLe2 : val G_κ (opairName ∅ σ (apply p₂ κ)) ∈ val G_κ Qdata.qLe := by
          rw [val_opairName h0Gκ, ← Qdata.eval_le hG_κ]
          exact Q.le_trans hqq₂ (hq₂Le h2)
        obtain ⟨rb, hrbG, hrbFM⟩ := (truth_mem hG_κ
          (opairName_mem h0N hσN (TransitiveModel.trans Qdata.B_mem hτ₂B)) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτ₂B)) Qdata.Q_le_name).mp hLe2
        obtain ⟨r₄, hr₄G, hr₄3, hr₄b⟩ := hG_κ.directed hr₃G hrbG
        exact ⟨r₄, hr₄G, hr₄3, fun _ => ForcesMem.mono hrbFM hr₄b⟩
      · exact ⟨r₃, hr₃G, Pκ.le_refl r₃ (hG_κ.subset hr₃G), fun h => (h2 h).elim⟩
    obtain ⟨r₄, hr₄G, hr₄3, hr₄Le2⟩ := hr₄
    have hr₄1 : Pκ.Le r₄ r₁ := (hr₄3.trans hr₃2).trans hr₂1
    have hr₄0 : Pκ.Le r₄ r₀ := (hr₄3.trans hr₃2).trans hr₂0
    obtain ⟨τ, hτB, hτEq⟩ := Qdata.B_full r₄ (hG_κ.subset hr₄G) σ hσN hσName
      (ForcesMem.mono hr₁FM hr₄1)
    have hτN := TransitiveModel.trans Qdata.B_mem hτB
    have hValτ : val G_κ τ = val G_κ σ :=
      (truth_eq hG_κ hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G, hτEq⟩
    have hFMτ : ForcesMem Pκ r₄ τ Qdata.qP :=
      (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₄G) hτN Qdata.Q_P_mem
        (Qdata.B_names τ hτB) Qdata.Q_P_name).mpr fun G' hG' hr₄G' => by
        rw [(truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G', hτEq⟩]
        exact (truth_mem hG' hσN Qdata.Q_P_mem hσName Qdata.Q_P_name).mpr
          ⟨r₄, hr₄G', ForcesMem.mono hr₁FM hr₄1⟩
    obtain ⟨hw'P, hRestr, hκDom, hAppκ, _⟩ :=
      csIterInsertCoord_props spec hκ (hG_κ.subset hr₄G) hτB hFMτ
    let w' := insert (ZFSet.pair κ τ) r₄
    have hw'G₁ : w' ∈ G₁ := ⟨hw'P, hRestr.symm ▸ hr₄G, fun _ => hAppκ.symm ▸ hValτ.symm ▸ hqH⟩
    have hW'LeP : ∀ p, p ∈ P₁.P → Pκ.Le r₄ (restrict p κ) →
        (κ ∈ dom p → ForcesMem Pκ r₄ (opairName ∅ σ (apply p κ)) Qdata.qLe) → P₁.Le w' p := by
      intro p hpP hr₄p hFMS
      have hRestrLe := (csIterPoset_le_iff spec hκIn).mp hr₄p
      have hpS := (mem_csIterP spec hκSucc).mp hpP
      have hDomSub : dom p ⊆ dom w' := fun β hβ => by
        rcases ZFSet.mem_insert_iff.mp (hpS.2.2.1 hβ) with hEq | hβκ
        · exact hEq.symm ▸ hκDom
        · have hβr : β ∈ dom r₄ := hRestrLe.2.2.1 (mem_dom.mpr ⟨apply p β,
            mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβ, β, hβκ, apply p β, rfl⟩⟩)
          obtain ⟨v, hβv⟩ := mem_dom.mp hβr
          exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hβv⟩
      refine (csIterPoset_le_iff spec hκSucc).mpr ⟨hw'P, hpP, hDomSub, fun β hβS hβp => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hβS with hEq | hβκ
      · subst β; rw [hAppκ, hRestr]
        have hτpB := (hpS.2.2.2.2 κ (ZFSet.mem_insert κ κ) hβp).1
        have hτpN := TransitiveModel.trans Qdata.B_mem hτpB
        refine (forcesMem_iff_forall_generic N Pκ (hG_κ.subset hr₄G)
          (opairName_mem h0N hτN hτpN) Qdata.Q_le_mem
          (isName_opairName h0Pκ (Qdata.B_names τ hτB) (Qdata.B_names _ hτpB))
          Qdata.Q_le_name).mpr fun G' hG' hr₄G' => ?_
        have h0G' : (∅ : ZFSet.{u}) ∈ G' := hG'.one_mem
        rw [val_opairName h0G',
          (truth_eq hG' hτN hσN (Qdata.B_names τ hτB) hσName).mpr ⟨r₄, hr₄G', hτEq⟩,
          ← val_opairName h0G']
        exact (truth_mem hG' (opairName_mem h0N hσN hτpN) Qdata.Q_le_mem
          (isName_opairName h0Pκ hσName (Qdata.B_names _ hτpB))
          Qdata.Q_le_name).mpr ⟨r₄, hr₄G', hFMS hβp⟩
      · have hβr : β ∈ dom (restrict p κ) := mem_dom.mpr ⟨apply p β,
          mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβp, β, hβκ, apply p β, rfl⟩⟩
        have hAppR : apply (restrict p κ) β = apply p β := apply_eq_of_mem
          ((mem_csIterP spec hκIn).mp hRestrLe.2.1).2.1
          (mem_restrict.mpr ⟨pair_apply_mem hpS.2.1 hβp, β, hβκ, apply p β, rfl⟩)
        have hAppW' : apply w' β = apply r₄ β :=
          apply_eq_of_mem ((mem_csIterP spec hκSucc).mp hw'P).2.1
            (ZFSet.mem_insert_of_mem _ (pair_apply_mem ((mem_csIterP spec hκIn).mp
              (hG_κ.subset hr₄G)).2.1 (hRestrLe.2.2.1 hβr)))
        have hRestrW' : restrict w' β = restrict r₄ β := by
          rw [← restrict_restrict_of_subset ((spec.κ_ord.mem hκ).isTransitive β hβκ), hRestr]
        rw [hAppW', hRestrW', ← hAppR]
        exact hRestrLe.2.2.2 β hβκ hβr
    exact ⟨w', hw'G₁,
      hW'LeP p₁ hp₁.1 (hr₄0.trans hr₀1) (fun h1 => ForcesMem.mono (hr₃Le1 h1) hr₄3),
      hW'LeP p₂ hp₂.1 (hr₄0.trans hr₀2) hr₄Le2⟩

/-- **Tail Generic Extension in a CS Iteration (`csIter_extend_tail_generic`)**:
any `N`-generic filter `G_β` for `P_β` (`β ∈ insert κ' κ'`) extends to an `N`-generic filter `G*`
for the full iteration `P_{κ'}` with `G_β ⊆ G*`! -/
theorem csIter_extend_tail_generic {N : CTM.{u}} {κ' β : ZFSet.{u}}
    (spec : CSIterSpec N κ') (hβ : β ∈ insert κ' κ')
    {G_β : Set ZFSet.{u}} (hG_β : IsGeneric (csIterPoset N spec hβ) G_β) :
    ∃ G_full : Set ZFSet.{u},
      IsGeneric (csIterPoset N spec (ZFSet.mem_insert κ' κ')) G_full ∧
      (∀ p ∈ G_β, p ∈ G_full) ∧
      (∀ p ∈ (csIterPoset N spec hβ).P, p ∈ G_full → p ∈ G_β) := by
  have : TransitiveModel N.carrier := N.model
  have hT := TransitiveModel.trans (M := N.carrier)
  have hNe := TransitiveModel.nonempty (M := N.carrier)
  let Pβ := csIterPoset N spec hβ
  let Pfull := csIterPoset N spec (ZFSet.mem_insert κ' κ')
  have hβM : β ∈ N.carrier := csIter_mem_M spec hβ
  have hβSub : β ⊆ κ' := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβκ'
    · exact fun _ h => h
    · exact spec.κ_ord.isTransitive β hβκ'
  -- Key step: given `r ∈ Pfull.P` with `restrict r β ∈ G_β` and dense `D ∈ N.carrier`,
  -- find `s ∈ D` with `s ≤ r` and `restrict s β ∈ G_β`!
  have hStep : ∀ r, r ∈ Pfull.P → restrict r β ∈ G_β → ∀ D ∈ N.carrier, Pfull.IsDense D →
      ∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ restrict s β ∈ G_β := by
    intro r hrP hrG D hDN hDDense
    have hrN := hT Pfull.P_mem hrP
    have hrβN := restrict_mem hrN hβM
    let E := ZFSet.sep (fun q =>
        (∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ q = restrict s β) ∨
        ¬ Pβ.Compat q (restrict r β)) Pβ.P
    have hEN : E ∈ N.carrier := by
      have hRestrDef : Definable2 N.carrier (fun s q => q = restrict s β) :=
        ⟨ZFFormula.isRestrictF 0 1 2, fun _ => β, fun _ => hβM, fun ρ hρ => by
          have h0 : interleave ρ (fun _ => β) 0 = ρ 0 := interleave_even ρ _ 0
          have h1 : interleave ρ (fun _ => β) 1 = β := interleave_odd ρ _ 0
          have h2 : interleave ρ (fun _ => β) 2 = ρ 1 := interleave_even ρ _ 1
          rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hβM) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
      have hB1 : Definable1 N.carrier (fun q =>
          ∃ s ∈ D, s ∈ Pfull.P ∧ Pfull.Le s r ∧ q = restrict s β) :=
        (DefinablePred.bex_const hT hDN
          ((Delta0Pred.mem_const Pfull.P_mem 0).toDefinable.and
            (((Pfull.delta0_le 1 0).spec hrN).toDefinable.and
              (hRestrDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hB2 : Definable1 N.carrier (fun q => ¬ Pβ.Compat q (restrict r β)) :=
        ((DefinablePred.bex_const hT Pβ.P_mem
          ((Pβ.delta0_le 0 1).toDefinable.and
            ((Pβ.delta0_le 1 0).spec hrβN).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      exact TransitiveModel.sep_mem_of_definable ((hB1.or hB2).of_iff fun _ _ => Iff.rfl) Pβ.P_mem
    have hEDense : Pβ.IsDense E := fun q hqP => by
      by_cases hC : Pβ.Compat q (restrict r β)
      · obtain ⟨w, hwP, hwq, hwr⟩ := hC
        obtain ⟨hcP, hcRestr, hcr, _⟩ :=
          csIterConcat_props spec hβ (ZFSet.mem_insert κ' κ') hβSub hwP hrP hwr
        obtain ⟨s, hsD, hsc⟩ := hDDense _ hcP
        have hsP : s ∈ Pfull.P := hsc.mem_left
        have hsβLe : Pβ.Le (restrict s β) w :=
          hcRestr ▸ csIter_le_restrict spec hβ (ZFSet.mem_insert κ' κ') hsc
        exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsβLe.mem_left,
          Or.inl ⟨s, hsD, hsP, hsc.trans hcr, rfl⟩⟩, hsβLe.trans hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr hC⟩, Pβ.le_refl q hqP⟩
    obtain ⟨q, hqG, hqE⟩ := hG_β.meets_dense E hEN hEDense
    rcases (ZFSet.mem_sep.mp hqE).2 with ⟨s, hsD, hsP, hsr, rfl⟩ | hInc
    · exact ⟨s, hsD, hsP, hsr, hqG⟩
    · obtain ⟨w, hwG, hwq, hwr⟩ := hG_β.directed hqG hrG
      exact (hInc ⟨w, hG_β.subset hwG, hwq, hwr⟩).elim
  -- Enumerate all sets in `N.carrier` using `N.countable` and build a descending chain!
  have : Nonempty N.carrier := ⟨⟨∅, TransitiveModel.empty_mem N.carrier⟩⟩
  have : Countable N.carrier := N.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat N.carrier
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n r =>
    open Classical in
    if h : r ∈ Pfull.P ∧ restrict r β ∈ G_β ∧ Pfull.IsDense (enum n).val then
      Classical.choose (hStep r h.1 h.2.1 (enum n).val (enum n).property h.2.2)
    else r
  let seq : ℕ → ZFSet.{u} := Nat.rec ∅ step
  have hRestr0 : restrict (∅ : ZFSet.{u}) β = ∅ := by
    ext pr; rw [mem_restrict]; simp only [ZFSet.notMem_empty, false_and]
  have hSeqInv : ∀ n, seq n ∈ Pfull.P ∧ restrict (seq n) β ∈ G_β := by
    intro n; induction n with
    | zero => exact ⟨Pfull.one_mem_P, hRestr0.symm ▸ hG_β.one_mem⟩
    | succ n ih =>
      change step n (seq n) ∈ Pfull.P ∧ restrict (step n (seq n)) β ∈ G_β
      dsimp only [step]
      split_ifs with h
      · have hs := Classical.choose_spec
          (hStep (seq n) h.1 h.2.1 (enum n).val (enum n).property h.2.2)
        exact ⟨hs.2.1, hs.2.2.2⟩
      · exact ih
  have hSeqLe : ∀ n, Pfull.Le (seq (n + 1)) (seq n) := fun n => by
    change Pfull.Le (step n (seq n)) (seq n)
    dsimp only [step]
    split_ifs with h
    · exact (Classical.choose_spec
        (hStep (seq n) h.1 h.2.1 (enum n).val (enum n).property h.2.2)).2.2.1
    · exact Pfull.le_refl _ (hSeqInv n).1
  have hSeqMono : ∀ m n, m ≤ n → Pfull.Le (seq n) (seq m) := by
    intro m n hmn; induction hmn with
    | refl => exact Pfull.le_refl _ (hSeqInv m).1
    | @step k _ ih => exact (hSeqLe k).trans ih
  let G_full : Set ZFSet.{u} := { p | p ∈ Pfull.P ∧ ∃ n, Pfull.Le (seq n) p }
  have hGFull : IsGeneric Pfull G_full := by
    refine ⟨⟨fun _ h => h.1, ⟨Pfull.one_mem_P, 0, Pfull.le_refl _ Pfull.one_mem_P⟩,
      fun p' p ⟨_, n, hn⟩ hpP hle => ⟨hpP, n, hn.trans hle⟩,
      fun p₁ p₂ ⟨_, n₁, h1⟩ ⟨_, n₂, h2⟩ => ⟨seq (max n₁ n₂),
        ⟨(hSeqInv _).1, max n₁ n₂, Pfull.le_refl _ (hSeqInv _).1⟩,
        (hSeqMono n₁ _ (le_max_left _ _)).trans h1,
        (hSeqMono n₂ _ (le_max_right _ _)).trans h2⟩⟩, fun D hDN hDDense => ?_⟩
    obtain ⟨n, hn⟩ := henum ⟨D, hDN⟩
    have hD_eq : (enum n).val = D := congrArg Subtype.val hn
    have hHit : seq (n + 1) ∈ D := by
      change step n (seq n) ∈ D
      dsimp only [step]
      have hC : seq n ∈ Pfull.P ∧ restrict (seq n) β ∈ G_β ∧ Pfull.IsDense (enum n).val :=
        ⟨(hSeqInv n).1, (hSeqInv n).2, hD_eq.symm ▸ hDDense⟩
      simp only [hC]
      exact hD_eq ▸ (Classical.choose_spec
        (hStep (seq n) hC.1 hC.2.1 (enum n).val (enum n).property hC.2.2)).1
    exact ⟨seq (n + 1), ⟨(hSeqInv (n + 1)).1, n + 1, Pfull.le_refl _ (hSeqInv (n + 1)).1⟩, hHit⟩
  refine ⟨G_full, hGFull, fun p hpG => ?_, fun p hpPβ ⟨_, n, hnp⟩ => ?_⟩
  · have hpPβ : p ∈ Pβ.P := hG_β.subset hpG
    have hpFull : p ∈ Pfull.P := csIterP_mono spec hβM spec.κ_mem hβSub hpPβ
    have hpN := hT Pβ.P_mem hpPβ
    let Dp := ZFSet.sep (fun s => Pfull.Le s p ∨ ¬ Pfull.Compat s p) Pfull.P
    have hDpN : Dp ∈ N.carrier := by
      have h1 : Definable1 N.carrier (fun s => Pfull.Le s p) :=
        ((Pfull.delta0_le 1 0).spec hpN).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      have h2 : Definable1 N.carrier (fun s => ¬ Pfull.Compat s p) :=
        ((DefinablePred.bex_const hT Pfull.P_mem
          ((Pfull.delta0_le 0 1).toDefinable.and
            ((Pfull.delta0_le 1 0).spec hpN).toDefinable)).not).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Compat]
      exact TransitiveModel.sep_mem_of_definable ((h1.or h2).of_iff fun _ _ => Iff.rfl) Pfull.P_mem
    have hDpDense : Pfull.IsDense Dp := fun s hsP => by
      by_cases hC : Pfull.Compat s p
      · obtain ⟨w, hwP, hws, hwp⟩ := hC
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl hwp⟩, hws⟩
      · exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inr hC⟩, Pfull.le_refl s hsP⟩
    obtain ⟨s, ⟨_, n, hns⟩, hsDp⟩ := hGFull.meets_dense Dp hDpN hDpDense
    rcases (ZFSet.mem_sep.mp hsDp).2 with hsp | hInc
    · exact ⟨hpFull, n, hns.trans hsp⟩
    · exfalso; apply hInc
      obtain ⟨w, hwG, hwr, hwp⟩ := hG_β.directed (hSeqInv n).2 hpG
      obtain ⟨hcP, _, hcn, hcw⟩ := csIterConcat_props spec hβ (ZFSet.mem_insert κ' κ') hβSub
        (hG_β.subset hwG) (hSeqInv n).1 hwr
      have hwpFull : Pfull.Le w p := by
        obtain ⟨hwPβ, _, hDomSub, hAllγ⟩ := (csIterPoset_le_iff spec hβ).mp hwp
        exact (csIterPoset_le_iff spec (ZFSet.mem_insert κ' κ')).mpr
          ⟨csIterP_mono spec hβM spec.κ_mem hβSub hwPβ, hpFull, hDomSub,
           fun γ _ hγd => hAllγ γ (((mem_csIterP spec hβ).mp hpPβ).2.2.1 hγd) hγd⟩
      exact ⟨csIterConcat w β (seq n), hcP, hcn.trans hns, hcw.trans hwpFull⟩
  · have hRestrLe : Pβ.Le (restrict (seq n) β) (restrict p β) :=
      csIter_le_restrict spec hβ (ZFSet.mem_insert κ' κ') hnp
    have hpS := (mem_csIterP spec hβ).mp hpPβ
    have hRestrP : restrict p β = p := by
      ext pr; rw [mem_restrict]
      exact ⟨fun ⟨h, _⟩ => h, fun h => let ⟨a, y, hE⟩ := hpS.2.1.1 pr h
        ⟨h, a, hpS.2.2.1 (mem_dom.mpr ⟨y, hE ▸ h⟩), y, hE⟩⟩
    exact hG_β.upward (hSeqInv n).2 hpPβ (hRestrP ▸ hRestrLe)

/-! ### Part 4D: Generic Lifting and Baumgartner's Reflection Lemma -/

/-- Inside the ultrapower `N_U`, the function `jLam : λ → j_U '' λ` sending `α ↦ j_U α` belongs
to `N_U.carrier`! (Constructed in 20 lines via `ordCollapse_graph_mem` on `ultCollapse ⟦id⟧`.) -/
theorem exists_jLamFun_mem_ultrapower (M : CTM.{u}) {κ lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) :
    ∃ jLam ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier,
      IsFunction jLam ∧ dom jLam = lam ∧
      ∀ α ∈ lam, apply jLam α = ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU α := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let S := ultCollapse hSC.1 hSC.2.1 hlamM hU
    (Quotient.mk (ultSetoid M.carrier hSC.1 hlamM hU) (idUltFun hSC.1 hlamM))
  have hSN : S ∈ N_U.carrier := ⟨Quotient.mk _ (idUltFun hSC.1 hlamM), rfl⟩
  have hSOrd : ∀ w ∈ S, ZFSet.IsOrdinal w := fun w hw => by
    obtain ⟨α, hα, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hw
    exact ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU (TransitiveModel.trans hlamM hα)
      (hlamOrd.mem hα)
  have hColEq : ∀ α ∈ lam, ordCollapse S (j_U α) = α := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      ext z; rw [mem_ordCollapse]
      constructor
      · rintro ⟨w, hwLt, hwS, rfl⟩
        obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
        have hβα : β ∈ α := (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.trans hlamM hβ) (TransitiveModel.trans hlamM hα)).mp hwLt
        rw [ih β hβα hβ]; exact hβα
      · intro hzα
        have hzLam : z ∈ lam := hlamOrd.isTransitive.mem_trans hzα hα
        exact ⟨j_U z, (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
            (TransitiveModel.trans hlamM hzLam) (TransitiveModel.trans hlamM hα)).mpr hzα,
          (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨z, hzLam, rfl⟩, ih z hzα hzLam⟩
  have hOTEq : ordType S = lam := by
    ext α; rw [mem_ordType]
    constructor
    · rintro ⟨w, hwS, rfl⟩
      obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
      rwa [hColEq β hβ]
    · intro hα
      exact ⟨j_U α, (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨α, hα, rfl⟩,
        hColEq α hα⟩
  obtain ⟨_, f, hfN, hfBij, hfApp⟩ := ordCollapse_graph_mem (M := N_U.carrier) hSN hSOrd
  rw [hOTEq] at hfBij
  have hlamN : lam ∈ N_U.carrier := ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamOrd
  let jLam := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ w ∈ S, pr = ZFSet.pair α w ∧ ZFSet.pair w α ∈ f)
    (ZFSet.prod lam S)
  have hjLamN : jLam ∈ N_U.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ w ∈ ρ 2, ρ 0 = ZFSet.pair α w ∧ ZFSet.pair w α ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.pair_mem 0 1 5)))
    have hD := hRaw.toDefinable1 (M := N_U.carrier) [lam, S, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hlamN hSN)
  have hjLamMem : ∀ α w, ZFSet.pair α w ∈ jLam ↔ α ∈ lam ∧ w = j_U α := fun α w => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hα, hwS⟩, α', _, w', _, hEq, hw'α'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨β, hβ, rfl⟩ := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mp hwS
      have hαEq : α = β := ((apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hw'α').symm.trans
        (hfApp _ hwS)).trans (hColEq β hβ)
      exact ⟨hα, hαEq.symm ▸ rfl⟩
    · rintro ⟨hα, rfl⟩
      have hwS : j_U α ∈ S := (mem_ultCollapse_idUltFun hSC.1 hSC.2.1 hlamM hU).mpr ⟨α, hα, rfl⟩
      have hMemF : ZFSet.pair (j_U α) α ∈ f := by
        have h1 := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
          ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hwS)
        rwa [hfApp _ hwS, hColEq α hα] at h1
      exact ⟨⟨hα, hwS⟩, α, hα, j_U α, hwS, rfl, hMemF⟩
  have hjFn : IsFunction jLam :=
    ⟨fun pr hpr => let ⟨α, _, w, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr); ⟨α, w, hE⟩,
     fun α w₁ w₂ h1 h2 => ((hjLamMem α w₁).mp h1).2.trans ((hjLamMem α w₂).mp h2).2.symm⟩
  have hjDom : dom jLam = lam := by
    ext α; rw [mem_dom]
    exact ⟨fun ⟨w, hw⟩ => ((hjLamMem α w).mp hw).1,
      fun hα => ⟨j_U α, (hjLamMem α (j_U α)).mpr ⟨hα, rfl⟩⟩⟩
  exact ⟨jLam, hjLamN, hjFn, hjDom,
    fun α hα => apply_eq_of_mem hjFn ((hjLamMem α (j_U α)).mpr ⟨hα, rfl⟩)⟩

/-- Helper: check names of elements of `V_κ^M` stay in `V_κ^M` (for supercompact `κ`). -/
private theorem check_mem_vStageIn_of_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) :
    ∀ x ∈ vStageIn M κ, check (∅ : ZFSet.{u}) x ∈ vStageIn M κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκCard := hκReg.1
  have hκOrd := hκCard.1
  have h0V : (∅ : ZFSet.{u}) ∈ vStageIn M κ := empty_mem_vStageIn hκM hWκ hκOrd
  have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ :=
    fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  intro x; induction x using ZFSet.inductionOn with
  | h x ih =>
    intro hxV
    obtain ⟨hxM, hxRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hxV
    have hCkM : check (∅ : ZFSet.{u}) x ∈ M := check_mem (TransitiveModel.empty_mem M) hxM
    have hSubV : check (∅ : ZFSet.{u}) x ⊆ vStageIn M κ := fun pr hpr => by
      obtain ⟨y, hyx, rfl⟩ := mem_check.mp hpr
      have hyV : y ∈ vStageIn M κ := vStageIn_trans hκM hκOrd hxV hyx
      exact pair_mem_vStageIn hκM hWκ hκCard (ih y hyx hyV) h0V
    have hxRkMem : x.rank.toZFSet ∈ κ := by
      rw [← hκOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hxRk, rfl⟩
    obtain ⟨γ, hγκ, hVInj⟩ := hSmallV x.rank.toZFSet hxRkMem
    have hxSubV : x ⊆ vStageIn M x.rank.toZFSet := fun y hyx =>
      (mem_vStageIn_iff (TransitiveModel.trans hκM hxRkMem) (hκOrd.mem hxRkMem)).mpr
        ⟨TransitiveModel.trans hxM hyx,
          by rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hyx⟩
    have hxInjγ : HasInjectionIn M x γ :=
      hasInjectionIn_trans hxM (vStageIn_mem (TransitiveModel.trans hκM hxRkMem))
        (TransitiveModel.trans hκM hγκ) (hasInjectionIn_of_subset hxM hxSubV) hVInj
    have hCkInjX : HasInjectionIn M (check (∅ : ZFSet.{u}) x) x := by
      have hCkDef := definable2_check (M := M) (TransitiveModel.empty_mem M)
      let proj := ZFSet.sep (fun pr => ∃ y ∈ x, ∃ z ∈ check (∅ : ZFSet.{u}) x,
          z = ZFSet.pair (check ∅ y) ∅ ∧ pr = ZFSet.pair z y) (ZFSet.prod (check ∅ x) x)
      have hProjM : proj ∈ M := by
        have hP : Definable1 M (fun pr => ∃ y ∈ x, ∃ z ∈ check (∅ : ZFSet.{u}) x,
            (∃ c ∈ M, c = check ∅ y ∧ z = ZFSet.pair c ∅) ∧ pr = ZFSet.pair z y) :=
          (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hxM
            (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hCkM
              ((DefinablePred.ex
                ((hCkDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                  ((Delta0Pred.isPair (TransitiveModel.trans (M := M))
                    (TransitiveModel.nonempty (M := M)) 1 0 2).spec
                    (TransitiveModel.empty_mem M)).toDefinable)).and
                (Delta0Pred.isPair (TransitiveModel.trans (M := M))
                  (TransitiveModel.nonempty (M := M)) 0 1 2).toDefinable))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun pr _ => ?_)
          (TransitiveModel.prod_mem hCkM hxM)
        exact exists_congr fun y => and_congr_right fun hy =>
          exists_congr fun z => and_congr_right fun _ => and_congr_left fun _ =>
            ⟨fun ⟨_, _, rfl, hE⟩ => hE, fun hE =>
              ⟨check ∅ y, check_mem (TransitiveModel.empty_mem M) (TransitiveModel.trans hxM hy),
               rfl, hE⟩⟩
      refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ y _ h1 h2 => ?_⟩
      · obtain ⟨y, hyx, hEq⟩ := mem_check.mp hz
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hyx⟩, y, hyx, z, hz, hEq, rfl⟩,
          fun y' hy' => ?_⟩
        obtain ⟨_, y'', _, z', _, hEq', hPr⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
        exact check_inj_pfa (ZFSet.pair_inj.mp (hEq'.symm.trans hEq)).1
      · obtain ⟨_, _, _, _, _, hE1, hP1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hE2, hP2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
        exact hE1.trans hE2.symm
    exact mem_vStageIn_of_subset_and_small hκM hWκ hκReg hCkM hSubV
      ⟨γ, hγκ, hasInjectionIn_trans hCkM hxM (TransitiveModel.trans hκM hγκ) hCkInjX hxInjγ⟩

/-- **Generic Lifting Lemma (`ultrapower_generic_lift`)**:
given `j_U : M ≺ N_U` with `j_U (P_κ) = P_{κ'}^{N_U}`, `∀ p ∈ P_κ, j_U p = p`, and `G*` generic
for `P_{κ'}^{N_U}` over `N_U` extending `G_κ`, the embedding `j_U` lifts to an elementary embedding
`j_U⁺ : M[G_κ] ≺ N_U[G*]` satisfying `j_U⁺ (val G_κ τ) = val G* (j_U τ)` and fixing `V_κ^M`! -/
theorem ultrapower_generic_lift (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    {G_κ G_full : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) G_κ)
    (hG_full : IsGeneric
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) G_full)
    (hExt : ∀ p ∈ G_κ, p ∈ G_full) :
    ∃ liftEmb : ZFSet.{u} → ZFSet.{u},
      (∀ τ ∈ M.carrier, IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P τ →
        liftEmb (val G_κ τ) =
          val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU τ)) ∧
      (∀ x ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier,
        liftEmb x ∈ ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
          (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
            (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
            (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
            (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier) ∧
      (∀ φ ρ, (∀ i, ρ i ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier) →
        (Realize (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM) hG_κ).carrier φ ρ ↔
          Realize ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
            (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
              (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
              (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
              (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier
            φ (liftEmb ∘ ρ))) ∧
      (∀ x ∈ vStageIn M.carrier κ, liftEmb x = x) := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM
  let Pκ' := pfaIterPoset N_U (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
    (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
    (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)
  obtain ⟨_, hjP, hjLe, _, _, hjFixP⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamOrd hκLam hU
  have hjName : ∀ τ ∈ M.carrier, IsName Pκ.P τ → IsName Pκ'.P (j_U τ) := fun τ hτM hτN => by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isNameF 0 1)
      (envCons Pκ.P (envCons τ (fun _ => ∅))) (fun i => by
        rcases i with _ | _ | i
        · exact Pκ.P_mem
        · exact hτM
        · exact TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isNameF Pκ.P_mem hτM).mpr hτN)
    have hP' : (j_U ∘ envCons Pκ.P (envCons τ (fun _ => ∅))) 0 = Pκ'.P := hjP
    have hτ' : (j_U ∘ envCons Pκ.P (envCons τ (fun _ => ∅))) 1 = j_U τ := rfl
    have hR' := (realize_isNameF (hP'.symm ▸ Pκ'.P_mem)
      (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hτM)).mp hR
    rwa [hP', hτ'] at hR'
  have hElemNames : ∀ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) → (∀ i, IsName Pκ.P (ρ i)) →
      (Realize (M.extend Pκ hG_κ).carrier φ (val G_κ ∘ ρ) →
        Realize (N_U.extend Pκ' hG_full).carrier φ (val G_full ∘ (j_U ∘ ρ))) := by
    intro φ ρ hρM hρN hReal
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG_κ φ hρM hρN).mp hReal
    have hpP : p ∈ Pκ.P := hG_κ.subset hpG
    have hpM : p ∈ M.carrier := TransitiveModel.trans Pκ.P_mem hpP
    have hRFM : Realize M.carrier (ZFFormula.forcesF φ)
        (envCons Pκ.P (envCons Pκ.le (envCons p ρ))) :=
      (realize_forcesF Pκ φ hρM).mpr hpF
    have hRFN := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.forcesF φ)
      (envCons Pκ.P (envCons Pκ.le (envCons p ρ))) (fun i => by
        rcases i with _ | _ | _ | i
        · exact Pκ.P_mem
        · exact Pκ.le_mem
        · exact hpM
        · exact hρM i)).mp hRFM
    have hEnvEq : (j_U ∘ envCons Pκ.P (envCons Pκ.le (envCons p ρ))) =
        envCons Pκ'.P (envCons Pκ'.le (envCons p (j_U ∘ ρ))) := by
      funext i; rcases i with _ | _ | _ | i
      · exact hjP
      · exact hjLe
      · exact hjFixP p hpP
      · rfl
    rw [hEnvEq] at hRFN
    have hpF' : Forces Pκ' φ p (j_U ∘ ρ) :=
      (realize_forcesF Pκ' φ (fun i => ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU
        (hρM i))).mp hRFN
    exact (truth_lemma hG_full φ (fun i => ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU (hρM i))
      (fun i => hjName (ρ i) (hρM i) (hρN i))).mpr ⟨p, hExt p hpG, hpF'⟩
  have hElemNamesIff : ∀ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) → (∀ i, IsName Pκ.P (ρ i)) →
      (Realize (M.extend Pκ hG_κ).carrier φ (val G_κ ∘ ρ) ↔
        Realize (N_U.extend Pκ' hG_full).carrier φ (val G_full ∘ (j_U ∘ ρ))) := fun φ ρ hρM hρN =>
    ⟨hElemNames φ ρ hρM hρN, fun h => by
      by_contra hNot; exact hElemNames (.not φ) ρ hρM hρN hNot h⟩
  have hWellDef : ∀ τ₁ ∈ M.carrier, IsName Pκ.P τ₁ → ∀ τ₂ ∈ M.carrier, IsName Pκ.P τ₂ →
      val G_κ τ₁ = val G_κ τ₂ → val G_full (j_U τ₁) = val G_full (j_U τ₂) :=
    fun τ₁ h1M h1N τ₂ h2M h2N hEq =>
      hElemNames (.eq 0 1) (envCons τ₁ (envCons τ₂ (fun _ => ∅)))
        (fun | 0 => h1M | 1 => h2M | _ + 2 => TransitiveModel.empty_mem M.carrier)
        (fun | 0 => h1N | 1 => h2N | _ + 2 => isName_empty Pκ.P) hEq
  let liftEmb : ZFSet.{u} → ZFSet.{u} := fun x =>
    open Classical in
    if h : x ∈ (M.extend Pκ hG_κ).carrier then val G_full (j_U (Classical.choose h)) else ∅
  have hLiftVal : ∀ τ ∈ M.carrier, IsName Pκ.P τ → liftEmb (val G_κ τ) = val G_full (j_U τ) := by
    intro τ hτM hτN
    have hMem : val G_κ τ ∈ (M.extend Pκ hG_κ).carrier := ⟨τ, hτM, hτN, rfl⟩
    dsimp only [liftEmb]; simp only [hMem]
    have hSp := Classical.choose_spec hMem
    exact hWellDef _ hSp.1 hSp.2.1 τ hτM hτN hSp.2.2
  have hLiftMem : ∀ x ∈ (M.extend Pκ hG_κ).carrier,
      liftEmb x ∈ (N_U.extend Pκ' hG_full).carrier := by
    rintro _ ⟨τ, hτM, hτN, rfl⟩
    rw [hLiftVal τ hτM hτN]
    exact ⟨j_U τ, ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hτM, hjName τ hτM hτN, rfl⟩
  have hLiftElem : ∀ φ ρ, (∀ i, ρ i ∈ (M.extend Pκ hG_κ).carrier) →
      (Realize (M.extend Pκ hG_κ).carrier φ ρ ↔
        Realize (N_U.extend Pκ' hG_full).carrier φ (liftEmb ∘ ρ)) := fun φ ρ hρ => by
    let σ : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => (Classical.choose_spec (hρ i)).1
    have hσN : ∀ i, IsName Pκ.P (σ i) := fun i => (Classical.choose_spec (hρ i)).2.1
    have hσVal : val G_κ ∘ σ = ρ := funext fun i => (Classical.choose_spec (hρ i)).2.2
    have hLiftEq : liftEmb ∘ ρ = val G_full ∘ (j_U ∘ σ) :=
      funext fun i => by
        rw [Function.comp_apply, ← (Classical.choose_spec (hρ i)).2.2]
        exact hLiftVal _ (hσM i) (hσN i)
    rw [hLiftEq, ← hσVal]
    exact hElemNamesIff φ σ hσM hσN
  have hLiftFix : ∀ x ∈ vStageIn M.carrier κ, liftEmb x = x := fun x hxV => by
    have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M.carrier (vStageIn M.carrier α) γ :=
      fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
    have hCkV : check (∅ : ZFSet.{u}) x ∈ vStageIn M.carrier κ :=
      check_mem_vStageIn_of_mem hSC x hxV
    have hCkM : check (∅ : ZFSet.{u}) x ∈ M.carrier :=
      ((mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mp hCkV).1
    have h0Gκ : (∅ : ZFSet.{u}) ∈ G_κ := hG_κ.one_mem
    have h0GF : (∅ : ZFSet.{u}) ∈ G_full := hG_full.one_mem
    have h1 := hLiftVal (check (∅ : ZFSet.{u}) x) hCkM (isName_check Pκ.one_mem_P x)
    rw [val_check h0Gκ] at h1
    change liftEmb x = val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU (check ∅ x)) at h1
    rw [j_U_eq_self_of_mem_vStageIn hSC.1 hSC.2.1 hSC.2.2.1.1.1 hSmallV hlamM hU hCkV,
      val_check h0GF] at h1
    exact h1
  exact ⟨liftEmb, hLiftVal, hLiftMem, hLiftElem, hLiftFix⟩

/-- Helper: given a surjection `e : λ ↠ dom QP'` in `M`, builds `je : λ → ran (j_U e)` inside
`N_U` satisfying `apply je α = j_U (apply e α)` for all `α ∈ λ`. -/
private theorem exists_je_map_mem_ultrapower (M : CTM.{u}) {κ lam U QP' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hDomNe : (dom QP').Nonempty) :
    ∃ e ∈ M.carrier, ∃ je ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier,
      e ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier ∧
      IsSurjection lam (dom QP') e ∧
      IsFunction je ∧
      ∀ α σ, ZFSet.pair α σ ∈ je ↔
        α ∈ lam ∧ σ = ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU (apply e α) := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hQP'M : QP' ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hQP'H).1
  have hDomM : dom QP' ∈ M.carrier := dom_mem hQP'M
  have hDomH : dom QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := by
    have hDomSub : dom QP' ⊆ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := fun σ hσ => by
      obtain ⟨p, hσp⟩ := mem_dom.mp hσ
      have hPrH := hHTrans _ hQP'H hσp
      exact hHTrans _ (hHTrans _ hPrH (ZFSet.mem_insert {σ} { {σ, p} }))
        (ZFSet.mem_singleton.mpr rfl)
    have hDomSubTc : dom QP' ⊆ tc QP' := fun σ hσ => by
      obtain ⟨p, hσp⟩ := mem_dom.mp hσ
      exact isTransitive_tc _ _ (isTransitive_tc _ _ (subset_tc _ hσp)
        (ZFSet.mem_insert {σ} { {σ, p} })) (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨_, ν, hνθ, hTcInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hQP'H
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hDomM hDomSub
      ⟨ν, hνθ, hasInjectionIn_trans hDomM (tc_mem hQP'M) (TransitiveModel.trans hθM hνθ)
        (hasInjectionIn_of_subset hDomM hDomSubTc) hTcInj⟩
  have hDomInjLam : HasInjectionIn M.carrier (dom QP') lam := by
    obtain ⟨μ, hμθ, hInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hDomH
    exact hasInjectionIn_trans hDomM (TransitiveModel.trans hθM hμθ) hlamM hInj
      (hasInjectionIn_of_mem_cardSuccIn hlamM hμθ)
  obtain ⟨σ₀, hσ₀⟩ := hDomNe
  obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hDomM hlamM hσ₀ hDomInjLam
  have hlamH : lam ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    ordinal_mem_heredCardLtIn hθM hθReg.1 (mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1)
  have heH : e ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 heM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hlamH hDomH) heFunc.1
  have heN : e ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU e heH
  have hjeN : j_U e ∈ N_U.carrier := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU heM
  have hjeFn : IsFunction (j_U e) := by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isFunctionF 0)
      (envCons e (fun _ => ∅)) (fun | 0 => heM | _ + 1 => TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isFunctionF heM).mpr (isFunction_of_isFunc heFunc))
    exact (realize_isFunctionF hjeN).mp hR
  obtain ⟨jLam, hjLamN, hjLamFn, hjLamDom, hjLamApp⟩ :=
    exists_jLamFun_mem_ultrapower M hSC hlamM hlamCard.1 hU
  have hlamN : lam ∈ N_U.carrier :=
    ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamCard.1
  let je := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ σ ∈ ran (j_U e),
      pr = ZFSet.pair α σ ∧ ∃ w ∈ ran jLam, ZFSet.pair α w ∈ jLam ∧ ZFSet.pair w σ ∈ j_U e)
    (ZFSet.prod lam (ran (j_U e)))
  have hjeMapN : je ∈ N_U.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ σ ∈ ρ 2, ρ 0 = ZFSet.pair α σ ∧
          ∃ w ∈ ρ 3, ZFSet.pair α w ∈ ρ 4 ∧ ZFSet.pair w σ ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
    have hD := hRaw.toDefinable1 (M := N_U.carrier) [lam, ran (j_U e), ran jLam, jLam, j_U e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hlamN
        · exact ran_mem hjeN
        · exact ran_mem hjLamN
        · exact hjLamN
        · exact hjeN)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hlamN (ran_mem hjeN))
  have hjPair : ∀ a b, a ∈ M.carrier → b ∈ M.carrier →
      j_U (ZFSet.pair a b) = ZFSet.pair (j_U a) (j_U b) := fun a b haM hbM => by
    have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isPair 0 1 2)
      (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
      (fun | 0 => haM | 1 => hbM | 2 => TransitiveModel.pair_mem haM hbM
           | _ + 3 => TransitiveModel.empty_mem M.carrier)).mp
      ((realize_isPair (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.pair_mem haM hbM)).mpr rfl)
    exact (realize_isPair (TransitiveModel.trans (M := N_U.carrier))
      (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU (TransitiveModel.pair_mem haM hbM))).mp hR
  have hjeMapMem : ∀ α σ, ZFSet.pair α σ ∈ je ↔ α ∈ lam ∧ σ = j_U (apply e α) := fun α σ => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hα, _⟩, α', _, σ', _, hEq, w, _, hαw, hwσ⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hwEq : w = j_U α := (apply_eq_of_mem hjLamFn hαw).symm.trans (hjLamApp α hα)
      have heApp := pair_apply_mem (isFunction_of_isFunc heFunc)
        ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      have hjIn : ZFSet.pair (j_U α) (j_U (apply e α)) ∈ j_U e := by
        rw [← hjPair α (apply e α) (TransitiveModel.trans hlamM hα)
          (apply_mem heM (TransitiveModel.trans hlamM hα))]
        exact (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.pair_mem (TransitiveModel.trans hlamM hα)
            (apply_mem heM (TransitiveModel.trans hlamM hα))) heM).mpr heApp
      exact ⟨hα, hjeFn.2 (j_U α) σ (j_U (apply e α)) (hwEq ▸ hwσ) hjIn⟩
    · rintro ⟨hα, rfl⟩
      have heApp := pair_apply_mem (isFunction_of_isFunc heFunc)
        ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      have hjIn : ZFSet.pair (j_U α) (j_U (apply e α)) ∈ j_U e := by
        rw [← hjPair α (apply e α) (TransitiveModel.trans hlamM hα)
          (apply_mem heM (TransitiveModel.trans hlamM hα))]
        exact (ultrapowerEmb_mem_iff hSC.1 hSC.2.1 hlamM hU
          (TransitiveModel.pair_mem (TransitiveModel.trans hlamM hα)
            (apply_mem heM (TransitiveModel.trans hlamM hα))) heM).mpr heApp
      have hjLamIn : ZFSet.pair α (j_U α) ∈ jLam := by
        have h1 := pair_apply_mem hjLamFn (hjLamDom.symm ▸ hα)
        rwa [hjLamApp α hα] at h1
      exact ⟨⟨hα, mem_ran.mpr ⟨j_U α, hjIn⟩⟩, α, hα, j_U (apply e α), mem_ran.mpr ⟨j_U α, hjIn⟩,
        rfl, j_U α, mem_ran.mpr ⟨α, hjLamIn⟩, hjLamIn, hjIn⟩
  have hjeMapFn : IsFunction je :=
    ⟨fun pr hpr => let ⟨α, _, σ, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr); ⟨α, σ, hE⟩,
     fun α s₁ s₂ h1 h2 => ((hjeMapMem α s₁).mp h1).2.trans ((hjeMapMem α s₂).mp h2).2.symm⟩
  exact ⟨e, heM, je, hjeMapN, heN, ⟨heFunc, heSurj⟩, hjeMapFn, hjeMapMem⟩

/-- Membership in `N` of the `Pκ'`-name `τH'` coding the pointwise image `H' = liftEmb '' H`. -/
private theorem liftedHName_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    (PκN : ForcingPoset N) {P₁P lam κ e je : ZFSet.{u}}
    (hP₁P : P₁P ∈ N) (hlam : lam ∈ N) (hκ : κ ∈ N) (he : e ∈ N) (hje : je ∈ N)
    (heFunc : ZFSet.IsFunc lam (ran e) e)
    (hjeFn : IsFunction je) (hjeDom : ∀ α ∈ lam, ZFSet.pair α (apply je α) ∈ je)
    (hP₁Fn : ∀ p ∈ P₁P, IsFunction p) :
    ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁P,
      pr = ZFSet.pair (apply je α) p ∧ κ ∈ dom p ∧
      ForcesEq PκN (restrict p κ) (apply e α) (apply p κ)) (ZFSet.prod (ran je) P₁P) ∈ N := by
  have hT := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  have hFEq := definable3_forcesEq PκN
  have hRestrDef : Definable2 N (fun p r => r = restrict p κ) :=
    ⟨ZFFormula.isRestrictF 0 1 2, fun _ => κ, fun _ => hκ, fun ρ hρ => by
      have h0 : interleave ρ (fun _ => κ) 0 = ρ 0 := interleave_even ρ _ 0
      have h1 : interleave ρ (fun _ => κ) 1 = κ := interleave_odd ρ _ 0
      have h2 : interleave ρ (fun _ => κ) 2 = ρ 1 := interleave_even ρ _ 1
      rw [realize_isRestrictF (h0.symm ▸ hρ 0) (h1.symm ▸ hκ) (h2.symm ▸ hρ 1), h0, h1, h2]⟩
  have hInner : DefinablePred N (fun ρ =>
      ∃ r ∈ N, r = restrict (ρ 2) κ ∧ ForcesEq PκN r (ρ 0) (ρ 1)) :=
    (DefinablePred.ex
      ((hRestrDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
        (hFEq.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hMid : DefinablePred N (fun ρ =>
      ∃ v ∈ N, ZFSet.pair κ v ∈ ρ 0 ∧
        ∃ σ ∈ ran e, ZFSet.pair (ρ 1) σ ∈ e ∧
        ∃ r ∈ N, r = restrict (ρ 0) κ ∧ ForcesEq PκN r σ v) :=
    (DefinablePred.ex
      ((((Delta0Pred.pair_mem hT hNe 1 0 2).reindex
          (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hκ).toDefinable.and
        (DefinablePred.bex_const hT (ran_mem he)
          ((Delta0Pred.pair_mem_const hT hNe he 3 0).toDefinable.and hInner)))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP : Definable1 N (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁P,
      (∃ s ∈ ran je, ZFSet.pair α s ∈ je ∧ pr = ZFSet.pair s p) ∧
      (∃ v ∈ N, ZFSet.pair κ v ∈ p ∧
        ∃ σ ∈ ran e, ZFSet.pair α σ ∈ e ∧
        ∃ r ∈ N, r = restrict p κ ∧ ForcesEq PκN r σ v)) :=
    (DefinablePred.bex_const hT hlam
      (DefinablePred.bex_const hT hP₁P
        ((DefinablePred.bex_const hT (ran_mem hje)
            ((Delta0Pred.pair_mem_const hT hNe hje 2 0).toDefinable.and
              (Delta0Pred.isPair hT hNe 0 1 3).toDefinable)).and
          hMid))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (ran_mem hje) hP₁P)
  refine exists_congr fun α => and_congr_right fun hα =>
    exists_congr fun p => and_congr_right fun hp => ?_
  have hpN := hT hP₁P hp
  have hpFn := hP₁Fn p hp
  have heApp := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
  have hjeApp := hjeDom α hα
  refine and_congr
    ⟨fun ⟨s, _, hαs, hEq⟩ => by rw [apply_eq_of_mem hjeFn hαs]; exact hEq,
     fun hEq => ⟨apply je α, mem_ran.mpr ⟨α, hjeApp⟩, hjeApp, hEq⟩⟩ ?_
  constructor
  · rintro ⟨v, _, hκv, σ, _, hασ, r, _, rfl, hF⟩
    have hvEq : v = apply p κ := (apply_eq_of_mem hpFn hκv).symm
    have hσEq : σ = apply e α := (apply_eq_of_mem (isFunction_of_isFunc heFunc) hασ).symm
    exact ⟨mem_dom.mpr ⟨v, hκv⟩, hvEq ▸ hσEq ▸ hF⟩
  · rintro ⟨hκd, hF⟩
    exact ⟨apply p κ, apply_mem hpN hκ, pair_apply_mem hpFn hκd, apply e α,
      mem_ran.mpr ⟨α, heApp⟩, heApp, restrict p κ, restrict_mem hpN hκ, rfl, hF⟩

/-- Given the generic lifting setup where stage `κ` of `specN` is `(QP', Qle', Qone')` and
`G_full` extends `G₁ = csIterSuccFilter specN hκLt G_κ H` (and restricts back to `G₁` on `P₁`),
the pointwise image `H' = { liftEmb q | q ∈ H }` belongs to `N_U[G_full]`! -/
private theorem exists_lifted_H_mem (M : CTM.{u}) {κ f lam U QP' Qle' Qone' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hQP'N : IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P QP')
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G_κ : Set ZFSet.{u}}
    (hStageEq :
      let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
      let specN := pfaIterSpec N_U (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)
      let hκLt := (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1
      (csIterStageQ N_U specN hκLt).qP = QP' ∧
      (csIterStageQ N_U specN hκLt).qLe = Qle' ∧
      (csIterStageQ N_U specN hκLt).qOne = Qone')
    {H G_full : Set ZFSet.{u}} {liftEmb : ZFSet.{u} → ZFSet.{u}}
    (hG_κN : IsGeneric (csIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (ZFSet.mem_insert_of_mem _
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1)) G_κ)
    (hH : IsGeneric ((csIterStageQ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1).eval hG_κN) H)
    (hG_full : IsGeneric
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) G_full)
    (hG₁Sub : ∀ p ∈ csIterSuccFilter
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1 G_κ H,
      p ∈ G_full)
    (hG₁Back : ∀ p ∈ (csIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
      (csIter_succ_mem_insert
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1)).P,
      p ∈ G_full → p ∈ csIterSuccFilter
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU).1 G_κ H)
    (hLiftVal : ∀ τ ∈ M.carrier, IsName (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM).P τ →
      liftEmb (val G_κ τ) =
        val G_full (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU τ)) :
    ∃ H' ∈ ((ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).extend
      (pfaIterPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) hG_full).carrier,
      ∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hSC.1 hSC.2.1 hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfM
  have hκ'N := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1
  have hκ'Ord := ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1
  have hf'N := ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  obtain ⟨hκLt, hjP, _, hStageκP, _, _⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU
  let PκN := csIterPoset N_U specN (ZFSet.mem_insert_of_mem _ hκLt)
  let P₁ := csIterPoset N_U specN (csIter_succ_mem_insert specN hκLt)
  let Pκ' := pfaIterPoset N_U hκ'N hκ'Ord hf'N
  have hQP'M : QP' ∈ M.carrier :=
    ((mem_heredCardLtIn (cardSuccIn_mem hlamM) (isCardinalIn_cardSuccIn hlamM)).mp hQP'H).1
  have hDomM : dom QP' ∈ M.carrier := dom_mem hQP'M
  have hDomNe : (dom QP').Nonempty := by
    have hOneIn : ((csIterStageQ N_U specN hκLt).eval hG_κN).one ∈ val G_κ QP' := by
      rw [← hStageEq.1, ← (csIterStageQ N_U specN hκLt).eval_P hG_κN]
      exact ((csIterStageQ N_U specN hκLt).eval hG_κN).one_mem_P
    obtain ⟨σ, p, hσp, _, _⟩ := mem_val.mp hOneIn
    exact ⟨σ, mem_dom.mpr ⟨p, hσp⟩⟩
  obtain ⟨e, heM, je, hjeMapN, heN, ⟨heFunc, heSurj⟩, hjeMapFn, hjeMapMem⟩ :=
    exists_je_map_mem_ultrapower M hSC hlamM hlamCard hκLam hU hQP'H hDomNe
  have hlamN : lam ∈ N_U.carrier :=
    ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hlamM hlamCard.1
  -- Build the `Pκ'`-name `τ_H' ∈ N_U.carrier`!
  let τH' := ZFSet.sep (fun pr => ∃ α ∈ lam, ∃ p ∈ P₁.P,
      pr = ZFSet.pair (apply je α) p ∧ κ ∈ dom p ∧
      ForcesEq PκN (restrict p κ) (apply e α) (apply p κ)) (ZFSet.prod (ran je) P₁.P)
  have hκN : κ ∈ N_U.carrier := ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1
  have hτH'N : τH' ∈ N_U.carrier :=
    liftedHName_mem PκN P₁.P_mem hlamN hκN heN hjeMapN
      ⟨fun z hz => by
        obtain ⟨α, hα, σ, _, rfl⟩ := ZFSet.mem_prod.mp (heFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, heFunc.2⟩
      hjeMapFn
      (fun α hα => by
        have hjeApp : ZFSet.pair α (j_U (apply e α)) ∈ je := (hjeMapMem α _).mpr ⟨hα, rfl⟩
        rw [apply_eq_of_mem hjeMapFn hjeApp]; exact hjeApp)
      (fun p hp => ((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp).2.1)
  have hτH'Name : IsName Pκ'.P τH' := by
    rw [isName_iff]; intro pr hpr
    obtain ⟨_, α, hα, p, hpP₁, rfl, _, _⟩ := ZFSet.mem_sep.mp hpr
    have hσDom : apply e α ∈ dom QP' := apply_mem_codomain heFunc hα
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hEq, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hσM : apply e α ∈ M.carrier := TransitiveModel.trans hDomM hσDom
    have hjσName : IsName Pκ'.P (j_U (apply e α)) := by
      have hR := (ultrapowerEmb_elementary hSC.1 hSC.2.1 hlamM hU (ZFFormula.isNameF 0 1)
        (envCons Pκ.P (envCons (apply e α) (fun _ => ∅)))
        (fun
          | 0 => Pκ.P_mem
          | 1 => hσM
          | _ + 2 => TransitiveModel.empty_mem M.carrier)).mp
        ((realize_isNameF Pκ.P_mem hσM).mpr hσName)
      have hP' : (j_U ∘ envCons Pκ.P (envCons (apply e α) (fun _ => ∅))) 0 = Pκ'.P := hjP
      have hR' := (realize_isNameF (hP'.symm ▸ Pκ'.P_mem)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hσM)).mp hR
      rwa [hP'] at hR'
    have hjeEq : apply je α = j_U (apply e α) :=
      apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)
    have hSuccSub : insert κ κ ⊆ j_U κ := fun z hz => by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzκ
      · exact hκLt
      · exact hκ'Ord.isTransitive.mem_trans hzκ hκLt
    have hpPκ' : p ∈ Pκ'.P :=
      csIterP_mono specN (TransitiveModel.insert_mem hκN hκN) hκ'N hSuccSub hpP₁
    exact ⟨apply je α, p, rfl, hpPκ', hjeEq.symm ▸ hjσName⟩
  refine ⟨val G_full τH', ⟨τH', hτH'N, hτH'Name, rfl⟩, fun y => ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨s, p, hsp, hpGF, rfl⟩
    obtain ⟨_, α, hα, p', hpP₁, hEq, hκd, hFEq⟩ := ZFSet.mem_sep.mp hsp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hpG₁ := hG₁Back p hpP₁ hpGF
    have hrGκ : restrict p κ ∈ G_κ := hpG₁.2.1
    have hqH : val G_κ (apply p κ) ∈ H := hpG₁.2.2 hκd
    have hσDom : apply e α ∈ dom QP' := apply_mem_codomain heFunc hα
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hE, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    have hσN : apply e α ∈ N_U.carrier := apply_mem heN (TransitiveModel.trans hlamN hα)
    have hpκB := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hpP₁).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκd).1
    have hValEq : val G_κ (apply e α) = val G_κ (apply p κ) :=
      (truth_eq hG_κN hσN (TransitiveModel.trans (csIterStageQ N_U specN hκLt).B_mem hpκB)
        (by change IsName (csIterP N_U specN κ) _; rw [hStageκP]; exact hσName)
        ((csIterStageQ N_U specN hκLt).B_names _ hpκB)).mpr ⟨restrict p κ, hrGκ, hFEq⟩
    have hjeEq : apply je α = j_U (apply e α) :=
      apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)
    refine ⟨val G_κ (apply p κ), hqH, ?_⟩
    rw [hjeEq, ← hValEq, hLiftVal (apply e α) (TransitiveModel.trans hDomM hσDom) hσName]
  · rintro ⟨q, hqH, rfl⟩
    have hqVal : q ∈ val G_κ QP' := by
      rw [← hStageEq.1, ← (csIterStageQ N_U specN hκLt).eval_P hG_κN]; exact hH.subset hqH
    obtain ⟨σ, r₀, hσr₀, _, rfl⟩ := mem_val.mp hqVal
    have hσDom : σ ∈ dom QP' := mem_dom.mpr ⟨r₀, hσr₀⟩
    obtain ⟨σ', r₀', hE, _, hσName⟩ := (isName_iff.mp hQP'N) _ hσr₀
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨α, hα, hασ⟩ := heSurj σ hσDom
    have hσEq : apply e α = σ := apply_eq_of_mem (isFunction_of_isFunc heFunc) hασ
    obtain ⟨_, _, hRealizeH⟩ := csIter_extend_succ_generic specN hκLt hG_κN hH
    obtain ⟨p₀, hp₀G₁, hκp₀, hp₀Val⟩ := hRealizeH (val G_κ σ) hqH
    have hp₀B := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp₀G₁.1).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκp₀).1
    have hp₀FM := (((mem_csIterP specN (csIter_succ_mem_insert specN hκLt)).mp hp₀G₁.1).2.2.2.2
      κ (ZFSet.mem_insert κ κ) hκp₀).2
    have hσN : σ ∈ N_U.carrier := hσEq ▸ apply_mem heN (TransitiveModel.trans hlamN hα)
    obtain ⟨r₁, hr₁G, hr₁Eq⟩ := (truth_eq hG_κN hσN
      (TransitiveModel.trans (csIterStageQ N_U specN hκLt).B_mem hp₀B)
      (by change IsName (csIterP N_U specN κ) _; rw [hStageκP]; exact hσName)
      ((csIterStageQ N_U specN hκLt).B_names _ hp₀B)).mp hp₀Val.symm
    obtain ⟨r, hrG, hrr₁, hrrp₀⟩ := hG_κN.directed hr₁G hp₀G₁.2.1
    obtain ⟨hpP₁, hpRestr, hκp, hpApp, _⟩ := csIterInsertCoord_props specN hκLt (hG_κN.subset hrG)
      hp₀B (ForcesMem.mono hp₀FM hrrp₀)
    let p := insert (ZFSet.pair κ (apply p₀ κ)) r
    have hpG₁ : p ∈ csIterSuccFilter specN hκLt G_κ H :=
      ⟨hpP₁, hpRestr.symm ▸ hrG, fun _ => hpApp.symm ▸ hp₀Val.symm ▸ hqH⟩
    have hjeEq : apply je α = j_U σ :=
      (apply_eq_of_mem hjeMapFn ((hjeMapMem α _).mpr ⟨hα, rfl⟩)).trans (congrArg j_U hσEq)
    have hPrIn : ZFSet.pair (apply je α) p ∈ τH' :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_ran.mpr ⟨α, hjeEq.symm ▸ (hjeMapMem α _).mpr ⟨hα, congrArg j_U hσEq.symm⟩⟩, hpP₁⟩,
        α, hα, p, hpP₁, rfl, hκp, hpRestr.symm ▸ hpApp.symm ▸ hσEq.symm ▸ ForcesEq.mono hr₁Eq hrr₁⟩
    exact ⟨apply je α, p, hPrIn, hG₁Sub p hpG₁,
      by rw [hjeEq, hLiftVal σ (TransitiveModel.trans hDomM hσDom) hσName]⟩

/-- **Baumgartner's Master PFA Reflection Lemma (`pfa_reflection_lemma`)**:
for any proper forcing poset `Q` in the Model 12 extension `M[G_κ]`, there exists a countable
transitive model `N_ext`, an elementary embedding `liftEmb : M[G_κ] ≺ N_ext` fixing `V_κ^M`,
a filter `H` on `Q` meeting EVERY dense set `D ∈ 𝒫^{M[G_κ]}(Q.P)`, AND a set `H' ∈ N_ext`
equal to `{ liftEmb q | q ∈ H }`! -/
theorem pfa_reflection_lemma (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (Q : ForcingPoset (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier)
    (hProper :
      IsProperIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier Q) :
    ∃ (N_ext : CTM.{u}) (liftEmb : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u}) (H' : ZFSet.{u}),
      (∀ x ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier,
        liftEmb x ∈ N_ext.carrier) ∧
      (∀ φ ρ, (∀ i, ρ i ∈ (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier) →
        (Realize (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier φ ρ ↔
          Realize N_ext.carrier φ (liftEmb ∘ ρ))) ∧
      (∀ x ∈ vStageIn M.carrier κ, liftEmb x = x) ∧
      IsGeneric Q H ∧
      H' ∈ N_ext.carrier ∧
      (∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q) := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hfM := hfLaver.1; have hfFunc := hfLaver.2.1
  let Pκ := pfaIterPoset M hκM hκOrd hfM
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hKcc : HasKappaCC M.carrier Pκ κ := pfaIterPoset_hasKappaCC M hSC hfM hfFunc
  -- Step 1: Mix `Q` into globally proper `P_κ`-names `(QP', Qle', Qone')`!
  obtain ⟨QP', Qle', Qone', hQP'M, hQle'M, hQone'M, hGoodM, hValP, hValLe, hValOne⟩ :=
    mixProperPosetNames M Pκ rfl hG_κ Q hProper
  let xTriple := ZFSet.pair (ZFSet.pair QP' Qle') Qone'
  have hxM : xTriple ∈ M.carrier :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem hQP'M hQle'M) hQone'M
  -- Step 2: Choose a cardinal `lam ≥ κ` large enough to capture `P_κ, xTriple, 𝒫^M(dom QP' × P_κ)`!
  let PowDom := TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') Pκ.P)
  have hPowDomM : PowDom ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (dom_mem hQP'M) Pκ.P_mem)
  let Big := κ ∪ tc Pκ.P ∪ tc Pκ.le ∪ tc {xTriple} ∪ PowDom
  have hBigM : Big ∈ M.carrier := TransitiveModel.union_mem
    (TransitiveModel.union_mem (TransitiveModel.union_mem
      (TransitiveModel.union_mem hκM (tc_mem Pκ.P_mem)) (tc_mem Pκ.le_mem))
      (tc_mem (TransitiveModel.singleton_mem hxM))) hPowDomM
  let lam := cardIn M.carrier Big
  have hlamM : lam ∈ M.carrier := cardIn_mem hBigM
  have hlamCard : IsCardinalIn M.carrier lam := isCardinalIn_cardIn hBigM
  have hBigInjLam : HasInjectionIn M.carrier Big lam := hasInjectionIn_cardIn hBigM
  have hκSubBig : κ ⊆ Big := fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
    (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))))))
  have hκLam : κ ⊆ lam := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlamCard.1 with hlt | hEq | hgt
    · exact hlamCard.1.isTransitive _ hlt
    · exact hEq ▸ fun _ h => h
    · exact (hκReg.1.2 lam hgt (hasInjectionIn_trans hκM hBigM hlamM
        (hasInjectionIn_of_subset hκM hκSubBig) hBigInjLam)).elim
  have hSubBigInj : ∀ A ∈ M.carrier, A ⊆ Big → HasInjectionIn M.carrier A lam := fun A hAM hSub =>
    hasInjectionIn_trans hAM hBigM hlamM (hasInjectionIn_of_subset hAM hSub) hBigInjLam
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCard := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  have hlamθ : lam ∈ cardSuccIn M.carrier lam := mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1
  have hMemHOfTc : ∀ z ∈ M.carrier, tc z ⊆ Big →
      z ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) := fun z hzM hSub =>
    (mem_heredCardLtIn hθM hθCard).mpr ⟨hzM, lam, hlamθ, hSubBigInj (tc z) (tc_mem hzM) hSub⟩
  have hPH : Pκ.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc Pκ.P Pκ.P_mem (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))))
  have hLeH : Pκ.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc Pκ.le Pκ.le_mem (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))
  have hxTcSubBig : tc {xTriple} ⊆ Big := fun z hz =>
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))
  have hPowDomInj : HasInjectionIn M.carrier PowDom lam :=
    hSubBigInj PowDom hPowDomM (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))
  have hxH : xTriple ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hMemHOfTc xTriple hxM (fun z hz => hxTcSubBig (tc_subset_of_isTransitive
      (isTransitive_tc _ xTriple (subset_tc _ (ZFSet.mem_singleton.mpr rfl)))
      (isTransitive_tc _) hz))
  have hHTrans := heredCardLtIn_isTransitive hθM hθCard
  have hPair12H : ZFSet.pair QP' Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hxH (ZFSet.mem_insert {ZFSet.pair QP' Qle'} _))
      (ZFSet.mem_singleton.mpr rfl)
  have hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hPair12H (ZFSet.mem_insert {QP'} _)) (ZFSet.mem_singleton.mpr rfl)
  have hQle'H : Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hPair12H (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have hQone'H : Qone' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    hHTrans _ (hHTrans _ hxH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  -- Step 3: Invoke the Laver function `f` to get `U` with `apply (j_U f) κ = xTriple`!
  obtain ⟨hκM', hWκ', hlamM', U, hU, hfHit⟩ := hfLaver.2.2 xTriple hxM lam hlamM hlamCard.1 hκLam
    (hSubBigInj (tc {xTriple}) (tc_mem (TransitiveModel.singleton_mem hxM)) hxTcSubBig)
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have : TransitiveModel (ultrapowerCarrier M.carrier hκM hWκ hlamM hU) := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  obtain ⟨hκLt, hjP, hjLe, hStageκP, hStageκLe, hjFixP⟩ :=
    pfaIter_ultrapower_eq M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU
  -- Step 4: Verify stage `κ` of `specN` is literally `(QP', Qle', Qone')`!
  have hGoodN : IsGoodStageTriple N_U.carrier Pκ.P Pκ.le QP' Qle' Qone' :=
    isProperIn_ultrapower_transfer M Pκ hSC rfl hKcc hlamM hlamCard hκLam hU
      hPH hLeH hQP'H hQle'H hQone'H hPowDomInj hGoodM
  have hjfFunc : ZFSet.IsFunc (j_U κ) (j_U (vStageIn M.carrier κ)) (j_U f) := by
    have hVκM : vStageIn M.carrier κ ∈ M.carrier := vStageIn_mem hκM
    have hR := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isFunc 0 1 2)
      (envCons κ (envCons (vStageIn M.carrier κ) (envCons f (fun _ => ∅))))
      (fun | 0 => hκM | 1 => hVκM | 2 => hfM
           | _ + 3 => TransitiveModel.empty_mem M.carrier)).mp
      ((ZFFormula.realize_isFunc (TransitiveModel.trans (M := M.carrier)) hκM hVκM hfM).mpr hfFunc)
    exact (ZFFormula.realize_isFunc (TransitiveModel.trans (M := N_U.carrier)) hκ'N
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hVκM) hf'N).mp hR
  have hjfMem : ZFSet.pair κ (ZFSet.pair (ZFSet.pair QP' Qle') Qone') ∈ j_U f := by
    have hκDom : κ ∈ dom (j_U f) := by rw [dom_eq_of_isFunc hjfFunc]; exact hκLt
    have h1 := pair_apply_mem (isFunction_of_isFunc hjfFunc) hκDom
    rwa [hfHit] at h1
  have hGoodN' : IsGoodStageTriple N_U.carrier (csIterP N_U specN κ) (csIterLe N_U specN κ)
      QP' Qle' Qone' := by
    rw [hStageκP, hStageκLe]; exact hGoodN
  have hStageGood := pfaStageGood_eq (M := N_U.carrier) (isFunction_of_isFunc hjfFunc) hjfMem
    hGoodN'
  have hStageEq : (csIterStageQ N_U specN hκLt).qP = QP' ∧
      (csIterStageQ N_U specN hκLt).qLe = Qle' ∧
      (csIterStageQ N_U specN hκLt).qOne = Qone' := by
    refine ⟨?_, ?_, ?_⟩
    · rw [csIterStageQ_QP]; exact hStageGood.1
    · rw [csIterStageQ_Qle]; exact hStageGood.2.1
    · rw [csIterStageQ_Qone]; exact hStageGood.2.2.1
  -- Step 5: `G_κ` is `N_U`-generic for `P_κ^N_U = P_κ`, take `H` generic for `Q` over `N_U[G_κ]`
  -- (which is also `M[G_κ]`-generic because `𝒫^{M[G_κ]}(Q.P) ⊆ N_U[G_κ]`!)!
  let PκN := csIterPoset N_U specN (ZFSet.mem_insert_of_mem _ hκLt)
  have hG_κN : IsGeneric PκN G_κ := by
    have hPκNP : PκN.P = Pκ.P := hStageκP
    have hPκNLe : PκN.le = Pκ.le := hStageκLe
    refine ⟨⟨fun p hp => hPκNP.symm ▸ hG_κ.subset hp, hG_κ.one_mem,
      fun p' p hp' hpP hLe => hG_κ.upward hp' (hPκNP ▸ hpP)
        (by change ZFSet.pair p' p ∈ Pκ.le; rw [← hPκNLe]; exact hLe),
      fun p₁ p₂ h1 h2 => let ⟨r, hrG, hr1, hr2⟩ := hG_κ.directed h1 h2
        ⟨r, hrG, by change ZFSet.pair r p₁ ∈ PκN.le; rw [hPκNLe]; exact hr1,
         by change ZFSet.pair r p₂ ∈ PκN.le; rw [hPκNLe]; exact hr2⟩⟩, fun D hDN hDDense => ?_⟩
    have hDM : D ∈ M.carrier := ultrapowerCarrier_subset hκM hWκ hlamM hU hDN
    have hDDenseM : Pκ.IsDense D := fun p hp =>
      let ⟨q, hqD, hqp⟩ := hDDense p (hPκNP.symm ▸ hp)
      ⟨q, hqD, by change ZFSet.pair q p ∈ Pκ.le; rw [← hPκNLe]; exact hqp⟩
    exact hG_κ.meets_dense D hDM hDDenseM
  let Q_N := (csIterStageQ N_U specN hκLt).eval hG_κN
  have hQN_P : Q_N.P = Q.P := ((csIterStageQ N_U specN hκLt).eval_P hG_κN).trans
    (hStageEq.1.symm ▸ hValP)
  have hQN_le : Q_N.le = Q.le := ((csIterStageQ N_U specN hκLt).eval_le hG_κN).trans
    (hStageEq.2.1.symm ▸ hValLe)
  have hQN_one : Q_N.one = Q.one := ((csIterStageQ N_U specN hκLt).eval_one hG_κN).trans
    (hStageEq.2.2.symm ▸ hValOne)
  obtain ⟨H, hH_N, _⟩ := exists_generic (N_U.extend PκN hG_κN) Q_N Q_N.one_mem_P
  -- Show `H` is also `MG`-generic for `Q` (since `𝒫^{MG}(Q.P) ⊆ H(λ^+)^{MG} ⊆ N_U[G_κ]`)!
  have hH_MG : IsGeneric Q H := by
    have hQN_eq_poset : PκN = ⟨Pκ.P, Pκ.le, Pκ.one,
        heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := N_U.carrier)
          (heredCardLtIn_subset_ultrapower hκM hWκ hκReg.1 hlamM hlamCard.1 hU _ hPH) Pκ.one_mem_P,
        Pκ.one_mem_P, Pκ.le_subset, Pκ.le_refl, Pκ.le_trans, Pκ.le_one⟩ :=
      forcingPoset_ext hStageκP hStageκLe rfl
    have hG_κN' : IsGeneric _ G_κ := hQN_eq_poset ▸ hG_κN
    have hSubNG : ∀ x ∈ heredCardLtIn MG (cardSuccIn MG lam),
        x ∈ (N_U.extend PκN hG_κN).carrier := fun x hxH => by
      have h1 := heredCardLtIn_extension_subset_ultrapower M Pκ hSC hKcc hlamM hlamCard hκLam hU
        hPH hLeH hG_κN' x hxH
      change x ∈ genericExtension N_U.carrier PκN.P G_κ
      rwa [show PκN.P = Pκ.P from hStageκP]
    obtain ⟨hValH, _⟩ := val_and_powerset_mem_heredCardLtIn M Pκ hSC hKcc hlamM hlamCard hκLam
      hGoodM.2.2.2.1 hQP'H hPowDomInj hG_κ
    have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
      hκLam (hκOrd.isTransitive.mem_trans hz hWκ)
    have hlamCardMG := hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ hKcc hG_κ hlamM
      hlamCard hκLam
    have hθMG := cardSuccIn_mem (M := MG) (subset_genericExtension Pκ hG_κ.one_mem hlamM)
    have hθCardMG := isCardinalIn_cardSuccIn (M := MG)
      (subset_genericExtension Pκ hG_κ.one_mem hlamM)
    refine ⟨⟨fun q hq => hQN_P ▸ hH_N.subset hq, hQN_one ▸ hH_N.one_mem,
      fun q' q hq' hqP hLe => hH_N.upward hq' (hQN_P.symm ▸ hqP)
        (by change ZFSet.pair q' q ∈ Q_N.le; rw [hQN_le]; exact hLe),
      fun q₁ q₂ h1 h2 => let ⟨r, hrH, hr1, hr2⟩ := hH_N.directed h1 h2
        ⟨r, hrH, by change ZFSet.pair r q₁ ∈ Q.le; rw [← hQN_le]; exact hr1,
         by change ZFSet.pair r q₂ ∈ Q.le; rw [← hQN_le]; exact hr2⟩⟩, fun D hDMG hDDense => ?_⟩
    have hDIntMG : D ∩ Q.P ∈ MG := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.mem_const Q.P_mem 0).toDefinable.of_iff fun _ _ => Iff.rfl) hDMG
    have hDIntH : D ∩ Q.P ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
      subset_mem_heredCardLtIn_of_mem hθMG hθCardMG hDIntMG (hValP ▸ hValH)
        (fun z hz => (ZFSet.mem_sep.mp hz).2)
    have hDIntNG : D ∩ Q.P ∈ (N_U.extend PκN hG_κN).carrier := hSubNG _ hDIntH
    have hDIntDense : Q_N.IsDense (D ∩ Q.P) := fun q hq => by
      obtain ⟨r, hrD, hrq⟩ := hDDense q (hQN_P ▸ hq)
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrD, hrq.mem_left⟩,
        by change ZFSet.pair r q ∈ Q_N.le; rw [hQN_le]; exact hrq⟩
    obtain ⟨q, hqH, hqDP⟩ := hH_N.meets_dense (D ∩ Q.P) hDIntNG hDIntDense
    exact ⟨q, hqH, (ZFSet.mem_sep.mp hqDP).1⟩
  -- Step 6: Extend `G_κ` to `G₁` on `P_{κ+1}` and `G_full` on `P_{j_U(κ)}`, lift `j_U`, get `H'`!
  obtain ⟨hG₁, hGκSubG₁, _⟩ := csIter_extend_succ_generic specN hκLt hG_κN hH_N
  obtain ⟨G_full, hG_full, hG₁Sub, hG₁Back⟩ :=
    csIter_extend_tail_generic specN (csIter_succ_mem_insert specN hκLt) hG₁
  obtain ⟨liftEmb, hLiftVal, hLiftMem, hLiftElem, hLiftFix⟩ :=
    ultrapower_generic_lift M hSC hfM hfFunc hlamM hlamCard.1 hκLam hU hG_κ hG_full
      (fun p hp => hG₁Sub p (hGκSubG₁ p hp))
  obtain ⟨H', hH'Mem, hH'Iff⟩ := exists_lifted_H_mem M hSC hfM hfFunc hlamM hlamCard hκLam hU
    hGoodM.2.2.2.1 hQP'H hStageEq hG_κN hH_N hG_full hG₁Sub hG₁Back hLiftVal
  exact ⟨N_U.extend (pfaIterPoset N_U hκ'N hκ'Ord hf'N) hG_full, liftEmb, H, H',
    hLiftMem, hLiftElem, hLiftFix, hH_MG, hH'Mem, hH'Iff⟩

/-! ### Part 4E: Baumgartner's Proof of `PFAIn M[G_κ]`! -/

/-- First-order formula expressing "there exists a filter `F` on `(v_0, v_1, v_2)` meeting every
member of `v_3`". -/
private def ZFFormula.existsMeetingFilterF : ZFFormula :=
  .ex (.and (subset 0 1)
    (.and (ZFFormula.mem 3 0)
      (.and (ball 0 (ball 2 (imp (pairMemF 1 0 4) (ZFFormula.mem 0 2))))
        (.and (ball 0 (ball 1 (bex 2 (.and (pairMemF 0 2 5) (pairMemF 0 1 5)))))
          (ball 4 (bex 1 (ZFFormula.mem 0 1)))))))

private theorem realize_existsMeetingFilterF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (hPM : ρ 0 ∈ M) (hLeM : ρ 1 ∈ M) (hDM : ρ 3 ∈ M) :
    Realize M ZFFormula.existsMeetingFilterF ρ ↔
      ∃ F ∈ M, F ⊆ ρ 0 ∧ ρ 2 ∈ F ∧
        (∀ p ∈ F, ∀ q ∈ ρ 0, ZFSet.pair p q ∈ ρ 1 → q ∈ F) ∧
        (∀ p₁ ∈ F, ∀ p₂ ∈ F, ∃ r ∈ F, ZFSet.pair r p₁ ∈ ρ 1 ∧ ZFSet.pair r p₂ ∈ ρ 1) ∧
        (∀ D ∈ ρ 3, ∃ r ∈ F, r ∈ D) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.existsMeetingFilterF
  rw [realize_ex]
  refine exists_congr fun F => and_congr_right fun hFM => ?_
  rw [realize_and, realize_subset hT (by simpa using hFM), realize_and, realize_mem,
    realize_and, realize_ball_of_transitive hT (by simpa only [envCons_zero] using hFM),
    realize_and, realize_ball_of_transitive hT (by simpa only [envCons_zero] using hFM),
    realize_ball_of_transitive hT (by simpa only [envCons_succ] using hDM)]
  simp only [envCons_zero, envCons_succ]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    and_congr (forall_congr' fun p => imp_congr_right fun _ => ?_)
      (and_congr (forall_congr' fun p₁ => imp_congr_right fun _ => ?_)
        (forall_congr' fun D => imp_congr_right fun _ => ?_))
  · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM), realize_mem]; rfl
  · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hFM)]
    refine forall_congr' fun p₂ => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hFM)]
    refine exists_congr fun r => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using hLeM), realize_pairMemF (by simpa using hLeM)]
    rfl
  · rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hFM)]; rfl

/-- Elements of `κ` belong to `V_κ`. -/
theorem mem_vStageIn_of_mem {M : CTM.{u}} {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) {x : ZFSet.{u}} (hx : x ∈ κ) :
    x ∈ vStageIn M.carrier κ :=
  (mem_vStageIn_iff hSC.1 hSC.2.2.1.1.1).mpr
    ⟨TransitiveModel.trans hSC.1 hx, ZFSet.rank_lt_of_mem hx⟩

/-- If an embedding of a model maps some generic filter for `Q` onto a set of the target model, then
`Q` has filters meeting any `ℵ₁` dense sets. -/
theorem filter_of_reflection (V : CTM.{u}) (Q : ForcingPoset V.carrier)
    (N_ext : CTM.{u}) (liftEmb : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u}) (H' : ZFSet.{u})
    (hLiftMem : ∀ x ∈ V.carrier, liftEmb x ∈ N_ext.carrier)
    (hLiftElem : ∀ φ ρ, (∀ i, ρ i ∈ V.carrier) →
      (Realize V.carrier φ ρ ↔ Realize N_ext.carrier φ (liftEmb ∘ ρ)))
    (hLiftAleph1 : liftEmb (aleph1In V.carrier) = aleph1In V.carrier)
    (hLiftξ : ∀ ξ ∈ aleph1In V.carrier, liftEmb ξ = ξ)
    (hH : IsGeneric Q H) (hH'N : H' ∈ N_ext.carrier)
    (hH'Iff : ∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q) :
    HasFiltersIn V.carrier Q := by
  let MG := V.carrier
  have : TransitiveModel MG := V.model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hLiftAleph1 : liftEmb (aleph1In MG) = aleph1In MG := hLiftAleph1
  intro 𝒟 h𝒟MG h𝒟Size h𝒟Dense
  rcases ZFSet.eq_empty_or_nonempty 𝒟 with rfl | ⟨D₀, hD₀⟩
  · let F₀ := ZFSet.sep (fun r => Q.Le Q.one r) Q.P
    have hF₀MG : F₀ ∈ MG := TransitiveModel.sep_mem_of_definable
      (((Q.delta0_le 0 1).spec Q.one_mem).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) Q.P_mem
    refine ⟨F₀, hF₀MG, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_refl Q.one Q.one_mem_P⟩,
      fun p hp q hqP hLe => ZFSet.mem_sep.mpr ⟨hqP, (ZFSet.mem_sep.mp hp).2.trans hLe⟩,
      fun p₁ hp₁ p₂ hp₂ => ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_refl Q.one Q.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp₁).2, (ZFSet.mem_sep.mp hp₂).2⟩,
      fun D hD => (ZFSet.notMem_empty D hD).elim⟩
  · -- Nonempty `𝒟`: get surjection `g : ℵ₁^{MG} ↠ 𝒟`.
    obtain ⟨g, hgMG, hgFunc, hgSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟MG aleph1In_mem hD₀ h𝒟Size
    have : TransitiveModel N_ext.carrier := N_ext.model
    have hTransN := TransitiveModel.trans (M := N_ext.carrier)
    -- Show `liftEmb` preserves `∈`, `⊆`, pairs.
    have hLiftMemIff : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb a ∈ liftEmb b ↔ a ∈ b := fun a ha b hb =>
      (hLiftElem (.mem 0 1) (envCons a (envCons b (fun _ => ∅)))
        (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).symm
    have hLiftPair : ∀ a ∈ MG, ∀ b ∈ MG,
        liftEmb (ZFSet.pair a b) = ZFSet.pair (liftEmb a) (liftEmb b) := fun a ha b hb =>
      (realize_isPair hTransN (hLiftMem _ (TransitiveModel.pair_mem ha hb))).mp
        ((hLiftElem (ZFFormula.isPair 0 1 2)
          (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
          (fun | 0 => ha | 1 => hb | 2 => TransitiveModel.pair_mem ha hb
               | _ + 3 => TransitiveModel.empty_mem MG)).mp
          ((realize_isPair hTransMG (TransitiveModel.pair_mem ha hb)).mpr rfl))
    -- In `N_ext`, `liftEmb g` is a surjection `ℵ₁^{MG} ↠ liftEmb 𝒟`.
    have hjgSurj : IsSurjection (aleph1In MG) (liftEmb 𝒟) (liftEmb g) := by
      have hR := (hLiftElem (.and (ZFFormula.isFunc 0 1 2)
          (ZFFormula.ball 1 (ZFFormula.bex 1 (ZFFormula.pairMemF 0 1 4))))
        (envCons (aleph1In MG) (envCons 𝒟 (envCons g (fun _ => ∅))))
        (fun | 0 => aleph1In_mem | 1 => h𝒟MG | 2 => hgMG
             | _ + 3 => TransitiveModel.empty_mem MG)).mp (by
          rw [realize_and, ZFFormula.realize_isFunc hTransMG aleph1In_mem h𝒟MG hgMG,
            realize_ball_of_transitive hTransMG h𝒟MG]
          exact ⟨hgFunc, fun D hD => by
            rw [realize_bex_of_transitive hTransMG aleph1In_mem]
            obtain ⟨ξ, hξ, hξD⟩ := hgSurj D hD
            exact ⟨ξ, hξ, (realize_pairMemF hgMG).mpr hξD⟩⟩)
      rw [realize_and, ZFFormula.realize_isFunc hTransN (hLiftMem _ aleph1In_mem)
        (hLiftMem _ h𝒟MG) (hLiftMem _ hgMG),
        realize_ball_of_transitive hTransN (hLiftMem _ h𝒟MG)] at hR
      refine ⟨by simpa [hLiftAleph1] using hR.1, fun D' hD' => ?_⟩
      have h1 := hR.2 D' hD'
      rw [realize_bex_of_transitive hTransN (hLiftMem _ aleph1In_mem)] at h1
      obtain ⟨ξ, hξ, hξD'⟩ := h1
      exact ⟨ξ, hLiftAleph1 ▸ hξ, (realize_pairMemF (hLiftMem _ hgMG)).mp hξD'⟩
    -- Build the upward closure `F := { r ∈ liftEmb Q.P | ∃ y ∈ H', (y, r) ∈ liftEmb Q.le }`:
    let QP' := liftEmb Q.P; let Qle' := liftEmb Q.le; let Qone' := liftEmb Q.one
    have hQP'N := hLiftMem _ Q.P_mem; have hQle'N := hLiftMem _ Q.le_mem
    have hQone'N := hLiftMem _ Q.one_mem
    let F := ZFSet.sep (fun r => ∃ y ∈ H', ZFSet.pair y r ∈ Qle') QP'
    have hFN : F ∈ N_ext.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair y (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD := hRaw.toDefinable1 (M := N_ext.carrier) [H', Qle'] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hQP'N
    -- Check `Q'` is a raw forcing poset in `N_ext` (by elementarity of `liftEmb`):
    have hRawQ' : IsRawForcingPoset QP' Qle' Qone' :=
      (realize_isRawForcingPosetF hQP'N hQle'N hQone'N).mp
        ((hLiftElem (ZFFormula.isRawForcingPosetF 0 1 2)
          (envCons Q.P (envCons Q.le (envCons Q.one (fun _ => ∅))))
          (fun | 0 => Q.P_mem | 1 => Q.le_mem | 2 => Q.one_mem
               | _ + 3 => TransitiveModel.empty_mem MG)).mp
          ((realize_isRawForcingPosetF Q.P_mem Q.le_mem Q.one_mem).mpr
            ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
             fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2, Q.le_one⟩))
    -- Verify `N_ext` realizes `existsMeetingFilterF` at `(QP', Qle', Qone', liftEmb 𝒟)`.
    have hRealN : Realize N_ext.carrier ZFFormula.existsMeetingFilterF
        (liftEmb ∘ envCons Q.P (envCons Q.le (envCons Q.one (envCons 𝒟 (fun _ => ∅))))) := by
      rw [realize_existsMeetingFilterF hQP'N hQle'N (hLiftMem _ h𝒟MG)]
      refine ⟨F, hFN, ZFSet.sep_subset, ?_, ?_, ?_, ?_⟩
      · exact ZFSet.mem_sep.mpr ⟨hRawQ'.1, Qone', (hH'Iff Qone').mpr ⟨Q.one, hH.one_mem, rfl⟩,
          hRawQ'.2.2.1 Qone' hRawQ'.1⟩
      · intro p hpF q hqQP' hpq
        obtain ⟨hpQP', y, hyH', hyp⟩ := ZFSet.mem_sep.mp hpF
        have hyQP' : y ∈ QP' := by
          obtain ⟨q₀, hq₀H, rfl⟩ := (hH'Iff y).mp hyH'
          exact (hLiftMemIff q₀ (hTransMG Q.P_mem (hH.subset hq₀H)) Q.P Q.P_mem).mpr
            (hH.subset hq₀H)
        exact ZFSet.mem_sep.mpr
          ⟨hqQP', y, hyH', hRawQ'.2.2.2.1 y hyQP' p hpQP' q hqQP' hyp hpq⟩
      · intro p₁ hp₁ p₂ hp₂
        obtain ⟨hp₁P, y₁, hy₁H', hy₁p₁⟩ := ZFSet.mem_sep.mp hp₁
        obtain ⟨hp₂P, y₂, hy₂H', hy₂p₂⟩ := ZFSet.mem_sep.mp hp₂
        obtain ⟨q₁, hq₁H, rfl⟩ := (hH'Iff y₁).mp hy₁H'
        obtain ⟨q₂, hq₂H, rfl⟩ := (hH'Iff y₂).mp hy₂H'
        obtain ⟨r, hrH, hrq₁, hrq₂⟩ := hH.directed hq₁H hq₂H
        have hrMG := hTransMG Q.P_mem (hH.subset hrH)
        have hq₁MG := hTransMG Q.P_mem (hH.subset hq₁H)
        have hq₂MG := hTransMG Q.P_mem (hH.subset hq₂H)
        have hrP' : liftEmb r ∈ QP' :=
          (hLiftMemIff r hrMG Q.P Q.P_mem).mpr (hH.subset hrH)
        have hrq₁' : ZFSet.pair (liftEmb r) (liftEmb q₁) ∈ Qle' :=
          hLiftPair r hrMG q₁ hq₁MG ▸
            (hLiftMemIff _ (TransitiveModel.pair_mem hrMG hq₁MG) Q.le Q.le_mem).mpr hrq₁
        have hrq₂' : ZFSet.pair (liftEmb r) (liftEmb q₂) ∈ Qle' :=
          hLiftPair r hrMG q₂ hq₂MG ▸
            (hLiftMemIff _ (TransitiveModel.pair_mem hrMG hq₂MG) Q.le Q.le_mem).mpr hrq₂
        have hq₁P' : liftEmb q₁ ∈ QP' := (hLiftMemIff q₁ hq₁MG Q.P Q.P_mem).mpr (hH.subset hq₁H)
        have hq₂P' : liftEmb q₂ ∈ QP' := (hLiftMemIff q₂ hq₂MG Q.P Q.P_mem).mpr (hH.subset hq₂H)
        have hrF : liftEmb r ∈ F := ZFSet.mem_sep.mpr ⟨hrP', liftEmb r,
          (hH'Iff _).mpr ⟨r, hrH, rfl⟩, hRawQ'.2.2.1 _ hrP'⟩
        exact ⟨liftEmb r, hrF, hRawQ'.2.2.2.1 _ hrP' _ hq₁P' _ hp₁P hrq₁' hy₁p₁,
          hRawQ'.2.2.2.1 _ hrP' _ hq₂P' _ hp₂P hrq₂' hy₂p₂⟩
      · intro D' hD'
        obtain ⟨ξ, hξ, hξD'⟩ := hjgSurj.2 D' hD'
        have hξMG := hTransMG aleph1In_mem hξ
        have hDMG' : apply g ξ ∈ 𝒟 := apply_mem_codomain hgFunc hξ
        have hDMemMG := hTransMG h𝒟MG hDMG'
        have hD'Eq : D' = liftEmb (apply g ξ) := by
          have hgApp := pair_apply_mem (isFunction_of_isFunc hgFunc)
            ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
          have hjApp : ZFSet.pair ξ (liftEmb (apply g ξ)) ∈ liftEmb g := by
            have h1 := (hLiftMemIff _ (TransitiveModel.pair_mem hξMG hDMemMG) g hgMG).mpr hgApp
            rwa [hLiftPair ξ hξMG (apply g ξ) hDMemMG, hLiftξ ξ hξ] at h1
          exact (isFunction_of_isFunc hjgSurj.1).2 ξ D' (liftEmb (apply g ξ)) hξD' hjApp
        obtain ⟨q, hqH, hqD⟩ :=
          hH.meets_dense (apply g ξ) hDMemMG (h𝒟Dense (apply g ξ) hDMG')
        have hqMG := hTransMG Q.P_mem (hH.subset hqH)
        have hqP' : liftEmb q ∈ QP' := (hLiftMemIff q hqMG Q.P Q.P_mem).mpr (hH.subset hqH)
        have hqF : liftEmb q ∈ F := ZFSet.mem_sep.mpr ⟨hqP', liftEmb q,
          (hH'Iff _).mpr ⟨q, hqH, rfl⟩, hRawQ'.2.2.1 _ hqP'⟩
        exact ⟨liftEmb q, hqF, hD'Eq.symm ▸ (hLiftMemIff q hqMG (apply g ξ) hDMemMG).mpr hqD⟩
    -- Reflect `existsMeetingFilterF` back to `MG` by elementarity of `liftEmb`.
    have hRealMG := (hLiftElem ZFFormula.existsMeetingFilterF
      (envCons Q.P (envCons Q.le (envCons Q.one (envCons 𝒟 (fun _ => ∅)))))
      (fun | 0 => Q.P_mem | 1 => Q.le_mem | 2 => Q.one_mem | 3 => h𝒟MG
           | _ + 4 => TransitiveModel.empty_mem MG)).mpr hRealN
    exact (realize_existsMeetingFilterF Q.P_mem Q.le_mem h𝒟MG).mp hRealMG

/-- **Model 12 Satisfies Full `PFA` (`pfaIter_satisfies_PFAIn`)** (Baumgartner 1984):
for any `M : CTM`, supercompact `κ ∈ M`, Laver function `f`, and generic `G_κ` for `pfaIterPoset`,
the generic extension `M[G_κ]` satisfies `PFAIn (M.extend P_κ hG_κ).carrier`! -/
theorem pfaIter_satisfies_PFAIn (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    PFAIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  intro Q hQ
  have h1 := pfaIterPoset_preserves_aleph1 M hSC.1 hSC.2.2.1.1.1 hfLaver.1 hG_κ
  have hV := mem_vStageIn_of_mem hSC (aleph1In_mem_of_isSupercompactIn hSC)
  obtain ⟨N, i, H, H', hi, he, hfix, hH, hH', hiff⟩ := pfa_reflection_lemma M hSC hfLaver hG_κ Q hQ
  exact filter_of_reflection _ Q N i H H' hi he (h1 ▸ hfix _ hV)
    (fun ξ hξ ↦ hfix ξ (vStageIn_trans hSC.1 hSC.2.2.1.1.1 hV (h1 ▸ hξ))) hH hH' hiff

end UltrapowerAndPFAReflection

/-! ## Section 5: Cardinal Arithmetic in Model 12 -/

section Model12Cardinals

/-! ### Part 5A: `Col(ω₁, B)` and Collapsing All Ordinals `< κ` to `ω₁` -/

/-- The `σ`-closed forcing poset `Col(ω₁, B)` of countable partial functions `ω₁^M ⇀ B`, ordered
by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def collOmega1Poset (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) (hBM : B ∈ M) : ForcingPoset M where
  P := cntPartialFunsIn M (aleph1In M) B
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (aleph1In M) B,
      ∃ q ∈ cntPartialFunsIn M (aleph1In M) B,
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (aleph1In M) B) (cntPartialFunsIn M (aleph1In M) B))
  one := ∅
  P_mem := cntPartialFunsIn_mem aleph1In_mem hBM
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : cntPartialFunsIn M (aleph1In M) B ∈ M := cntPartialFunsIn_mem aleph1In_mem hBM
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (aleph1In M) B,
        ∃ q ∈ cntPartialFunsIn M (aleph1In M) B,
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn aleph1In_mem hBM]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp only [mem_dom, ZFSet.notMem_empty,
        exists_const]
    rw [hdom0]; exact isCountableIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈ cntPartialFunsIn M (aleph1In M) B := by
      rw [mem_cntPartialFunsIn aleph1In_mem hBM]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp only [mem_dom, ZFSet.notMem_empty,
          exists_const]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_collOmega1Poset_P {M : Set ZFSet.{u}} [TransitiveModel M]
    {B p : ZFSet.{u}} (hBM : B ∈ M) :
    p ∈ (collOmega1Poset M B hBM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (aleph1In M) B ∧ IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn aleph1In_mem hBM

theorem collOmega1Poset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {B p q : ZFSet.{u}} (hBM : B ∈ M) :
    (collOmega1Poset M B hBM).Le p q ↔
      p ∈ (collOmega1Poset M B hBM).P ∧ q ∈ (collOmega1Poset M B hBM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (collOmega1Poset M B hBM).le ↔ _
  dsimp only [collOmega1Poset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-- `collOmega1Poset M B hBM` is `σ`-closed in `M` (hence proper). -/
theorem collOmega1Poset_isSigmaClosed {M : Set ZFSet.{u}} [TransitiveModel M]
    {B : ZFSet.{u}} (hBM : B ∈ M) : IsSigmaClosed M (collOmega1Poset M B hBM) := by
  intro s hsM hsFunc hdesc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m; induction m with
    | zero => intro n hn; have h0 : n = 0 := (by omega); rw [h0]
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · exact fun x hx => ((collOmega1Poset_le_iff hBM).mp (hdesc m)).2.2
          (ih n (Nat.lt_succ_iff.mp hlt) hx)
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (collOmega1Poset M B hBM).P := fun p hp => by
    obtain ⟨w, hwp⟩ := mem_ran.mp hp; exact (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqsub : q ⊆ ZFSet.prod (aleph1In M) B := fun z hz => by
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_collOmega1Poset_P hBM).mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_collOmega1Poset_P hBM).mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩)
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩)
      let m := max n₁ n₂
      have h1m : ZFSet.pair a b₁ ∈ apply s (zfNat.{u} m) :=
        hmono m n₁ (Nat.le_max_left n₁ n₂) ((apply_eq_of_mem hsFn hw₁) ▸ h1')
      have h2m : ZFSet.pair a b₂ ∈ apply s (zfNat.{u} m) :=
        hmono m n₂ (Nat.le_max_right n₁ n₂) ((apply_eq_of_mem hsFn hw₂) ▸ h2')
      exact ((mem_collOmega1Poset_P hBM).mp
        (apply_mem_codomain hsFunc (zfNat_mem_omega m))).2.2.1.2 a b₁ b₂ h1m h2m
  have hDomStepDef : Definable2 M (fun n d =>
      ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) :=
    (Delta0Pred.bex_const hTrans (ran_mem hsM)
      ((Delta0Pred.pair_mem_const hTrans hNe hsM 1 0).and
        (Delta0Pred.isDom hTrans hNe 0 2))).toDefinable
  let domAt : ZFSet.{u} → ZFSet.{u} := fun n =>
    open Classical in if n ∈ ZFSet.omega then dom (apply s n) else ∅
  have hDomAtDef : Definable2 M (fun n d => d = domAt n) := by
    have hD : Definable2 M (fun n d =>
        (n ∈ ZFSet.omega ∧ ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) ∨
        (n ∉ ZFSet.omega ∧ d = ∅)) :=
      ((Delta0Pred.mem_const hW 0).toDefinable.and hDomStepDef).or
        (((Delta0Pred.mem_const hW 0).not.and (Delta0Pred.isEmpty hTrans hNe 1)).toDefinable)
    refine hD.of_iff fun ρ _ => ?_
    dsimp only [domAt]
    by_cases hn : ρ 0 ∈ ZFSet.omega
    · simp only [hn, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      refine ⟨fun ⟨p, _, hnp, hd⟩ => by rw [hd, apply_eq_of_mem hsFn hnp], fun hd => ?_⟩
      have hpair := pair_apply_mem hsFn (hsDom ▸ hn)
      exact ⟨apply s (ρ 0), mem_ran.mpr ⟨ρ 0, hpair⟩, hpair, hd⟩
    · simp only [hn, mem_ran, false_and, not_false_eq_true, true_and, false_or, ↓reduceIte]
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hW (fun n hn => by
    dsimp only [domAt]; split_ifs; exact dom_mem (apply_mem hsM (hTrans hW hn))) hDomAtDef
  have hdomq : dom q = ZFSet.sUnion (ran F) := by
    ext x; rw [mem_dom, ZFSet.mem_sUnion]; constructor
    · rintro ⟨y, hxy⟩
      obtain ⟨p, hp, hxyp⟩ := ZFSet.mem_sUnion.mp hxy
      obtain ⟨n, hnp⟩ := mem_ran.mp hp
      have hnw : n ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p, hnp⟩
      refine ⟨apply F n, mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFdom ▸ hnw)⟩, ?_⟩
      rw [hFapp n hnw]; dsimp only [domAt]; split_ifs
      exact mem_dom.mpr ⟨y, (apply_eq_of_mem hsFn hnp) ▸ hxyp⟩
    · rintro ⟨d, hdran, hxd⟩
      obtain ⟨n, hnd⟩ := mem_ran.mp hdran
      have hnw : n ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨d, hnd⟩
      have hdeq : d = dom (apply s n) := by
        have := (apply_eq_of_mem hFFn hnd).symm.trans (hFapp n hnw)
        dsimp only [domAt] at this; split_ifs at this; exact this
      obtain ⟨y, hxy⟩ := mem_dom.mp (hdeq ▸ hxd)
      exact ⟨y, ZFSet.mem_sUnion.mpr ⟨apply s n,
        mem_ran.mpr ⟨n, pair_apply_mem hsFn (hsDom ▸ hnw)⟩, hxy⟩⟩
  have hdomCnt : IsCountableIn M (dom q) := by
    rw [hdomq]
    refine hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega
      hFM hFFn hFdom fun n hn => ?_
    rw [hFapp n hn]; dsimp only [domAt]; split_ifs
    exact ((mem_collOmega1Poset_P hBM).mp (apply_mem_codomain hsFunc hn)).2.2.2
  have hqP : q ∈ (collOmega1Poset M B hBM).P :=
    (mem_collOmega1Poset_P hBM).mpr ⟨hqM, hqsub, hqFn, hdomCnt⟩
  exact ⟨q, hqP, fun n => (collOmega1Poset_le_iff hBM).mpr
    ⟨hqP, apply_mem_codomain hsFunc (zfNat_mem_omega n), fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, pair_apply_mem hsFn (hsDom ▸ zfNat_mem_omega n)⟩, hz⟩⟩⟩

/-- For every `y ∈ B`, the set of conditions in `collOmega1Poset M B hBM` containing `y` in their
range is in `M` and dense. -/
private theorem collOmega1Poset_dense_ran {M : Set ZFSet.{u}} [TransitiveModel M]
    {B y : ZFSet.{u}} (hBM : B ∈ M) (hyB : y ∈ B) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α y ∈ p)
      (collOmega1Poset M B hBM).P
    D ∈ M ∧ (collOmega1Poset M B hBM).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hyM : y ∈ M := hTrans hBM hyB
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α y ∈ p) :=
      (Delta0Pred.bex_const hTrans aleph1In_mem
        ((Delta0Pred.pair_mem hTrans hNe 1 0 2).spec hyM)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (collOmega1Poset M B hBM).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpCnt⟩ := (mem_collOmega1Poset_P hBM).mp hpP
  have hex : ∃ α ∈ aleph1In M, α ∉ dom p := by
    by_contra hno; push Not at hno
    exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem (dom_mem hpM)
      (hasInjectionIn_of_subset aleph1In_mem hno) hpCnt)
  obtain ⟨α, hα1, hαdom⟩ := hex
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let q := insert (ZFSet.pair α y) p
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hαM hyM) hpM
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨α, y, rfl⟩
      · exact hpFn.1 z h'
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'; exact (hαdom (mem_dom.mpr ⟨b₂, h2'⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'; exact (hαdom (mem_dom.mpr ⟨b₁, h1'⟩)).elim
      · exact hpFn.2 a b₁ b₂ h1' h2'
  have hdomq : dom q = insert α (dom p) := by
    ext z; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    exact ⟨fun ⟨v, h⟩ => h.elim (fun ⟨h1, _⟩ => Or.inl h1) (fun hp => Or.inr ⟨v, hp⟩),
      fun h => h.elim (fun h1 => ⟨y, Or.inl ⟨h1, rfl⟩⟩) (fun ⟨v, hp⟩ => ⟨v, Or.inr hp⟩)⟩
  have hqP : q ∈ (collOmega1Poset M B hBM).P := by
    rw [mem_collOmega1Poset_P hBM]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isCountableIn_insert hαM (dom_mem hpM) hpCnt⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨hα1, hyB⟩
    · exact hpsub h'
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _⟩,
    (collOmega1Poset_le_iff hBM).mpr ⟨hqP, hpP, fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩

/-- If an embedding of a model maps some generic filter for the collapse of `μ` to `ω₁` onto a set
of the target model, then `μ` has size at most `ℵ₁`. -/
theorem collapse_of_reflection (V : CTM.{u}) {μ y₀ : ZFSet.{u}} (hμMG : μ ∈ V.carrier)
    (hy₀ : y₀ ∈ μ) (N_ext : CTM.{u}) (liftEmb : ZFSet.{u} → ZFSet.{u}) (H : Set ZFSet.{u})
    (H' : ZFSet.{u}) (hLiftMem : ∀ x ∈ V.carrier, liftEmb x ∈ N_ext.carrier)
    (hLiftElem : ∀ φ ρ, (∀ i, ρ i ∈ V.carrier) →
      (Realize V.carrier φ ρ ↔ Realize N_ext.carrier φ (liftEmb ∘ ρ)))
    (hLiftω₁ : liftEmb (aleph1In V.carrier) = aleph1In V.carrier) (hLiftμ : liftEmb μ = μ)
    (hLiftξ : ∀ ξ ∈ aleph1In V.carrier, liftEmb ξ = ξ) (hLiftμ' : ∀ ξ ∈ μ, liftEmb ξ = ξ)
    (hH : IsGeneric (collOmega1Poset V.carrier μ hμMG) H) (hH'N : H' ∈ N_ext.carrier)
    (hH'Iff : ∀ y, y ∈ H' ↔ ∃ q ∈ H, y = liftEmb q) :
    HasInjectionIn V.carrier μ (aleph1In V.carrier) := by
  let MG := V.carrier
  have : TransitiveModel MG := V.model
  have : TransitiveModel N_ext.carrier := N_ext.model
  have hTransMG := TransitiveModel.trans (M := MG)
  let Q := collOmega1Poset MG μ hμMG
  have hLiftω₁ : liftEmb (aleph1In MG) = aleph1In MG := hLiftω₁
  have hTransN := TransitiveModel.trans (M := N_ext.carrier)
  have hLiftMemIff : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb a ∈ liftEmb b ↔ a ∈ b := fun a ha b hb =>
    (hLiftElem (.mem 0 1) (envCons a (envCons b (fun _ => ∅)))
      (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).symm
  have hLiftPair : ∀ a ∈ MG, ∀ b ∈ MG, liftEmb (ZFSet.pair a b) =
      ZFSet.pair (liftEmb a) (liftEmb b) := fun a ha b hb =>
    (ZFFormula.realize_isPair hTransN (hLiftMem _ (TransitiveModel.pair_mem ha hb))).mp
      ((hLiftElem (ZFFormula.isPair 0 1 2)
        (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
        (fun | 0 => ha | 1 => hb | 2 => TransitiveModel.pair_mem ha hb
             | _ + 3 => TransitiveModel.empty_mem MG)).mp
        ((ZFFormula.realize_isPair hTransMG (TransitiveModel.pair_mem ha hb)).mpr rfl))
  have hLiftSub : ∀ a ∈ MG, ∀ b ∈ MG, a ⊆ b → liftEmb a ⊆ liftEmb b := fun a ha b hb hab => by
    have hR := (hLiftElem (ZFFormula.ball 0 (.mem 0 2)) (envCons a (envCons b (fun _ => ∅)))
      (fun | 0 => ha | 1 => hb | _ + 2 => TransitiveModel.empty_mem MG)).mp (by
        rw [realize_ball_of_transitive hTransMG ha]; exact fun z hz => hab hz)
    rw [realize_ball_of_transitive hTransN (hLiftMem _ ha)] at hR; exact hR
  have hω₁N : aleph1In MG ∈ N_ext.carrier := hLiftω₁ ▸ hLiftMem _ aleph1In_mem
  have hμN : μ ∈ N_ext.carrier := hLiftμ ▸ hLiftMem _ hμMG
  -- `g := ⋃₀ H' ∈ N_ext` is a partial function `ω₁ ⇀ μ` whose range covers `μ`!
  let g := ZFSet.sUnion H'
  have hgN : g ∈ N_ext.carrier := TransitiveModel.sUnion_mem hH'N
  have hLiftQFunc : ∀ q ∈ H, IsFunction (liftEmb q) ∧
      liftEmb q ⊆ ZFSet.prod (aleph1In MG) μ := fun q hqH => by
    obtain ⟨hqMG, hqSub, hqFn, _⟩ := (mem_collOmega1Poset_P hμMG).mp (hH.subset hqH)
    have hqDomSub : dom q ⊆ aleph1In MG := fun α hα => by
      obtain ⟨y, hαy⟩ := mem_dom.mp hα; exact (ZFSet.pair_mem_prod.mp (hqSub hαy)).1
    have hqFunc : ZFSet.IsFunc (dom q) μ q :=
      ⟨fun pr hpr => by
        obtain ⟨α, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hqSub hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hpr⟩, hy⟩,
       fun α hα => by
        obtain ⟨y, hαy⟩ := mem_dom.mp hα
        exact ⟨y, hαy, fun y' hαy' => hqFn.2 α y' y hαy' hαy⟩⟩
    have hjFunc : ZFSet.IsFunc (liftEmb (dom q)) μ (liftEmb q) := by
      have hR := (hLiftElem (ZFFormula.isFunc 0 1 2)
        (envCons (dom q) (envCons μ (envCons q (fun _ => ∅))))
        (fun | 0 => dom_mem hqMG | 1 => hμMG | 2 => hqMG
             | _ + 3 => TransitiveModel.empty_mem MG)).mp
        ((ZFFormula.realize_isFunc hTransMG (dom_mem hqMG) hμMG hqMG).mpr hqFunc)
      rw [ZFFormula.realize_isFunc hTransN (hLiftMem _ (dom_mem hqMG))
        (hLiftMem _ hμMG) (hLiftMem _ hqMG)] at hR
      simpa only [Function.comp_apply, envCons_zero, envCons_succ, hLiftμ] using hR
    have hjDomSub : liftEmb (dom q) ⊆ aleph1In MG :=
      hLiftω₁ ▸ hLiftSub _ (dom_mem hqMG) _ aleph1In_mem hqDomSub
    exact ⟨isFunction_of_isFunc hjFunc, fun z hz => by
      obtain ⟨α, hα, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hjFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hjDomSub hα, hy⟩⟩
  have hgSub : g ⊆ ZFSet.prod (aleph1In MG) μ := fun z hz => by
    obtain ⟨s, hsH', hzs⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨q, hqH, rfl⟩ := (hH'Iff s).mp hsH'
    exact (hLiftQFunc q hqH).2 hzs
  have hgFn : IsFunction g := by
    refine ⟨fun z hz => by
      obtain ⟨α, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hgSub hz); exact ⟨α, y, rfl⟩,
     fun α y₁ y₂ h1 h2 => ?_⟩
    obtain ⟨s₁, hs₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨s₂, hs₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
    obtain ⟨q₁, hq₁H, rfl⟩ := (hH'Iff s₁).mp hs₁
    obtain ⟨q₂, hq₂H, rfl⟩ := (hH'Iff s₂).mp hs₂
    obtain ⟨q, hqH, hqq₁, hqq₂⟩ := hH.directed hq₁H hq₂H
    have hq₁q := ((collOmega1Poset_le_iff hμMG).mp hqq₁).2.2
    have hq₂q := ((collOmega1Poset_le_iff hμMG).mp hqq₂).2.2
    have hqMG := hTransMG Q.P_mem (hH.subset hqH)
    exact (hLiftQFunc q hqH).1.2 α y₁ y₂
      (hLiftSub q₁ (hTransMG Q.P_mem (hH.subset hq₁H)) q hqMG hq₁q h1')
      (hLiftSub q₂ (hTransMG Q.P_mem (hH.subset hq₂H)) q hqMG hq₂q h2')
  have hgSurj : ∀ y ∈ μ, ∃ α ∈ aleph1In MG, ZFSet.pair α y ∈ g := fun y hy => by
    obtain ⟨hDyMG, hDyDense⟩ := collOmega1Poset_dense_ran hμMG hy
    obtain ⟨q, hqH, hqDy⟩ := hH.meets_dense _ hDyMG hDyDense
    obtain ⟨_, α, hα1, hαyq⟩ := ZFSet.mem_sep.mp hqDy
    have hαMG := hTransMG aleph1In_mem hα1; have hyMG := hTransMG hμMG hy
    have hLiftα : liftEmb α = α := hLiftξ α hα1
    have hLifty : liftEmb y = y := hLiftμ' y hy
    have hInLift : ZFSet.pair α y ∈ liftEmb q := by
      have h1 := (hLiftMemIff _ (TransitiveModel.pair_mem hαMG hyMG) q
        (hTransMG Q.P_mem (hH.subset hqH))).mpr hαyq
      rwa [hLiftPair α hαMG y hyMG, hLiftα, hLifty] at h1
    exact ⟨α, hα1, ZFSet.mem_sUnion.mpr ⟨liftEmb q, (hH'Iff _).mpr ⟨q, hqH, rfl⟩, hInLift⟩⟩
  -- Extend `g` to a total surjection `gTot : ω₁ ↠ μ` in `N_ext`!
  let pad := ZFSet.sep (fun pr => ∃ α ∈ aleph1In MG,
      (¬ ∃ y ∈ μ, ZFSet.pair α y ∈ g) ∧ pr = ZFSet.pair α y₀) (ZFSet.prod (aleph1In MG) μ)
  have hpadN : pad ∈ N_ext.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ α ∈ ρ 1,
        (¬ ∃ y ∈ ρ 2, ZFSet.pair α y ∈ ρ 3) ∧ ρ 0 = ZFSet.pair α (ρ 4)) :=
      PureDelta0.bex 1
        (((PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 5)).not).and (PureDelta0.isPair 0 5 1))
    have hD := hRaw.toDefinable1 (M := N_ext.carrier) [aleph1In MG, μ, g, y₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω₁N
      · exact hμN
      · exact hgN
      · exact hTransN hμN hy₀)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hω₁N hμN)
  let gTot := g ∪ pad
  have hgTotN : gTot ∈ N_ext.carrier := TransitiveModel.union_mem hgN hpadN
  have hgTotFunc : ZFSet.IsFunc (aleph1In MG) μ gTot := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hgSub h)
      (fun h => (ZFSet.mem_sep.mp h).1), fun α hα => ?_⟩
    by_cases hIn : ∃ y ∈ μ, ZFSet.pair α y ∈ g
    · obtain ⟨y, hy, hαy⟩ := hIn
      refine ⟨y, ZFSet.mem_union.mpr (Or.inl hαy), fun y' hαy' => ?_⟩
      rcases ZFSet.mem_union.mp hαy' with h1 | h2
      · exact hgFn.2 α y' y h1 hαy
      · obtain ⟨_, α', _, hNot, hEq⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
        exact (hNot ⟨y, hy, hαy⟩).elim
    · refine ⟨y₀, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hy₀⟩, α, hα, hIn, rfl⟩)), fun y' hαy' => ?_⟩
      rcases ZFSet.mem_union.mp hαy' with h1 | h2
      · exact (hIn ⟨y', (ZFSet.pair_mem_prod.mp (hgSub h1)).2, h1⟩).elim
      · obtain ⟨_, α', _, _, hEq⟩ := ZFSet.mem_sep.mp h2
        exact (ZFSet.pair_inj.mp hEq).2
  have hInjN : HasInjectionIn N_ext.carrier μ (aleph1In MG) :=
    hasInjectionIn_of_hasSurjectionIn hμN hω₁N ⟨gTot, hgTotN, hgTotFunc,
      fun y hy => let ⟨α, hα, hαy⟩ := hgSurj y hy; ⟨α, hα, ZFSet.mem_union.mpr (Or.inl hαy)⟩⟩
  -- Reflect `∃ e, IsInjection μ ω₁ e` back to `MG` via `hLiftElem`!
  obtain ⟨eN, heNN, heNInj⟩ := hInjN
  have hRealN : Realize N_ext.carrier (.ex (ZFFormula.isInjectionF 1 2 0))
      (liftEmb ∘ envCons μ (envCons (aleph1In MG) (fun _ => ∅))) := by
    rw [realize_ex]
    refine ⟨eN, heNN, (realize_isInjectionF hTransN
      (by simpa [hLiftμ] using hμN) (by simpa [hLiftω₁] using hω₁N) heNN).mpr ?_⟩
    simpa only [envCons_succ, Function.comp_apply, envCons_zero, hLiftμ, hLiftω₁] using heNInj
  have hRealMG := (hLiftElem (.ex (ZFFormula.isInjectionF 1 2 0))
    (envCons μ (envCons (aleph1In MG) (fun _ => ∅)))
    (fun | 0 => hμMG | 1 => aleph1In_mem | _ + 2 => TransitiveModel.empty_mem MG)).mpr hRealN
  rw [realize_ex] at hRealMG
  obtain ⟨eMG, heMG, hInjMG⟩ := hRealMG
  exact ⟨eMG, heMG, (realize_isInjectionF hTransMG hμMG aleph1In_mem heMG).mp hInjMG⟩

/-- **Collapsing Every Ordinal `< κ` to `ω₁`**: in Model 12, every `μ ∈ κ` injects into
`ω₁^{M[G_κ]}` (proved by applying Baumgartner's master reflection lemma `pfa_reflection_lemma` to
the `σ`-closed collapse poset `Col(ω₁, μ)`). -/
theorem pfaIter_collapses_lt_kappa (M : CTM.{u}) {κ f μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (hμκ : μ ∈ κ) :
    HasInjectionIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
      μ (aleph1In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier) := by
  rcases ZFSet.eq_empty_or_nonempty μ with rfl | ⟨y₀, hy₀⟩
  · exact hasInjectionIn_of_subset (TransitiveModel.empty_mem _) (ZFSet.empty_subset _)
  have hμM : μ ∈ (M.extend _ hG_κ).carrier :=
    subset_genericExtension _ hG_κ.one_mem (TransitiveModel.trans hSC.1 hμκ)
  have h1 := pfaIterPoset_preserves_aleph1 M hSC.1 hSC.2.2.1.1.1 hfLaver.1 hG_κ
  have hV := mem_vStageIn_of_mem hSC (aleph1In_mem_of_isSupercompactIn hSC)
  have hμV := mem_vStageIn_of_mem hSC hμκ
  have htr {x y} := vStageIn_trans hSC.1 hSC.2.2.1.1.1 (x := x) (y := y)
  obtain ⟨N, i, H, H', hi, he, hfix, hH, hH', hiff⟩ := pfa_reflection_lemma M hSC hfLaver hG_κ
    (collOmega1Poset _ μ hμM) (isProperIn_of_isSigmaClosed _ (collOmega1Poset_isSigmaClosed hμM))
  exact collapse_of_reflection _ hμM hy₀ N i H H' hi he (h1 ▸ hfix _ hV) (hfix _ hμV)
    (fun ξ hξ ↦ hfix ξ (htr hV (h1 ▸ hξ))) (fun ξ hξ ↦ hfix ξ (htr hμV hξ)) hH hH' hiff

/-- **`ℵ₂^{M[G_κ]} = κ`**: since `P_κ` preserves `ω₁` and all cardinals `≥ κ` while collapsing
every ordinal `< κ` to `ω₁`, the supercompact cardinal `κ` becomes `ℵ₂` in Model 12! -/
theorem pfaIter_aleph2_eq_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    aleph2In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier = κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let Pκ := pfaIterPoset M hκM hκOrd hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hω₁Eq : aleph1In MG = aleph1In M.carrier :=
    pfaIterPoset_preserves_aleph1 M hκM hκOrd hfLaver.1 hG_κ
  have hω₁κ : aleph1In MG ∈ κ := hω₁Eq ▸ aleph1In_mem_of_isSupercompactIn hSC
  have hκCardMG : IsCardinalIn MG κ :=
    hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1) hG_κ hκM hκReg.1 (fun _ h => h)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In (M := MG)) hκOrd with hlt | heq | hgt
  · exact (not_hasInjectionIn_cardSuccIn (M := MG) aleph1In_mem
      (pfaIter_collapses_lt_kappa M hSC hfLaver hG_κ hlt)).elim
  · exact heq
  · exact (hκCardMG.2 (aleph1In MG) hω₁κ
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) aleph1In_mem hgt)).elim

/-! ### Part 5B: Nice-Antichain-Name Cardinal Bounds (`𝔠 = 2^{ℵ₁} = ℵ₂` and `2^𝔠 ≤ ℵ₃`) -/

/-- For any `κ`-cc forcing poset of size `≤ κ` in a model where `κ` is supercompact (hence strongly
inaccessible), `|antichainsIn M poset|^M ≤ κ`. -/
private theorem hasInjectionIn_antichainsIn_of_hasKappaCC {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) (poset : ForcingPoset M)
    (hKcc : HasKappaCC M poset κ) (hPInj : HasInjectionIn M poset.P κ) :
    HasInjectionIn M (antichainsIn M poset) κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hWκSub : ZFSet.omega.{u} ⊆ κ := hκOrd.isTransitive _ hWκ
  have hSI := isStronglyInaccessibleIn_of_isSupercompactIn hSC
  have hAntM := antichainsIn_mem poset
  -- Bounded subsets of `κ`: `U = ⋃_{γ ∈ κ} 𝒫^M(γ)` has size `≤ κ` in `M`.
  let U := ZFSet.sep (fun s => ∃ γ ∈ κ, s ⊆ γ) (TransitiveModel.powersetIn M κ)
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ γ ∈ ρ 1, ρ 0 ⊆ γ) :=
      PureDelta0.bex 1 (PureDelta0.subset 1 0)
    have hD := hRaw.toDefinable1 (M := M) [κ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hκM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hκM)
  let powAt : ZFSet.{u} → ZFSet.{u} := fun γ =>
    open Classical in if γ ∈ κ then TransitiveModel.powersetIn M γ else ∅
  have hPowAtDef : Definable2 M (fun γ y => y = powAt γ) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (ρ 0 ∈ ρ 2 ∧ (∀ s ∈ ρ 1, s ⊆ ρ 0) ∧ (∀ s ∈ ρ 3, s ⊆ ρ 0 → s ∈ ρ 1)) ∨
        (ρ 0 ∉ ρ 2 ∧ ∀ s ∈ ρ 1, s ≠ s)) :=
      ((PureDelta0.mem 0 2).and ((PureDelta0.ball 1 (PureDelta0.subset 0 1)).and
        (PureDelta0.ball 3 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))))).or
      ((PureDelta0.mem 0 2).not.and (PureDelta0.ball 1 (PureDelta0.eq 0 0).not))
    have hD := (((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1 | n => n)).spec hκM).spec hUM
    refine hD.of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, powAt]
    by_cases hγ : ρ 0 ∈ κ
    · simp only [hγ, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      have hγM := TransitiveModel.trans hκM hγ
      constructor
      · rintro ⟨h1, h2⟩; ext s
        rw [TransitiveModel.mem_powersetIn hγM]
        exact ⟨fun hs => ⟨TransitiveModel.trans (hρ 1) hs, h1 s hs⟩,
          fun ⟨hsM, hsγ⟩ => h2 s (ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn hκM).mpr
              ⟨hsM, fun x hx => hκOrd.isTransitive _ hγ (hsγ hx)⟩, ρ 0, hγ, hsγ⟩) hsγ⟩
      · intro hEq; rw [hEq]
        exact ⟨fun s hs => ((TransitiveModel.mem_powersetIn hγM).mp hs).2,
          fun s hs hsγ => (TransitiveModel.mem_powersetIn hγM).mpr
            ⟨TransitiveModel.trans hUM hs, hsγ⟩⟩
    · simp only [hγ, ↓reduceIte, not_false_eq_true, false_and, false_or, true_and]
      constructor
      · intro h; ext s
        exact ⟨fun hs => (h s hs rfl).elim, fun hs => (ZFSet.notMem_empty _ hs).elim⟩
      · intro hEq; rw [hEq]; intro s hs; exact (ZFSet.notMem_empty _ hs).elim
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hκM (fun γ hγ => by
    dsimp only [powAt]; simp only [hγ, ↓reduceIte]; exact TransitiveModel.powersetIn_mem
      (TransitiveModel.trans hκM hγ)) hPowAtDef
  have hUSub : U ⊆ ZFSet.sUnion (ran F) := fun s hs => by
    obtain ⟨hsPow, γ, hγκ, hsγ⟩ := ZFSet.mem_sep.mp hs
    refine ZFSet.mem_sUnion.mpr ⟨apply F γ,
      mem_ran.mpr ⟨γ, pair_apply_mem hFFn (hFdom ▸ hγκ)⟩, ?_⟩
    rw [hFapp γ hγκ]; dsimp only [powAt]; simp only [hγκ, ↓reduceIte]
    exact (TransitiveModel.mem_powersetIn (TransitiveModel.trans hκM hγκ)).mpr
      ⟨((TransitiveModel.mem_powersetIn hκM).mp hsPow).1, hsγ⟩
  have hUInj : HasInjectionIn M U κ :=
    hasInjectionIn_trans hUM (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
      (hasInjectionIn_of_subset hUM hUSub)
      (hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hWκSub hκM (hasInjectionIn_refl hκM)
        hFM hFFn hFdom fun γ hγ => by
          rw [hFapp γ hγ]; dsimp only [powAt]; simp only [hγ, ↓reduceIte]; exact hSI.2.2.1 γ hγ)
  -- Map `B ∈ antichainsIn M poset` injectively to `ι '' B ∈ U`!
  obtain ⟨ι, hιM, hιInj⟩ := hPInj
  let Φ := ZFSet.sep (fun pr => ∃ B ∈ antichainsIn M poset, ∃ S ∈ U,
      pr = ZFSet.pair B S ∧
      (∀ y ∈ S, ∃ p ∈ B, ZFSet.pair p y ∈ ι) ∧
      (∀ p ∈ B, ∃ y ∈ S, ZFSet.pair p y ∈ ι)) (ZFSet.prod (antichainsIn M poset) U)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ B ∈ ρ 1, ∃ S ∈ ρ 2,
        ρ 0 = ZFSet.pair B S ∧
        (∀ y ∈ S, ∃ p ∈ B, ZFSet.pair p y ∈ ρ 3) ∧
        (∀ p ∈ B, ∃ y ∈ S, ZFSet.pair p y ∈ ρ 3)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
          (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 7))))))
    have hD := hRaw.toDefinable1 (M := M) [antichainsIn M poset, U, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hAntM hUM)
  have hΦInj : IsInjection (antichainsIn M poset) U Φ := by
    refine ⟨⟨ZFSet.sep_subset, fun B hB => ?_⟩, fun B₁ hB₁ B₂ hB₂ S _ h1 h2 => ?_⟩
    · obtain ⟨hBM, hBSub, hBAnt⟩ := (mem_antichainsIn poset).mp hB
      let img := ZFSet.sep (fun y => ∃ p ∈ B, ZFSet.pair p y ∈ ι) κ
      have himgM : img ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD := hRaw.toDefinable1 (M := M) [B, ι] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκM
      obtain ⟨δ, hδLt, hBInjδ⟩ := hKcc B hBM ⟨hBSub, hBAnt⟩
      have hδM := TransitiveModel.trans hκM hδLt
      have himgInjB : HasInjectionIn M img B := by
        let rι := restrict ι B
        have hrM : rι ∈ M := restrict_mem hιM hBM
        have hrFunc : ZFSet.IsFunc B img rι :=
          ⟨fun z hz => by
            obtain ⟨hzι, x, hxB, y', hEq⟩ := mem_restrict.mp hz
            obtain ⟨p, _, y, hyκ, hEq2⟩ := ZFSet.mem_prod.mp (hιInj.1.1 hzι)
            have hpEq : p = x := (ZFSet.pair_inj.mp (hEq2.symm.trans hEq)).1
            rw [hEq2] at hzι ⊢
            exact ZFSet.pair_mem_prod.mpr ⟨hpEq ▸ hxB,
              ZFSet.mem_sep.mpr ⟨hyκ, p, hpEq ▸ hxB, hzι⟩⟩,
           fun p hp => by
            obtain ⟨y, hpy, hUniq⟩ := hιInj.1.2 p (hBSub hp)
            exact ⟨y, mem_restrict.mpr ⟨hpy, p, hp, y, rfl⟩,
              fun y' h' => hUniq y' (mem_restrict.mp h').1⟩⟩
        exact hasInjectionIn_of_hasSurjectionIn himgM hBM ⟨rι, hrM, hrFunc, fun y hy => by
          obtain ⟨_, p, hpB, hpy⟩ := ZFSet.mem_sep.mp hy
          exact ⟨p, hpB, mem_restrict.mpr ⟨hpy, p, hpB, y, rfl⟩⟩⟩
      have himgLt : ∃ δ' ∈ κ, HasInjectionIn M img δ' :=
        ⟨δ, hδLt, hasInjectionIn_trans himgM hBM hδM himgInjB hBInjδ⟩
      obtain ⟨γ, hγκ, hγBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ himgM
        ZFSet.sep_subset himgLt
      have himgU : img ∈ U := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hκM).mpr ⟨himgM, ZFSet.sep_subset⟩, γ, hγκ, hγBd⟩
      refine ⟨img, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hB, himgU⟩, B, hB, img, himgU,
        rfl, fun y hy => (ZFSet.mem_sep.mp hy).2, fun p hp => by
          obtain ⟨y, hpy, _⟩ := hιInj.1.2 p (hBSub hp)
          exact ⟨y, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2, p, hp, hpy⟩,
            hpy⟩⟩, fun S' hS' => ?_⟩
      obtain ⟨_, B', _, S'', _, hEq, hS1, hS2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext y; constructor
      · intro hy; obtain ⟨p, hpB, hpy⟩ := hS1 y hy
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2, p, hpB, hpy⟩
      · intro hy; obtain ⟨_, p, hpB, hpy⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨y', hy'S', hpy'⟩ := hS2 p hpB
        exact ((isFunction_of_isFunc hιInj.1).2 p y y' hpy hpy').symm ▸ hy'S'
    · obtain ⟨_, _, _, _, _, hEq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hB₁Sub := ((mem_antichainsIn poset).mp hB₁).2.1
      have hB₂Sub := ((mem_antichainsIn poset).mp hB₂).2.1
      ext p; constructor
      · intro hp1
        obtain ⟨y, hyS, hpy⟩ := h1b p hp1
        obtain ⟨p₂, hp2, hp₂y⟩ := h2a y hyS
        exact hιInj.2 p (hB₁Sub hp1) p₂ (hB₂Sub hp2) y
          (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2 hpy hp₂y ▸ hp2
      · intro hp2
        obtain ⟨y, hyS, hpy⟩ := h2b p hp2
        obtain ⟨p₁, hp1, hp₁y⟩ := h1a y hyS
        exact hιInj.2 p (hB₂Sub hp2) p₁ (hB₁Sub hp1) y
          (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2 hpy hp₁y ▸ hp1
  exact hasInjectionIn_trans hAntM hUM hκM ⟨Φ, hΦM, hΦInj⟩ hUInj

/-- For any supercompact cardinal `κ` in `M`, `|κ^{ω₁}|^M ≤ κ` (since `κ` is regular and strongly
inaccessible and `ω₁^M < κ`). -/
private theorem hasInjectionIn_funsIn_aleph1_kappa {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hWκSub : ZFSet.omega.{u} ⊆ κ := hκOrd.isTransitive _ hWκ
  have hSI := isStronglyInaccessibleIn_of_isSupercompactIn hSC
  have hω₁κ : aleph1In M ∈ κ := aleph1In_mem_of_isSupercompactIn hSC
  let Fall := TransitiveModel.funsIn M (aleph1In M) κ
  have hFallM : Fall ∈ M := TransitiveModel.funsIn_mem aleph1In_mem hκM
  let funAt : ZFSet.{u} → ZFSet.{u} := fun γ =>
    open Classical in if γ ∈ κ then TransitiveModel.funsIn M (aleph1In M) γ else ∅
  have hFunAtDef : Definable2 M (fun γ y => y = funAt γ) := by
    have hSubCond : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ p ∈ ρ 0, ∃ a ∈ ρ 4, ∃ b ∈ ρ 1, p = ZFSet.pair a b) :=
      PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (ρ 0 ∈ ρ 2 ∧
          (∀ f ∈ ρ 1, f ∈ ρ 3 ∧ ∀ p ∈ f, ∃ a ∈ ρ 4, ∃ b ∈ ρ 0, p = ZFSet.pair a b) ∧
          (∀ f ∈ ρ 3, (∀ p ∈ f, ∃ a ∈ ρ 4, ∃ b ∈ ρ 0, p = ZFSet.pair a b) → f ∈ ρ 1)) ∨
        (ρ 0 ∉ ρ 2 ∧ ∀ s ∈ ρ 1, s ≠ s)) :=
      ((PureDelta0.mem 0 2).and
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and
            (PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 3
              (PureDelta0.isPair 1 0 2)))))).and
          (PureDelta0.ball 3
            ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 3
              (PureDelta0.isPair 1 0 2)))).imp (PureDelta0.mem 0 2))))).or
      ((PureDelta0.mem 0 2).not.and (PureDelta0.ball 1 (PureDelta0.eq 0 0).not))
    have _ := hSubCond
    have hD := ((((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | 4 => 2 | n => n)).spec hκM).spec hFallM).spec
      aleph1In_mem
    refine hD.of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, funAt]
    by_cases hγ : ρ 0 ∈ κ
    · simp only [hγ, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      have hγM := TransitiveModel.trans hκM hγ
      constructor
      · rintro ⟨h1, h2⟩; ext f
        rw [TransitiveModel.mem_funsIn aleph1In_mem hγM]
        constructor
        · intro hf
          obtain ⟨hfFall, hfBnd⟩ := h1 f hf
          obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hfFall
          exact ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := hfBnd p hp
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hfFunc.2⟩
        · rintro ⟨hfM, hfFunc⟩
          refine h2 f ((TransitiveModel.mem_funsIn aleph1In_mem hκM).mpr
            ⟨hfM, fun p hp => by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hκOrd.isTransitive _ hγ hb⟩, hfFunc.2⟩)
            (fun p hp => by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
              exact ⟨a, ha, b, hb, rfl⟩)
      · intro hEq; rw [hEq]
        refine ⟨fun f hf => ?_, fun f hf hBnd => ?_⟩
        · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hγM).mp hf
          refine ⟨(TransitiveModel.mem_funsIn aleph1In_mem hκM).mpr ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hκOrd.isTransitive _ hγ hb⟩, hfFunc.2⟩,
           fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
            exact ⟨a, ha, b, hb, rfl⟩⟩
        · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hf
          exact (TransitiveModel.mem_funsIn aleph1In_mem hγM).mpr ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := hBnd p hp
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hfFunc.2⟩
    · simp only [hγ, ↓reduceIte, not_false_eq_true, false_and, false_or, true_and]
      constructor
      · intro h; ext s
        exact ⟨fun hs => (h s hs rfl).elim, fun hs => (ZFSet.notMem_empty _ hs).elim⟩
      · intro hEq; rw [hEq]; intro s hs; exact (ZFSet.notMem_empty _ hs).elim
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hκM (fun γ hγ => by
    dsimp only [funAt]; simp only [hγ, ↓reduceIte]
    exact TransitiveModel.funsIn_mem aleph1In_mem (TransitiveModel.trans hκM hγ)) hFunAtDef
  have hSub : Fall ⊆ ZFSet.sUnion (ran F) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hf
    obtain ⟨γ, hγκ, hγBd⟩ := hκReg.2.2 (aleph1In M) hω₁κ f hfM hfFunc
    refine ZFSet.mem_sUnion.mpr ⟨apply F γ, mem_ran.mpr ⟨γ, pair_apply_mem hFFn (hFdom ▸ hγκ)⟩, ?_⟩
    rw [hFapp γ hγκ]; dsimp only [funAt]; simp only [hγκ, ↓reduceIte]
    exact (TransitiveModel.mem_funsIn aleph1In_mem (TransitiveModel.trans hκM hγκ)).mpr
      ⟨hfM, fun p hp => by
        obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
        have hbEq : b = apply f a := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hp).symm
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hbEq ▸ hγBd a ha⟩, hfFunc.2⟩
  exact hasInjectionIn_trans hFallM (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
    (hasInjectionIn_of_subset hFallM hSub)
    (hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hWκSub hκM (hasInjectionIn_refl hκM)
      hFM hFFn hFdom fun γ hγ => by
        rw [hFapp γ hγ]; dsimp only [funAt]; simp only [hγ, ↓reduceIte]
        exact hSI.2.2.2.2.1 γ hγ _ hω₁κ)

/-- A poset of size `κ` with the `κ`-chain condition forces `2^ℵ₁ ≤ κ` if `κ` is supercompact. -/
theorem powersetIn_aleph1_le_of_hasKappaCC (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (P : ForcingPoset M.carrier)
    (hcc : HasKappaCC M.carrier P κ) (hsize : HasInjectionIn M.carrier P.P κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hω₁Eq : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.powersetIn (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier))
      κ := by
  have hκM := hSC.1
  let MG := (M.extend P hG).carrier
  have hSub : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  rw [hω₁Eq]
  have h1 := ccc_powersetIn_injects_funsIn_antichains M P hG aleph1In_mem
  have hAntκ : HasInjectionIn M.carrier (antichainsIn M.carrier P) κ :=
    hasInjectionIn_antichainsIn_of_hasKappaCC hSC P
      hcc
      hsize
  have hFunsκ : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (antichainsIn M.carrier P)) κ :=
    hasInjectionIn_trans
      (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem P))
      (TransitiveModel.funsIn_mem aleph1In_mem hκM) hκM
      (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem P) hκM hAntκ)
      (hasInjectionIn_funsIn_aleph1_kappa hSC)
  obtain ⟨e, heM, heInj⟩ := hFunsκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub aleph1In_mem))
    (hSub (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem P))) (hSub hκM) h1
    ⟨e, hSub heM, heInj⟩

/-- **`2^{ℵ₁} ≤ κ` in Model 12**: `𝒫^{M[G_κ]}(ω₁^{M[G_κ]})` injects into `κ` inside `M[G_κ]`. -/
theorem pfaIter_powerset_aleph1_le_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    HasInjectionIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
      (TransitiveModel.powersetIn
        (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
        (aleph1In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier)) κ := by
  exact powersetIn_aleph1_le_of_hasKappaCC M hSC _
    (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1)
    (hasInjectionIn_pfaIterPoset_kappa M hSC hfLaver.1 hfLaver.2.1) hG_κ
    (pfaIterPoset_preserves_aleph1 M hSC.1 hSC.2.2.1.1.1 hfLaver.1 hG_κ)

/-- **`𝔠 = ℵ₂` and `2^{ℵ₁} = 𝔠` in Model 12** (combining `PFA → MA(ℵ₁) → ¬ CH`,
`ℵ₂^{M[G_κ]} = κ`, and `2^{ℵ₁} ≤ κ`). -/
theorem pfaIter_continuum_and_powerAleph1 (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    ContinuumEqAleph2In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier ∧
    PowerAleph1EqContinuumIn
      (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hPFA := pfaIter_satisfies_PFAIn M hSC hfLaver hG_κ
  have hMA : MartinAxiomAleph1In MG := pfaIn_implies_martinAxiomAleph1In hPFA
  have hNotCH : ¬ CHIn MG := fun h => chIn_implies_not_martinAxiomAleph1In h hMA
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hA2Eq : aleph2In MG = κ := pfaIter_aleph2_eq_kappa M hSC hfLaver hG_κ
  have hPow1ToA2 : HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) :=
    hA2Eq.symm ▸ pfaIter_powerset_aleph1_le_kappa M hSC hfLaver hG_κ
  have hPowWSub : TransitiveModel.powersetIn MG ZFSet.omega ⊆
      TransitiveModel.powersetIn MG (aleph1In MG) := fun s hs => by
    obtain ⟨hsM, hsW⟩ := (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp hs
    exact (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
      ⟨hsM, fun x hx => omega_subset_aleph1In (hsW hx)⟩
  have hPowWToA2 : HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (hasInjectionIn_of_subset (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPowWSub)
      hPow1ToA2
  exact ⟨⟨h2ToPowW, hPowWToA2⟩,
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1ToA2 h2ToPowW⟩

/-- **Conditional `¬ (ℵ_ω ≤ 2^𝔠)` in Model 12**: if `2^κ = κ^+` holds in the ground model `M`
(i.e. `𝒫^M(κ)` injects into `(κ^+)^M`), then `2^𝔠 = 2^{ℵ₂} ≤ ℵ₃ < ℵ_ω` in `M[G_κ]`. -/
theorem pfaIter_not_powerContinuumGeAlephOmega (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (hGCHκ : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier κ) (cardSuccIn M.carrier κ)) :
    ¬ PowerContinuumGeAlephOmegaIn
      (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let Pκ := pfaIterPoset M hκM hκOrd hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hSub := subset_genericExtension Pκ hG_κ.one_mem
  have hA2Eq : aleph2In MG = κ := pfaIter_aleph2_eq_kappa M hSC hfLaver hG_κ
  have hC2 : ContinuumEqAleph2In MG := (pfaIter_continuum_and_powerAleph1 M hSC hfLaver hG_κ).1
  -- Show `cardSuccIn MG κ = cardSuccIn M κ` (so `alephNatIn MG 3 = cardSuccIn M κ`).
  have hSuccM_card : IsCardinalIn MG (cardSuccIn M.carrier κ) :=
    hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1) hG_κ
      (cardSuccIn_mem hκM) (isCardinalIn_cardSuccIn hκM)
      ((isOrdinal_cardSuccIn (M := M.carrier) hκM).isTransitive _
        (mem_cardSuccIn_of_isOrdinal hκM hκOrd))
  have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := MG) (hSub hκM))
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
      exact (not_hasInjectionIn_cardSuccIn (M := MG) (hSub hκM) ⟨e, hSub heM, heInj⟩).elim
    · exact heq
    · exact (hSuccM_card.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκOrd)
        (hasInjectionIn_of_mem_cardSuccIn (M := MG) (hSub hκM) hgt)).elim
  have hA3Eq : alephNatIn MG 3 = cardSuccIn M.carrier κ := by
    change cardSuccIn MG (aleph2In MG) = cardSuccIn M.carrier κ
    rw [hA2Eq, hSuccEq]
  -- Bound `𝒫^{MG}(κ) ↪ funsIn M κ (antichainsIn M Pκ) ↪ funsIn M κ κ ↪ 𝒫^M(κ × κ) ↪ 𝒫^M(κ) ↪ κ^+`.
  have h1 := ccc_powersetIn_injects_funsIn_antichains M Pκ hG_κ hκM
  have hAntκ : HasInjectionIn M.carrier (antichainsIn M.carrier Pκ) κ :=
    hasInjectionIn_antichainsIn_of_hasKappaCC hSC Pκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1)
      (hasInjectionIn_pfaIterPoset_kappa M hSC hfLaver.1 hfLaver.2.1)
  have hFunsAntToKK : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier κ (antichainsIn M.carrier Pκ))
      (TransitiveModel.funsIn M.carrier κ κ) :=
    hasInjectionIn_funsIn_of_codomain hκM (antichainsIn_mem Pκ) hκM hAntκ
  have hFunsKKSub : TransitiveModel.funsIn M.carrier κ κ ⊆
      TransitiveModel.powersetIn M.carrier (ZFSet.prod κ κ) := fun g hg => by
    obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hκM hκM).mp hg
    exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hgM, hgFunc.1⟩
  have hPowProdToPow : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod κ κ))
      (TransitiveModel.powersetIn M.carrier κ) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_card_prod_self hκM hκReg.1 (hκOrd.isTransitive _ hWκ))
  have hFunsAntToSucc : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier κ (antichainsIn M.carrier Pκ))
      (cardSuccIn M.carrier κ) :=
    hasInjectionIn_trans
      (TransitiveModel.funsIn_mem hκM (antichainsIn_mem Pκ))
      (TransitiveModel.funsIn_mem hκM hκM) (cardSuccIn_mem hκM) hFunsAntToKK
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem hκM hκM)
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM)) (cardSuccIn_mem hκM)
        (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hκM hκM) hFunsKKSub)
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM))
          (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM) hPowProdToPow hGCHκ))
  obtain ⟨e, heM, heInj⟩ := hFunsAntToSucc
  have hPow2To3 : HasInjectionIn MG
      (TransitiveModel.powersetIn MG (aleph2In MG)) (alephNatIn MG 3) := by
    rw [hA2Eq, hA3Eq]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub hκM))
      (hSub (TransitiveModel.funsIn_mem hκM (antichainsIn_mem Pκ))) (hSub (cardSuccIn_mem hκM))
      h1 ⟨e, hSub heM, heInj⟩
  -- Deduce `¬ (ℵ_ω ≤ 2^𝔠)` from `𝔠 = ℵ₂` and `𝒫(ℵ₂) ↪ ℵ₃`!
  intro hGe
  have hPPWToPow2 : HasInjectionIn MG
      (TransitiveModel.powersetIn MG (TransitiveModel.powersetIn MG ZFSet.omega))
      (TransitiveModel.powersetIn MG (aleph2In MG)) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hC2.2
  have h4ToAω : HasInjectionIn MG (alephNatIn MG 4) (alephOmegaIn MG) :=
    hasInjectionIn_of_subset (alephNatIn_mem 4) (alephNatIn_subset_alephOmegaIn 4)
  have h4To3 : HasInjectionIn MG (alephNatIn MG 4) (alephNatIn MG 3) :=
    hasInjectionIn_trans (alephNatIn_mem 4) alephOmegaIn_mem (alephNatIn_mem 3) h4ToAω
      (hasInjectionIn_trans alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        (alephNatIn_mem 3) hGe
        (hasInjectionIn_trans
          (TransitiveModel.powersetIn_mem
            (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
          (TransitiveModel.powersetIn_mem aleph2In_mem) (alephNatIn_mem 3) hPPWToPow2 hPow2To3))
  exact not_hasInjectionIn_cardSuccIn (alephNatIn_mem 3) h4To3

end Model12Cardinals

end TopologyByExample.Forcing
