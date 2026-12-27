/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Closure of `V_κ` for a cardinal of a model

Let `κ` be an uncountable cardinal of a transitive model `M`. Then `V_κ` of `M` is closed under
pairs, products, power sets and pools of names, and it contains every subset in `M` of each of its
members. If `κ` is regular, then every subset in `M` of `V_κ` of size less than `κ` belongs to
`V_κ`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem isOrdinal_succ {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    ZFSet.IsOrdinal (insert α α) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun u hu v hv => ZFSet.mem_insert_iff.mpr (Or.inr
    ((ZFSet.mem_insert_iff.mp hu).elim (fun h => h ▸ hv)
      (fun h => hα.isTransitive.mem_trans hv h))),
    fun u hu => (ZFSet.mem_insert_iff.mp hu).elim (fun h => h ▸ hα) (fun h => hα.mem h)⟩

/-- For an uncountable cardinal `κ` in `M`, `κ.rank` is closed under `+ 1`. -/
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

theorem vStageIn_trans {κ x y : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hx : x ∈ vStageIn M κ) (hyx : y ∈ x) : y ∈ vStageIn M κ := by
  obtain ⟨hxM, hxRk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hx
  exact (mem_vStageIn_iff hκM hκOrd).mpr
    ⟨TransitiveModel.trans hxM hyx, (ZFSet.rank_lt_of_mem hyx).trans hxRk⟩

theorem empty_mem_vStageIn {κ : ZFSet.{u}} (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ)
    (hκOrd : ZFSet.IsOrdinal κ) : (∅ : ZFSet.{u}) ∈ vStageIn M κ :=
  (mem_vStageIn_iff hκM hκOrd).mpr ⟨TransitiveModel.empty_mem M,
    ZFSet.rank_lt_of_mem (hκOrd.isTransitive.mem_trans ZFSet.omega_zero hWκ)⟩

theorem insert_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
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

theorem singleton_mem_vStageIn {κ a : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ) (ha : a ∈ vStageIn M κ) :
    ({a} : ZFSet.{u}) ∈ vStageIn M κ :=
  insert_mem_vStageIn hκM hWκ hκCard ha (empty_mem_vStageIn hκM hWκ hκCard.1)

theorem pair_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (ha : a ∈ vStageIn M κ) (hb : b ∈ vStageIn M κ) :
    ZFSet.pair a b ∈ vStageIn M κ := by
  have h1 := singleton_mem_vStageIn hκM hWκ hκCard ha
  have h2 := insert_mem_vStageIn hκM hWκ hκCard ha (singleton_mem_vStageIn hκM hWκ hκCard hb)
  have hEq : ZFSet.pair a b = insert {a} { {a, b} } := by ext z; simp only [ZFSet.pair,
      ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  rw [hEq]
  exact insert_mem_vStageIn hκM hWκ hκCard h1 (singleton_mem_vStageIn hκM hWκ hκCard h2)

theorem powersetIn_mem_vStageIn {κ a : ZFSet.{u}} (hκM : κ ∈ M)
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

theorem prod_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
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

theorem subset_mem_vStageIn {κ a b : ZFSet.{u}} (hκM : κ ∈ M)
    (hκCard : IsCardinalIn M κ)
    (haM : a ∈ M) (hab : a ⊆ b) (hb : b ∈ vStageIn M κ) :
    a ∈ vStageIn M κ := by
  obtain ⟨_, hbRk⟩ := (mem_vStageIn_iff hκM hκCard.1).mp hb
  refine (mem_vStageIn_iff hκM hκCard.1).mpr ⟨haM, ?_⟩
  have hLe : a.rank ≤ b.rank := ZFSet.rank_le_iff.mpr fun z hz => ZFSet.rank_lt_of_mem (hab hz)
  exact lt_of_le_of_lt hLe hbRk

theorem niceNamePool_mem_vStageIn {κ P A : ZFSet.{u}} (hκM : κ ∈ M)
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
theorem mem_vStageIn_of_subset_and_small {κ y : ZFSet.{u}} (hκM : κ ∈ M)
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

end

end

end TopologyByExample.Forcing
