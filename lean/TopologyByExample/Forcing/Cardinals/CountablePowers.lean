/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.Preservation.CCC
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Cardinals equal to their countable power

Under the continuum hypothesis every cardinal `ℵ_n` with `n ≥ 1` equals its countable power, and a
set of size at most `ℵ_n` has at most `ℵ_n` countable subsets. A forcing poset with the countable
chain condition whose size is at most such a cardinal has at most that many antichains.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable2_funsIn_omega :
    Definable2 M (fun β F => F = TransitiveModel.funsIn M ZFSet.omega β) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hDef : DefinablePred M (fun ρ =>
      ∀ f ∈ M, f ∈ ρ 1 ↔ ZFSet.IsFunc ZFSet.omega (ρ 0) f) :=
    DefinablePred.all (((Delta0Pred.mem hNe 0 2).iff
      ((Delta0Pred.isFunc hT hNe 0 2 1).spec hW)).toDefinable)
  refine hDef.of_iff fun ρ hρ => ?_
  constructor
  · intro h
    ext f
    rw [TransitiveModel.mem_funsIn hW (hρ 0)]
    exact ⟨fun hf => ⟨hT (hρ 1) hf, (h f (hT (hρ 1) hf)).mp hf⟩,
      fun ⟨hfM, hf⟩ => (h f hfM).mpr hf⟩
  · intro h f hf
    rw [h, TransitiveModel.mem_funsIn hW (hρ 0)]
    exact and_iff_right hf

/-- If κ is infinite and κ^ω = κ, then (κ⁺)^ω = κ⁺ by boundedness in κ⁺. -/
private theorem hasInjectionIn_funsIn_omega_cardSucc {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (cardSuccIn M κ))
      (cardSuccIn M κ) := by
  let θ := cardSuccIn M κ
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hθM : θ ∈ M := cardSuccIn_mem hκM
  obtain ⟨hReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hκM hκ hωκ
  have hWsub : ZFSet.omega ⊆ θ := hReg.1.1.isTransitive _ hWθ
  have hκθ : κ ⊆ θ := hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκ.1)
  obtain ⟨F, hFM, hFn, hDom, hApp⟩ := mkFuncIn_mem hθM
    (fun β hβ => TransitiveModel.funsIn_mem hW (hT hθM hβ)) definable2_funsIn_omega
  have hSub : TransitiveModel.funsIn M ZFSet.omega θ ⊆ ZFSet.sUnion (ran F) := by
    intro f hf
    obtain ⟨hfM, hfFn⟩ := (TransitiveModel.mem_funsIn hW hθM).mp hf
    obtain ⟨β, hβ, hb⟩ := hReg.2.2 ZFSet.omega hWθ f hfM hfFn
    have hβM := hT hθM hβ
    refine ZFSet.mem_sUnion.mpr ⟨apply F β, mem_ran.mpr
      ⟨β, pair_apply_mem hFn (by rw [hDom]; exact hβ)⟩, ?_⟩
    rw [hApp β hβ, TransitiveModel.mem_funsIn hW hβM]
    refine ⟨hfM, fun z hz => ?_, hfFn.2⟩
    obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfFn.1 hz)
    have hy : y = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hfFn) hz).symm
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy.symm ▸ hb n hn⟩
  refine hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hθM)
    (TransitiveModel.sUnion_mem (ran_mem hFM)) hθM
    (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hW hθM) hSub)
    (hasInjectionIn_sUnion_of_indexed_card hθM hReg.1 hWsub hθM (hasInjectionIn_refl hθM)
      hFM hFn hDom fun β hβ => ?_)
  rw [hApp β hβ]
  have hβM := hT hθM hβ
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hβM)
    (TransitiveModel.funsIn_mem hW hκM) hθM
    (hasInjectionIn_funsIn_of_codomain hW hβM hκM (hasInjectionIn_of_mem_cardSuccIn hκM hβ))
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hκM) hκM hθM hPow
      (hasInjectionIn_of_subset hκM hκθ))

/-- Under `CH`, `|funsIn M ω ω₁| ≤ ℵ₁` inside `M` (since `ω₁` is regular, every `f : ω → ω₁`
is bounded below some `β ∈ ω₁`, and `|funsIn M ω β| ≤ |𝒫(ω × β)| ≤ 2^{ℵ₀} = ℵ₁`). -/
theorem hasInjectionIn_funsIn_omega_aleph1_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW1 : ZFSet.omega.{u} ∈ aleph1In M := mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega
  let F1 := TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)
  have hF1M : F1 ∈ M := TransitiveModel.funsIn_mem hW h1M
  have hPW : TransitiveModel.powersetIn M ZFSet.omega.{u} ∈ M := TransitiveModel.powersetIn_mem hW
  let SAt (β : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun f => ∀ z ∈ f, ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ β, z = ZFSet.pair n y) F1
  have hSAtMem : ∀ β ∈ aleph1In M, SAt β ∈ M := fun β hβ => by
    have hβM := hTrans h1M hβ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 0, ∃ n ∈ ρ 1, ∃ y ∈ ρ 2, z = ZFSet.pair n y) :=
      PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 [ZFSet.omega.{u}, β]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hF1M
  have hFDef : Definable2 M (fun β S => S = SAt β) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ f ∈ ρ 1, f ∈ ρ 2 ∧ ∀ z ∈ f, ∃ n ∈ ρ 3, ∃ y ∈ ρ 0, z = ZFSet.pair n y) ∧
        (∀ f ∈ ρ 2, (∀ z ∈ f, ∃ n ∈ ρ 3, ∃ y ∈ ρ 0, z = ZFSet.pair n y) → f ∈ ρ 1)) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).and
        (PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))))).and
      (PureDelta0.ball 2
        ((PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))).imp
          (PureDelta0.mem 0 2)))
    refine (hRaw.toDefinable2 [F1, ZFSet.omega.{u}] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption).of_iff fun ρ _ => ?_
    simp only [SAt, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun f => by
        rw [ZFSet.mem_sep]; exact ⟨h1 f, fun ⟨hf, h⟩ => h2 f hf h⟩,
      fun hEq => hEq ▸ ⟨fun f hf => ZFSet.mem_sep.mp hf,
        fun f hf h => ZFSet.mem_sep.mpr ⟨hf, h⟩⟩⟩
  obtain ⟨G, hGM, hGFn, hGDom, hGApp⟩ := mkFuncIn_mem h1M hSAtMem hFDef
  have hSubU : F1 ⊆ ZFSet.sUnion (ran G) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW h1M).mp hf
    have hRanSub : ran f ⊆ aleph1In M := fun y hy =>
      let ⟨_, hny⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfFunc.1 hny)).2
    have hRanCnt : IsCountableIn M (ran f) :=
      hasInjectionIn_of_hasSurjectionIn (ran_mem hfM) hW ⟨f, hfM, ⟨fun p hp => by
        obtain ⟨n, y, rfl⟩ := (isFunction_of_isFunc hfFunc).1 p hp
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hfFunc.1 hp)).1,
          mem_ran.mpr ⟨n, hp⟩⟩, hfFunc.2⟩,
        fun y hy => let ⟨n, hny⟩ := mem_ran.mp hy
          ⟨n, (ZFSet.pair_mem_prod.mp (hfFunc.1 hny)).1, hny⟩⟩
    obtain ⟨β, hβ1, hβBnd⟩ := exists_bound_lt_of_regular h1M isRegularCardinalIn_aleph1In hW1
      (ran_mem hfM) hRanSub ⟨ZFSet.omega, hW1, hRanCnt⟩
    refine ZFSet.mem_sUnion.mpr ⟨apply G β, mem_ran.mpr ⟨β, pair_apply_mem hGFn (hGDom ▸ hβ1)⟩, ?_⟩
    rw [hGApp β hβ1]
    refine ZFSet.mem_sep.mpr ⟨hf, fun z hz => ?_⟩
    obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
    exact ⟨n, hn, y, hβBnd y (mem_ran.mpr ⟨n, hz⟩), rfl⟩
  have hUInj : HasInjectionIn M (ZFSet.sUnion (ran G)) (aleph1In M) := by
    refine hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) h1M (hasInjectionIn_refl h1M) hGM hGFn hGDom fun β hβ1 => ?_
    rw [hGApp β hβ1]
    have hβM := hTrans h1M hβ1
    have hWβM := TransitiveModel.prod_mem hW hβM
    have hSubP : SAt β ⊆ TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} β) :=
      fun f hf => by
        obtain ⟨hfF1, hfz⟩ := ZFSet.mem_sep.mp hf
        exact (TransitiveModel.mem_powersetIn hWβM).mpr
          ⟨((TransitiveModel.mem_funsIn hW h1M).mp hfF1).1,
            fun z hz => ZFSet.mem_prod.mpr (hfz z hz)⟩
    have hWβCnt : HasInjectionIn M (ZFSet.prod ZFSet.omega.{u} β) ZFSet.omega.{u} :=
      hasInjectionIn_trans hWβM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hW hβM hW hW (hasInjectionIn_refl hW)
          (hasInjectionIn_of_mem_cardSuccIn hW hβ1))
        hasInjectionIn_omega_prod_omega
    exact hasInjectionIn_trans (hSAtMem β hβ1) (TransitiveModel.powersetIn_mem hWβM) h1M
      (hasInjectionIn_of_subset (hSAtMem β hβ1) hSubP)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hWβM) hPW h1M
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWβM hW hWβCnt) hCH)
  exact hasInjectionIn_trans hF1M (TransitiveModel.sUnion_mem (ran_mem hGM)) h1M
    (hasInjectionIn_of_subset hF1M hSubU) hUInj

/-- Under CH, every positive finite-index aleph is closed under countable powers. -/
theorem hasInjectionIn_funsIn_omega_alephNat_of_ch (hCH : CHIn M) (n : ℕ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (alephNatIn M (n + 1)))
      (alephNatIn M (n + 1)) := by
  induction n with
  | zero => exact hasInjectionIn_funsIn_omega_aleph1_of_ch hCH
  | succ n ih =>
    exact hasInjectionIn_funsIn_omega_cardSucc (alephNatIn_mem (n + 1))
      (isCardinalIn_alephNatIn (n + 1)) (omega_subset_alephNatIn (n + 1)) ih

/-- Under CH there are at most `ℵ₂` functions from `ω` to `ω₂`. -/
theorem b2_hasInjectionIn_funsIn_omega_aleph2_of_ch (hCH : CHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (aleph2In M)) (aleph2In M) :=
  hasInjectionIn_funsIn_omega_alephNat_of_ch hCH 1

theorem definable2_rangeMap : Definable2 M (fun f S => S = ran f) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ran (ρ 0)) ∧ (∀ z ∈ ran (ρ 0), z ∈ ρ 1)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))
  refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ => ?_
  exact ⟨fun ⟨h, h'⟩ => ZFSet.ext fun z => ⟨h z, h' z⟩,
    fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩

/-- A ccc poset of size at most κ has at most κ antichains when κ^ω = κ. -/
theorem hasInjectionIn_antichains_of_countable_power {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ)
    (P : ForcingPoset M) (hccc : HasCCC M P) (hP : HasInjectionIn M P.P κ) :
    HasInjectionIn M (antichainsIn M P) κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hF := TransitiveModel.funsIn_mem hW P.P_mem
  have hFκ := hasInjectionIn_trans hF (TransitiveModel.funsIn_mem hW hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hW P.P_mem hκM hP) hPow
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_rangeMap
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega P.P) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx => (ZFSet.mem_singleton.mp hx) ▸ hωκ ZFSet.omega_zero
  have hSub : antichainsIn M P ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn P).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hf, hr⟩ :=
      exists_funsIn_ran_eq_of_isCountableIn hAM P.P_mem hAnti.1 (hccc A hAM hAnti) ha
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hf]
    exact pair_apply_mem hFn (by rw [hDom]; exact hf)
  exact hasInjectionIn_trans (antichainsIn_mem P) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (antichainsIn_mem P) hSub)
    (hasInjectionIn_union_of_card hκM hκ hωκ hSing (ran_mem hRM) hSingκ hRκ)

section CountableSubsets

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y : ZFSet.{u}}

/-- Product of two sets bounded by the same infinite cardinal. -/
theorem size_product (n : ℕ) (hX : X ∈ V) (hY : Y ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V n)) (hy : HasInjectionIn V Y (alephNatIn V n)) :
    HasInjectionIn V (ZFSet.prod X Y) (alephNatIn V n) := by
  have hκ := alephNatIn_mem (M := V) n
  exact hasInjectionIn_trans (prod_mem hX hY) (prod_mem hκ hκ) hκ
    (hasInjectionIn_prod_map hX hY hκ hκ hx hy)
    (hasInjectionIn_card_prod_self hκ (isCardinalIn_alephNatIn n) (omega_subset_alephNatIn n))

/-- The same cardinal bound holds for countable subsets under CH. -/
theorem size_countable_subsets (n : ℕ) (hCH : CHIn V) (hX : X ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V (n + 1))) :
    HasInjectionIn V (cntSubsetsIn V X) (alephNatIn V (n + 1)) := by
  have hκ := alephNatIn_mem (M := V) (n + 1)
  have hw := omega_subset_alephNatIn (M := V) (n + 1)
  have hF := funsIn_mem omega_mem hX
  have hFκ := hasInjectionIn_trans hF (funsIn_mem omega_mem hκ) hκ
    (hasInjectionIn_funsIn_of_codomain omega_mem hX hκ hx)
    (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n)
  obtain ⟨R, hm, hf, hd, he⟩ := mkFuncIn_mem hF
    (fun _ h ↦ ran_mem (trans hF h)) definable2_rangeMap
  have hr := ran_mem hm
  have hR := hasInjectionIn_trans hr hF hκ
    (hd ▸ hasInjectionIn_ran_of_func (dom_mem hm) hm hf.isFunc_dom_ran) hFκ
  have h0 := singleton_mem (empty_mem V)
  have h0' : HasInjectionIn V ({∅} : ZFSet.{u}) (alephNatIn V (n + 1)) :=
    hasInjectionIn_of_subset h0 fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hw ZFSet.omega_zero
  refine hasInjectionIn_trans (cntSubsetsIn_mem hX) (union_mem h0 hr) hκ
    (hasInjectionIn_of_subset (cntSubsetsIn_mem hX) ?_)
    (hasInjectionIn_union_of_card hκ (isCardinalIn_alephNatIn (n + 1)) hw h0 hr h0' hR)
  intro A ha
  obtain ⟨ham, hs, hc⟩ := (mem_cntSubsetsIn hX).mp ha
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨f, hf', hr⟩ := exists_funsIn_ran_eq_of_isCountableIn ham hX hs hc ha
  refine ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨f, ?_⟩))
  rw [← hr, ← he f hf']
  exact pair_apply_mem hf (by rw [hd]; exact hf')

/-- Under CH, a set of size at most `ℵ₁` has at most `ℵ₁` countable subsets. -/
theorem oca_ch_cntSubsets_inj (hCH : CHIn V) (hX : X ∈ V) (hx : HasInjectionIn V X (aleph1In V)) :
    HasInjectionIn V (cntSubsetsIn V X) (aleph1In V) := size_countable_subsets 0 hCH hX hx

/-- Under CH, there are at most `ℵ₁` countable subsets of `ω₁`. -/
theorem oca_ch_cntSubsets_aleph1_inj (hCH : CHIn V) :
    HasInjectionIn V (cntSubsetsIn V (aleph1In V)) (aleph1In V) :=
  oca_ch_cntSubsets_inj hCH aleph1In_mem (hasInjectionIn_refl aleph1In_mem)

end CountableSubsets

end TopologyByExample.Forcing
