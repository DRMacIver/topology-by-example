/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Combinatorics.SouslinTree.Levels
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# The generic tree is a Souslin tree

Under GCH, for a regular uncountable cardinal `κ`, the union of the trees in a generic filter is a
normal binary `κ⁺`-Souslin tree.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-- For every `β` below `κ⁺` a generic filter `G` contains a condition of height above `β`. -/
private lemma higherSouslinPoset_generic_reach (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {β : ZFSet.{u}} (hβ : β ∈ cardSuccIn M.carrier κ) :
    ∃ α t, ZFSet.pair α t ∈ G ∧ IsHigherSouslinCond M.carrier κ α t ∧ β ∈ α := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M.carrier κp := isCardinalIn_cardSuccIn hκM
  have hSuccβ : zfSucc β ∈ κp :=
    zfSucc_mem_of_isCard hκpM hκpCard
      (fun z hz => hκpCard.1.isTransitive _
        (mem_cardSuccIn_of_isOrdinal hκM hκReg.1.1) (hWκ hz)) hβ
  have hβM : β ∈ M.carrier := hT hκpM hβ
  let Dβ := ZFSet.sep (fun p => ∃ α ∈ κp,
      ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
        p = ZFSet.pair α t ∧ β ∈ α) poset.P
  have hDβM : Dβ ∈ M.carrier := by
    have hD : Definable1 M.carrier (fun p => ∃ α ∈ κp,
        ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
          p = ZFSet.pair α t ∧ β ∈ α) :=
      (Delta0Pred.bex_const hT hκpM
        (Delta0Pred.bex_const hT (TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM))
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (((Delta0Pred.mem hNe 0 2).spec hβM).reindex
              (fun | 0 => 1 | n => n))))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD poset.P_mem
  have hDβDense : poset.IsDense Dβ := by
    intro r hrP
    obtain ⟨α, t, hqP, hqr, hSubβ⟩ :=
      higherSouslinPoset_height_dense hGCH hκM hκReg hWκLt (zfSucc β) hSuccβ r hrP
    obtain ⟨_, _, hpEq, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    have htIn : t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCq.2.1, hCq.2.2.1⟩
    exact ⟨ZFSet.pair α t, ZFSet.mem_sep.mpr ⟨hqP, α, hCq.1, t, htIn, rfl,
      hSubβ (mem_zfSucc_self β)⟩, hqr⟩
  obtain ⟨p, hpG, hpDβ⟩ := hG.meets_dense Dβ hDβM hDβDense
  obtain ⟨hpP, α, _, t, _, rfl, hβα⟩ := ZFSet.mem_sep.mp hpDβ
  obtain ⟨_, _, hpEq, hC⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hpP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
  exact ⟨α, t, hpG, hC, hβα⟩

/-- Let `M` be a countable transitive model of GCH, `κ ∈ M` a regular uncountable cardinal and `G` a
generic filter for `higherSouslinPoset M κ`. Then the generic tree `genericHigherTree M κ G` is a
normal binary `κ⁺`-Souslin tree in `M[G]`. -/
theorem higherSouslinPoset_generic_isSouslin (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G) :
    IsHigherBinarySouslinTreeIn
      (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier
      κ (genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G) := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M.carrier κp := isCardinalIn_cardSuccIn hκM
  have hSuccEq : cardSuccIn MG κ = κp :=
    higherSouslinPoset_preserves_cardSuccIn M hGCH hκM hκReg hWκLt hG hκM hκReg.1.1
  let Tgen := genericHigherTree hκM hκReg.1 hWκ G
  have hTgenMG : Tgen ∈ MG := genericHigherTree_mem M hκM hκReg.1 hWκ hG
  have hMemT := fun {u} => mem_genericHigherTree_iff hκM hκReg.1 hWκ hG.toIsFilter (u := u)
  have hReach : ∀ β ∈ κp, ∃ α t, ZFSet.pair α t ∈ G ∧ IsHigherSouslinCond M.carrier κ α t ∧
      β ∈ α := fun _ hβ => higherSouslinPoset_generic_reach M hGCH hκM hκReg hWκLt hG hβ
  -- Clauses 1–5 are immediate from `hReach` and `hG.compat`!
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro u hu
    rw [hSuccEq]
    obtain ⟨_, β, hβ, huF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (ZFSet.sep_subset hu)
    exact ⟨β, hβ, huF⟩
  · have h0In : (∅ : ZFSet.{u}) ∈ Tgen :=
      hMemT.mpr ⟨∅, {∅}, hG.one_mem, ZFSet.mem_singleton.mpr rfl⟩
    exact fun h0 => ZFSet.notMem_empty ∅ (h0 ▸ h0In)
  · intro s hs α hα
    obtain ⟨αp, tp, hpG, hst⟩ := hMemT.mp hs
    obtain ⟨_, _, hpEq, hCp⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hG.subset hpG)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    obtain ⟨_, β, _, hsF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCp.2.2.1 hst)
    have hResEq : ZFSet.sep (fun p => ∃ x ∈ α, ∃ y ∈ zfNat.{u} 2, p = ZFSet.pair x y) s =
        restrict s α := by
      ext p; rw [ZFSet.mem_sep, mem_restrict]
      refine and_congr_right fun hps => exists_congr fun x => and_congr_right fun _ => ?_
      exact ⟨fun ⟨y, _, hy⟩ => ⟨y, hy⟩, fun ⟨y, hy⟩ =>
        ⟨y, (ZFSet.pair_mem_prod.mp (hsF.1 (hy ▸ hps))).2, hy⟩⟩
    rw [hResEq]
    exact hMemT.mpr ⟨αp, tp, hpG, hCp.2.2.2.2.2.2.1 s hst α hα⟩
  · intro s hs b hb
    obtain ⟨_, α, hακp, hsF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (ZFSet.sep_subset hs)
    obtain ⟨α1, t1, hp1G, hs1⟩ := hMemT.mp hs
    obtain ⟨α2, t2, hp2G, _, hαα2⟩ := hReach α hακp
    obtain ⟨q, hqG, hqp1, hqp2⟩ := hG.directed hp1G hp2G
    obtain ⟨αq, tq, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hG.subset hqG)
    rw [le_higherSouslinPoset_iff] at hqp1 hqp2
    have hsq : s ∈ tq := hqp1.2.2.2.1 hs1
    have hαq : dom s ∈ αq := by rw [dom_eq_of_isFunc hsF]; exact hqp2.2.2.1 hαα2
    obtain ⟨h0, h1⟩ := hCq.2.2.2.2.2.2.2.1 s hsq hαq
    rcases mem_zfSucc.mp hb with rfl | hb1
    · exact hMemT.mpr ⟨αq, tq, hqG, h1⟩
    · rcases mem_zfSucc.mp hb1 with rfl | hb0
      · exact hMemT.mpr ⟨αq, tq, hqG, h0⟩
      · exact (ZFSet.notMem_empty b hb0).elim
  · intro s hs β hβκp hdomSub
    rw [hSuccEq] at hβκp
    obtain ⟨α1, t1, hp1G, hs1⟩ := hMemT.mp hs
    obtain ⟨α2, t2, hp2G, _, hβα2⟩ := hReach β hβκp
    obtain ⟨q, hqG, hqp1, hqp2⟩ := hG.directed hp1G hp2G
    obtain ⟨αq, tq, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hG.subset hqG)
    rw [le_higherSouslinPoset_iff] at hqp1 hqp2
    have hsq : s ∈ tq := hqp1.2.2.2.1 hs1
    obtain ⟨v, hvtq, hdv, hsv⟩ := hCq.2.2.2.2.2.2.2.2.1 s hsq
    have hβαq : β ∈ αq := hqp2.2.2.1 hβα2
    have hResMem : restrict v β ∈ tq := hCq.2.2.2.2.2.2.1 v hvtq β (hdv.symm ▸ hβαq)
    obtain ⟨_, γ, _, hvF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCq.2.2.1 hvtq)
    rw [(dom_eq_of_isFunc hvF).symm.trans hdv] at hvF
    have hResF : ZFSet.IsFunc β (zfNat.{u} 2) (restrict v β) :=
      isFunc_restrict_of_subset hvF ((hκpCard.1.mem hCq.1).isTransitive _ hβαq)
    obtain ⟨_, δs, _, hsF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCq.2.2.1 hsq)
    have hSubRes : s ⊆ restrict v β := fun z hz => by
      obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      exact pair_mem_restrict.mpr ⟨hsv hz, hdomSub (dom_eq_of_isFunc hsF ▸ hx)⟩
    exact ⟨restrict v β, hMemT.mpr ⟨αq, tq, hqG, hResMem⟩, dom_eq_of_isFunc hResF, hSubRes⟩
  · intro A hAMG hASub hAAnti
    obtain ⟨A', hA'MG, hAA', hA'Sub, hA'Anti, hA'Max⟩ :=
      exists_maxAntichain_extending hTgenMG hAMG hASub hAAnti
    obtain ⟨τ, hτM, hτName, hvalτ⟩ := hA'MG
    obtain ⟨p₀, hp₀G, hp₀Spec⟩ :=
      exists_p0_forces_max_antichain M hκM hκReg.1 hWκ hG hτM hτName (hvalτ ▸ ⟨hA'Sub, fun u hu ↦
        let ⟨a, ha, h⟩ := hA'Max u hu; ⟨a, ha, h.symm⟩⟩)
    have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
    have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
    have hBinM := binSeqsLtIn_mem hκpM
    have hPowBinM := TransitiveModel.powersetIn_mem hBinM
    have hFM : Definable2 M.carrier (fun q a => ForcesMem poset q (check poset.one a) τ) := by
      have hC := definable2_check (M := M.carrier) poset.one_mem
      have hF := definable3_forcesMem poset
      have hFτ : Definable2 M.carrier (fun q c => ForcesMem poset q c τ) :=
        ((hF.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hEx : Definable2 M.carrier (fun q a =>
          ∃ c ∈ M.carrier, c = check poset.one a ∧ ForcesMem poset q c τ) :=
        (DefinablePred.ex ((hC.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
          (hFτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine hEx.of_iff fun ρ hρ =>
        ⟨fun ⟨_, _, h1, hF⟩ => by dsimp only at h1 hF ⊢; rw [← h1]; exact hF,
         fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩
    let Dseal := ZFSet.sep (fun q =>
        (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
        (poset.Le q p₀ ∧ ∃ α ∈ κp,
          ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
            q = ZFSet.pair α t ∧
            ∀ b ∈ t, dom b = α → ∃ a ∈ t, a ⊆ b ∧ ForcesMem poset q (check poset.one a) τ))
      poset.P
    have hDsealM : Dseal ∈ M.carrier := by
      have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
        (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hp₀M).reindex
          (fun | 0 => 0 | n => n)).toDefinable.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
      have hD1 : Definable1 M.carrier (fun q =>
          (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
          (poset.Le q p₀ ∧ ∃ α ∈ κp,
            ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
              q = ZFSet.pair α t ∧
              ∀ b ∈ t, dom b = α → ∃ a ∈ t, a ⊆ b ∧ ForcesMem poset q (check poset.one a) τ)) :=
        ((DefinablePred.ball_const hT poset.P_mem
          ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.imp
            (hLeP0.reindex (fun | 0 => 0 | n => n)).not)).or
          (hLeP0.and
            (DefinablePred.bex_const hT hκpM (DefinablePred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
                (DefinablePred.ball hT 0
                  ((Delta0Pred.isDom hT hNe 0 2).toDefinable.imp
                    (DefinablePred.bex hT 1
                      ((Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).toDefinable.and
                        (hFM.reindex (fun | 0 => 4 | 1 => 0 | n => n))))))))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le,
            ZFSet.subset_def, eq_comm]
      exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
    have hDsealDense : poset.IsDense Dseal :=
      higherSouslinPoset_dseal_dense M hGCH hκM hκReg hWκLt hτM hτName hp₀P hp₀Spec hFM
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense Dseal hDsealM hDsealDense
    obtain ⟨hqP, hqCase⟩ := ZFSet.mem_sep.mp hqD
    have hqSpec : ∃ α t, q = ZFSet.pair α t ∧ IsHigherSouslinCond M.carrier κ α t ∧
        ∀ b ∈ t, dom b = α → ∃ a ∈ t, a ⊆ b ∧ ForcesMem poset q (check poset.one a) τ := by
      rcases hqCase with hIncomp | ⟨_, α, _, t, _, hqEq, hSeal⟩
      · obtain ⟨r, hrP, hrq, hrp₀⟩ := hG.compat hqG hp₀G
        exact (hIncomp r hrP hrq hrp₀).elim
      · obtain ⟨_, _, hpEq, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hqEq ▸ hqP)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        exact ⟨α, t, hqEq, hCq, hSeal⟩
    obtain ⟨αq, tq, hqEq, hCq, hSeal⟩ := hqSpec
    -- Prove `A' ⊆ tq`!
    have hA'SubTq : A' ⊆ tq := by
      intro c hcA'
      have hcGen : c ∈ Tgen := hA'Sub hcA'
      obtain ⟨_, β, hβκp, hcFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (ZFSet.sep_subset hcGen)
      have hdc : dom c = β := dom_eq_of_isFunc hcFunc
      obtain ⟨α1, t1, hp1G, hct1⟩ := hMemT.mp hcGen
      obtain ⟨r, hrG, hrq, hrp1⟩ := hG.directed hqG hp1G
      obtain ⟨αr, tr, rfl, hCr⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hG.subset hrG)
      rw [hqEq, le_higherSouslinPoset_iff] at hrq
      rw [le_higherSouslinPoset_iff] at hrp1
      have hcr : c ∈ tr := hrp1.2.2.2.1 hct1
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκpCard.1.mem hβκp) (hκpCard.1.mem hCq.1) with
        hlt | rfl | hgt
      · exact (hrq.2.2.2.2 c hcr).mpr (by rw [hdc]; exact (hκpCard.1.mem hCq.1).isTransitive _ hlt)
      · exact (hrq.2.2.2.2 c hcr).mpr (by rw [hdc])
      · let b := restrict c αq
        have hbr : b ∈ tr := hCr.2.2.2.2.2.2.1 c hcr αq (hdc.symm ▸ hgt)
        have hbFunc : ZFSet.IsFunc αq (zfNat.{u} 2) b :=
          isFunc_restrict_of_subset hcFunc ((hκpCard.1.mem hβκp).isTransitive _ hgt)
        have hdb : dom b = αq := dom_eq_of_isFunc hbFunc
        have hbtq : b ∈ tq := (hrq.2.2.2.2 b hbr).mpr (by rw [hdb])
        obtain ⟨a, hatq, hab, hFa⟩ := hSeal b hbtq hdb
        have haM : a ∈ M.carrier := hT hCq.2.1 hatq
        have haA' : a ∈ A' := by
          rw [← hvalτ, ← val_check hG.one_mem (x := a)]
          exact (truth_mem hG (check_mem poset.one_mem haM) hτM
            (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFa⟩
        have hac : a ⊆ c := fun z hz => restrict_subset_self (hab hz)
        have hca : c = a := by
          by_contra hne; exact hA'Anti a haA' c hcA' (fun h => hne h.symm) hac
        exact hca ▸ hatq
    obtain ⟨f, hfM, hfInj⟩ := hCq.2.2.2.2.1
    exact hasInjectionIn_trans hAMG (hSub hCq.2.1) (hSub hκM)
      (hasInjectionIn_of_subset hAMG (fun x hx => hA'SubTq (hAA' hx))) ⟨f, hSub hfM, hfInj⟩

end HigherSouslinPoset

end TopologyByExample.Forcing
