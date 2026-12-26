/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.SplittingCompacta.RandomPart
public import TopologyByExample.Forcing.FiniteSupportAlpha.RandomSubmodels
public import TopologyByExample.Forcing.FiniteSupportAlpha.SparseCodes
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# The equation `cov(𝒩) = 𝔠` after adding random reals

Let `κ` be an uncountable cardinal of a transitive model. After adding `κ` random reals, for any
fewer than `κ` null sets there is a real which belongs to none of them. So `cov(𝒩) = 𝔠` holds if
`𝔠 = κ` in the extension. A last step which forces with a Souslin tree or collapses the power set
of `ω₁` does not change this if `κ = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel NullCodes Forcing.SplittingCompacta

/-- The set contains all pairs of a number and a set of smaller numbers. -/
@[expose] def HasInitialPairs (K : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ s ⊆ n, ZFSet.pair n s ∈ K

/-- For each family of fewer than `κ` subsets of `K` there is a set of numbers which is not hit by
any sparse member of the family. -/
@[expose] def AvoidsSparseIn (V : Set ZFSet.{u}) [TransitiveModel V] (κ K : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, (∀ F ∈ D, F ⊆ K) → ∀ μ ∈ κ, HasInjectionIn V D μ →
    ∃ x ∈ powersetIn V ZFSet.omega, ∀ F ∈ D, Sparse (realFamily F) → ¬ IsHitBy F x

/-- Each transitive model has a countable set which contains all pairs of a number and a set of
smaller numbers. -/
theorem exists_hasInitialPairs (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ K ∈ M, IsCountableIn M K ∧ HasInitialPairs K := by
  have hω := omega_mem (M := M)
  refine ⟨ZFSet.prod ZFSet.omega (nsvFinSubsetsIn M ZFSet.omega),
    prod_mem hω (nsvFinSubsetsIn_mem hω), isCountableIn_prod hω (nsvFinSubsetsIn_mem hω)
      isCountableIn_omega (isCountableIn_nsvFinSubsetsIn hω isCountableIn_omega),
    fun n hn s hs ↦ ZFSet.pair_mem_prod.mpr ⟨hn, (mem_nsvFinSubsetsIn hω).mpr ?_⟩⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hsM : s ∈ M := mem_of_subset_zfNat hs
  refine ⟨hsM, fun i hi ↦ isOrdinal_omega.isTransitive _ hn (hs hi),
    CohenSymmetry.finite_in hsM (((Set.finite_Iio n).image zfNat.{u}).subset fun i hi ↦ ?_)⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn (hs hi))
  exact ⟨i, zfNat_mem_iff.mp (hs hi), rfl⟩

private theorem sparse_mono {F E : Set (ℕ × Set ℕ)} (hF : Sparse F) (h : E ⊆ F) : Sparse E :=
  fun m ↦ (Set.encard_le_encard (show hits E m ⊆ hits F m from
    fun _ hp ↦ ⟨hp.1, hp.2.1, h hp.2.2⟩)).trans (hF m)

/-- **The equation `cov(𝒩) = 𝔠`** holds if fewer than `κ` null sets never cover, where `κ` is a
cardinal with `𝔠 ≤ κ`. -/
theorem AvoidsSparseIn.nullCoveringEqContinuumIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {κ K : ZFSet.{u}} (h : AvoidsSparseIn V κ K) (hκ : κ ∈ V) (hcard : IsCardinalIn V κ)
    (hK : K ∈ V) (hKp : HasInitialPairs K)
    (hc : HasInjectionIn V (powersetIn V ZFSet.omega) κ) : NullCoveringEqContinuumIn V := by
  intro D hD hDs hDx
  by_contra hcon
  have hP := powersetIn_mem (omega_mem (M := V))
  obtain ⟨μ, hμ, hDμ⟩ : ∃ μ ∈ κ, HasInjectionIn V D μ := by
    by_contra hno
    exact hcon (hasInjectionIn_trans hP hκ hD hc
      (hasInjectionIn_of_not_exists_lt_card hκ hcard hD hno))
  have hPK := powersetIn_mem hK
  -- The members of the family, with only their relevant pairs.
  let D' := ZFSet.sep (fun X ↦ ∃ F ∈ D, ∀ z ∈ K, (z ∈ X ↔ z ∈ F)) (powersetIn V K)
  have hD' : D' ∈ V := sep_mem_of_definable (by zfdef) hPK
  obtain ⟨s, hs, hsf, hsz⟩ := exists_selector_of_definable (M := V)
    (P := fun X F ↦ ∀ z ∈ K, (z ∈ X ↔ z ∈ F)) hD' hD (by zfdef)
    fun X hX ↦ (ZFSet.mem_sep.mp hX).2
  have hKs {X : ZFSet.{u}} (hX : X ∈ D') : X ⊆ K :=
    ((mem_powersetIn hK).mp (ZFSet.mem_sep.mp hX).1).2
  have hD'D : HasInjectionIn V D' D := by
    refine ⟨s, hs, hsf, fun X hX Y hY F _ h1 h2 ↦ ZFSet.ext fun z ↦ ?_⟩
    have e1 := apply_eq_of_mem (isFunction_of_isFunc hsf) h1
    have e2 := apply_eq_of_mem (isFunction_of_isFunc hsf) h2
    have k1 := hsz X hX z
    have k2 := hsz Y hY z
    rw [e1] at k1
    rw [e2] at k2
    exact ⟨fun hz ↦ (k2 (hKs hX hz)).mpr ((k1 (hKs hX hz)).mp hz),
      fun hz ↦ (k1 (hKs hY hz)).mpr ((k2 (hKs hY hz)).mp hz)⟩
  obtain ⟨x, hx, hxD⟩ := h D' hD' (fun X hX ↦ hKs hX) μ hμ
    (hasInjectionIn_trans hD' hD (trans hκ hμ) hD'D hDμ)
  obtain ⟨F, hF, hFx⟩ := hDx x hx
  refine hxD (F ∩ K) (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hK).mpr
    ⟨inter_mem (trans hD hF) hK, fun z hz ↦ (ZFSet.mem_inter.mp hz).2⟩, F, hF, fun z hz ↦
      ZFSet.mem_inter.trans (and_iff_left hz)⟩) (sparse_mono (hDs F hF).sparse
        fun p hp ↦ (ZFSet.mem_inter.mp hp).1) fun k hk ↦ ?_
  obtain ⟨n, hn, hkn, hnF⟩ := hFx k hk
  exact ⟨n, hn, hkn, ZFSet.mem_inter.mpr
    ⟨hnF, hKp n hn _ fun z hz ↦ (ZFSet.mem_inter.mp hz).2⟩⟩

/-- **Random reals.** After adding `κ` random reals, fewer than `κ` null sets never cover the
reals. -/
theorem randomPoset_avoidsSparseIn (M : CTM.{u}) {κ K : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hωκ : ZFSet.omega ⊆ κ) (hcard : IsCardinalIn M.carrier κ) (hω1 : ZFSet.omega ∈ κ)
    (hK : K ∈ M.carrier) (hKc : IsCountableIn M.carrier K) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) :
    AvoidsSparseIn (M.extend _ hG).carrier κ K := by
  intro D hD hDK μ hμ hDμ
  obtain ⟨N, _, hN, r, hr, hrf, hR⟩ := randomPoset_exists_random_over M hκ hωκ hcard hω1 hG hK hKc
    hD hDK hμ hDμ
  have hω := omega_mem (M := (M.extend _ hG).carrier)
  have h1 : zfNat.{u} 1 ∈ (M.extend _ hG).carrier := trans hω (zfNat_mem_omega 1)
  have hx : onesOf r ∈ (M.extend _ hG).carrier := by
    unfold onesOf
    exact sep_mem_of_definable (by zfdef) hω
  refine ⟨onesOf r, (mem_powersetIn hω).mpr ⟨hx, fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩,
    fun F hF hs hh ↦ ?_⟩
  obtain ⟨c, hc, hcn, hcr⟩ := exists_nullCode_of_sparse (hN F hF) hs
  exact hR c hc hcn (hcr r hrf hh)

/-- **The equation `cov(𝒩) = 𝔠`** holds after adding `κ` random reals if `𝔠 ≤ κ` in the
extension. -/
theorem randomPoset_nullCoveringEqContinuumIn (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hωκ : ZFSet.omega ⊆ κ) (hcard : IsCardinalIn M.carrier κ) (hω1 : ZFSet.omega ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G)
    (hc : HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) κ) :
    NullCoveringEqContinuumIn (M.extend _ hG).carrier := by
  obtain ⟨K, hK, hKc, hKp⟩ := exists_hasInitialPairs M.carrier
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  exact (randomPoset_avoidsSparseIn M hκ hωκ hcard hω1 hK hKc hG).nullCoveringEqContinuumIn
    (hsub hκ) (ccc_preserves_cardinals M _ (randomPoset_hasCCC hκ hωκ) hG hκ hcard) (hsub hK) hKp hc

/-- **The equation `cov(𝒩) = 𝔠`** holds after adding `κ` random reals if `κ` is a cardinal with
`κ ^ ω = κ` which is at least `𝔠`. -/
theorem randomPoset_cardinal_nullCoveringEqContinuumIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hcard : IsCardinalIn M.carrier κ)
    (hω1 : ZFSet.omega ∈ κ) (hF : HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega κ) κ)
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) :
    NullCoveringEqContinuumIn (M.extend _ hG).carrier := by
  let P := randomPoset M.carrier κ hκ hωκ
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hT := powersetIn_mem hB
  have hE := funsIn_mem omega_mem hκ
  have hP : HasInjectionIn M.carrier P.P κ := by
    have hsub : P.P ⊆ ZFSet.prod (funsIn M.carrier ZFSet.omega κ)
        (powersetIn M.carrier rndBinSeqs.{u}) := fun p hp ↦ by
      obtain ⟨e, he, T, hT, rfl, -⟩ := (mem_randomPoset_P hκ hωκ).mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨he, hT⟩
    exact hasInjectionIn_trans P.P_mem (prod_mem hE hT) hκ
      (hasInjectionIn_of_subset P.P_mem hsub)
      (hasInjectionIn_trans (prod_mem hE hT) (prod_mem hκ hκ) hκ
        (hasInjectionIn_prod_map hE hT hκ hκ hF (hasInjectionIn_trans hT (powersetIn_mem omega_mem)
          hκ (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs)
          hc))
        (hasInjectionIn_card_prod_self hκ hcard hωκ))
  exact randomPoset_nullCoveringEqContinuumIn M hκ hωκ hcard hω1 hG
    (b3_ch_ccc_powerset_omega_bound M P (randomPoset_hasCCC hκ hωκ) hκ hωκ hF hP hG)

/-! ### The last step -/

private theorem aleph1_mem (V : Set ZFSet.{u}) [TransitiveModel V] : aleph1In V ∈ aleph2In V :=
  mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In

/-- The last step keeps the existence of reals outside any `ℵ₁` null sets. -/
theorem LastStep.avoidsSparseIn {W N : CTM.{u}} (h : LastStep W N) {K : ZFSet.{u}}
    (hK : K ∈ W.carrier) (hKc : IsCountableIn W.carrier K)
    (hW : AvoidsSparseIn W.carrier (aleph2In W.carrier) K) :
    AvoidsSparseIn N.carrier (aleph2In N.carrier) K := by
  have key (hsub : W.carrier ⊆ N.carrier) (H : ∀ D ∈ N.carrier, (∀ F ∈ D, F ⊆ K) →
      HasInjectionIn N.carrier D (aleph1In N.carrier) → ∃ C ∈ W.carrier,
        HasInjectionIn W.carrier C (aleph1In W.carrier) ∧ C ⊆ powersetIn W.carrier K ∧ D ⊆ C) :
      AvoidsSparseIn N.carrier (aleph2In N.carrier) K := by
    intro D hD hDK μ hμ hDμ
    obtain ⟨C, hC, hC1, hCK, hDC⟩ := H D hD hDK (hasInjectionIn_trans hD
      (trans aleph2In_mem hμ) aleph1In_mem hDμ (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hμ))
    obtain ⟨x, hx, hxC⟩ := hW C hC (fun F hF ↦ ((mem_powersetIn hK).mp (hCK hF)).2) _
      (aleph1_mem _) hC1
    obtain ⟨hxW, hxω⟩ := (mem_powersetIn omega_mem).mp hx
    exact ⟨x, (mem_powersetIn omega_mem).mpr ⟨hsub hxW, hxω⟩, fun F hF ↦ hxC F (hDC hF)⟩
  cases h with
  | refl => exact hW
  | souslinTree hS hT hG =>
    refine key (subset_genericExtension _ hG.one_mem) fun D hD hDK hD1 ↦ ?_
    exact ccc_exists_ground_cover W _ (b3SouslinTreePoset_hasCCC _ hS hT) hG hD
      (powersetIn_mem hK) (fun F hF ↦ (mem_powersetIn hK).mpr
        ⟨souslinTree_subset_mem W hS hT hG (trans hD hF) hK hKc (hDK F hF), hDK F hF⟩) hD1
  | collapse hG =>
    have hn := collapseAleph2_noNewAleph1Sequences W _ hG
    refine key hn.subset fun D hD hDK hD1 ↦ ?_
    have hKs : HasInjectionIn _ K (aleph1In _) :=
      CohenSymmetry.small_of_countable (hn.subset hK) (hn.up hKc)
    have hDP : D ⊆ powersetIn W.carrier K := fun F hF ↦ by
      rw [← hn.powersetIn_eq hK hKs]
      exact (mem_powersetIn (hn.subset hK)).mpr ⟨trans hD hF, hDK F hF⟩
    obtain ⟨h1, h2⟩ := hn.small_mem hD (powersetIn_mem hK) hDP hD1
    exact ⟨D, h1, h2, hDP, fun _ h ↦ h⟩

/-- **The equation `cov(𝒩) = 𝔠`** holds after adding `ℵ₂` random reals, and after a last step, if
`𝔠 = ℵ₂` in the extension. -/
theorem LastStep.nullCoveringEqContinuumIn_of_random {M N : CTM.{u}} {G : Set ZFSet.{u}}
    {hG : IsGeneric (randomPoset M.carrier (aleph2In M.carrier) aleph2In_mem
      (omega_subset_alephNatIn 2)) G} (h : LastStep (M.extend _ hG) N)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) : NullCoveringEqContinuumIn N.carrier := by
  obtain ⟨K, hK, hKc, hKp⟩ := exists_hasInitialPairs M.carrier
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h2 := ccc_aleph2In_eq M _ (randomPoset_hasCCC aleph2In_mem (omega_subset_alephNatIn 2)) hG
  have hR := randomPoset_avoidsSparseIn M aleph2In_mem (omega_subset_alephNatIn 2)
    isCardinalIn_aleph2In (isOrdinal_aleph2In.isTransitive _ (aleph1_mem _)
      omega_mem_aleph1In) hK hKc hG
  have hR' : AvoidsSparseIn (M.extend _ hG).carrier (aleph2In (M.extend _ hG).carrier) K := by
    simpa only [h2] using hR
  have hKcG : IsCountableIn (M.extend _ hG).carrier K :=
    let ⟨g, hg, hgi⟩ := hKc
    ⟨g, hsub hg, hgi⟩
  exact (h.avoidsSparseIn (hsub hK) hKcG hR').nullCoveringEqContinuumIn aleph2In_mem
    isCardinalIn_aleph2In (h.sameReals.subset (hsub hK)) hKp (h.continuumEqAleph2In hc).2

end TopologyByExample.Forcing
