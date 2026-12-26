/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.RandomCohen
import all TopologyByExample.Forcing.JointProfiles.RandomCohen
import all TopologyByExample.Forcing.JointProfiles.Values
import all TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.SmallSplitting.Model
import all TopologyByExample.Forcing.SouslinExtension.Models
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.RandomExtension.Model
import all TopologyByExample.Forcing.RandomSouslin.Models
import all TopologyByExample.Forcing.RandomSouslin.Bounding.Models
public import TopologyByExample.Forcing.ColumnModels.RandomSuccessor
import all TopologyByExample.Forcing.ColumnModels.RandomSuccessor
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels

/-!
# Random readings with `𝔠 = ℵ₃`

Let `V` be the extension of a model of the generalised continuum hypothesis by a ccc poset of size
at most `ℵ₂` which forces `𝔠 = ℵ₂`. Then `ℵ₂ ^ ω = ℵ₂` and `2 ^ ℵ₂ = ℵ₃` in `V`, so after adding
`ℵ₃` random reals there are random readings below the continuum, and `𝔠 = ℵ₃ = 2 ^ ℵ₂`. There is no
uncountable `Q`-set in the extension, and the Souslin trees of `V` remain. No last step is needed.
The models `V` are obtained by Cohen reals, by Martin's axiom, by its form for σ-centred posets and
by its form for posets which keep a family of functions unbounded.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Forcing.SplittingCompacta CanjarIteration

/-- What is needed of a model of `𝔠 = ℵ₂` to obtain random readings after adding `ℵ₃` random
reals. -/
structure SuccessorBase (V : Set ZFSet.{u}) [TransitiveModel V] : Prop where
  /-- The continuum is `ℵ₂`. -/
  continuum : ContinuumEqAleph2In V
  /-- The power set of `ω₂` has size at most `ℵ₃`. -/
  power : HasInjectionIn V (powersetIn V (aleph2In V)) (aleph3In V)

/-- Small ccc extensions of models of the generalised continuum hypothesis in which `𝔠 = ℵ₂`. -/
theorem SuccessorBase.of_ccc {M : CTM.{u}} (hM : GCHIn M.carrier) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hc : ContinuumEqAleph2In (M.extend P hG).carrier) :
    SuccessorBase (M.extend P hG).carrier := by
  refine ⟨hc, ?_⟩
  have hs := subset_genericExtension P hG.one_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have hA := antichainsIn_mem P
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans (funsIn_mem h2 hA) (funsIn_mem h2 h2) aleph3In_mem
    (hasInjectionIn_funsIn_of_codomain h2 hA h2
      (hasInjectionIn_antichains_of_ccc_aleph2_gch P hccc hP hM))
    (hasInjectionIn_funsIn_aleph2_aleph2_aleph3_of_gch hM)
  have e2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier := ccc_aleph2In_eq M P hccc hG
  have e3 : aleph3In (M.extend P hG).carrier = aleph3In M.carrier :=
    ccc_alephNatIn_eq M P hccc hG 3
  rw [e2, e3]
  exact hasInjectionIn_trans (powersetIn_mem (hs h2)) (hs (funsIn_mem h2 hA)) (hs aleph3In_mem)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h2) ⟨f, hs hf, hfi⟩

/-- The poset adding `ℵ₃` random reals to `M`. -/
noncomputable abbrev randomAleph3 (M : CTM.{u}) : ForcingPoset M.carrier :=
  randomPoset M.carrier (aleph3In M.carrier) aleph3In_mem (omega_subset_alephNatIn 3)

private theorem aleph2In_subset_aleph3In (M : Set ZFSet.{u}) [TransitiveModel M] :
    aleph2In M ⊆ aleph3In M :=
  (isOrdinal_cardSuccIn aleph2In_mem).isTransitive _
    (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In)

/-- What holds after adding `ℵ₃` random reals: `𝔠 = ℵ₃ = 2 ^ ℵ₁ = cov(𝒩)`, `non(𝒩) = ℵ₁`, and there
are random readings below the continuum. -/
structure SuccessorProfile (N : Set ZFSet.{u}) [TransitiveModel N] : Prop where
  /-- The continuum is `ℵ₃`. -/
  continuum : ContinuumEqAleph3In N
  /-- The power set of `ω₂` has the size of the continuum. -/
  power : HasInjectionIn N (powersetIn N (aleph2In N)) (powersetIn N ZFSet.omega)
  /-- Fewer than `𝔠` null sets do not cover the real line. -/
  nullCovering : NullCoveringEqContinuumIn N
  /-- Some set of `ℵ₁` reals is not null. -/
  nullUniformity : NullUniformityEqAleph1In N
  /-- There are random readings. -/
  readings : ContinuumReadingsIn N

/-- The equation `2 ^ ℵ₁ = 𝔠` holds. -/
theorem SuccessorProfile.powerAleph1 {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : SuccessorProfile N) : PowerAleph1EqContinuumIn N :=
  hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem aleph2In_mem)
    (powersetIn_mem omega_mem) (hasInjectionIn_powersetIn_of_hasInjectionIn aleph1In_mem
      aleph2In_mem (hasInjectionIn_of_subset aleph1In_mem
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))) h.power

/-- The continuum hypothesis fails. -/
theorem SuccessorProfile.not_chIn {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : SuccessorProfile N) : ¬ CHIn N := fun hCH ↦
  chIn_implies_not_continuumGtAleph2In hCH h.continuum.continuumGtAleph2In

/-- Some extension by `ℵ₃` random reals has random readings below the continuum. -/
theorem SuccessorBase.exists_generic {V : CTM.{u}} (h : SuccessorBase V.carrier) :
    ∃ (G : Set ZFSet.{u}) (hG : IsGeneric (randomAleph3 V) G),
      SuccessorProfile (V.extend _ hG).carrier := by
  have h2 := aleph2In_mem (M := V.carrier)
  have h3 := aleph3In_mem (M := V.carrier)
  have h12 := isOrdinal_aleph2In.isTransitive _ (aleph1In_mem_aleph2In (M := V.carrier))
  have hω : ZFSet.omega ⊆ aleph3In V.carrier := omega_subset_alephNatIn 3
  have hs3 := aleph2In_subset_aleph3In V.carrier
  have hc3 : IsCardinalIn V.carrier (aleph3In V.carrier) := isCardinalIn_alephNatIn 3
  obtain ⟨G, hG, hge, hle, -, hr⟩ := exists_randomSuccessor V h2 isCardinalIn_aleph2In h12
    (hasInjectionIn_omega_aleph2 h.continuum.2) h.continuum.2 h.power hω
  have hccc : HasCCC V.carrier (randomAleph3 V) := randomPoset_hasCCC _ _
  have hs : V.carrier ⊆ (V.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have e2 : aleph2In (V.extend _ hG).carrier = aleph2In V.carrier := ccc_aleph2In_eq V _ hccc hG
  have e3 : aleph3In (V.extend _ hG).carrier = aleph3In V.carrier :=
    ccc_alephNatIn_eq V _ hccc hG 3
  have hP2 := powersetIn_mem (hs h2)
  have hPω := powersetIn_mem (omega_mem (M := (V.extend _ hG).carrier))
  have hlow : HasInjectionIn (V.extend _ hG).carrier
      (powersetIn (V.extend _ hG).carrier ZFSet.omega) (aleph3In V.carrier) :=
    hasInjectionIn_trans hPω hP2 (hs h3) (hasInjectionIn_powersetIn_of_hasInjectionIn omega_mem
      (hs h2) (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))) hle
  refine ⟨G, hG, ⟨?_, ?_⟩, ?_, ?_, ?_, hr⟩
  · exact e3.symm ▸ hge
  · exact e3.symm ▸ hlow
  · exact e2.symm ▸ hasInjectionIn_trans hP2 (hs h3) hPω hle hge
  · exact randomPoset_cardinal_nullCoveringEqContinuumIn V h3 hω hc3
      (hs3 (h12 omega_mem_aleph1In)) (funsIn_succ_le h2 isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) h.power omega_mem
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)))
      (hasInjectionIn_trans (powersetIn_mem omega_mem) h2 h3 h.continuum.2
        (hasInjectionIn_of_subset h2 hs3)) hG
  · exact (randomPoset_existsSierpinskiSetIn V h3 hω (h12.trans hs3)
      (hasInjectionIn_infinite_ord_prod_omega h3 hc3.1 hω) hG).nullUniformityEqAleph1In

namespace UniverseProfile

/-- Adding `ℵ₃` random reals to a base with a Souslin tree and `𝔡 > ℵ₁`. -/
private theorem exists_tree_readings {V : CTM.{u}} (h : SuccessorBase V.carrier)
    (hT : ExistsBinarySouslinTreeIn V.carrier) (hd : ¬ DominatingNumberEqAleph1In V.carrier)
    (hB : ¬ BorelIn V.carrier) {b : Bool} (hb : b ↔ ¬ BoundingNumberEqAleph1In V.carrier) :
    ∃ N : CTM.{u}, (withTree false true b true false true false false).Holds N.carrier ∧
      SuccessorProfile N.carrier := by
  obtain ⟨G, hG, hN⟩ := h.exists_generic
  have h3 := aleph3In_mem (M := V.carrier)
  have hs3 := aleph2In_subset_aleph3In V.carrier
  have h13 := (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans hs3
  have hω : ZFSet.omega ⊆ aleph3In V.carrier := omega_subset_alephNatIn 3
  have hprod := hasInjectionIn_infinite_ord_prod_omega h3 (isCardinalIn_alephNatIn 3).1 hω
  have hS := randomPoset_existsSierpinskiSetIn V h3 hω h13 hprod hG
  obtain ⟨T, hTV, hTS⟩ := hT
  have hv : InvariantValues (V.extend _ hG).carrier true b true false true false false :=
    .of_large (iff_of_true rfl (existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hS))
      (hb.trans (not_congr (randomPoset_boundingNumberEqAleph1In_iff V _ _ hG).symm))
      (iff_of_false Bool.false_ne_true (not_not_intro
        (existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hS)))
      (iff_of_true rfl (randomPoset_not_meagreUniformityEqAleph1In V h3 hω hs3 hprod hG))
      (mt (randomPoset_dominatingNumberEqAleph1In_iff V _ _ hG).mp hd)
      (randomPoset_not_borelIn V _ _ hG hB)
  have hQ := randomPoset_not_existsQSetIn V h3 hω h13 hG
  have hcell : (withTree false true b true false true false false).Cell (V.extend _ hG).carrier :=
    ⟨iff_of_false Bool.false_ne_true hN.not_chIn, iff_of_false Bool.false_ne_true
      (not_not_intro hN.powerAleph1), hv.splitting, hv.bounding, hv.dominating, hv.covering,
      hv.uniformity, hv.borel, hv.partition⟩
  exact ⟨_, hcell.holds ⟨T, subset_genericExtension _ hG.one_mem hTV,
    randomPoset_preserves_binarySouslinTree V h3 hω hG hTV hTS⟩ hQ (tower hQ) rfl rfl rfl rfl, hN⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree, `cov(𝒩) = 𝔠 = ℵ₃ = 2^ℵ₂` and
random readings below the continuum. -/
theorem realised_random_cohen_readings :
    ∃ N : CTM.{u}, (withTree false true false true false true false false).Holds N.carrier ∧
      SuccessorProfile N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨G, hG, -⟩ := exists_generic M (cohenAleph2 M) (cohenAleph2 M).one_mem_P
  have hc := cohenPoset_aleph2_continuumEqAleph2_of_ch M hM.ch hG
  have hb := cohenPoset_preserves_boundingNumberEqAleph1 M hM.ch aleph2In_mem hG
  exact exists_tree_readings (.of_ccc (hM.gch rfl) _ (cohenPoset_hasCCC aleph2In_mem)
    (cohenAleph2_card_le M) hG hc) (hM.treeBase_cohen hG).tree
    (cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG)
    (not_borelIn_of_boundingNumberEqAleph1In hb)
    (iff_of_false Bool.false_ne_true (not_not_intro hb))

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with a Souslin tree, `cov(𝒩) = 𝔠 = ℵ₃ = 2^ℵ₂` and random readings
below the continuum. -/
theorem realised_random_bounding_readings :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      SuccessorProfile N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨b, hb, hbf, hSC, hHit⟩ := b3_exists_sigmaCentred_book (M := M.carrier) hGCH
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hMA : b3MAaleph1SigmaCentred (M.extend P hG).carrier :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred M hb hbf hHit hG
  have hB := b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA
  have hCH : ¬ CHIn (M.extend P hG).carrier := fun h ↦
    hB (chIn_implies_boundingNumberEqAleph1In h)
  have hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier) := hasInjectionIn_fsDomain_aleph2
  have hc : ContinuumEqAleph2In (M.extend P hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M P hccc hP hGCH hG).1⟩
  have hT := fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
    (fun β hβ hGood Gβ hGβ ↦ (b3_fsIter_isSigmaCentred_iff M hb hbf
      (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hGood.1).mp
      (hSC β hβ hGood) Gβ hGβ) hκ hG hW hWT
  exact exists_tree_readings (.of_ccc hGCH P hccc hP hG hc)
    ⟨W, subset_genericExtension P hG.one_mem hW, hT⟩
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hB)
    (not_borelIn_of_not_meagreCoveringEqAleph1In
      (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In
        (b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA hc) hCH))
    (iff_of_true rfl hB)

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with no Souslin tree, `cov(𝒩) = 𝔠 = ℵ₃ = 2^ℵ₂` and random readings
below the continuum. -/
theorem realised_random_martin_readings :
    ∃ N : CTM.{u}, (withoutTree false true true true false true false false).Holds N.carrier ∧
      SuccessorProfile N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨b, hb, hbf, hHit⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hMA : MartinAxiomAleph1In (M.extend P hG).carrier :=
    fsIter_satisfies_MA_aleph1 M hb hbf hHit hG
  have hCH : ¬ CHIn (M.extend P hG).carrier := fun h ↦
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
      (chIn_implies_boundingNumberEqAleph1In h)
  have hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier) := hasInjectionIn_fsDomain_aleph2
  obtain ⟨H, hH, hN⟩ := (SuccessorBase.of_ccc hGCH P hccc hP hG
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M P hccc hP hGCH hG).1⟩).exists_generic
  have h := randomPoset_martinProfile _ aleph3In_mem (isCardinalIn_alephNatIn 3).1
    (omega_subset_alephNatIn 3) (aleph2In_subset_aleph3In _) hMA hH
  exact ⟨_, (InvariantValues.of_randomMartin h).holds_withoutTree hN.not_chIn
    (iff_of_false Bool.false_ne_true (not_not_intro hN.powerAleph1)) h.souslin h.qSet, hN⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with no Souslin tree, `cov(𝒩) = 𝔠 = ℵ₃ = 2^ℵ₂` and
random readings below the continuum. -/
theorem realised_random_keeping_readings :
    ∃ N : CTM.{u}, (withoutTree false true false true false true false false).Holds N.carrier ∧
      SuccessorProfile N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, hB, h0, hinc, -, S, hS, hSf, hBS⟩ := exists_family (gchIn_implies_chIn hGCH)
  obtain ⟨P, G, hG, hccc, hP, hu, hMA⟩ := exists_keepingMartinAxiom M hGCH hB hinc h0
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have e1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hBN := hsub hB
  have hinc' : Increasing (aleph1In (M.extend P hG).carrier) B := e1.symm ▸ hinc
  have hu' : Unbounded (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier) B :=
    e1.symm ▸ hu
  have hC : ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier :=
    not_meagreCoveringEqAleph1In_of_countable_forcing fun Q hQ D hD hDi hDd ↦ by
      have hQc : HasCCC (M.extend P hG).carrier Q := fun A hA hAa ↦
        isCountableIn_of_subset hA Q.P_mem hAa.1 hQ
      exact hMA Q hQc (keepsFamily_of_hasUniformFamilies hBN hinc' hu' hQc
        (hasUniformFamilies_of_countable hQ)) (hasInjectionIn_trans Q.P_mem omega_mem aleph1In_mem
          hQ (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) D hD hDi hDd
  have hCH : ¬ CHIn (M.extend P hG).carrier := fun h ↦
    hC (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
      (chIn_implies_dominatingNumberEqAleph1In h))
  obtain ⟨H, hH, hN⟩ := (SuccessorBase.of_ccc hGCH P hccc hP hG
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M P hccc hP hGCH hG).1⟩).exists_generic
  have h := randomPoset_keepingProfile _ aleph3In_mem (isCardinalIn_alephNatIn 3).1
    (omega_subset_alephNatIn 3) (aleph2In_subset_aleph3In _) hBN hinc' hu' hMA
    (boundingNumberEqAleph1In hsub e1 hu hS hSf hBS) hC hH
  exact ⟨_, (InvariantValues.of_randomKeeping h).holds_withoutTree hN.not_chIn
    (iff_of_false Bool.false_ne_true (not_not_intro hN.powerAleph1)) h.souslin h.qSet, hN⟩

end UniverseProfile

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.UniverseProfile.realised_random_cohen_readings
assert_standard_axioms TopologyByExample.Forcing.UniverseProfile.realised_random_bounding_readings
assert_standard_axioms TopologyByExample.Forcing.UniverseProfile.realised_random_martin_readings
assert_standard_axioms TopologyByExample.Forcing.UniverseProfile.realised_random_keeping_readings
