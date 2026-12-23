/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.MixedIteration.Axiom
public import TopologyByExample.Forcing.UniformisingRows.SigmaCentredTower
import TopologyByExample.Forcing.MixedIteration.Posets
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.UniformisingRows.CohenFilling
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# Towers with `σ`-centred posets and Souslin's hypothesis without Martin's axiom

The iteration of filling posets in `TopologyByExample.Forcing.MixedIteration` needs only that
`2^ℵ₁ = ℵ₂` in the ground model and that there is a filling family of partial functions in which
initial segments recur. So the continuum hypothesis may fail in the ground model.

* `Filling.exists_extension`: a model of `2^ℵ₁ = ℵ₂` with such a family has a ccc extension with
  `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁`, `𝔠 = ℵ₂` and without Souslin trees in which `MA(ℵ₁)` fails.
* `realised_largeTowerNumber_noTree_sigmaCentredNSVTower`: there is a model of this kind with an
  increasing `ω₁`-tower whose posets `P(A, C)` are `σ`-centred for all clubs `C`.

For the second result begin with a model which has such a tower, add one Cohen real to obtain a
filling family, and iterate. The tower keeps its property in ccc extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If `2^ℵ₁ = ℵ₂` then there is a bookkeeping function whose active iterands satisfy a definable
condition `A`, and which uses every name satisfying `A` at all late stages. -/
theorem FilteredBook.exists_book_of_pow {M : Set ZFSet.{u}} [TransitiveModel M]
    (hp : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M))
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hA : Definable3 M fun α l F ↦ α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ A α l F) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
        A β (fsIterLe M book β) (apply book β)) ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α → A α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_pow1To2 (M := M) hp
  have hN : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hri := isFunction_of_isFunc hrf
  have hB : b3FBad M ∈ fsNicePreorders M := b3FBad_mem_fsNicePreorders
  let Good (α l F : ZFSet.{u}) : Prop :=
    ZFSet.pair α F ∈ raw ∧ α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ A α l F
  have hG : Definable3 M Good :=
    ((Delta0Pred.pair_mem_const trans nonempty hr 0 2).toDefinable.and hA).of_iff
      fun _ _ ↦ Iff.rfl
  have hE : DefinablePred M (fun ρ ↦ ∃ F ∈ M, Good (ρ 0) (ρ 1) F) :=
    (DefinablePred.reindex hG (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  let Choose (α l F : ZFSet.{u}) : Prop :=
    Good α l F ∨ (¬ ∃ F' ∈ M, Good α l F') ∧ F = b3FBad M
  have hC : Definable3 M Choose :=
    DefinablePred.or hG (hE.not.and (DefinablePred.eq_const (trans hN hB) 2))
  obtain ⟨book, hb, hbf, hbs⟩ := b3_exists_dynamic_fsBook hC fun α _ l _ ↦ by
    by_cases h : ∃ F' ∈ M, Good α l F'
    · obtain ⟨F, hF, hFG⟩ := h
      refine ⟨F, ⟨hFG.2.2.1, .inl hFG⟩, fun F' ⟨_, h'⟩ ↦ ?_⟩
      rcases h' with h' | ⟨h', -⟩
      · exact hri.2 _ _ _ h'.1 hFG.1
      · exact (h' ⟨F, hF, hFG⟩).elim
    · refine ⟨b3FBad M, ⟨hB, .inr ⟨h, rfl⟩⟩, fun F' ⟨hF', h'⟩ ↦ ?_⟩
      rcases h' with h' | ⟨-, h'⟩
      · exact (h ⟨F', trans hN hF', h'⟩).elim
      · exact h'
  refine ⟨book, hb, hbf, fun β hβ hg ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_⟩
  · rcases hbs β hβ with h | ⟨-, h⟩
    · exact h.2.2.2
    · let P := fsIterPoset M book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
      rw [h] at hg
      exact (b3_not_fsIsPreorder_fBad P.one_mem_P (P.le_refl ∅ P.one_mem_P) hg.1).elim
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F hF α₀ hα₀
    have hp : ZFSet.pair α F ∈ raw :=
      hrα ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
    have hFG : Good α (fsIterLe M book α) F := ⟨hp, hα, hF, h α hα hα₀α⟩
    refine ⟨α, hα, hα₀α, ?_⟩
    rcases hbs α hα with h' | ⟨h', -⟩
    · exact hri.2 _ _ _ h'.1 hp
    · exact (h' ⟨F, trans hN hF, hFG⟩).elim

/-- If `2^ℵ₁ = ℵ₂` and there is a filling family in which initial segments recur, then some ccc
extension satisfies Martin's axiom for `σ`-centred posets and has no Souslin tree, while `MA(ℵ₁)`
fails in it. -/
theorem Filling.exists_extension (M : CTM.{u})
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) {f : ZFSet.{u}} (hf : f ∈ M.carrier) (hfi : IsFunction f)
    (hfill : Fills M.carrier (aleph1In M.carrier) f) (hrec : Recurs (aleph1In M.carrier) f) :
    ∃ (P : ForcingPoset M.carrier) (_ : HasCCC M.carrier P) (G : Set ZFSet.{u})
      (hG : IsGeneric P G), MartinAxiomSigmaCentredIn (M.extend P hG).carrier ∧
        ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier ∧
        ¬ MartinAxiomAleph1In (M.extend P hG).carrier ∧ ¬ CHIn (M.extend P hG).carrier ∧
        ContinuumEqAleph2In (M.extend P hG).carrier := by
  obtain ⟨book, hb, hbf, hbs, hhit⟩ :=
    FilteredBook.exists_book_of_pow hp (Filling.definable_stageFills hf)
  have hs := Filling.fillsRel_fsIter hb hbf hfi hfill hbs
  let P := FilteredBook.final M hb hbf
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hfN : f ∈ N.carrier := subset_genericExtension P hG.one_mem hf
  have hNf : Filling.Fills N.carrier (aleph1In N.carrier) f :=
    h1 ▸ Filling.fills_of_fillsRel M P aleph1In_mem hf (hs _ (ZFSet.mem_insert _ _)) hG
  -- Martin's axiom for filling posets of size at most `ℵ₁`
  have hMA (Q : ForcingPoset N.carrier) (hQ : HasInjectionIn N.carrier Q.P (aleph1In N.carrier))
      (hQf : Filling.FillsRel N.carrier (aleph1In N.carrier) f Q.P Q.le) {𝒟 : ZFSet.{u}}
      (h𝒟 : 𝒟 ∈ N.carrier) (h𝒟i : HasInjectionIn N.carrier 𝒟 (aleph1In N.carrier))
      (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) := Filling.exists_filter hb hbf hf hfi hs hhit hG Q
        (h1 ▸ hQ) (h1 ▸ hQf) h𝒟 (h1 ▸ h𝒟i) h𝒟d
  have hsc : b3MAaleph1SigmaCentred N.carrier := fun Q hQs hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦
    hMA Q hQ (Filling.fillsRel_of_isSigmaCentredIn hNf hQs) h𝒟 h𝒟i h𝒟d
  have hST : ¬ ExistsBinarySouslinTreeIn N.carrier := by
    rintro ⟨T, hTN, hT⟩
    obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
    obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := hMA (b3SouslinTreePoset T hTN hT)
      (souslinTree_empty_and_inj hTN hT).2 (Filling.fillsRel_souslinTree N hfN hNf hTN hT)
      h𝒟 h𝒟i h𝒟d
    exact hno H hH hHT hHd hHm
  have hCH : ¬ CHIn N.carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have hc : ContinuumEqAleph2In N.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_pow1To2_of_pow1To2 M P hccc hasInjectionIn_fsDomain_aleph2 hp hG).1⟩
  exact ⟨P, hccc, G, hG, b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc, hST,
    Filling.not_martinAxiomAleph1In hfN hfi hNf (h1 ▸ hrec), hCH, hc⟩

open UniverseProfile in
/-- There is a model with `𝔱 > ℵ₁`, without Souslin trees and with `𝔠 = ℵ₂` in which `MA(ℵ₁)` fails
and which has an increasing `ω₁`-tower whose posets `P(A, C)` are all `σ`-centred. -/
theorem realised_largeTowerNumber_noTree_sigmaCentredNSVTower : ∃ N : CTM.{u},
    (largeTowerNumber true).Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ExistsSigmaCentredNSVTowerIn N.carrier := by
  obtain ⟨M, hp, hA⟩ := exists_ctm_sigmaCentredNSVTower.{u}
  let R := CohenReal.realPoset M.carrier
  have hR : HasCCC M.carrier R := CohenReal.realPoset_hasCCC
  obtain ⟨H, hH, -⟩ := exists_generic M R R.one_mem_P
  let M' := M.extend R hH
  have h1 : aleph1In M'.carrier = aleph1In M.carrier := ccc_aleph1In_eq M R hR hH
  obtain ⟨f, hf, hfi, hfill, hrec⟩ := Filling.exists_fills_extend M hH
  have hp' := (ccc_aleph2_poset_pow1To2_of_pow1To2 M R hR
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)) hp hH).2
  obtain ⟨P, hP, G, hG, hsc, hT, hMA, hCH, hc⟩ :=
    Filling.exists_extension M' hp' hf hfi (h1.symm ▸ hfill) (h1.symm ▸ hrec)
  have ht : ¬ TowerNumberEqAleph1In (M'.extend P hG).carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hsc))
  exact ⟨M'.extend P hG, holds_largeTowerNumber ht
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hsc hCH) hMA true
    (iff_of_true rfl hT), hc, (hA.extend M R hR hH).extend M' P hP hG⟩

assert_standard_axioms realised_largeTowerNumber_noTree_sigmaCentredNSVTower

end TopologyByExample.Forcing
