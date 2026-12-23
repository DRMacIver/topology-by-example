/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.RandomCohen
public import TopologyByExample.Forcing.MillerModels.Models
public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyConstruction
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoherentTree.Models
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Partition
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.MillerModels.Models
import all TopologyByExample.Forcing.RandomExtension.Model
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Models with a large tower family

Suppose that `𝔱 = 𝔠 = ℵ₂` in `M`, and that `N` is an extension of `M` in which `𝔠 ≤ ℵ₂` and the
cardinals of `M` are preserved. The binary tree of height `ℵ₂` in `M` has at least `ℵ₃` branches, so
that `N` contains a tower family with more than `𝔠` chains, whatever the value of `𝔱` in `N` is.
So there is a separable, sequentially compact, compact Hausdorff space with more than `𝔠` points
in `N`. This holds together with the full profile

* after forcing with a Souslin tree over a model of a form of Martin's axiom, where all the
  invariants `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)`, `non(ℳ)` are larger than `ℵ₁`, with a Souslin tree and
  without one;
* after adding `ℵ₂` Cohen reals or `ℵ₂` random reals to such a model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerFamily

open TransitiveModel UniverseProfile

/-- The extension `N` of `M` contains no injections between sets of `M` which are not already
witnessed in `M`. -/
structure KeepsCardinals (M N : CTM.{u}) : Prop where
  subset : M.carrier ⊆ N.carrier
  injection : ∀ a ∈ M.carrier, ∀ b ∈ M.carrier,
    HasInjectionIn N.carrier a b → HasInjectionIn M.carrier a b
  aleph2 : aleph2In N.carrier = aleph2In M.carrier

/-- Extensions keeping cardinals can be iterated. -/
theorem KeepsCardinals.trans {M N K : CTM.{u}} (h : KeepsCardinals M N) (h' : KeepsCardinals N K) :
    KeepsCardinals M K :=
  ⟨h.subset.trans h'.subset, fun a ha b hb hi ↦
    h.injection a ha b hb (h'.injection a (h.subset ha) b (h.subset hb) hi),
    h'.aleph2.trans h.aleph2⟩

/-- A ccc extension keeps cardinals. -/
theorem keepsCardinals_of_ccc (M : CTM.{u}) (P : ForcingPoset M.carrier) (hP : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : KeepsCardinals M (M.extend P hG) :=
  ⟨subset_genericExtension P hG.one_mem, fun _ ha _ hb ↦
    (ccc_hasInjectionIn_iff M P hP hG ha hb).mp, ccc_aleph2In_eq M P hP hG⟩

/-- The last step, by a Souslin tree or trivial, keeps cardinals. -/
theorem _root_.TopologyByExample.Forcing.TreeStep.keepsCardinals {M N : CTM.{u}}
    (h : TreeStep M N) : KeepsCardinals M N := by
  cases h with
  | refl => exact ⟨subset_rfl, fun _ _ _ _ h ↦ h, rfl⟩
  | souslinTree hS hT hG =>
    exact keepsCardinals_of_ccc M _ (b3SouslinTreePoset_hasCCC _ hS hT) hG

/-- **Large tower families in extensions.** If `𝔱 = 𝔠 ≥ ℵ₂` in `M` and `N` is an extension keeping
cardinals in which `𝔠 ≤ ℵ₂`, then `N` contains a tower family with more than `𝔠` chains. -/
theorem KeepsCardinals.largeTowerFamilyIn {M N : CTM.{u}} (h : KeepsCardinals M N)
    (ht : TowerNumberEqContinuumIn M.carrier) (hCH : ¬ CHIn M.carrier)
    (hc : HasInjectionIn N.carrier (powersetIn N.carrier ZFSet.omega) (aleph2In N.carrier)) :
    LargeTowerFamilyIn N.carrier := by
  have hκ := aleph2In_mem (M := M.carrier)
  have hP := powersetIn_mem (omega_mem (M := M.carrier))
  obtain ⟨A, hA, B, hB, hAB, hi⟩ := exists_isTowerFamilyIn ht hκ isOrdinal_aleph2In
    (fun _ h ↦ succ_mem_aleph2In h) fun γ hγ hi ↦ hCH (hasInjectionIn_trans hP
      (TransitiveModel.trans hκ hγ) aleph1In_mem hi
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hγ))
  refine ⟨A, h.subset hA, B, h.subset hB, hAB _, fun hBi ↦ ?_⟩
  -- Otherwise `M` would contain an injection of the power set of `ℵ₂` into `ℵ₂`.
  have hPκ := powersetIn_mem hκ
  have hi' := h.injection B hB _ hκ (h.aleph2 ▸ hasInjectionIn_trans (h.subset hB)
    (powersetIn_mem omega_mem) aleph2In_mem hBi hc)
  exact not_hasSurjectionIn_powersetIn hκ (hasSurjectionIn_of_hasInjectionIn hPκ hκ
    ((mem_powersetIn hκ).mpr ⟨hκ, fun _ h ↦ h⟩) (hasInjectionIn_trans hPκ hB hκ hi hi'))

private theorem towerNumberEqContinuumIn_of_martin {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : MartinAxiomSigmaCentredIn M) : TowerNumberEqContinuumIn M :=
  pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
    (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn h)

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable `Q`-set
and a large tower family. -/
theorem realised_all_large_towerFamily :
    ∃ N : CTM.{u}, (withTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, ht, hb⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  have hcov := martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH
  have hs := mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair M
    (s := false) (b := true) (d := true) (c := true) (n := true) (B := false) (P := false)
    (by constructor <;> simp [withTree, *]) (hN M.carrier subset_rfl rfl hWT) (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hc
  exact ⟨N, h, hcN, hMN.keepsCardinals.largeTowerFamilyIn
    (towerNumberEqContinuumIn_of_martin hMA) hCH hcN.2⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin tree, no uncountable `Q`-set
and a large tower family. The profile is derived as in
`UniverseProfile.realised_all_large_noTree_grouping`. -/
theorem realised_all_large_noTree_towerFamily :
    ∃ N : CTM.{u}, (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨W, S, hS, hT, hco, hMA, hCH, hc, hp⟩ :=
    CoherentTree.exists_ctm_martinAxiomFor_coherent.{u}
  have hMAs : b3MAaleph1SigmaCentred W.carrier := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ (b3SouslinTreePoset_hasCCC S hS hT))
  have hSC := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc
  have htc := towerNumberEqContinuumIn_of_martin hSC
  have ht : ¬ TowerNumberEqAleph1In W.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h htc
  obtain ⟨G, hG, -⟩ := exists_generic W (b3SouslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  have hWN : TreeStep W (W.extend _ hG) := .souslinTree hS hT hG
  have hcN := hWN.lastStep.continuumEqAleph2In hc
  have h0 := continuumEqAleph2In_implies_not_chIn hcN
  have hpN := (souslinTree_powerAleph1EqContinuumIn_iff W hS hT hG).mpr hp
  have hs := mt (souslinTree_splittingNumberEqAleph1In_iff W hS hT hG).mp
    (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht)
  have hb := mt (souslinTree_boundingNumberEqAleph1In_iff W hS hT hG).mp
    (b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs)
  have hcov := mt (souslinTree_meagreCoveringEqAleph1In_iff W hS hT hG).mp
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH)
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨_, holds_withoutTree (by constructor <;> simp [withoutTree, withTree, *])
    (CoherentTree.not_existsBinarySouslinTreeIn W hS hT hco hMA hG)
    (souslinTree_not_existsQSetIn W hS hT hG), hcN,
    hWN.keepsCardinals.largeTowerFamilyIn htc hCH hcN.2⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable
`Q`-set and a large tower family. -/
theorem realised_random_bounding_towerFamily :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M, hW, hc, hp, hMA, hCH, -, hb⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH)
  obtain ⟨G, hG, hT, hR, hpN⟩ := exists_random_souslinPair M (Or.inl hc)
    ((power_iff_of_continuum hc).mpr hp) hW
  have hbN := mt (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp hb
  have hdN := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbN
  have hBN := randomPoset_not_borelIn M _ _ hG hB
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair _
    (s := true) (b := true) (d := true) (c := false) (n := true) (B := false) (P := false)
    (by constructor <;> simp [withTree, *]) hT (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hR.continuum
  exact ⟨N, h, hcN, ((keepsCardinals_of_ccc M _ (randomPoset_hasCCC _ _) hG).trans
    hMN.keepsCardinals).largeTowerFamilyIn (towerNumberEqContinuumIn_of_martin hMA) hCH hcN.2⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin tree, no uncountable
`Q`-set and a large tower family. -/
theorem realised_random_martin_towerFamily :
    ∃ N : CTM.{u}, (withoutTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨V, hCH, hc, -, -, -, hp, -, -, htc, -, -, -, hMA⟩ :=
    exists_ctm_model4_ma_aleph1_profile.{u}
  obtain ⟨G, hG, -⟩ := exists_generic V (randomAleph2 V) (randomAleph2 V).one_mem_P
  have h := randomPoset_martinProfile V aleph2In_mem isOrdinal_aleph2In
    (omega_subset_alephNatIn 2) (fun _ h ↦ h) hMA hG
  have hcG := randomAleph2_continuum V hG hc.2
  exact ⟨_, (InvariantValues.of_randomMartin h).holds_withoutTree
    (continuumEqAleph2In_implies_not_chIn hcG) (iff_of_false Bool.false_ne_true
      (not_not_intro ((randomAleph2_power_iff V hG hc.2).mpr (hc.power_iff.mpr hp))))
    h.souslin h.qSet, hcG,
    (keepsCardinals_of_ccc V _ (randomPoset_hasCCC _ _) hG).largeTowerFamilyIn htc hCH hcG.2⟩

/-- Adding `ℵ₂` Cohen reals to a model of `2^ℵ₁ = 𝔠 = ℵ₂` keeps these equations. The proof follows
`randomAleph2_power_iff`. -/
private theorem cohenAleph2_cardinals (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenAleph2 M) G) : ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hccc : HasCCC M.carrier (cohenAleph2 M) := cohenPoset_hasCCC _
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1e : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have h2e : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M _ hccc hG
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hle : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N) := by
    rw [h2e]
    exact b3_ch_ccc_powerset_omega_bound M _ hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (hasInjectionIn_omega_aleph2 hc.2) (cohenAleph2_card_le M) hG
  have hge : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) := by
    rw [h2e]
    exact hasInjectionIn_trans (hs h2) (hs (powersetIn_mem omega_mem))
      (powersetIn_mem omega_mem) (hc.1.imp fun _ h ↦ ⟨hs h.1, h.2⟩)
      (hasInjectionIn_of_subset (hs (powersetIn_mem omega_mem)) fun x hx ↦
        (mem_powersetIn omega_mem).mpr ((mem_powersetIn omega_mem).mp hx |>.imp_left (hs ·)))
  have hA := antichainsIn_mem (cohenAleph2 M)
  have hF := funsIn_mem h1 hA
  obtain ⟨e, he, hei⟩ := hasInjectionIn_trans hF (funsIn_mem h1 h2) h2
    (hasInjectionIn_funsIn_of_codomain h1 hA h2
      (antichains_card_le _ hccc (cohenAleph2_card_le M) hc.2))
    (hasInjectionIn_aleph1_aleph2 (hc.power_iff.mpr hp))
  have hle' : HasInjectionIn N (powersetIn N (aleph1In N)) (aleph2In N) := by
    rw [h1e, h2e]
    exact hasInjectionIn_trans (powersetIn_mem (hs h1)) (hs hF) (hs h2)
      (ccc_powersetIn_injects_funsIn_antichains M _ hG h1) ⟨e, hs he, hei⟩
  exact ⟨⟨hge, hle⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
    (powersetIn_mem omega_mem) hle' hge⟩

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < 𝔡, cov(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, no uncountable
`Q`-set and a large tower family. -/
theorem realised_cohen_towerFamily :
    ∃ N : CTM.{u}, (withTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨M, ⟨W, hW, hWT, hN⟩, hc, hp, hMA, hCH, -, -⟩ := exists_ctm_sigmaCentred_souslinPair.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (cohenAleph2 M) (cohenAleph2 M).one_mem_P
  have hccc : HasCCC M.carrier (cohenAleph2 M) := cohenPoset_hasCCC _
  obtain ⟨hcG, hpG⟩ := cohenAleph2_cardinals M hc hp hG
  have h0 := continuumEqAleph2In_implies_not_chIn hcG
  have hcov := cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
    not_hasInjectionIn_aleph2In_aleph1In hG
  have hn := cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨N, hMN, h⟩ := exists_treeStep_of_pair (M.extend _ hG)
    (s := true) (b := false) (d := true) (c := true) (n := false) (B := false) (P := false)
    (by constructor <;> simp [withTree, *])
    (hN _ (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq M _ hccc hG)
      (cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hW hWT)) (by simp) (by simp)
  have hcN := hMN.lastStep.continuumEqAleph2In hcG
  exact ⟨N, h, hcN, ((keepsCardinals_of_ccc M _ hccc hG).trans
    hMN.keepsCardinals).largeTowerFamilyIn (towerNumberEqContinuumIn_of_martin hMA) hCH hcN.2⟩

end TopologyByExample.Forcing.TowerFamily

assert_standard_axioms
  TopologyByExample.LargeTowerFamily.not_separableSeqCompactCardinality
assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.largeTowerFamilyIn_univ
assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.LargeTowerFamilyIn.exists_sentence
assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.realised_all_large_towerFamily
assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.realised_all_large_noTree_towerFamily
assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.realised_random_bounding_towerFamily
assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.realised_random_martin_towerFamily
assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.realised_cohen_towerFamily
