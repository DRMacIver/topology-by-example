/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.Model
public import TopologyByExample.Forcing.SmallSplitting.CohenReal
import TopologyByExample.Forcing.Layer023
import TopologyByExample.Forcing.SmallSplitting.CohenSplitting
import TopologyByExample.Forcing.SmallSplitting.CohenTree
import TopologyByExample.Forcing.SmallSplitting.DiagonalConsequences
import TopologyByExample.Forcing.Precaliber.MartinAxiom
import all TopologyByExample.Forcing.Examples.LargeMAModel
import all TopologyByExample.Forcing.SplittingCompacta.LargeCohen

/-!
# The power of ℵ₂ in Model 10

The ccc iteration has size at most λ = ℵ_{ω+1} and adds λ reals. In the ground model
λ = 2 ^ ℵ_ω by GCH, so there are at most λ countable antichains and at most λ sequences
of these of length ω₂. This bounds the power of ℵ₂ in the extension by the continuum.
In particular the splitting family of size ℵ₂ gives a Cantor cube of size at most the
continuum which is not sequentially compact.

The same bound holds after adding one Cohen real. The antichains for a name for
a subset of ω₂ can be coded by one ground-model subset of ω₂ × ω. The strong
splitting family survives, and we now have a Souslin tree as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- In the model, the subsets of ω₂ inject into the reals. -/
@[expose] def PowerAleph2LeContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (powersetIn M (aleph2In M)) (powersetIn M ZFSet.omega)

/-- The sentence saying that the subsets of ω₂ inject into the reals. -/
@[expose] def powerAleph2LeContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (.and (isCardSuccF 1 0)
          (.ex (.and (isPowersetF 1 0) (hasInjectionF 0 3))))))))))

theorem isSentence_powerAleph2LeContinuumSentence :
    powerAleph2LeContinuumSentence.IsSentence := rfl

theorem satisfies_powerAleph2LeContinuumSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M powerAleph2LeContinuumSentence ↔ PowerAleph2LeContinuumIn M := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hr := powersetIn_mem hw
  have hp := powersetIn_mem h2
  unfold Satisfies powerAleph2LeContinuumSentence PowerAleph2LeContinuumIn
  constructor
  · rintro ⟨w, hw', hω, R, hR, hR', a, ha, ha', b, hb, hb', P, hP, hP', hi⟩
    obtain rfl : w = ZFSet.omega := (realize_isOmega_iff ht hw').mp hω
    obtain rfl : R = powersetIn M ZFSet.omega :=
      (realize_isPowersetF (by simpa using hw) hR).mp hR'
    obtain rfl : a = aleph1In M := (realize_isCardSuccF_omega rfl ha).mp ha'
    obtain rfl : b = aleph2In M := (realize_isCardSuccF_aleph1 rfl hb).mp hb'
    obtain rfl : P = powersetIn M (aleph2In M) :=
      (realize_isPowersetF (by simpa using h2) hP).mp hP'
    exact (realize_hasInjectionF ht hp (by simpa using hr)).mp hi
  · intro hi
    exact ⟨_, hw, (realize_isOmega_iff ht hw).mpr rfl, _, hr,
      (realize_isPowersetF (by simpa using hw) hr).mpr rfl, _, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, _, h2,
      (realize_isCardSuccF_aleph1 rfl h2).mpr rfl, _, hp,
      (realize_isPowersetF (by simpa using h2) hp).mpr rfl,
      (realize_hasInjectionF ht hp (by simpa using hr)).mpr hi⟩

/-- Agreement with cardinal exponentiation in the universe of all sets. -/
theorem powerAleph2LeContinuumIn_univ_iff :
    PowerAleph2LeContinuumIn (Set.univ : Set ZFSet.{0}) ↔ (2 : Cardinal.{0}) ^ ℵ_ 2 ≤ 𝔠 := by
  rw [PowerAleph2LeContinuumIn, hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
    ZFSet.card_powerset, card_aleph2In_univ, card_powerset_omega]

private theorem power_bound (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (P : ForcingPoset M.carrier) (hcc : HasCCC M.carrier P)
    (hP : HasInjectionIn M.carrier P.P (lmaLambda M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hc : HasInjectionIn (M.extend P hG).carrier (lmaLambda M.carrier)
      (powersetIn (M.extend P hG).carrier ZFSet.omega)) :
    PowerAleph2LeContinuumIn (M.extend P hG).carrier := by
  have hsub := subset_genericExtension P hG.one_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have hl := lmaLambda_mem (M := M.carrier)
  have hA := antichainsIn_mem P
  have hanti := hasInjectionIn_antichains_of_countable_power hl isCardinalIn_lmaLambda
    omega_subset_lmaLambda (lma_hasInjectionIn_funsIn_omega_of_gch hGCH) P hcc hP
  have hF := funsIn_mem h2 hA
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans hF (funsIn_mem h2 hl) hl
    (hasInjectionIn_funsIn_of_codomain h2 hA hl hanti)
    (SplittingCompacta.hasInjectionIn_funsIn_cardSuccIn hGCH alephOmegaIn_mem
      isCardinalIn_alephOmegaIn (alephNatIn_subset_alephOmegaIn 0) h2
      (hasInjectionIn_of_subset h2 (alephNatIn_subset_alephOmegaIn 2)))
  unfold PowerAleph2LeContinuumIn
  rw [ccc_aleph2In_eq M P hcc hG]
  exact hasInjectionIn_trans (powersetIn_mem (hsub h2)) (hsub hF) (powersetIn_mem omega_mem)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h2)
    (hasInjectionIn_trans (hsub hF) (hsub hl) (powersetIn_mem omega_mem) ⟨f, hsub hf, hfi⟩ hc)

private theorem model10_manySplit_power :
    ∃ N : CTM.{u}, MartinAxiomAleph1In N.carrier ∧ ManySplitIn N.carrier ∧
      PowerAleph2LeContinuumIn N.carrier ∧ ContinuumGeAlephOmegaIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hB, hF, hH⟩ := lma_exists_bookkeeping_of_gch (M := M.carrier) hGCH
  let P := lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hcc : HasCCC M.carrier P := lmaIter_hasCCC M hB hF _ _
  have hMA := lmaIter_satisfies_MA_aleph1 M hB hF hH hG
  have hs := LargeMASplitting.manySplitIn M hB hF hH hG
  have hr := lmaIter_adds_lambda_reals M hB hF hH hG
  have hc : ContinuumGeAlephOmegaIn (M.extend P hG).carrier := by
    unfold ContinuumGeAlephOmegaIn
    rw [ccc_alephOmegaIn_eq M P hcc hG]
    have hsub := subset_genericExtension P hG.one_mem
    exact hasInjectionIn_trans (hsub alephOmegaIn_mem) (hsub lmaLambda_mem)
      (powersetIn_mem omega_mem) (hasInjectionIn_of_subset (hsub alephOmegaIn_mem)
        (fun _ hx ↦ isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda hx)) hr
  exact ⟨_, hMA, hs, power_bound M hGCH P hcc lma_hasInjectionIn_fsDomain hG hr, hc⟩

/-- Model 10 with all of MA at ℵ₁, a splitting family of size at most ℵ₂, and
as few subsets of ω₂ as reals, in the same extension. -/
theorem exists_ctm_model10_splitting_power :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      MartinAxiomAleph1In N.carrier ∧ SplittingNumberLeAleph2In N.carrier ∧
      PowerAleph2LeContinuumIn N.carrier ∧ ContinuumGeAlephOmegaIn N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ SplittingNumberSmallIn N.carrier := by
  obtain ⟨N, hMA, hS, hp, hc⟩ := model10_manySplit_power.{u}
  have hs := hS.splittingNumberLeAleph2In
  exact ⟨N, UniverseProfile.holds_martinAxiom hMA, hMA, hs, hp, hc,
    continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hc,
    hs.splittingNumberSmallIn (continuumGeAlephOmegaIn_implies_continuumGtAleph2In hc)⟩

open CohenReal CccPrecaliber

/-- One Cohen real preserves the bound on the number of subsets of ω₂. -/
theorem PowerAleph2LeContinuumIn.cohen (M : CTM.{u}) (h : PowerAleph2LeContinuumIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (realPoset M.carrier) G) :
    PowerAleph2LeContinuumIn (M.extend _ hG).carrier := by
  let P := realPoset M.carrier
  have h2 := aleph2In_mem (M := M.carrier)
  have hw : ZFSet.omega ∈ M.carrier := omega_mem
  have hp := powersetIn_mem h2
  have ha := antichainsIn_mem P
  have hs := subset_genericExtension P hG.one_mem
  have hsub : antichainsIn M.carrier P ⊆ powersetIn M.carrier (aleph2In M.carrier) := by
    intro a ha
    obtain ⟨ham, hanti⟩ := (mem_antichainsIn P).mp ha
    exact (mem_powersetIn h2).mpr ⟨ham, fun _ hx ↦ omega_subset_alephNatIn 2 (hanti.1 hx)⟩
  have hnames := hasInjectionIn_trans (funsIn_mem h2 ha) (funsIn_mem h2 hp) hp
    (hasInjectionIn_funsIn_of_codomain h2 ha hp (hasInjectionIn_of_subset ha hsub))
    (hasInjectionIn_trans (funsIn_mem h2 hp) (powersetIn_mem (prod_mem h2 h2)) hp
      (hasInjectionIn_funsIn_powersetIn h2 h2)
      (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem h2 h2) h2
        (hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2))))
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans (funsIn_mem h2 ha) hp (powersetIn_mem hw) hnames h
  unfold PowerAleph2LeContinuumIn
  rw [ccc_aleph2In_eq M P realPoset_hasCCC hG]
  refine hasInjectionIn_trans (powersetIn_mem (hs h2)) (hs (funsIn_mem h2 ha))
    (powersetIn_mem omega_mem) (ccc_powersetIn_injects_funsIn_antichains M P hG h2)
    (hasInjectionIn_trans (hs (funsIn_mem h2 ha)) (hs (powersetIn_mem hw))
      (powersetIn_mem omega_mem) ⟨f, hs hf, hfi⟩ (hasInjectionIn_of_subset (hs (powersetIn_mem hw))
        fun x hx ↦ ?_))
  obtain ⟨hxM, hxs⟩ := (mem_powersetIn hw).mp hx
  exact (mem_powersetIn omega_mem).mpr ⟨hs hxM, hxs⟩

/-- A Souslin tree, large tower number and small splitting cube in a single model. -/
theorem exists_ctm_largeTowerNumber_splitting_power :
    ∃ N : CTM.{u}, (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier := by
  obtain ⟨M, hMA, hS, hp, -⟩ := model10_manySplit_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (realPoset M.carrier) (realPoset M.carrier).one_mem_P
  have hd := (diagonalIn_of_not_existsCccComplexIn
    (martinAxiomAleph1In_iff_not_existsCccComplexIn.mp hMA)).extend M hG
  have ht := CohenTree.existsBinarySouslinTreeIn_extend M hG
  exact ⟨_, UniverseProfile.holds_largeTowerNumber hd.not_towerNumberEqAleph1In
    hd.not_meagreCoveringEqAleph1In
    (fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h ht) false (by simp [ht]),
    (hS.extend M hG).splittingNumberLeAleph2In, hp.cohen M hG⟩

end TopologyByExample.Forcing
