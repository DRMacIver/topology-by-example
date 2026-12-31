/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomExtension.Bounding
public import TopologyByExample.Forcing.TreeNormality.Extension
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.CanjarIteration.Model
import TopologyByExample.Forcing.CoherentNormality.Colouring
import TopologyByExample.Forcing.CoherentTree.Models
import TopologyByExample.Forcing.HechlerIteration.Model
import TopologyByExample.Forcing.MillerModels.Grouping
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Partition
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Separation and unpredictability in the models with a last Souslin tree over a ccc extension

Add Cohen or random reals to a model, or iterate ccc posets with finite supports, and then force
with a Souslin tree. The last model satisfies the separation and unpredictability principles. Each
theorem gives them together with the full profile, with `𝔠 = ℵ₂`, and with the other principles
which are known in the model. Where there is a parameter `power`, it says whether `2^ℵ₁ > 𝔠`; the
other models satisfy `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TopologyByExample.Forcing.SplittingCompacta CoherentNormality

/-- A small ccc poset which forces `𝔠 = ℵ₂` over a ground model does not change whether
`2^ℵ₁ > ℵ₂`. -/
private theorem power_of_ccc {power : Bool} {M : CTM.{u}} (hM : IsGround M.carrier power)
    {P : ForcingPoset M.carrier} (hccc : HasCCC M.carrier P)
    (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hc : ContinuumEqAleph2In (M.extend P hG).carrier) :
    power ↔ ¬ PowerAleph1EqContinuumIn (M.extend P hG).carrier := by
  cases power
  · exact iff_of_false Bool.false_ne_true (not_not_intro ((power_iff_of_continuum hc).mp
      (ccc_aleph2_poset_cardinal_bounds M P hccc hP (hM.gch rfl) hG).2.1))
  · exact iff_of_true rfl (not_powerAleph1EqContinuumIn_of_extension M P hG
      (ccc_alephNatIn_eq M P hccc hG) hc.2 (hM.large rfl))

/-- A model of the diamond principle has a code of a pair of Souslin trees. -/
private theorem pairCode_of_diamond {M : Set ZFSet.{u}} [TransitiveModel M] (hD : DiamondIn M) :
    PairCode M := by
  obtain ⟨W, hW, S, hS, T, hT, hWT, h⟩ := diamondIn_exists_souslin_pair hD
  obtain ⟨_, _, hSS, _⟩ := h M subset_rfl rfl hWT
  exact ⟨W, hW, hWT, S, hS, T, hT, (souslinTree_empty_and_inj hS hSS).2, h⟩

/-- A ground model decides whether `2^ℵ₁ ≤ ℵ₂`. -/
private theorem IsGround.injection_iff {power : Bool} {M : Set ZFSet.{u}} [TransitiveModel M]
    (hM : IsGround M power) :
    power ↔ ¬ HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M) := by
  cases power
  · exact iff_of_false Bool.false_ne_true (not_not_intro
      (hM.gch rfl _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In))
  · exact iff_of_true rfl (hM.large rfl)

namespace UniverseProfile

/-- The extension of a ground model by `ℵ₂` Cohen reals. -/
private theorem exists_cohen (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u})
      (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      let N := M.extend _ hG
      IsGround M.carrier power ∧ M.carrier ⊆ N.carrier ∧ aleph1In N.carrier = aleph1In M.carrier ∧
      PairOver M.carrier N.carrier ∧ SplittingOver M.carrier N.carrier ∧ PairCode N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ (power ↔ ¬ PowerAleph1EqContinuumIn N.carrier) ∧
      SplittingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  have hCH := hM.ch
  have hW := pairCode_of_diamond hM.diamond
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC aleph2In_mem
  have hc := cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h1 := ccc_aleph1In_eq M P hccc hG
  have hpres (W : ZFSet.{u}) (hW : W ∈ M.carrier) (hWT : IsBinarySouslinTreeIn M.carrier W) :
      IsBinarySouslinTreeIn (M.extend P hG).carrier W :=
    cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hW hWT
  exact ⟨M, G, hG, hM, hs, h1, hW.pairOver hs h1 hpres,
    cohenPoset_aleph2_splittingOver M hCH hG, hW.mono hs h1 hpres, hc,
    power_of_ccc hM hccc (hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)) hG hc,
    cohenPoset_preserves_splitting_aleph1 M hCH aleph2In_mem hG,
    cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG,
    cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
      not_hasInjectionIn_aleph2In_aleph1In hG,
    cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG⟩

/-- Add `ℵ₂` Cohen reals and then force with a Souslin tree, keeping splitting reals with
supports. The intermediate extension is recorded to transfer further properties to `N`. -/
theorem exists_cohen_treeExtension (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u})
      (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      TreeExtension (M.extend _ hG) N ∧
      (withTree power true false true true false false false).Holds N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, G, hG, hM, hsub, h1, hT, hS, -, hc, hp, hs, hb, hd, hcov, hn⟩ :=
    exists_cohen.{u} power
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨N, hN, h, hL⟩ := exists_treeExtension_of_pairOver (power := power) (s := true)
    (b := false) (d := true) (c := true) (n := false) (B := false) (P := false) (M.extend _ hG)
    (by constructor <;> simp [withTree, *]) hT hsub h1 hS (by simp) (by simp)
  exact ⟨M, G, hG, N, hM, hc, hN, h, hL⟩

/-- **The Cohen model followed by a Souslin tree.** `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`,
splitting reals with supports and the separation and unpredictability principles, with `𝔠 = ℵ₂`. -/
theorem exists_cohen_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨_, _, _, N, -, hc, hN, h, hL⟩ := exists_cohen_treeExtension.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc, hL, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **Random reals followed by a Souslin tree.** If the model `V` has a code of a pair of Souslin
trees, then after adding `ℵ₂` random reals and forcing with a Souslin tree the profile is given by
the values of `𝔟` and `𝔡`, and there are splitting reals with supports. -/
private theorem exists_of_random {power b d P : Bool} (V : CTM.{u}) (hW : PairCode V.carrier)
    (hc : HasInjectionIn V.carrier (powersetIn V.carrier ZFSet.omega) (aleph2In V.carrier))
    (hp : power ↔ ¬ HasInjectionIn V.carrier (powersetIn V.carrier (aleph1In V.carrier))
      (aleph2In V.carrier))
    (hb : b ↔ ¬ BoundingNumberEqAleph1In V.carrier)
    (hd : d ↔ ¬ DominatingNumberEqAleph1In V.carrier)
    (hB : b = true → ¬ BorelIn V.carrier)
    (hP : P = true → CHIn V.carrier) (hP' : P = false → d = true) :
    ∃ N : CTM.{u}, (withTree power true b d false true false P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic V (randomAleph2 V) (randomAleph2 V).one_mem_P
  have hS : ExistsBinarySouslinTreeIn V.carrier := let ⟨W, hW, hWT, _⟩ := hW; ⟨W, hW, hWT⟩
  have hR := randomAleph2_profile V hG hc hS
  have hsub : V.carrier ⊆ (V.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ccc_aleph1In_eq V _ (randomPoset_hasCCC _ _) hG
  have hf := Bool.false_ne_true
  have hbN := hb.trans (not_congr (randomPoset_boundingNumberEqAleph1In_iff V _ _ hG).symm)
  have hdN := hd.trans (not_congr (randomPoset_dominatingNumberEqAleph1In_iff V _ _ hG).symm)
  have hBN : ¬ BorelIn (V.extend _ hG).carrier := by
    cases b
    · exact not_borelIn_of_boundingNumberEqAleph1In (not_not.mp (mt hbN.mpr hf))
    · exact randomPoset_not_borelIn V _ _ hG (hB rfl)
  have hPN : P ↔ ClosedPartitionIn (V.extend _ hG).carrier := by
    cases P
    · exact iff_of_false hf
        (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In (hdN.mp (hP' rfl)))
    · exact iff_of_true rfl (randomAleph2_closedPartitionIn V hG (hP rfl))
  have hv : InvariantValues (V.extend _ hG).carrier true b d false true false P :=
    ⟨iff_of_true rfl hR.splitting, hbN, hdN, iff_of_false hf (not_not_intro hR.covering),
      iff_of_true rfl hR.uniformity, iff_of_false hf hBN, hPN⟩
  obtain ⟨N, hN, h, hL⟩ := exists_treeExtension_of_pairOver _ (hv.cell_withTree power hR.continuum
      (hp.trans (not_congr (randomAleph2_power_iff V hG hc).symm)))
    (hW.pairOver hsub h1 fun _ hW hWT ↦
      randomPoset_preserves_binarySouslinTree V aleph2In_mem _ hG hW hWT) hsub h1
    (randomPoset_aleph2_splittingOver V hG hR.continuum) (by simp) fun h ↦ .inl (hP' h)
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum, hL, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **The random model followed by a Souslin tree.** `𝔡 = ℵ₁ < non(ℳ)`, a partition of Cantor space
into `ℵ₁` closed sets, splitting reals with supports and the separation and unpredictability
principles, with `𝔠 = ℵ₂`. -/
theorem exists_random_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  have hd := chIn_implies_dominatingNumberEqAleph1In hM.ch
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  exact exists_of_random M (pairCode_of_diamond hM.diamond) (continuum_le_of_ch hM.ch)
    hM.injection_iff (by simp [hb]) (by simp [hd]) (by simp) (fun _ ↦ hM.ch) (by simp)

/-- **Random reals over the Cohen model, followed by a Souslin tree.** `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and
`𝔡, non(ℳ) > ℵ₁`, splitting reals with supports and the separation and unpredictability principles,
with `𝔠 = ℵ₂`. -/
theorem exists_random_cohen_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, _, hG, -, -, -, -, -, hW, hc, hp, -, hb, hd, -⟩ := exists_cohen.{u} power
  exact exists_of_random (M.extend _ hG) hW hc.2
    (hp.trans (not_congr (power_iff_of_continuum hc).symm))
    (by simp [hb]) (by simp [hd]) (by simp) (by simp) (by simp)

/-- With either power of `ℵ₁`, one can have `𝔰 = cov(ℳ) = ℵ₁ < 𝔟 = 𝔠 = ℵ₂`, a Souslin
tree, splitting reals with supports, separation and unpredictability. -/
theorem exists_random_bounding_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨P, G, hG, hccc, hP, hc, -, hb, hC, -, hT⟩ := exists_hechler_extension M hM.ch
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hW := (pairCode_of_diamond hM.diamond).mono hs (ccc_aleph1In_eq M P hccc hG) hT
  have hp := power_of_ccc hM hccc hP hG hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact exists_of_random (M.extend _ hG) hW hc.2
    (hp.trans (not_congr (power_iff_of_continuum hc).symm))
    (iff_of_true rfl hb) (iff_of_true rfl hd)
    (fun _ ↦ not_borelIn_of_not_meagreCoveringEqAleph1In hC)
    (fun h ↦ (Bool.false_ne_true h).elim) (fun _ ↦ rfl)

/-- The case `2^ℵ₁ = 𝔠` of separation after Hechler forcing and random reals. -/
theorem realised_random_bounding_separation :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier :=
  exists_random_bounding_separation false

/-- **The finite support iteration of random forcing, followed by a Souslin tree.** `𝔰 = 𝔟 = ℵ₁` and
`𝔡, cov(ℳ), non(ℳ) > ℵ₁`, splitting reals with supports and the separation and unpredictability
principles, with `𝔠 = ℵ₂`. -/
theorem exists_fsRandom_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hst, hgd⟩ := exists_fsRandomBook_of_ch M hCH
  obtain ⟨e, he, hef, hw⟩ := exists_fsRandomEnumBook hb hbf hst
  obtain ⟨i, hi, hif, his⟩ := exists_fsRndBitIdx he hef hw
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let b' : RandomEscape.Book M := ⟨b, e, hb, hbf, he, hef, hw, hgd⟩
  have hbits : RandomEscape.Bits b' i := ⟨hi, hif, his⟩
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h1 := ccc_aleph1In_eq M P hccc hG
  have e2 := ccc_aleph2In_eq M P hccc hG
  have hc : ContinuumEqAleph2In (M.extend P hG).carrier :=
    ⟨hasInjectionIn_trans aleph2In_mem cantorRealsIn_mem (powersetIn_mem omega_mem)
      (e2.symm ▸ fsRndReal_inj_aleph2 M hb hbf hef hw hgd hi hif his hG)
      hasInjectionIn_cantorRealsIn_powerset_omega,
     e2.symm ▸ ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG⟩
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hp := power_of_ccc hM hccc hasInjectionIn_fsDomain_aleph2 hG hc
  have hcov := fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hw hgd hi hif his hG
  have hn := fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hw hgd hi hif his hG
  have hd := fsRandom_not_dominatingNumberEqAleph1In M hb hbf hef hw hgd hi hif his hG
  have hbN := fsRandom_boundingNumberEqAleph1In M hCH hb hbf he hw hG
  have hsN := fsRandom_splittingNumberEqAleph1In M hCH hb hbf he hw hG
  have hB := not_borelIn_of_boundingNumberEqAleph1In hbN
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hf := Bool.false_ne_true
  have hv : InvariantValues (M.extend P hG).carrier true false true true true false false :=
    ⟨iff_of_true rfl hsN, iff_of_false hf (not_not_intro hbN), iff_of_true rfl hd,
      iff_of_true rfl hcov, iff_of_true rfl hn, iff_of_false hf hB, iff_of_false hf hP⟩
  obtain ⟨N, hN, h, hL⟩ := exists_treeExtension_of_pairOver _ (hv.cell_withTree power hc hp)
    ((pairCode_of_diamond hM.diamond).pairOver hs h1 fun W hW hWT ↦
      fsRandom_preserves_binarySouslinTree M hb hbf hst hκ hG hW hWT) hs h1
    (RandomEscape.fsRandom_splittingOver hbits hG hc) (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hc, hL, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- A small ccc extension of a ground model which keeps the Souslin trees, followed by a Souslin
tree. -/
private theorem exists_of_ccc {power s b d c n B P : Bool} {M : CTM.{u}}
    (hM : IsGround M.carrier power) {Q : ForcingPoset M.carrier} (hccc : HasCCC M.carrier Q)
    (hQ : HasInjectionIn M.carrier Q.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) (hc : ContinuumEqAleph2In (M.extend Q hG).carrier)
    (hT : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
      IsBinarySouslinTreeIn (M.extend Q hG).carrier T)
    (hv : InvariantValues (M.extend Q hG).carrier s b d c n B P)
    (hB : B = true → b = true) (hP : P = false → d = true) :
    ∃ N : CTM.{u}, (withTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨W, hW, hWT, hWN⟩ := diamondIn_exists_souslinPair_code hM.diamond
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_pair _
    (hv.cell_withTree power hc (power_of_ccc hM hccc hQ hG hc))
    (hWN _ (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq M Q hccc hG) (hT W hW hWT)) hB
    fun h ↦ .inl (hP h)
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **The Canjar model followed by a Souslin tree.** `𝔟 = ℵ₁` and `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with
the separation and unpredictability principles and `𝔠 = ℵ₂`. -/
theorem exists_canjar_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨P, G, hG, hccc, hP, hc, hb, hs, hC, hT⟩ := CanjarIteration.exists_extension M hM.ch
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hC
  have hf := Bool.false_ne_true
  exact exists_of_ccc hM hccc hP hG hc hT
    ⟨iff_of_false hf hs, iff_of_false hf (not_not_intro hb), iff_of_true rfl hd,
      iff_of_true rfl hC,
      iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs),
      iff_of_false hf (not_borelIn_of_boundingNumberEqAleph1In hb),
      iff_of_false hf (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩
    (by simp) (by simp)

/-- **The Hechler model followed by a Souslin tree.** `𝔰 = ℵ₁ < 𝔟, cov(ℳ), non(ℳ)`, with the
separation and unpredictability principles and `𝔠 = ℵ₂`. -/
theorem exists_hechler_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨P, G, hG, hccc, hP, hc, hs, hb, hC, hn, hT⟩ := exists_hechler_extension M hM.ch
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hf := Bool.false_ne_true
  exact exists_of_ccc hM hccc hP hG hc hT
    ⟨iff_of_true rfl hs, iff_of_true rfl hb, iff_of_true rfl hd, iff_of_true rfl hC,
      iff_of_true rfl hn, iff_of_false hf (not_borelIn_of_not_meagreCoveringEqAleph1In hC),
      iff_of_false hf (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩
    (by simp) (by simp)

/-- **Martin's axiom for σ-centred posets, followed by a Souslin tree.**
`𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, there is a Souslin tree and no uncountable `Q`-set, and Miller
grouping and the separation and unpredictability principles hold, with `2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem realised_all_large_separation :
    ∃ N : CTM.{u}, (withTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, ⟨W, hW, hWT, hWN⟩, hc, hp, hMA, hCH, ht, hb⟩ :=
    exists_ctm_sigmaCentred_souslinPair.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hcov := martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH
  have hs := mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_pair (power := false) (s := false) (b := true)
    (d := true) (c := true) (n := true) (B := false) (P := false) M
    (by constructor <;> simp [withTree, *]) (hWN M.carrier subset_rfl rfl hWT) (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.treeStep.millerGroupingIn_iff.mpr
    (millerGroupingIn_of_not_towerNumberEqAleph1In ht), hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **Martin's axiom for a coherent Souslin tree, followed by the tree.**
`𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, there is neither a Souslin tree nor an uncountable `Q`-set, and
Miller grouping, the colouring principle and the separation and unpredictability principles hold,
with `2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem realised_all_large_noTree_separation :
    ∃ N : CTM.{u}, (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier ∧
      ColouringPrincipleIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨W, S, hS, hT, hco, hMA, hCH, hc, hp⟩ :=
    CoherentTree.exists_ctm_martinAxiomFor_coherent.{u}
  have hMAs : MartinAxiomAleph1SigmaCentredIn W.carrier := fun Q hQ ↦
    hMA Q (prod_hasCCC_of_sigmaCentred Q _ hQ (souslinTreePoset_hasCCC S hS hT))
  have hSC := ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc
  have ht : ¬ TowerNumberEqAleph1In W.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSC))
  obtain ⟨G, hG, -⟩ := exists_generic W (souslinTreePoset S hS hT) (ForcingPoset.one_mem_P _)
  have hWN : TreeExtension W (W.extend _ hG) := .mk hS hT hG
  have hcN := hWN.continuumEqAleph2In hc
  have h0 := continuumEqAleph2In_implies_not_chIn hcN
  have hpN := (souslinTree_powerAleph1EqContinuumIn_iff W hS hT hG).mpr hp
  have hs := mt (souslinTree_splittingNumberEqAleph1In_iff W hS hT hG).mp
    (mt splittingNumberEqAleph1In_implies_towerNumberEqAleph1In ht)
  have hb := mt (souslinTree_boundingNumberEqAleph1In_iff W hS hT hG).mp
    (ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs)
  have hcov := mt (souslinTree_meagreCoveringEqAleph1In_iff W hS hT hG).mp
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hSC hCH)
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨_, holds_withoutTree (by constructor <;> simp [withoutTree, withTree, *])
    (CoherentTree.not_existsBinarySouslinTreeIn W hS hT hco hMA hG)
    (souslinTree_not_existsQSetIn W hS hT hG), hcN,
    hWN.treeStep.millerGroupingIn_iff.mpr (millerGroupingIn_of_not_towerNumberEqAleph1In ht),
    colouringPrincipleIn_extend hco hMA hG, hWN.separationPrincipleIn,
    hWN.unpredictabilityPrincipleIn⟩

end UniverseProfile

end TopologyByExample.Forcing
