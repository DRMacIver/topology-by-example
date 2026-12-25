/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RestrictedMartin.CoverValues
public import TopologyByExample.Forcing.NoNewReals.Filter
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.KappaCCPreservation
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Universe.Partition

/-!
# Transferring the horizontal cardinal profile to the final model

Any forcing poset `Q` over `M` that adds no new countable subsets of ground sets and
satisfies the `ℵ₂`-chain condition produces an extension `N` with `OmegaCovers M.carrier N.carrier`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel

/-- Any forcing poset adding no new countable subsets of ground sets and satisfying
the `ℵ₂`-chain condition yields `OmegaCovers`. -/
theorem omegaCovers_of_noNew_aleph2CC (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    (hno : NoNewReals.NoNew Q) (hcc : HasAleph2CC M.carrier Q)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    OmegaCovers M.carrier (M.extend Q hH).carrier := by
  let W := (M.extend Q hH).carrier
  let : TransitiveModel W := (M.extend Q hH).model
  have hsub : M.carrier ⊆ W := subset_genericExtension Q hH.one_mem
  have hseq : ∀ Z ∈ M.carrier, ∀ f ∈ W,
      ZFSet.IsFunc ZFSet.omega Z f → f ∈ M.carrier := fun Z hZ f hf hff ↦ by
    have hf_cnt : IsCountableIn W f := by
      have hZM := hsub hZ
      let g := ZFSet.pairSep (fun z n ↦ ∃ x ∈ Z, z = ZFSet.pair n x) f ZFSet.omega
      have hgm : g ∈ W := pairSep_mem (DefinablePred.bex_const trans hZM
        (Delta0Pred.isPair trans nonempty 2 0 1).toDefinable |>.of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]) hf (hsub omega_mem)
      refine isCountableIn_of_hasInjectionIn hf (hsub omega_mem) ⟨g, hgm, ?_⟩
        (hasInjectionIn_refl (hsub omega_mem))
      refine ⟨⟨fun _ hp ↦ by
          obtain ⟨_, ha, _, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, fun z hz ↦ ?_⟩,
        fun z₁ hz₁ z₂ hz₂ n _ h₁ h₂ ↦ ?_⟩
      · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ⟨n, ZFSet.mem_pairSep.mpr ⟨_, hz, _, hn, rfl, x, hx, rfl⟩, fun _ hm ↦ by
          obtain ⟨_, -, _, -, he', _, -, he⟩ := ZFSet.mem_pairSep.mp hm
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          exact (ZFSet.pair_inj.mp he).1.symm⟩
      · obtain ⟨_, -, _, -, he₁, x₁, -, rfl⟩ := ZFSet.mem_pairSep.mp h₁
        obtain ⟨_, -, _, -, he₂, x₂, -, rfl⟩ := ZFSet.mem_pairSep.mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
        have he := (hff.2 n (ZFSet.pair_mem_prod.mp (hff.1 hz₁)).1).choose_spec.2
        exact congrArg (ZFSet.pair n) ((he x₁ hz₁).trans (he x₂ hz₂).symm)
    exact hno H hH (ZFSet.prod ZFSet.omega Z) (prod_mem omega_mem hZ) f hf hff.1 hf_cnt
  have h1_eq : aleph1In W = aleph1In M.carrier := by
    rcases (isOrdinal_aleph1In (M := W)).mem_trichotomous
        (isOrdinal_aleph1In (M := M.carrier)) with hlt | heq | hgt
    · have hc := hasInjectionIn_of_mem_cardSuccIn omega_mem hlt
      exact (not_isCountableIn_aleph1In (M := W)
        ⟨hc.choose, hsub hc.choose_spec.1, hc.choose_spec.2⟩).elim
    · exact heq
    · obtain ⟨f, hfW, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (hsub aleph1In_mem) omega_mem
        ((isOrdinal_aleph1In (M := M.carrier)).mem_trans ZFSet.omega_zero omega_mem_aleph1In)
        (hasInjectionIn_of_mem_cardSuccIn omega_mem hgt)
      exact (not_isCountableIn_aleph1In (M := M.carrier)
        (isCountableIn_of_hasSurjectionIn aleph1In_mem omega_mem
          ⟨f, hseq _ aleph1In_mem f hfW hfs.1, hfs⟩ (hasInjectionIn_refl omega_mem))).elim
  refine ⟨hsub, h1_eq, hseq, fun Z hZ F hFN hFZ hFsz ↦ ?_⟩
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨x₀, hx₀⟩
  · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, ZFSet.empty_subset _,
      hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)⟩
  · rw [h1_eq] at hFsz
    obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hFN (hsub h1M) hx₀ hFsz
    have hφZ : ZFSet.IsFunc (aleph1In M.carrier) Z φ := ⟨fun _ hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hφf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hFZ hb⟩, hφf.2⟩
    obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := hasKappaCC_approx M Q aleph2In_mem
      (fun A hA ha ↦ ⟨_, aleph1In_mem_aleph2In, hcc A hA ha⟩) hH h1M hZ hφ hφZ
    refine ⟨ZFSet.sUnion (ran Φ), sUnion_mem (ran_mem hΦ), fun f hf ↦ ?_, fun _ hc ↦ ?_,
      hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In omega_subset_aleph1In h1M
        (hasInjectionIn_refl h1M) hΦ hΦf hΦd fun x hx ↦ ?_⟩
    · obtain ⟨ξ, hξ, hξf⟩ := hφs f hf
      exact ZFSet.mem_sUnion.mpr ⟨apply Φ ξ, mem_ran.mpr ⟨ξ, pair_apply_mem hΦf (hΦd.symm ▸ hξ)⟩,
        apply_eq_of_mem (isFunction_of_isFunc hφf) hξf ▸ hΦm ξ hξ⟩
    · obtain ⟨_, hB, hcB⟩ := ZFSet.mem_sUnion.mp hc
      obtain ⟨x, hx⟩ := mem_ran.mp hB
      exact (hΦc x (hΦd ▸ mem_dom.mpr ⟨_, hx⟩)).1 ((apply_eq_of_mem hΦf hx).symm ▸ hcB)
    · obtain ⟨δ, hδ, hi⟩ := (hΦc x hx).2
      have hxM : apply Φ x ∈ M.carrier :=
        trans (ran_mem hΦ) (mem_ran.mpr ⟨x, pair_apply_mem hΦf (hΦd.symm ▸ hx)⟩)
      exact hasInjectionIn_trans hxM (trans aleph2In_mem hδ) h1M hi
        (hasInjectionIn_of_mem_cardSuccIn h1M hδ)

private theorem cardSucc_eq_of_isCardinalIn {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] {κ : ZFSet.{u}}
    (hsub : V ⊆ W) (hκ : κ ∈ V) (hκOrd : κ.IsOrdinal)
    (hcard : IsCardinalIn W (cardSuccIn V κ)) :
    cardSuccIn W κ = cardSuccIn V κ := by
  rcases hcard.1.mem_trichotomous (isCardinalIn_cardSuccIn (M := W) (hsub hκ)).1 with
    hlt | heq | hgt
  · exact (hcard.2 κ (mem_cardSuccIn_of_isOrdinal hκ hκOrd)
      (hasInjectionIn_of_mem_cardSuccIn (hsub hκ) hlt)).elim
  · exact heq.symm
  · obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_mem_cardSuccIn hκ hgt
    exact (not_hasInjectionIn_cardSuccIn (M := W) (hsub hκ) ⟨f, hsub hf, hi⟩).elim

/-- An `ℵ₂`-chain-condition forcing preserving `ℵ₁` also preserves `ℵ₃`. -/
theorem aleph3In_eq_of_aleph2CC (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    (h1 : aleph1In (M.extend Q hH).carrier = aleph1In M.carrier) :
    alephNatIn (M.extend Q hH).carrier 3 = alephNatIn M.carrier 3 := by
  let : TransitiveModel (M.extend Q hH).carrier := (M.extend Q hH).model
  have hsub := subset_genericExtension Q hH.one_mem
  have hKcc : HasKappaCC M.carrier Q (aleph2In M.carrier) :=
    fun A hA ha ↦ ⟨_, aleph1In_mem_aleph2In, hcc A hA ha⟩
  obtain ⟨h2reg, hW2⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
    aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  have h2eq : aleph2In (M.extend Q hH).carrier = aleph2In M.carrier := by
    change cardSuccIn _ (aleph1In _) = cardSuccIn _ (aleph1In _)
    rw [h1]
    exact cardSucc_eq_of_isCardinalIn hsub aleph1In_mem isOrdinal_aleph1In
      (hasKappaCC_preserves_cardinals_ge M Q aleph2In_mem h2reg hW2 hKcc hH
        aleph2In_mem isCardinalIn_aleph2In fun _ h ↦ h)
  change cardSuccIn _ (aleph2In _) = cardSuccIn _ (aleph2In _)
  rw [h2eq]
  exact cardSucc_eq_of_isCardinalIn hsub aleph2In_mem isOrdinal_aleph2In
    (hasKappaCC_preserves_cardinals_ge M Q aleph2In_mem h2reg hW2 hKcc hH
      (alephNatIn_mem 3) (isCardinalIn_alephNatIn 3)
      ((isCardinalIn_alephNatIn 3).1.isTransitive _
        (mem_cardSuccIn_of_isOrdinal aleph2In_mem isCardinalIn_aleph2In.1)))

/-- Transfer the large-power Souslin-hypothesis cell and `𝔠 = ℵ₂` across any `OmegaCovers`
extension once Souslin trees are eliminated in the larger model. -/
theorem cell_withoutTree_of_omegaCovers {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hcov : OmegaCovers V W)
    (hcell : (UniverseProfile.withTree true false true true false true false false).Cell V)
    (hcont : ContinuumEqAleph2In V)
    (h3 : HasInjectionIn V (alephNatIn V 3) (powersetIn V (aleph1In V)))
    (h3eq : alephNatIn W 3 = alephNatIn V 3) :
    (UniverseProfile.withoutTree true false true true false true false false).Cell W ∧
      ContinuumEqAleph2In W := by
  have hcontW : ContinuumEqAleph2In W := by
    rw [ContinuumEqAleph2In, hcov.powersetIn_omega_eq, hcov.aleph2]
    exact ⟨hcov.hasInjectionIn_up hcont.1, hcov.hasInjectionIn_up hcont.2⟩
  have hpowW : ¬ PowerAleph1EqContinuumIn W := fun hpow ↦ by
    have hP1 : powersetIn V (aleph1In V) ⊆ powersetIn W (aleph1In W) := fun _ hx ↦ by
      rw [hcov.aleph1]
      obtain ⟨hxm, hxs⟩ := (mem_powersetIn aleph1In_mem).mp hx
      exact (mem_powersetIn (hcov.subset aleph1In_mem)).mpr ⟨hcov.subset hxm, hxs⟩
    have h3P1W := hasInjectionIn_trans (alephNatIn_mem 3)
      (hcov.subset (powersetIn_mem aleph1In_mem)) (powersetIn_mem aleph1In_mem)
      (by rw [h3eq]; exact hcov.hasInjectionIn_up h3)
      (hasInjectionIn_of_subset (hcov.subset (powersetIn_mem aleph1In_mem)) hP1)
    exact not_hasInjectionIn_cardSuccIn (M := W) aleph2In_mem
      (hasInjectionIn_trans (alephNatIn_mem 3) (powersetIn_mem omega_mem) aleph2In_mem
        (hasInjectionIn_trans (alephNatIn_mem 3) (powersetIn_mem aleph1In_mem)
          (powersetIn_mem omega_mem) h3P1W hpow) hcontW.2)
  have hchW : ¬ CHIn W := mt hcov.chIn_iff.mp (by simpa [UniverseProfile.withTree] using hcell.ch)
  have hspW : ¬ SplittingNumberEqAleph1In W :=
    mt hcov.splittingNumberEqAleph1In_iff.mp
      (by simpa [UniverseProfile.withTree] using hcell.smallSplitting)
  have hbW : ¬ BoundingNumberEqAleph1In W :=
    mt hcov.boundingNumberEqAleph1In_iff.mp
      (by simpa [UniverseProfile.withTree] using hcell.largeBounding)
  have hdW : ¬ DominatingNumberEqAleph1In W :=
    mt hcov.dominatingNumberEqAleph1In_iff.mp
      (by simpa [UniverseProfile.withTree] using hcell.largeDominating)
  have hcovW : MeagreCoveringEqAleph1In W :=
    hcov.meagreCoveringEqAleph1In_iff.mpr
      (by simpa [UniverseProfile.withTree] using hcell.largeCovering)
  have hnonW : ¬ MeagreUniformityEqAleph1In W :=
    mt hcov.meagreUniformityEqAleph1In_iff.mp
      (by simpa [UniverseProfile.withTree] using hcell.largeUniformity)
  have hBW : ¬ BorelIn W :=
    mt hcov.borelIn (by simpa [UniverseProfile.withTree] using hcell.borel)
  have hPW : ¬ ClosedPartitionIn W :=
    not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdW
  exact ⟨by constructor <;>
    simp [UniverseProfile.withoutTree, UniverseProfile.withTree,
      hchW, hpowW, hspW, hbW, hdW, hcovW, hnonW, hBW, hPW], hcontW⟩

end TopologyByExample.Forcing.CaptureFinal
