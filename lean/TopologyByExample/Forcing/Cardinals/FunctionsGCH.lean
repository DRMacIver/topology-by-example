/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# The number of functions under GCH

Under the generalized continuum hypothesis in a transitive model there are only `ℵ₂` many functions
from `ω` or from `ω₁` into `ω₂`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `GCHIn M`, `funsIn M ω₁^M ω₂^M` injects into `ω₂^M` (`ℵ₂^{ℵ₁} = (2^{ℵ₁})^{ℵ₁} = ℵ₂`). -/
theorem hasInjectionIn_funsIn_aleph1_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  have hProd11M : ZFSet.prod (aleph1In M) (aleph1In M) ∈ M :=
    TransitiveModel.prod_mem hω1M hω1M
  have hPow11M : TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (aleph1In M)) ∈ M :=
    TransitiveModel.powersetIn_mem hProd11M
  have hF12M := TransitiveModel.funsIn_mem hω1M hω2M
  have hF1PowM := TransitiveModel.funsIn_mem hω1M hPow1M
  have h2ToPow1 : HasInjectionIn M (aleph2In M) (TransitiveModel.powersetIn M (aleph1In M)) :=
    hasInjectionIn_cardSuccIn_powersetIn hω1M
  have hStep1 := hasInjectionIn_funsIn_of_codomain hω1M hω2M hPow1M h2ToPow1
  have hStep2 := hasInjectionIn_funsIn_powersetIn hω1M hω1M
  have hStep3 := hasInjectionIn_powersetIn_of_hasInjectionIn hProd11M hω1M
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hStep4 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M) :=
    hGCH (aleph1In M) hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  exact hasInjectionIn_trans hF12M hF1PowM hω2M hStep1
    (hasInjectionIn_trans hF1PowM hPow11M hω2M hStep2
      (hasInjectionIn_trans hPow11M hPow1M hω2M hStep3 hStep4))

/-- Extending functions on `ω` by `∅` on `ω₁^M \ ω` gives `funsIn M ω b ↪ funsIn M ω₁^M b`
whenever `∅ ∈ b`. -/
theorem hasInjectionIn_funsIn_omega_to_aleph1 {b : ZFSet.{u}}
    (hb : b ∈ M) (h0b : (∅ : ZFSet.{u}) ∈ b) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} b)
      (TransitiveModel.funsIn M (aleph1In M) b) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFWb := TransitiveModel.funsIn_mem hW hb
  have hF1b := TransitiveModel.funsIn_mem hω1M hb
  let Φ := ZFSet.sep (fun pr => ∃ f g, pr = ZFSet.pair f g ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} b ∧
      g ∈ TransitiveModel.funsIn M (aleph1In M) b ∧
      f ⊆ g ∧ ∀ α ∈ aleph1In M, α ∉ ZFSet.omega.{u} → ZFSet.pair α ∅ ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} b)
      (TransitiveModel.funsIn M (aleph1In M) b))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=FWb, 2=F1b, 3=ω₁, 4=ω, 5=∅`
        ∃ f g, ρ 0 = ZFSet.pair f g ∧ f ∈ ρ 1 ∧ g ∈ ρ 2 ∧
          f ⊆ g ∧ ∀ α ∈ ρ 3, α ∉ ρ 4 → ZFSet.pair α (ρ 5) ∈ g) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.subset 1 0).and (PureDelta0.ball 5
          ((PureDelta0.mem 0 7).not.imp (PureDelta0.pair_mem 0 8 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega.{u} b, TransitiveModel.funsIn M (aleph1In M) b,
       aleph1In M, ZFSet.omega.{u}, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hFWb
        · exact hF1b
        · exact hω1M
        · exact hW
        · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFWb hF1b)
  refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩,
    fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hb).mp hf
    let pad := ZFSet.prod (aleph1In M \ ZFSet.omega.{u}) {∅}
    have hPadM : pad ∈ M := TransitiveModel.prod_mem (TransitiveModel.sdiff_mem hω1M hW)
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
    let g := f ∪ pad
    have hgM : g ∈ M := TransitiveModel.union_mem hfM hPadM
    have hgFunc : ZFSet.IsFunc (aleph1In M) b g := by
      refine ⟨fun p hp => ?_, fun α hα => ?_⟩
      · rcases ZFSet.mem_union.mp hp with h | h
        · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 h)
          exact ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn 1 hn, hy⟩
        · obtain ⟨α, hα, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
          exact ZFSet.pair_mem_prod.mpr
            ⟨(ZFSet.mem_sdiff.mp hα).1, (ZFSet.mem_singleton.mp hy) ▸ h0b⟩
      · by_cases hαW : α ∈ ZFSet.omega.{u}
        · obtain ⟨y, hαy, hU⟩ := hfF.2 α hαW
          refine ⟨y, ZFSet.mem_union.mpr (Or.inl hαy), fun y' hy' => ?_⟩
          rcases ZFSet.mem_union.mp hy' with h | h
          · exact hU y' h
          · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp h).1).2 hαW).elim
        · refine ⟨∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_sdiff.mpr ⟨hα, hαW⟩, ZFSet.mem_singleton.mpr rfl⟩)), fun y' hy' => ?_⟩
          rcases ZFSet.mem_union.mp hy' with h | h
          · exact (hαW (ZFSet.pair_mem_prod.mp (hfF.1 h)).1).elim
          · exact ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2
    have hgF1 : g ∈ TransitiveModel.funsIn M (aleph1In M) b :=
      (TransitiveModel.mem_funsIn hω1M hb).mpr ⟨hgM, hgFunc⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgF1⟩, f, g, rfl, hf, hgF1,
      fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun α hα hαW =>
        ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_sdiff.mpr ⟨hα, hαW⟩, ZFSet.mem_singleton.mpr rfl⟩))⟩, fun g' hg' => ?_⟩
    obtain ⟨_, _, _, hp, _, hg'F1, hSub, hPad⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hg'Func := ((TransitiveModel.mem_funsIn hω1M hb).mp hg'F1).2
    ext p; constructor
    · intro hp'
      obtain ⟨α, hα, y, _, rfl⟩ := ZFSet.mem_prod.mp (hg'Func.1 hp')
      by_cases hαW : α ∈ ZFSet.omega.{u}
      · obtain ⟨y₀, hαy₀, _⟩ := hfF.2 α hαW
        rw [(isFunction_of_isFunc hg'Func).2 α y y₀ hp' (hSub hαy₀)]
        exact ZFSet.mem_union.mpr (Or.inl hαy₀)
      · rw [(isFunction_of_isFunc hg'Func).2 α y ∅ hp' (hPad α hα hαW)]
        exact ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_sdiff.mpr ⟨hα, hαW⟩, ZFSet.mem_singleton.mpr rfl⟩))
    · intro hp'
      rcases ZFSet.mem_union.mp hp' with h | h
      · exact hSub h
      · obtain ⟨α, hα, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
        obtain ⟨hα1, hαW⟩ := ZFSet.mem_sdiff.mp hα
        rw [ZFSet.mem_singleton.mp hy]; exact hPad α hα1 hαW
  · obtain ⟨_, _, _, hp1, _, hgF1, hSub1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, hSub2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf1F := ((TransitiveModel.mem_funsIn hW hb).mp hf₁).2
    have hf2F := ((TransitiveModel.mem_funsIn hW hb).mp hf₂).2
    have hgFunc := ((TransitiveModel.mem_funsIn hω1M hb).mp hgF1).2
    ext p; constructor
    · intro hp
      obtain ⟨n, hnW, y₁, _, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hp)
      obtain ⟨y₂, hny₂, _⟩ := hf2F.2 n hnW
      rw [(isFunction_of_isFunc hgFunc).2 n y₁ y₂ (hSub1 hp) (hSub2 hny₂)]; exact hny₂
    · intro hp
      obtain ⟨n, hnW, y₂, _, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hp)
      obtain ⟨y₁, hny₁, _⟩ := hf1F.2 n hnW
      rw [(isFunction_of_isFunc hgFunc).2 n y₂ y₁ (hSub2 hp) (hSub1 hny₁)]; exact hny₁

/-- Under `GCHIn M`, `funsIn M ω ω₂^M` injects into `ω₂^M`. -/
theorem hasInjectionIn_funsIn_omega_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph2In M)) (aleph2In M) :=
  hasInjectionIn_trans
    (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem)
    (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_omega_to_aleph1 aleph2In_mem
      (omega_subset_alephNatIn 2 (zfNat_mem_omega 0)))
    (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)

/-- Helper: every nonempty countable `S ∈ M` with `S ⊆ B` is the range of some
`f ∈ funsIn M ω B`. -/
theorem exists_funsIn_ran_eq_of_isCountableIn {S B : ZFSet.{u}}
    (hSM : S ∈ M) (hBM : B ∈ M) (hSB : S ⊆ B) (hCnt : IsCountableIn M S)
    {s₀ : ZFSet.{u}} (hs₀ : s₀ ∈ S) :
    ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega.{u} B, ran g = S := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨e, heM, heInj⟩ := hCnt
  have hs₀M : s₀ ∈ M := TransitiveModel.trans hSM hs₀
  let g := ZFSet.sep (fun p => ∃ n s, p = ZFSet.pair n s ∧ n ∈ ZFSet.omega.{u} ∧ s ∈ S ∧
      (ZFSet.pair s n ∈ e ∨ ((∀ s' ∈ S, ZFSet.pair s' n ∉ e) ∧ s = s₀)))
    (ZFSet.prod ZFSet.omega.{u} S)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n s, ρ 0 = ZFSet.pair n s ∧ n ∈ ρ 1 ∧ s ∈ ρ 2 ∧
          (ZFSet.pair s n ∈ ρ 3 ∨ ((∀ s' ∈ ρ 2, ZFSet.pair s' n ∉ ρ 3) ∧ s = ρ 4))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not).and (PureDelta0.eq 0 6)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, S, e, s₀] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hSM)
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} B g := by
    refine ⟨fun p hp => ?_, fun n hnW => ?_⟩
    · obtain ⟨n, hn, s, hs, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hSB hs⟩
    · by_cases hHit : ∃ s ∈ S, ZFSet.pair s n ∈ e
      · obtain ⟨s, hsS, hsn⟩ := hHit
        refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hsS⟩,
          n, s, rfl, hnW, hsS, Or.inl hsn⟩, fun s' hs' => ?_⟩
        obtain ⟨_, _, _, hp, _, hs'S, hsn' | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hs'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact heInj.2 s' hs'S s hsS n hnW hsn' hsn
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo s hsS hsn).elim
      · have hNo : ∀ s' ∈ S, ZFSet.pair s' n ∉ e := fun s' hs' h => hHit ⟨s', hs', h⟩
        refine ⟨s₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hs₀⟩,
          n, s₀, rfl, hnW, hs₀, Or.inr ⟨hNo, rfl⟩⟩, fun s' hs' => ?_⟩
        obtain ⟨_, _, _, hp, _, hs'S, hsn' | ⟨_, hEq⟩⟩ := ZFSet.mem_sep.mp hs'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo s' hs'S hsn').elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq
  refine ⟨g, (TransitiveModel.mem_funsIn hW hBM).mpr ⟨hgM, hgFunc⟩, ?_⟩
  ext s; rw [mem_ran]; constructor
  · rintro ⟨n, hns⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hns).1).2
  · intro hsS
    obtain ⟨n, hsn, _⟩ := heInj.1.2 s hsS
    have hnW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hsn)).2
    exact ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hsS⟩,
      n, s, rfl, hnW, hsS, Or.inl hsn⟩⟩

end TopologyByExample.Forcing
