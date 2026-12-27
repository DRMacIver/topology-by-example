/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.CountablyClosed
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Countable partial functions under CH

Under CH the poset of countable partial functions has the `ℵ₂`-chain condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

section AddOmega1Aleph2CC

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CH`, `|cntPartialFunsIn M ω₁ 2| ≤ ℵ₁` inside `M`. -/
private theorem hasInjectionIn_cntPartialFunsIn_aleph1_two_of_ch (hCH : CHIn M) :
    HasInjectionIn M (cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hPW := TransitiveModel.powersetIn_mem (M := M) hW
  let C := cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)
  have hCM : C ∈ M := cntPartialFunsIn_mem h1M h2M
  have hP12M := TransitiveModel.powersetIn_mem (M := M) (TransitiveModel.prod_mem h1M h2M)
  let fam := ZFSet.sep (fun S => ∃ α ∈ aleph1In M,
    ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
      z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b)
    (TransitiveModel.powersetIn M
      (TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2))))
  have hFamM : fam ∈ M := by
    have hD : Definable1 M (fun S => ∃ α ∈ aleph1In M,
        ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
          z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b) :=
      (Delta0Pred.bex_const hTrans h1M (Delta0Pred.ball_const hTrans hP12M
        ((Delta0Pred.mem hNe 0 2).iff
          (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 2
            (Delta0Pred.bex_const hTrans h2M
              (Delta0Pred.isPair hTrans hNe 1 0 2))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.powersetIn_mem hP12M)
  have hPowAt : ∀ α ∈ aleph1In M,
      TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ∈ fam := by
    intro α hα1
    have hαM := hTrans h1M hα1
    have hα2M := TransitiveModel.prod_mem hαM h2M
    have hSub : TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ⊆
        TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)) := fun z hz => by
      obtain ⟨hzM, hzSub⟩ := (TransitiveModel.mem_powersetIn hα2M).mp hz
      refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mpr
        ⟨hzM, fun p hp => ?_⟩
      obtain ⟨β, hβα, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hzSub hp)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα1 hβα, hb2⟩
    refine ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn hP12M).mpr ⟨TransitiveModel.powersetIn_mem hα2M, hSub⟩,
        α, hα1, fun z hz => ?_⟩
    have hzM := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hz).1
    rw [TransitiveModel.mem_powersetIn hα2M]
    exact ⟨fun ⟨_, h⟩ p hp => ZFSet.mem_prod.mp (h hp),
      fun h => ⟨hzM, fun p hp => ZFSet.mem_prod.mpr (h p hp)⟩⟩
  have hFamInj1 : HasInjectionIn M fam (aleph1In M) := by
    let g := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ S ∈ fam, pr = ZFSet.pair α S ∧
      ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
        z ∈ S ↔ ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b)
      (ZFSet.prod (aleph1In M) fam)
    have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans h1M (Delta0Pred.bex_const hTrans hFamM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.ball_const hTrans hP12M
            ((Delta0Pred.mem hNe 0 1).iff
              (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 3
                (Delta0Pred.bex_const hTrans h2M
                  (Delta0Pred.isPair hTrans hNe 1 0 2))))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem h1M hFamM)
    refine hasInjectionIn_of_hasSurjectionIn hFamM h1M
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩, fun S hS => ?_⟩
    · have hSαF := hPowAt α hα1
      have hIffα := (ZFSet.mem_sep.mp hSαF).2
      have hαM := hTrans h1M hα1
      have hα2M := TransitiveModel.prod_mem hαM h2M
      have hSαSpec : ∀ z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)),
          z ∈ TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) ↔
            ∀ p ∈ z, ∃ β ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b := fun z hz => by
        have hzM := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hz).1
        rw [TransitiveModel.mem_powersetIn hα2M]
        exact ⟨fun ⟨_, h⟩ p hp => ZFSet.mem_prod.mp (h hp),
          fun h => ⟨hzM, fun p hp => ZFSet.mem_prod.mpr (h p hp)⟩⟩
      refine ⟨TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)), ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hSαF⟩, α, hα1, _, hSαF, rfl, hSαSpec⟩, fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, hS'F, hEq, hIff'⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hS'Sub := ((TransitiveModel.mem_powersetIn hP12M).mp (ZFSet.mem_sep.mp hS'F).1).2
      have hSαSub := ((TransitiveModel.mem_powersetIn hP12M).mp (ZFSet.mem_sep.mp hSαF).1).2
      ext z; constructor
      · intro hz; exact (hSαSpec z (hS'Sub hz)).mpr ((hIff' z (hS'Sub hz)).mp hz)
      · intro hz; exact (hIff' z (hSαSub hz)).mpr ((hSαSpec z (hSαSub hz)).mp hz)
    · obtain ⟨_, α, hα1, hIff⟩ := ZFSet.mem_sep.mp hS
      exact ⟨α, hα1, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hS⟩, α, hα1, S, hS, rfl, hIff⟩⟩
  have hEachInj1 : ∀ S ∈ fam, HasInjectionIn M S (aleph1In M) := by
    intro S hS
    obtain ⟨hSP, α, hα1, hIff⟩ := ZFSet.mem_sep.mp hS
    obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn hP12M).mp hSP
    have hαM := hTrans h1M hα1
    have hα2M := TransitiveModel.prod_mem hαM h2M
    have hSEq : S = TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) := by
      ext z; rw [TransitiveModel.mem_powersetIn hα2M]; constructor
      · intro hz
        have hzP := hSSub hz
        exact ⟨((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mp hzP).1,
          fun p hp => ZFSet.mem_prod.mpr ((hIff z hzP).mp hz p hp)⟩
      · rintro ⟨hzM, hzSub⟩
        have hzP : z ∈ TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (zfNat.{u} 2)) :=
          (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem h1M h2M)).mpr
            ⟨hzM, fun p hp => by
            obtain ⟨β, hβα, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hzSub hp)
            exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα1 hβα, hb2⟩⟩
        exact (hIff z hzP).mpr fun p hp => ZFSet.mem_prod.mp (hzSub hp)
    rw [hSEq]
    have hα2Cnt : HasInjectionIn M (ZFSet.prod α (zfNat.{u} 2)) ZFSet.omega :=
      hasInjectionIn_trans hα2M (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hαM h2M hW hW (isCountableIn_of_mem_aleph1In hα1)
          (hasInjectionIn_of_subset h2M fun z hz =>
            isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz))
        hasInjectionIn_omega_prod_omega
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hα2M) hPW h1M
      (hasInjectionIn_powersetIn_of_hasInjectionIn hα2M hW hα2Cnt) hCH
  have hCSub : C ⊆ ZFSet.sUnion fam := by
    intro f hfC
    obtain ⟨hfM, hfSub, _, hfDomCnt⟩ := (mem_cntPartialFunsIn h1M h2M).mp hfC
    have hDomSub : dom f ⊆ aleph1In M := fun x hx =>
      let ⟨y, hxy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hfSub hxy)).1
    obtain ⟨α, hα1, hαBound⟩ :=
      exists_bound_of_isCountableIn_aleph1 (dom_mem hfM) hDomSub hfDomCnt
    have hαM := hTrans h1M hα1
    have hfIn : f ∈ TransitiveModel.powersetIn M (ZFSet.prod α (zfNat.{u} 2)) :=
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hαM h2M)).mpr ⟨hfM, fun p hp => by
        obtain ⟨β, _, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hfSub hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hαBound β (mem_dom.mpr ⟨b, hp⟩), hb2⟩⟩
    exact ZFSet.mem_sUnion.mpr ⟨_, hPowAt α hα1, hfIn⟩
  exact hasInjectionIn_trans hCM (TransitiveModel.sUnion_mem hFamM) h1M
    (hasInjectionIn_of_subset hCM hCSub)
    (hasInjectionIn_sUnion_of_aleph1 hFamM hFamInj1 hEachInj1)

/-- Under `CH`, for any `δ ∈ ω₂^M`, `|cntPartialFunsIn M δ 2| ≤ ℵ₁^M`. -/
theorem hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch (hCH : CHIn M)
    {δ : ZFSet.{u}} (hδ2 : δ ∈ aleph2In M) :
    HasInjectionIn M (cntPartialFunsIn M δ (zfNat.{u} 2)) (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hδM : δ ∈ M := hTrans aleph2In_mem hδ2
  obtain ⟨ι, hιM, hιInj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M) h1M hδ2
  let Cδ := cntPartialFunsIn M δ (zfNat.{u} 2)
  let C1 := cntPartialFunsIn M (aleph1In M) (zfNat.{u} 2)
  have hCδM : Cδ ∈ M := cntPartialFunsIn_mem hδM h2M
  have hC1M : C1 ∈ M := cntPartialFunsIn_mem h1M h2M
  let push := ZFSet.sep (fun pr => ∃ f ∈ Cδ, ∃ g ∈ C1, pr = ZFSet.pair f g ∧
    (∀ z ∈ g, ∃ x ∈ δ, ∃ y ∈ aleph1In M, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair x y ∈ ι ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b) ∧
    (∀ x ∈ δ, ∀ y ∈ aleph1In M, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair x y ∈ ι → ZFSet.pair x b ∈ f → ZFSet.pair y b ∈ g)) (ZFSet.prod Cδ C1)
  have hPushM : push ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=Cδ, 2=C1, 3=δ, 4=ω₁, 5=2, 6=ι`
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
          (∀ z ∈ g, ∃ x ∈ ρ 3, ∃ y ∈ ρ 4, ∃ b ∈ ρ 5,
            ZFSet.pair x y ∈ ρ 6 ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b) ∧
          (∀ x ∈ ρ 3, ∀ y ∈ ρ 4, ∀ b ∈ ρ 5,
            ZFSet.pair x y ∈ ρ 6 → ZFSet.pair x b ∈ f → ZFSet.pair y b ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
          ((PureDelta0.pair_mem 2 1 12).and
            ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.isPair 1 0 3))))))).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 9
          ((PureDelta0.pair_mem 2 1 11).imp
            ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.pair_mem 1 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Cδ, C1, δ, aleph1In M, zfNat.{u} 2, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCδM hC1M)
  have hPushInj : IsInjection Cδ C1 push := by
    refine ⟨⟨ZFSet.sep_subset, fun f hfCδ => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨hfM, hfSub, hfFn, hfDomCnt⟩ := (mem_cntPartialFunsIn hδM h2M).mp hfCδ
      let g := ZFSet.sep (fun z => ∃ x ∈ δ, ∃ y ∈ aleph1In M, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair x y ∈ ι ∧ ZFSet.pair x b ∈ f ∧ z = ZFSet.pair y b)
        (ZFSet.prod (aleph1In M) (zfNat.{u} 2))
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ b ∈ ρ 3,
              ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair x b ∈ ρ 5 ∧ ρ 0 = ZFSet.pair y b) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.pair_mem 2 1 7).and
              ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 1 0 3)))))
        have hD1 := hRaw.toDefinable1 (M := M) [δ, aleph1In M, zfNat.{u} 2, ι, f] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M h2M)
      have hgFn : IsFunction g := by
        refine ⟨fun z hz => by
            obtain ⟨_, _, _, y, _, b, _, _, _, rfl⟩ := ZFSet.mem_sep.mp hz; exact ⟨y, b, rfl⟩,
          fun y b₁ b₂ h1 h2 => ?_⟩
        obtain ⟨_, x₁, hx₁, y₁, hy₁, _, _, hι1, hf1, hE1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, x₂, hx₂, _, _, _, _, hι2, hf2, hE2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hxEq : x₁ = x₂ := hιInj.2 x₁ hx₁ x₂ hx₂ y hy₁ hι1 hι2
        subst hxEq; exact hfFn.2 x₁ b₁ b₂ hf1 hf2
      have hgDomCnt : IsCountableIn M (dom g) := by
        let surj := ZFSet.sep (fun pr => ∃ x ∈ dom f, ∃ y ∈ dom g, pr = ZFSet.pair x y ∧
          ZFSet.pair x y ∈ ι) (ZFSet.prod (dom f) (dom g))
        have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans (dom_mem hfM) (Delta0Pred.bex_const hTrans (dom_mem hgM)
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ])
          (TransitiveModel.prod_mem (dom_mem hfM) (dom_mem hgM))
        refine isCountableIn_of_hasSurjectionIn (dom_mem hgM) (dom_mem hfM)
          ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun y hy => ?_⟩ hfDomCnt
        · obtain ⟨b, hxb⟩ := mem_dom.mp hx
          have hxδ := (ZFSet.pair_mem_prod.mp (hfSub hxb)).1
          have hb2 := (ZFSet.pair_mem_prod.mp (hfSub hxb)).2
          obtain ⟨y, hxy, hyu⟩ := hιInj.1.2 x hxδ
          have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
          have hyDom : y ∈ dom g := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hy1, hb2⟩, x, hxδ, y, hy1, b, hb2, hxy, hxb, rfl⟩⟩
          refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hyDom⟩, x, hx, y, hyDom,
            rfl, hxy⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hxy'⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hyu y' hxy'
        · obtain ⟨b, hyb⟩ := mem_dom.mp hy
          obtain ⟨_, x, _, _, _, _, _, hxy, hxb, hEq⟩ := ZFSet.mem_sep.mp hyb
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          have hxDom : x ∈ dom f := mem_dom.mpr ⟨b, hxb⟩
          exact ⟨x, hxDom, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hy⟩,
            x, hxDom, y, hy, rfl, hxy⟩⟩
      have hgC1 : g ∈ C1 :=
        (mem_cntPartialFunsIn h1M h2M).mpr ⟨hgM, ZFSet.sep_subset, hgFn, hgDomCnt⟩
      refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfCδ, hgC1⟩, f, hfCδ, g, hgC1, rfl,
        fun z hz => (ZFSet.mem_sep.mp hz).2, fun x hx y hy b hb hxy hxb =>
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hb⟩, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩⟩,
        fun g' hg' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext z; rw [ZFSet.mem_sep]
      constructor
      · intro hz
        obtain ⟨x, hx, y, hy, b, hb, hxy, hxb, rfl⟩ := hFwd z hz
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hb⟩, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩
      · rintro ⟨_, x, hx, y, hy, b, hb, hxy, hxb, rfl⟩; exact hBwd x hx y hy b hb hxy hxb
    · obtain ⟨_, _, _, _, _, hEq1, hFwd1, hBwd1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, hFwd2, hBwd2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hf₁Sub := ((mem_cntPartialFunsIn hδM h2M).mp hf₁).2.1
      have hf₂Sub := ((mem_cntPartialFunsIn hδM h2M).mp hf₂).2.1
      ext z; constructor
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₁Sub hz)
        obtain ⟨y, hxy, _⟩ := hιInj.1.2 x hx
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
        obtain ⟨x', hx', _, _, _, _, hx'y, hx'b, hEq⟩ := hFwd2 _ (hBwd1 x hx y hy1 b hb hxy hz)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rwa [hιInj.2 x hx x' hx' y hy1 hxy hx'y]
      · intro hz
        obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₂Sub hz)
        obtain ⟨y, hxy, _⟩ := hιInj.1.2 x hx
        have hy1 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxy)).2
        obtain ⟨x', hx', _, _, _, _, hx'y, hx'b, hEq⟩ := hFwd1 _ (hBwd2 x hx y hy1 b hb hxy hz)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rwa [hιInj.2 x hx x' hx' y hy1 hxy hx'y]
  exact hasInjectionIn_trans hCδM hC1M h1M ⟨push, hPushM, hPushInj⟩
    (hasInjectionIn_cntPartialFunsIn_aleph1_two_of_ch hCH)

private theorem addOmega1_cc_bound_D2 (hCH : CHIn M) {F δ₀ : ZFSet.{u}}
    (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F)
    (hδ₀2 : δ₀ ∈ aleph2In M) :
    ∃ δ₂ ∈ aleph2In M, ∀ d ∈ δ₀, ∀ η ∈ aleph2In M, ∀ S ∈ ran F, ZFSet.pair η S ∈ F →
      ∃ ξ ∈ δ₂, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧
        ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) → z ∈ T := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hδ₀M := hTrans h2M hδ₀2
  let Cδ₀ := cntPartialFunsIn M δ₀ (zfNat.{u} 2)
  have hCδ₀M : Cδ₀ ∈ M := cntPartialFunsIn_mem hδ₀M hTwoM
  have hCδ₀Inj1 : HasInjectionIn M Cδ₀ (aleph1In M) :=
    hasInjectionIn_cntPartialFunsIn_of_mem_aleph2_of_ch hCH hδ₀2
  let D₂ := ZFSet.sep (fun ξ => ∃ h ∈ Cδ₀, (∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) ∧
    ∀ ξ' ∈ ξ, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T')) (aleph2In M)
  have hD₂M : D₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ h ∈ ρ 1, (∃ T ∈ ran (ρ 2), ZFSet.pair (ρ 0) T ∈ ρ 2 ∧ h ⊆ T) ∧
          ∀ ξ' ∈ ρ 0, ∀ T' ∈ ran (ρ 2), ZFSet.pair ξ' T' ∈ ρ 2 → ¬ (h ⊆ T')) :=
      PureDelta0.bex 1 ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.subset 1 0))).and
        (PureDelta0.ball 1 (PureDelta0.ball_ran 4
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.subset 2 0).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [Cδ₀, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) h2M
  have hD₂Inj1 : HasInjectionIn M D₂ (aleph1In M) := by
    let Cgood := ZFSet.sep
      (fun h => ∃ ξ ∈ aleph2In M, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) Cδ₀
    have hCgoodM : Cgood ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ T ∈ ran (ρ 2), ZFSet.pair ξ T ∈ ρ 2 ∧ ρ 0 ⊆ T) :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.subset 2 0)))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hCδ₀M
    let g := ZFSet.sep (fun pr => ∃ h ∈ Cgood, ∃ ξ ∈ D₂, pr = ZFSet.pair h ξ ∧
      (∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T) ∧
      ∀ ξ' ∈ ξ, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T')) (ZFSet.prod Cgood D₂)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ h ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair h ξ ∧
            (∃ T ∈ ran (ρ 3), ZFSet.pair ξ T ∈ ρ 3 ∧ h ⊆ T) ∧
            ∀ ξ' ∈ ξ, ∀ T' ∈ ran (ρ 3), ZFSet.pair ξ' T' ∈ ρ 3 → ¬ (h ⊆ T')) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.subset 2 0))).and
           (PureDelta0.ball 0 (PureDelta0.ball_ran 6
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.subset 3 0).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Cgood, D₂, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hCgoodM hD₂M)
    refine hasInjectionIn_trans hD₂M hCgoodM h1M (hasInjectionIn_of_hasSurjectionIn hD₂M hCgoodM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun h hh => ?_⟩, fun ξ hξ => ?_⟩)
      (hasInjectionIn_trans hCgoodM hCδ₀M h1M (hasInjectionIn_of_subset hCgoodM ZFSet.sep_subset)
        hCδ₀Inj1)
    · obtain ⟨hhCδ₀, ξ₁, hξ₁2, T₁, hT₁Ran, hξ₁T₁, hhT₁⟩ := ZFSet.mem_sep.mp hh
      let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ aleph2In M, γ = ξ.rank ∧ ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T }
      have hSne : S.Nonempty := ⟨ξ₁.rank, ξ₁, hξ₁2, rfl, T₁, hT₁Ran, hξ₁T₁, hhT₁⟩
      obtain ⟨ξ₀, hξ₀2, hξ₀r, T₀, hT₀Ran, hξ₀T₀, hhT₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin₀ : ∀ ξ' ∈ ξ₀, ∀ T' ∈ ran F, ZFSet.pair ξ' T' ∈ F → ¬ (h ⊆ T') :=
        fun ξ' hξ' T' hT'Ran hξ'T' hhT' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ', isOrdinal_aleph2In.isTransitive _ hξ₀2 hξ', rfl, T', hT'Ran, hξ'T', hhT'⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
      have hξ₀D₂ : ξ₀ ∈ D₂ := ZFSet.mem_sep.mpr ⟨hξ₀2, h, hhCδ₀, ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩, hMin₀⟩
      refine ⟨ξ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hh, hξ₀D₂⟩, h, hh, ξ₀, hξ₀D₂, rfl,
        ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩, hMin₀⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, hξ'D₂, hEq, ⟨T', hT'Ran, hξ'T', hhT'⟩, hMin'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph2In.mem (ZFSet.mem_sep.mp hξ'D₂).1) (isOrdinal_aleph2In.mem hξ₀2) with
        hlt | rfl | hgt
      · exact (hMin₀ ξ' hlt T' hT'Ran hξ'T' hhT').elim
      · rfl
      · exact (hMin' ξ₀ hgt T₀ hT₀Ran hξ₀T₀ hhT₀).elim
    · obtain ⟨hξ2, h, hhCδ₀, hHit, hMin⟩ := ZFSet.mem_sep.mp hξ
      have hhGood : h ∈ Cgood := ZFSet.mem_sep.mpr ⟨hhCδ₀, ξ, hξ2, hHit⟩
      exact ⟨h, hhGood, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hhGood, hξ⟩, h, hhGood, ξ, hξ, rfl, hHit, hMin⟩⟩
  obtain ⟨δ₂, hδ₂2, hδ₂Bound⟩ :=
    exists_bound_of_hasInjectionIn_aleph1_aleph2 hD₂M ZFSet.sep_subset hD₂Inj1
  refine ⟨δ₂, hδ₂2, fun d hdδ₀ η hη2 S hSRan hηS => ?_⟩
  have hdSubδ₀ : d ⊆ δ₀ := (isOrdinal_aleph2In.mem hδ₀2).isTransitive _ hdδ₀
  have hSM : S ∈ M := hTrans (ran_mem hFM) hSRan
  have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hηS)).2
  let h := ZFSet.sep (fun z => ∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) S
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair u b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
    have hD1 := hRaw.toDefinable1 (M := M) [d, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hTrans hδ₀M hdδ₀
      · exact hTwoM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hSM
  have hhCδ₀ : h ∈ Cδ₀ := (mem_cntPartialFunsIn hδ₀M hTwoM).mpr
    ⟨hhM, fun z hz => by
        obtain ⟨_, u, hud, b, hb2, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hdSubδ₀ hud, hb2⟩,
      ⟨fun z hz => hSCnt.2.2.1.1 z (ZFSet.sep_subset hz),
        fun x y₁ y₂ h1 h2 => hSCnt.2.2.1.2 x y₁ y₂ (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩,
      isCountableIn_of_subset (dom_mem hhM) (dom_mem hSM)
        (fun x hx => let ⟨b, hxb⟩ := mem_dom.mp hx; mem_dom.mpr ⟨b, ZFSet.sep_subset hxb⟩)
        hSCnt.2.2.2⟩
  let Smin : Set Ordinal.{u} :=
    { γ | ∃ ξ ∈ aleph2In M, γ = ξ.rank ∧ ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧ h ⊆ T }
  have hSminNe : Smin.Nonempty := ⟨η.rank, η, hη2, rfl, S, hSRan, hηS, ZFSet.sep_subset⟩
  obtain ⟨ξ₀, hξ₀2, hξ₀r, T₀, hT₀Ran, hξ₀T₀, hhT₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Smin hSminNe
  have hξ₀D₂ : ξ₀ ∈ D₂ := ZFSet.mem_sep.mpr ⟨hξ₀2, h, hhCδ₀, ⟨T₀, hT₀Ran, hξ₀T₀, hhT₀⟩,
    fun ξ' hξ' T' hT'Ran hξ'T' hhT' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Smin
        ⟨ξ', isOrdinal_aleph2In.isTransitive _ hξ₀2 hξ', rfl, T', hT'Ran, hξ'T', hhT'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')⟩
  exact ⟨ξ₀, hδ₂Bound hξ₀D₂, T₀, hT₀Ran, hξ₀T₀, fun z hz hIn => hhT₀ (ZFSet.mem_sep.mpr ⟨hz, hIn⟩)⟩

/-- Builds the `ω₁`-chain `γ : ω₁ → ω₂` closing under domains and restrictions of `F : ω₂ →
cntPartialFunsIn M ω₂ 2`. -/
private theorem addOmega1_cc_closing_chain (hCH : CHIn M) {F : ZFSet.{u}}
    (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F) :
    ∃ γ ∈ TransitiveModel.funsIn M (aleph1In M) (aleph2In M),
      (∀ α ∈ aleph1In M, ∀ β ∈ α, apply γ β ∈ apply γ α) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ ξ ∈ apply γ β,
        ∀ z ∈ apply F ξ, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2,
          z = ZFSet.pair u b → u ∈ apply γ α) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ η ∈ aleph2In M, ∃ ξ ∈ apply γ α,
        ∀ z ∈ apply F η, (∃ u ∈ apply γ β, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) →
          z ∈ apply F ξ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have h02 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 ZFSet.omega_zero
  let Step (α r y : ZFSet.{u}) : Prop :=
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r → d ∈ y) ∧
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r →
      ∀ ξ ∈ d, ∀ S ∈ ran F, ZFSet.pair ξ S ∈ F →
        ∀ z ∈ S, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2, z = ZFSet.pair u b → u ∈ y) ∧
    (∀ β ∈ α, ∀ d ∈ aleph2In M, ZFSet.pair β d ∈ r →
      ∀ η ∈ aleph2In M, ∀ S ∈ ran F, ZFSet.pair η S ∈ F →
        ∃ ξ ∈ y, ∃ T ∈ ran F, ZFSet.pair ξ T ∈ F ∧
          ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair u b) → z ∈ T)
  have hStepDef : Definable3 M Step := by
    -- Env: `0=α, 1=r, 2=y, 3=ω₂, 4=F, 5=2`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 → d ∈ ρ 2) ∧
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 →
          ∀ ξ ∈ d, ∀ S ∈ ran (ρ 4), ZFSet.pair ξ S ∈ ρ 4 →
            ∀ z ∈ S, ∀ u ∈ ρ 3, ∀ b ∈ ρ 5, z = ZFSet.pair u b → u ∈ ρ 2) ∧
        (∀ β ∈ ρ 0, ∀ d ∈ ρ 3, ZFSet.pair β d ∈ ρ 1 →
          ∀ η ∈ ρ 3, ∀ S ∈ ran (ρ 4), ZFSet.pair η S ∈ ρ 4 →
            ∃ ξ ∈ ρ 2, ∃ T ∈ ran (ρ 4), ZFSet.pair ξ T ∈ ρ 4 ∧
              ∀ z ∈ S, (∃ u ∈ d, ∃ b ∈ ρ 5, z = ZFSet.pair u b) → z ∈ T)) :=
      (PureDelta0.ball 0 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4)))).and
      ((PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball 0 (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
          (PureDelta0.ball 0 (PureDelta0.ball 8 (PureDelta0.ball 11
            ((PureDelta0.isPair 1 0 2).imp (PureDelta0.mem 1 9))))))))))).and
      (PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
        (PureDelta0.ball 5 (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
          (PureDelta0.bex 6 (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 1 0 10).and
            (PureDelta0.ball 2 ((PureDelta0.bex 5 (PureDelta0.bex 13
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))))
    have hD3 := hRaw.toDefinable3 (M := M) [aleph2In M, F, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact hD3.of_iff fun _ _ => by
      simp only [Step, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
  have hStepEx : ∀ α ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc α (aleph2In M) r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ aleph2In M, Step α r y := by
    intro α hα1 r hrM hrFunc _
    -- Bound `ran r` below `δ₀ ∈ ω₂`.
    have hRanRCnt : HasInjectionIn M (ran r) (aleph1In M) :=
      hasInjectionIn_trans (ran_mem hrM) (hTrans h1M hα1) h1M
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hrM) (hTrans h1M hα1)
          ⟨r, hrM, ⟨fun z hz => by
            obtain ⟨β, hβ, d, _, rfl⟩ := ZFSet.mem_prod.mp (hrFunc.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hz⟩⟩, hrFunc.2⟩,
            fun d hd => let ⟨β, hβd⟩ := mem_ran.mp hd
              ⟨β, (ZFSet.pair_mem_prod.mp (hrFunc.1 hβd)).1, hβd⟩⟩)
        (hasInjectionIn_of_subset (hTrans h1M hα1) (isOrdinal_aleph1In.isTransitive _ hα1))
    have hRanRSub : ran r ⊆ aleph2In M := fun d hd =>
      let ⟨_, hβd⟩ := mem_ran.mp hd; (ZFSet.pair_mem_prod.mp (hrFunc.1 hβd)).2
    obtain ⟨δ₀, hδ₀2, hδ₀Bound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hrM) hRanRSub hRanRCnt
    have hδ₀M := hTrans h2M hδ₀2
    have hδ₀Inj1 : HasInjectionIn M δ₀ (aleph1In M) :=
      hasInjectionIn_of_mem_cardSuccIn (M := M) h1M hδ₀2
    -- Set 1: `D₁ = ⋃_{ξ ∈ δ₀} dom (apply F ξ) ⊆ ω₂` has size `≤ ℵ₁`, bounded by `δ₁ ∈ ω₂`.
    let D₁ := ZFSet.sep (fun u => ∃ ξ ∈ δ₀, ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧
      ∃ b ∈ zfNat.{u} 2, ZFSet.pair u b ∈ S) (aleph2In M)
    have hD₁M : D₁ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ S ∈ ran (ρ 2), ZFSet.pair ξ S ∈ ρ 2 ∧ ∃ b ∈ ρ 3, ZFSet.pair (ρ 0) b ∈ S) :=
        PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex 5 (PureDelta0.pair_mem 3 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [δ₀, F, zfNat.{u} 2] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) h2M
    have hD₁Inj1 : HasInjectionIn M D₁ (aleph1In M) := by
      let domFam := ZFSet.sep (fun D => ∃ ξ ∈ δ₀, ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ D = dom S)
        (TransitiveModel.powersetIn M (aleph2In M))
      have hDFamM : domFam ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans hδ₀M (Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans hNe hFM 1 0).and
            (Delta0Pred.isDom hTrans hNe 0 2)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem h2M)
      have hDFamInj1 : HasInjectionIn M domFam (aleph1In M) := by
        let g := ZFSet.sep (fun pr => ∃ ξ ∈ δ₀, ∃ D ∈ domFam, pr = ZFSet.pair ξ D ∧
          ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ D = dom S) (ZFSet.prod δ₀ domFam)
        have hgM : g ∈ M := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans hδ₀M (Delta0Pred.bex_const hTrans hDFamM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              (Delta0Pred.bex_const hTrans (ran_mem hFM)
                ((Delta0Pred.pair_mem_const hTrans hNe hFM 2 0).and
                  (Delta0Pred.isDom hTrans hNe 0 1)))))).toDefinable.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hδ₀M hDFamM)
        refine hasInjectionIn_trans hDFamM hδ₀M h1M (hasInjectionIn_of_hasSurjectionIn hDFamM hδ₀M
          ⟨g, hgM, ⟨ZFSet.sep_subset, fun ξ hξδ₀ => ?_⟩, fun D hD => ?_⟩) hδ₀Inj1
        · have hξ2 := isOrdinal_aleph2In.isTransitive _ hδ₀2 hξδ₀
          have hξDom : ξ ∈ dom F := by rw [dom_eq_of_isFunc hFFunc]; exact hξ2
          have hPair := pair_apply_mem (isFunction_of_isFunc hFFunc) hξDom
          have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hξ2)
          have hDomP : dom (apply F ξ) ∈ TransitiveModel.powersetIn M (aleph2In M) :=
            (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hSCnt.1, fun u hu =>
              let ⟨b, hub⟩ := mem_dom.mp hu; (ZFSet.pair_mem_prod.mp (hSCnt.2.1 hub)).1⟩
          have hDomDF : dom (apply F ξ) ∈ domFam := ZFSet.mem_sep.mpr
            ⟨hDomP, ξ, hξδ₀, apply F ξ, mem_ran.mpr ⟨ξ, hPair⟩, hPair, rfl⟩
          refine ⟨dom (apply F ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ₀, hDomDF⟩,
            ξ, hξδ₀, dom (apply F ξ), hDomDF, rfl, apply F ξ, mem_ran.mpr ⟨ξ, hPair⟩, hPair, rfl⟩,
            fun D hD => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, S, _, hξS, hDEq⟩ := ZFSet.mem_sep.mp hD
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rw [hDEq, (isFunction_of_isFunc hFFunc).2 ξ S (apply F ξ) hξS hPair]
        · obtain ⟨_, ξ, hξδ₀, S, hSRan, hξS, hDEq⟩ := ZFSet.mem_sep.mp hD
          exact ⟨ξ, hξδ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ₀, hD⟩,
            ξ, hξδ₀, D, hD, rfl, S, hSRan, hξS, hDEq⟩⟩
      have hD₁Sub : D₁ ⊆ ZFSet.sUnion domFam := fun u hu => by
        obtain ⟨_, ξ, hξδ₀, S, hSRan, hξS, b, _, hub⟩ := ZFSet.mem_sep.mp hu
        have hξ2 := isOrdinal_aleph2In.isTransitive _ hδ₀2 hξδ₀
        have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hξS)).2
        have hDomP : dom S ∈ TransitiveModel.powersetIn M (aleph2In M) :=
          (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hSCnt.1, fun u' hu' =>
            let ⟨b', hub'⟩ := mem_dom.mp hu'; (ZFSet.pair_mem_prod.mp (hSCnt.2.1 hub')).1⟩
        exact ZFSet.mem_sUnion.mpr ⟨dom S, ZFSet.mem_sep.mpr ⟨hDomP, ξ, hξδ₀, S, hSRan, hξS, rfl⟩,
          mem_dom.mpr ⟨b, hub⟩⟩
      refine hasInjectionIn_trans hD₁M (TransitiveModel.sUnion_mem hDFamM) h1M
        (hasInjectionIn_of_subset hD₁M hD₁Sub)
        (hasInjectionIn_sUnion_of_aleph1 hDFamM hDFamInj1 fun D hD => ?_)
      obtain ⟨_, ξ, hξδ₀, S, _, hξS, rfl⟩ := ZFSet.mem_sep.mp hD
      have hSCnt := (mem_cntPartialFunsIn h2M hTwoM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hξS)).2
      exact hasInjectionIn_trans (dom_mem hSCnt.1) hW h1M hSCnt.2.2.2
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
    obtain ⟨δ₁, hδ₁2, hδ₁Bound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 hD₁M ZFSet.sep_subset hD₁Inj1
    obtain ⟨δ₂, hδ₂2, hδ₂Spec⟩ := addOmega1_cc_bound_D2 hCH hFM hFFunc hδ₀2
    -- Take `y = max(δ₀, δ₁, δ₂) ∈ ω₂`!
    obtain ⟨y, hy2, hδ₀y, hδ₁y, hδ₂y⟩ : ∃ y ∈ aleph2In M, δ₀ ⊆ y ∧ δ₁ ⊆ y ∧ δ₂ ⊆ y := by
      have hMax : ∀ a ∈ aleph2In M, ∀ b ∈ aleph2In M, ∃ c ∈ aleph2In M, a ⊆ c ∧ b ⊆ c := by
        intro a ha b hb
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
            (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
        · exact ⟨b, hb, (isOrdinal_aleph2In.mem hb).isTransitive _ hlt, fun _ h => h⟩
        · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
        · exact ⟨a, ha, fun _ h => h, (isOrdinal_aleph2In.mem ha).isTransitive _ hgt⟩
      obtain ⟨c, hc2, h0c, h1c⟩ := hMax δ₀ hδ₀2 δ₁ hδ₁2
      obtain ⟨y, hy2, hcy, h2y⟩ := hMax c hc2 δ₂ hδ₂2
      exact ⟨y, hy2, fun z hz => hcy (h0c hz), fun z hz => hcy (h1c hz), h2y⟩
    refine ⟨y, hy2, fun β _ d _ hβd => hδ₀y (hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)),
      fun β _ d _ hβd ξ hξd S hSRan hξS z hz u hu2 b hb2 hEq => ?_,
      fun β _ d _ hβd η hη2 S hSRan hηS => ?_⟩
    · have hdδ₀ := hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)
      have hξδ₀ := (isOrdinal_aleph2In.mem hδ₀2).isTransitive _ hdδ₀ hξd
      exact hδ₁y (hδ₁Bound (ZFSet.mem_sep.mpr ⟨hu2, ξ, hξδ₀, S, hSRan, hξS, b, hb2, hEq ▸ hz⟩))
    · obtain ⟨ξ₀, hξ₀δ₂, T₀, hT₀Ran, hξ₀T₀, hSub⟩ :=
        hδ₂Spec d (hδ₀Bound (mem_ran.mpr ⟨β, hβd⟩)) η hη2 S hSRan hηS
      exact ⟨ξ₀, hδ₂y hξ₀δ₂, T₀, hT₀Ran, hξ₀T₀, hSub⟩
  obtain ⟨γ, hγFuns, hγSpec⟩ :=
    exists_ord_seq_of_step h1M isOrdinal_aleph1In h2M h02 hStepDef hStepEx
  obtain ⟨hγM, hγFunc⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hγFuns
  have hPairγ : ∀ α ∈ aleph1In M, ∀ β ∈ α, ZFSet.pair β (apply γ β) ∈ restrict γ α :=
    fun α hα1 β hβα => mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hγFunc)
        (by rw [dom_eq_of_isFunc hγFunc]; exact isOrdinal_aleph1In.isTransitive _ hα1 hβα),
       β, hβα, apply γ β, rfl⟩
  have hPairF : ∀ ξ ∈ aleph2In M, ZFSet.pair ξ (apply F ξ) ∈ F := fun ξ hξ =>
    pair_apply_mem (isFunction_of_isFunc hFFunc) (by rw [dom_eq_of_isFunc hFFunc]; exact hξ)
  refine ⟨γ, hγFuns,
    fun α hα1 β hβα => (hγSpec α hα1).1 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα),
    fun α hα1 β hβα ξ hξ z hz u hu2 b hb2 hEq => ?_,
    fun α hα1 β hβα η hη2 => ?_⟩
  · have hξ2 := isOrdinal_aleph2In.isTransitive _
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) hξ
    exact (hγSpec α hα1).2.1 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα)
      ξ hξ (apply F ξ) (mem_ran.mpr ⟨ξ, hPairF ξ hξ2⟩) (hPairF ξ hξ2) z hz u hu2 b hb2 hEq
  · obtain ⟨ξ, hξ, T, _, hξT, hSub⟩ := (hγSpec α hα1).2.2 β hβα (apply γ β)
      (apply_mem_codomain hγFunc (isOrdinal_aleph1In.isTransitive _ hα1 hβα)) (hPairγ α hα1 β hβα)
      η hη2 (apply F η) (mem_ran.mpr ⟨η, hPairF η hη2⟩) (hPairF η hη2)
    have hTEq : T = apply F ξ := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hξT).symm
    exact ⟨ξ, hξ, hTEq ▸ hSub⟩

/-- Reindexes an `ω₂`-indexed antichain of `Add(ω₁, κ)` onto domain `ω₂`, yielding `F : ω₂ →
cntPartialFunsIn M ω₂ 2` with pairwise disagreeing values. -/
private theorem addOmega1_cc_reindex_to_aleph2 {κ A e : ZFSet.{u}}
    (hκM : κ ∈ M) (hAM : A ∈ M) (hAAnti : (addOmega1Poset M κ hκM).IsAntichain A)
    (heM : e ∈ M) (heInj : IsInjection (aleph2In M) A e) :
    ∃ F ∈ M, ZFSet.IsFunc (aleph2In M) (cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)) F ∧
      ∀ ξ₁ ∈ aleph2In M, ∀ ξ₂ ∈ aleph2In M, ξ₁ ≠ ξ₂ →
        ∃ u ∈ aleph2In M, ∃ b₁ ∈ zfNat.{u} 2, ∃ b₂ ∈ zfNat.{u} 2,
          ZFSet.pair u b₁ ∈ apply F ξ₁ ∧ ZFSet.pair u b₂ ∈ apply F ξ₂ ∧ b₁ ≠ b₂ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hK1M := TransitiveModel.prod_mem hκM h1M
  -- `domMap : ω₂ → 𝒫(κ × ω₁)` sends `ξ ↦ dom (apply e ξ)`.
  let domMap := ZFSet.sep (fun pr => ∃ ξ ∈ aleph2In M,
    ∃ D ∈ TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M)),
    pr = ZFSet.pair ξ D ∧ ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ D = dom p)
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M))))
  have hDomMapM : domMap ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const hTrans h2M
      (Delta0Pred.bex_const hTrans (TransitiveModel.powersetIn_mem hK1M)
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.bex_const hTrans hAM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 2 0).and
              (Delta0Pred.isDom hTrans hNe 0 1)))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem h2M (TransitiveModel.powersetIn_mem hK1M))
  have hDomMapFunc : ZFSet.IsFunc (aleph2In M)
      (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M))) domMap := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hξDom : ξ ∈ dom e := by rw [dom_eq_of_isFunc heInj.1]; exact hξ
    have hPair := pair_apply_mem (isFunction_of_isFunc heInj.1) hξDom
    have hpA := apply_mem_codomain heInj.1 hξ
    have hpP := (mem_addOmega1Poset_P hκM).mp (hAAnti.1 hpA)
    have hDP : dom (apply e ξ) ∈ TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M)) :=
      (TransitiveModel.mem_powersetIn hK1M).mpr ⟨dom_mem hpP.1, fun x hx =>
        let ⟨b, hxb⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpP.2.1 hxb)).1⟩
    refine ⟨dom (apply e ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hDP⟩,
      ξ, hξ, dom (apply e ξ), hDP, rfl, apply e ξ, hpA, hPair, rfl⟩, fun D hD => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, p, _, hξp, hDEq⟩ := ZFSet.mem_sep.mp hD
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [hDEq, (isFunction_of_isFunc heInj.1).2 ξ p (apply e ξ) hξp hPair]
  have hDomMapApp : ∀ ξ ∈ aleph2In M, apply domMap ξ = dom (apply e ξ) := fun ξ hξ => by
    have hξDom : ξ ∈ dom domMap := by rw [dom_eq_of_isFunc hDomMapFunc]; exact hξ
    have hPair := pair_apply_mem (isFunction_of_isFunc hDomMapFunc) hξDom
    obtain ⟨_, _, _, _, _, hEq, p, _, hξp, hDEq⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, hD⟩ := ZFSet.pair_inj.mp hEq
    rw [hD, hDEq, apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξp]
  let U := ZFSet.sUnion (ran domMap)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hDomMapM)
  have hUInj2 : HasInjectionIn M U (aleph2In M) :=
    hasInjectionIn_sUnion_of_indexed_countable h2M
      (hasInjectionIn_infinite_ord_prod_omega h2M isOrdinal_aleph2In (omega_subset_alephNatIn 2))
      hDomMapM (isFunction_of_isFunc hDomMapFunc) (dom_eq_of_isFunc hDomMapFunc) fun ξ hξ => by
        rw [hDomMapApp ξ hξ]
        exact ((mem_addOmega1Poset_P hκM).mp (hAAnti.1 (apply_mem_codomain heInj.1 hξ))).2.2.2
  obtain ⟨ι, hιM, hιInj⟩ := hUInj2
  let C2 := cntPartialFunsIn M (aleph2In M) (zfNat.{u} 2)
  have hC2M : C2 ∈ M := cntPartialFunsIn_mem h2M hTwoM
  let F := ZFSet.sep (fun pr => ∃ ξ ∈ aleph2In M, ∃ g ∈ C2, pr = ZFSet.pair ξ g ∧
    ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧
      (∀ z ∈ g, ∃ x ∈ U, ∃ u ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair x u ∈ ι ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b) ∧
      (∀ x ∈ U, ∀ u ∈ aleph2In M, ∀ b ∈ zfNat.{u} 2,
        ZFSet.pair x u ∈ ι → ZFSet.pair x b ∈ p → ZFSet.pair u b ∈ g)) (ZFSet.prod (aleph2In M) C2)
  have hFM : F ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω₂, 2=C2, 3=A, 4=e, 5=U, 6=2, 7=ι`
        ∃ ξ ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair ξ g ∧ ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
          (∀ z ∈ g, ∃ x ∈ ρ 5, ∃ u ∈ ρ 1, ∃ b ∈ ρ 6,
            ZFSet.pair x u ∈ ρ 7 ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b) ∧
          (∀ x ∈ ρ 5, ∀ u ∈ ρ 1, ∀ b ∈ ρ 6,
            ZFSet.pair x u ∈ ρ 7 → ZFSet.pair x b ∈ p → ZFSet.pair u b ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 (PureDelta0.bex 9 (PureDelta0.bex 6 (PureDelta0.bex 12
            ((PureDelta0.pair_mem 2 1 14).and
              ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.isPair 1 0 3))))))).and
          (PureDelta0.ball 8 (PureDelta0.ball 5 (PureDelta0.ball 11
            ((PureDelta0.pair_mem 2 1 13).imp
              ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.pair_mem 1 0 4)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, C2, A, e, U, zfNat.{u} 2, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2M hC2M)
  have hDomSubU : ∀ ξ ∈ aleph2In M, dom (apply e ξ) ⊆ U := fun ξ hξ x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply domMap ξ, mem_ran.mpr ⟨ξ, pair_apply_mem
      (isFunction_of_isFunc hDomMapFunc) (by rw [dom_eq_of_isFunc hDomMapFunc]; exact hξ)⟩,
      (hDomMapApp ξ hξ).symm ▸ hx⟩
  have hFFunc : ZFSet.IsFunc (aleph2In M) C2 F := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    let p := apply e ξ
    have hpA : p ∈ A := apply_mem_codomain heInj.1 hξ
    have hξp : ZFSet.pair ξ p ∈ e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      (by rw [dom_eq_of_isFunc heInj.1]; exact hξ)
    obtain ⟨hpM, hpSub, hpFn, hpDomCnt⟩ := (mem_addOmega1Poset_P hκM).mp (hAAnti.1 hpA)
    let g := ZFSet.sep (fun z => ∃ x ∈ U, ∃ u ∈ aleph2In M, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair x u ∈ ι ∧ ZFSet.pair x b ∈ p ∧ z = ZFSet.pair u b)
      (ZFSet.prod (aleph2In M) (zfNat.{u} 2))
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ u ∈ ρ 2, ∃ b ∈ ρ 3,
            ZFSet.pair x u ∈ ρ 4 ∧ ZFSet.pair x b ∈ ρ 5 ∧ ρ 0 = ZFSet.pair u b) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.pair_mem 2 1 7).and
            ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 1 0 3)))))
      have hD1 := hRaw.toDefinable1 (M := M) [U, aleph2In M, zfNat.{u} 2, ι, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h2M hTwoM)
    have hgFn : IsFunction g := by
      refine ⟨fun z hz => by
          obtain ⟨_, _, _, u, _, b, _, _, _, rfl⟩ := ZFSet.mem_sep.mp hz; exact ⟨u, b, rfl⟩,
        fun u b₁ b₂ h1 h2 => ?_⟩
      obtain ⟨_, x₁, hx₁, u₁, hu₁, _, _, hι1, hp1, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, x₂, hx₂, _, _, _, _, hι2, hp2, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      rw [hιInj.2 x₁ hx₁ x₂ hx₂ u hu₁ hι1 hι2] at hp1
      exact hpFn.2 x₂ b₁ b₂ hp1 hp2
    have hgDomCnt : IsCountableIn M (dom g) := by
      let surj := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ u ∈ dom g, pr = ZFSet.pair x u ∧
        ZFSet.pair x u ∈ ι) (ZFSet.prod (dom p) (dom g))
      have hSurjM : surj ∈ M := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans (dom_mem hpM) (Delta0Pred.bex_const hTrans (dom_mem hgM)
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.pair_mem_const hTrans hNe hιM 1 0)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ])
          (TransitiveModel.prod_mem (dom_mem hpM) (dom_mem hgM))
      refine isCountableIn_of_hasSurjectionIn (dom_mem hgM) (dom_mem hpM)
        ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun u hu => ?_⟩ hpDomCnt
      · obtain ⟨b, hxb⟩ := mem_dom.mp hx
        have hxU := hDomSubU ξ hξ hx
        have hb2 := (ZFSet.pair_mem_prod.mp (hpSub hxb)).2
        obtain ⟨u, hxu, huu⟩ := hιInj.1.2 x hxU
        have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
        have huDom : u ∈ dom g := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu2, hb2⟩, x, hxU, u, hu2, b, hb2, hxu, hxb, rfl⟩⟩
        refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, huDom⟩,
          x, hx, u, huDom, rfl, hxu⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hxu'⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact huu u' hxu'
      · obtain ⟨b, hub⟩ := mem_dom.mp hu
        obtain ⟨_, x, _, _, _, _, _, hxu, hxb, hEq⟩ := ZFSet.mem_sep.mp hub
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨x, mem_dom.mpr ⟨b, hxb⟩, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hxb⟩, hu⟩, x, mem_dom.mpr ⟨b, hxb⟩, u, hu,
            rfl, hxu⟩⟩
    have hgC2 : g ∈ C2 :=
      (mem_cntPartialFunsIn h2M hTwoM).mpr ⟨hgM, ZFSet.sep_subset, hgFn, hgDomCnt⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hgC2⟩, ξ, hξ, g, hgC2, rfl,
      p, hpA, hξp, fun z hz => (ZFSet.mem_sep.mp hz).2, fun x hx u hu b hb hxu hxb =>
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩, x, hx, u, hu, b, hb, hxu, hxb, rfl⟩⟩,
      fun g' hg' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, p', _, hξp', hFwd, hBwd⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hp'Eq : p' = p := (isFunction_of_isFunc heInj.1).2 ξ p' p hξp' hξp
    subst hp'Eq
    ext z; rw [ZFSet.mem_sep]
    exact ⟨fun hz => let ⟨x, hx, u, hu, b, hb, hxu, hxb, hE⟩ := hFwd z hz
        ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩, x, hx, u, hu, b, hb, hxu, hxb, hE⟩,
      fun ⟨_, x, hx, u, hu, b, hb, hxu, hxb, hE⟩ => hE ▸ hBwd x hx u hu b hb hxu hxb⟩
  refine ⟨F, hFM, hFFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ hne => ?_⟩
  have hPair1 := pair_apply_mem (isFunction_of_isFunc hFFunc)
    (by rw [dom_eq_of_isFunc hFFunc]; exact hξ₁)
  have hPair2 := pair_apply_mem (isFunction_of_isFunc hFFunc)
    (by rw [dom_eq_of_isFunc hFFunc]; exact hξ₂)
  obtain ⟨_, _, _, _, _, hE1, p₁, hp₁A, hξ₁p₁, _, hBwd1⟩ := ZFSet.mem_sep.mp hPair1
  obtain ⟨rfl, hGEq1⟩ := ZFSet.pair_inj.mp hE1
  obtain ⟨_, _, _, _, _, hE2, p₂, hp₂A, hξ₂p₂, _, hBwd2⟩ := ZFSet.mem_sep.mp hPair2
  obtain ⟨rfl, hGEq2⟩ := ZFSet.pair_inj.mp hE2
  have hpNe : p₁ ≠ p₂ := fun hEq => hne (heInj.2 ξ₁ hξ₁ ξ₂ hξ₂ p₁ hp₁A hξ₁p₁ (hEq ▸ hξ₂p₂))
  have hNotAgree : ¬ ∀ x b₁ b₂, ZFSet.pair x b₁ ∈ p₁ → ZFSet.pair x b₂ ∈ p₂ → b₁ = b₂ :=
    fun hAg => hAAnti.2 p₁ hp₁A p₂ hp₂A hpNe
      (addOmega1Poset_union_compat hκM (hAAnti.1 hp₁A) (hAAnti.1 hp₂A) hAg)
  push Not at hNotAgree
  obtain ⟨x, b₁, b₂, h1, h2, hbNe⟩ := hNotAgree
  have hp₁Eq : p₁ = apply e ξ₁ := (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξ₁p₁).symm
  have hxU : x ∈ U := hDomSubU ξ₁ hξ₁ (hp₁Eq ▸ mem_dom.mpr ⟨b₁, h1⟩)
  have hb₁2 := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P hκM).mp (hAAnti.1 hp₁A)).2.1 h1)).2
  have hb₂2 := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P hκM).mp (hAAnti.1 hp₂A)).2.1 h2)).2
  obtain ⟨u, hxu, _⟩ := hιInj.1.2 x hxU
  have hu2 := (ZFSet.pair_mem_prod.mp (hιInj.1.1 hxu)).2
  exact ⟨u, hu2, b₁, hb₁2, b₂, hb₂2, hGEq1 ▸ hBwd1 x hxU u hu2 b₁ hb₁2 hxu h1,
    hGEq2 ▸ hBwd2 x hxU u hu2 b₂ hb₂2 hxu h2, hbNe⟩

/-- Under `CH`, every antichain `A ∈ M` of `Add(ω₁, κ)` has size `≤ ℵ₁^M`. -/
theorem addOmega1Poset_aleph2_cc_of_ch (hCH : CHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasAleph2CC M (addOmega1Poset M κ hκM) := by
  intro A hAM hAAnti
  by_contra hNotInj
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hTwoM : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hAM h1M hNotInj
  obtain ⟨F, hFM, hFFunc, hFDisj⟩ := addOmega1_cc_reindex_to_aleph2 hκM hAM hAAnti heM heInj
  obtain ⟨γ, hγFuns, hγMono, hγDom, hγRefl⟩ := addOmega1_cc_closing_chain hCH hFM hFFunc
  obtain ⟨hγM, hγFunc⟩ := (TransitiveModel.mem_funsIn h1M h2M).mp hγFuns
  -- `γStar = sUnion (ran γ) ∈ ω₂`.
  have hRanγInj1 : HasInjectionIn M (ran γ) (aleph1In M) :=
    hasInjectionIn_of_hasSurjectionIn (ran_mem hγM) h1M
      ⟨γ, hγM, ⟨fun z hz => by
        obtain ⟨α, hα, d, _, rfl⟩ := ZFSet.mem_prod.mp (hγFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, hγFunc.2⟩,
        fun d hd => let ⟨α, hαd⟩ := mem_ran.mp hd
          ⟨α, (ZFSet.pair_mem_prod.mp (hγFunc.1 hαd)).1, hαd⟩⟩
  have hRanγSub : ran γ ⊆ aleph2In M := fun d hd =>
    let ⟨_, hαd⟩ := mem_ran.mp hd; (ZFSet.pair_mem_prod.mp (hγFunc.1 hαd)).2
  let γStar := ZFSet.sUnion (ran γ)
  have hγStarM : γStar ∈ M := TransitiveModel.sUnion_mem (ran_mem hγM)
  have hγStarOrd : ZFSet.IsOrdinal γStar := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr
        ⟨d, hd, (isOrdinal_aleph2In.mem (hRanγSub hd)).isTransitive _ hxd hy⟩
    · obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem (hRanγSub hd)).mem hxd
  have hγStar2 : γStar ∈ aleph2In M := by
    obtain ⟨δ, hδ2, hδBound⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hγM) hRanγSub hRanγInj1
    have hSubδ : γStar ⊆ δ := fun x hx => by
      obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem hδ2).isTransitive _ (hδBound hd) hxd
    rcases ZFSet.IsOrdinal.mem_trichotomous hγStarOrd (isOrdinal_aleph2In.mem hδ2) with
      hlt | rfl | hgt
    · exact isOrdinal_aleph2In.isTransitive _ hδ2 hlt
    · exact hδ2
    · exact (ZFSet.mem_irrefl _ (hSubδ hgt)).elim
  have hγSubStar : ∀ α ∈ aleph1In M, apply γ α ⊆ γStar := fun α hα x hx =>
    ZFSet.mem_sUnion.mpr ⟨apply γ α, mem_ran.mpr ⟨α, pair_apply_mem (isFunction_of_isFunc hγFunc)
      (by rw [dom_eq_of_isFunc hγFunc]; exact hα)⟩, hx⟩
  -- `dom (apply F γStar) ∩ γStar` is countable, so bounded below `apply γ α₀` for some `α₀ ∈ ω₁`.
  have hFS := (mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hγStar2)
  let D := dom (apply F γStar) ∩ γStar
  have hDM : D ∈ M := TransitiveModel.inter_mem (dom_mem hFS.1) hγStarM
  have hDCnt : IsCountableIn M D :=
    isCountableIn_of_subset hDM (dom_mem hFS.1) (fun x hx => (ZFSet.mem_inter.mp hx).1) hFS.2.2.2
  -- For each `u ∈ D`, pick the least `α ∈ ω₁` with `u ∈ apply γ α`; the image is countable in `ω₁`.
  let hits := ZFSet.sep (fun α => ∃ u ∈ D, (∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d) ∧
    ∀ β ∈ α, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d') (aleph1In M)
  have hHitsM : hits ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ρ 1, (∃ d ∈ ran (ρ 2), ZFSet.pair (ρ 0) d ∈ ρ 2 ∧ u ∈ d) ∧
          ∀ β ∈ ρ 0, ∀ d' ∈ ran (ρ 2), ZFSet.pair β d' ∈ ρ 2 → ¬ (u ∈ d')) :=
      PureDelta0.bex 1 ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 2 0 4).and
        (PureDelta0.mem 1 0))).and
        (PureDelta0.ball 1 (PureDelta0.ball_ran 4
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem 2 0).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [D, γ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      h1M
  have hHitsCnt : IsCountableIn M hits := by
    let g := ZFSet.sep (fun pr => ∃ u ∈ D, ∃ α ∈ hits, pr = ZFSet.pair u α ∧
      (∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d) ∧
      ∀ β ∈ α, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d') (ZFSet.prod D hits)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ u ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair u α ∧
            (∃ d ∈ ran (ρ 3), ZFSet.pair α d ∈ ρ 3 ∧ u ∈ d) ∧
            ∀ β ∈ α, ∀ d' ∈ ran (ρ 3), ZFSet.pair β d' ∈ ρ 3 → ¬ (u ∈ d')) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.mem 2 0))).and
           (PureDelta0.ball 0 (PureDelta0.ball_ran 6
             ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 3 0).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, hits, γ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hDM hHitsM)
    refine isCountableIn_of_hasSurjectionIn hHitsM hDM
      ⟨g, hgM, ⟨ZFSet.sep_subset, fun u huD => ?_⟩, fun α hα => ?_⟩ hDCnt
    · obtain ⟨d₁, hd₁Ran, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
      obtain ⟨α₁, hα₁d₁⟩ := mem_ran.mp hd₁Ran
      have hα₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hα₁d₁)).1
      let S : Set Ordinal.{u} :=
        { δ | ∃ α ∈ aleph1In M, δ = α.rank ∧ ∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d }
      have hSne : S.Nonempty := ⟨α₁.rank, α₁, hα₁1, rfl, d₁, hd₁Ran, hα₁d₁, hud₁⟩
      obtain ⟨α₀, hα₀1, hα₀r, d₀, hd₀Ran, hα₀d₀, hud₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin₀ : ∀ β ∈ α₀, ∀ d' ∈ ran γ, ZFSet.pair β d' ∈ γ → u ∉ d' :=
        fun β hβ d' hd'Ran hβd' hud' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β, isOrdinal_aleph1In.isTransitive _ hα₀1 hβ, rfl, d', hd'Ran, hβd', hud'⟩
          (hα₀r ▸ ZFSet.rank_lt_of_mem hβ)
      have hα₀H : α₀ ∈ hits := ZFSet.mem_sep.mpr ⟨hα₀1, u, huD, ⟨d₀, hd₀Ran, hα₀d₀, hud₀⟩, hMin₀⟩
      refine ⟨α₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hα₀H⟩, u, huD, α₀, hα₀H, rfl,
        ⟨d₀, hd₀Ran, hα₀d₀, hud₀⟩, hMin₀⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, hα'H, hEq, ⟨d', hd'Ran, hα'd', hud'⟩, hMin'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hα'H).1) (isOrdinal_aleph1In.mem hα₀1) with
        hlt | rfl | hgt
      · exact (hMin₀ α' hlt d' hd'Ran hα'd' hud').elim
      · rfl
      · exact (hMin' α₀ hgt d₀ hd₀Ran hα₀d₀ hud₀).elim
    · obtain ⟨_, u, huD, hHit, hMin⟩ := ZFSet.mem_sep.mp hα
      exact ⟨u, huD, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hα⟩, u, huD, α, hα, rfl, hHit, hMin⟩⟩
  obtain ⟨α₀, hα₀1, hα₀Bound⟩ :=
    exists_bound_of_isCountableIn_aleph1 hHitsM ZFSet.sep_subset hHitsCnt
  -- Every `u ∈ D` belongs to `apply γ α₀`!
  have hDSubγ : D ⊆ apply γ α₀ := by
    intro u huD
    obtain ⟨d₁, hd₁Ran, hud₁⟩ := ZFSet.mem_sUnion.mp (ZFSet.mem_inter.mp huD).2
    obtain ⟨α₁, hα₁d₁⟩ := mem_ran.mp hd₁Ran
    have hα₁1 := (ZFSet.pair_mem_prod.mp (hγFunc.1 hα₁d₁)).1
    let S : Set Ordinal.{u} :=
      { δ | ∃ α ∈ aleph1In M, δ = α.rank ∧ ∃ d ∈ ran γ, ZFSet.pair α d ∈ γ ∧ u ∈ d }
    have hSne : S.Nonempty := ⟨α₁.rank, α₁, hα₁1, rfl, d₁, hd₁Ran, hα₁d₁, hud₁⟩
    obtain ⟨β, hβ1, hβr, d, hdRan, hβd, hud⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hβHits : β ∈ hits := ZFSet.mem_sep.mpr ⟨hβ1, u, huD, ⟨d, hdRan, hβd, hud⟩,
      fun β' hβ' d' hd'Ran hβ'd' hud' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨β', isOrdinal_aleph1In.isTransitive _ hβ1 hβ', rfl, d', hd'Ran, hβ'd', hud'⟩
        (hβr ▸ ZFSet.rank_lt_of_mem hβ')⟩
    have hβα₀ := hα₀Bound β hβHits
    have hdEq : d = apply γ β := (apply_eq_of_mem (isFunction_of_isFunc hγFunc) hβd).symm
    exact (isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hα₀1)).isTransitive _
      (hγMono α₀ hα₀1 β hβα₀) (hdEq ▸ hud)
  -- Apply `hγRefl` at `α₁ = α₀ + 1` and `hγDom` at `α₂ = α₀ + 2`!
  let α₁ := insert α₀ α₀
  let α₂ := insert α₁ α₁
  have hα₁1 : α₁ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α₀ hα₀1
  have hα₂1 : α₂ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 α₁ hα₁1
  obtain ⟨ξ, hξγ₁, hRefl⟩ := hγRefl α₁ hα₁1 α₀ (ZFSet.mem_insert _ _) γStar hγStar2
  have hξ2 : ξ ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ (apply_mem_codomain hγFunc hα₁1) hξγ₁
  have hξLtStar : ξ ∈ γStar := hγSubStar α₂ hα₂1
    ((isOrdinal_aleph2In.mem (apply_mem_codomain hγFunc hα₂1)).isTransitive _
      (hγMono α₂ hα₂1 α₁ (ZFSet.mem_insert _ _)) hξγ₁)
  have hξNe : ξ ≠ γStar := fun hEq => ZFSet.mem_irrefl γStar (hEq ▸ hξLtStar)
  obtain ⟨u, hu2, b₁, hb₁2, b₂, hb₂2, huF₁, huF₂, hbNe⟩ := hFDisj ξ hξ2 γStar hγStar2 hξNe
  have huγ₂ : u ∈ apply γ α₂ := hγDom α₂ hα₂1 α₁ (ZFSet.mem_insert _ _) ξ hξγ₁
    (ZFSet.pair u b₁) huF₁ u hu2 b₁ hb₁2 rfl
  have huStar : u ∈ γStar := hγSubStar α₂ hα₂1 huγ₂
  have huD : u ∈ D := ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨b₂, huF₂⟩, huStar⟩
  have huF₁' : ZFSet.pair u b₂ ∈ apply F ξ :=
    hRefl (ZFSet.pair u b₂) huF₂ ⟨u, hDSubγ huD, b₂, hb₂2, rfl⟩
  have hFξFn := ((mem_cntPartialFunsIn h2M hTwoM).mp (apply_mem_codomain hFFunc hξ2)).2.2.1
  exact hbNe (hFξFn.2 u b₁ b₂ huF₁ huF₁')

end AddOmega1Aleph2CC

end

end TopologyByExample.Forcing
