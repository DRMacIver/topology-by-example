/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.NotCH

/-!
# Cohen forcing adds many reals

After forcing with `Add(ω, κ)` there is an injection of `κ` into the power set of `ω` in the
extension.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Forcing with `Add(ω, κ)` over a CTM `M` produces an injection `κ ↪ 𝒫^{M[G]}(ω)` in `M[G]`. -/
theorem cohenPoset_hasInjectionIn_powersetIn_omega (M : CTM.{u})
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega) := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h1MG : zfNat.{u} 1 ∈ MG := hTransMG hWMG (zfNat_mem_omega 1)
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact ((mem_cohenPoset_P hκM).mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := ((cohenPoset_le_iff hκM).mp hr1).2.2
      have hrsub2 := ((cohenPoset_le_iff hκM).mp hr2).2.2
      have hrFn := ((mem_cohenPoset_P hκM).mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  let realOf : ZFSet.{u} → ZFSet.{u} := fun α =>
    ZFSet.sep (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) ZFSet.omega
  have hRealMem : ∀ α ∈ κ, realOf α ∈ MG := by
    intro α hα
    have hαMG := hTransMG hκMG hα
    have hP : Definable1 MG (fun n => ∃ u ∈ MG, u = ZFSet.pair α n ∧
        ZFSet.pair u (zfNat.{u} 1) ∈ F) :=
      (DefinablePred.ex
        (((Delta0Pred.isPair hTransMG hNeMG 0 2 1).spec hαMG).toDefinable.and
          ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 MG (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) :=
      hP.of_iff fun ρ hρ => ⟨fun ⟨u, _, hu, hm⟩ => by simpa [hu] using hm,
        fun hm => ⟨_, TransitiveModel.pair_mem hαMG (hρ 0), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hWMG
  have hRealDef : Definable2 MG (fun α a => a = realOf α) := by
    have h1 : DefinablePred MG (fun ρ =>
        (∀ n ∈ ρ 1, n ∈ ZFSet.omega ∧
          ∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ∧
        (∀ n ∈ ZFSet.omega,
          (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) → n ∈ ρ 1)) :=
      ((DefinablePred.ball hTransMG 1
        ((Delta0Pred.mem_const hWMG 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
              ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)))).and
      (DefinablePred.ball_const hTransMG hWMG
        ((DefinablePred.ex
          ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
            ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).imp
          (Delta0Pred.mem hNeMG 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine h1.of_iff fun ρ hρ => ?_
    have hex_iff : ∀ n ∈ ZFSet.omega,
        (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ↔
        ZFSet.pair (ZFSet.pair (ρ 0) n) (zfNat.{u} 1) ∈ F := fun n hn =>
      ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
        fun hm => ⟨_, TransitiveModel.pair_mem (hρ 0) (hTransMG hWMG hn), rfl, hm⟩⟩
    constructor
    · rintro ⟨hf, hb⟩; ext n; rw [ZFSet.mem_sep]
      exact ⟨fun hn => let ⟨hw, hu⟩ := hf n hn; ⟨hw, (hex_iff n hw).mp hu⟩,
        fun ⟨hw, hm⟩ => hb n hw ((hex_iff n hw).mpr hm)⟩
    · intro heq; rw [heq]
      exact ⟨fun n hn => let ⟨hw, hm⟩ := ZFSet.mem_sep.mp hn; ⟨hw, (hex_iff n hw).mpr hm⟩,
        fun n hw hu => ZFSet.mem_sep.mpr ⟨hw, (hex_iff n hw).mp hu⟩⟩
  obtain ⟨h, hhMG, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hκMG hRealMem hRealDef
  refine ⟨h, hhMG, ⟨fun z hz => ?_, fun α hα => ?_⟩, fun α hα β hβ a _ h1 h2 => ?_⟩
  · obtain ⟨α, a, rfl⟩ := hhFn.1 z hz
    have hακ : α ∈ κ := hhdom ▸ mem_dom.mpr ⟨a, hz⟩
    have ha : a = realOf α := (apply_eq_of_mem hhFn hz).symm.trans (hhapp α hακ)
    exact ZFSet.pair_mem_prod.mpr ⟨hακ,
      (TransitiveModel.mem_powersetIn hWMG).mpr ⟨ha ▸ hRealMem α hακ, ha ▸ ZFSet.sep_subset⟩⟩
  · obtain ⟨a, ha⟩ := mem_dom.mp (hhdom.symm ▸ hα)
    exact ⟨a, ha, fun a' ha' => hhFn.2 α a' a ha' ha⟩
  · by_contra hne
    have ha1 : a = realOf α := (apply_eq_of_mem hhFn h1).symm.trans (hhapp α hα)
    have ha2 : a = realOf β := (apply_eq_of_mem hhFn h2).symm.trans (hhapp β hβ)
    obtain ⟨hDM, hDdense⟩ := cohenPoset_dense_diff (M := M.carrier) hκM hα hβ hne
    obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDdense
    obtain ⟨_, n, hnw, h1p, h0p⟩ := ZFSet.mem_sep.mp hpD
    have h1F : ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h1p⟩
    have h0F : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h0p⟩
    have hnα : n ∈ realOf α := ZFSet.mem_sep.mpr ⟨hnw, h1F⟩
    rw [ha1.symm.trans ha2] at hnα
    have h1Fβ : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 1) ∈ F := (ZFSet.mem_sep.mp hnα).2
    have h01 := hFFn.2 (ZFSet.pair β n) (zfNat.{u} 0) (zfNat.{u} 1) h0F h1Fβ
    have := zfNat_injective h01; omega

end TopologyByExample.Forcing
