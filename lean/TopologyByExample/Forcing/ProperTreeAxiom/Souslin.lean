/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Axiom
public import TopologyByExample.Forcing.AxiomConsistency
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import all TopologyByExample.Forcing.Examples.PFAModelCore

/-!
# The forcing axiom for proper posets which keep a Souslin tree

Being a Souslin tree is an iterable property. Hence, if a countable transitive model contains a
supercompact cardinal and a Souslin tree `W`, then it has a generic extension with the same `ω₁`
in which `W` is still a Souslin tree and every proper poset which forces `W` to be a Souslin tree
has filters meeting any `ℵ₁` dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- The formula saying that the set given by the first variable is a Souslin tree. -/
def souslinF : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.and (isCardSuccF 1 0)
    (.ex (.and (isTwoF 0) (isBinarySouslinTreeF 2 1 0 3))))))

theorem holds_souslinF_iff {N : Set ZFSet.{u}} [TransitiveModel N] {W : ZFSet.{u}} (hW : W ∈ N) :
    Holds souslinF N W ↔ IsBinarySouslinTreeIn N W := by
  have ht := TransitiveModel.trans (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h2 : zfNat.{u} 2 ∈ N := ht hw (zfNat_mem_omega 2)
  constructor
  · rintro ⟨w, hwN, hω, w1, hw1N, h1, two, h2N, htwo, h⟩
    rw [realize_isOmega_iff ht hwN] at hω
    obtain rfl : w = ZFSet.omega := hω
    rw [realize_isCardSuccF_omega rfl hw1N] at h1
    obtain rfl : w1 = aleph1In N := h1
    rw [realize_isTwoF h2N] at htwo
    obtain rfl : two = zfNat 2 := htwo
    exact (realize_isBinarySouslinTreeF (w := 2) (w1 := 1) (two := 0) (T := 3) rfl rfl rfl hW).mp h
  · intro h
    exact ⟨ZFSet.omega, hw, (realize_isOmega_iff ht hw).mpr rfl, aleph1In N, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, zfNat 2, h2,
      (realize_isTwoF h2).mpr rfl,
      (realize_isBinarySouslinTreeF (w := 2) (w1 := 1) (two := 0) (T := 3) rfl rfl rfl hW).mpr h⟩

/-- A set of a smaller model with the same `ω₁` is countable there if it is countable in the larger
model. -/
theorem isCountableIn_of_subset_model {N N' : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel N'] (h : N ⊆ N') (h1 : aleph1In N' = aleph1In N) {A : ZFSet.{u}} (hA : A ∈ N)
    (hc : IsCountableIn N' A) : IsCountableIn N A := by
  by_contra hn
  obtain ⟨e, he, hinj⟩ := hasInjectionIn_of_not_exists_lt_card aleph1In_mem isCardinalIn_aleph1In
    hA fun ⟨γ, hγ, hi⟩ ↦ hn (isCountableIn_of_hasInjectionIn hA (trans aleph1In_mem hγ) hi
      (isCountableIn_of_mem_aleph1In hγ))
  exact not_isCountableIn_aleph1In (M := N') (h1 ▸ isCountableIn_of_hasInjectionIn
    (h aleph1In_mem) (h hA) ⟨e, h he, hinj⟩ hc)

/-- Being a Souslin tree is preserved by iterations of proper posets which keep it step by step,
and passes down to models with the same `ω₁`. -/
theorem isIterable_souslinF : IsIterable.{u} souslinF where
  iterate M κ S W hW h hprop hstep β hβ G hG := by
    refine (holds_souslinF_iff (N := (M.extend _ hG).carrier)
      (subset_genericExtension _ hG.one_mem hW)).mpr
      (PartitionForcing.Different.souslin_iteration_of_step hprop (fun γ hγ K hK H hH hs ↦ ?_) hW
        ((holds_souslinF_iff hW).mp h) β hβ G hG)
    have hWK : W ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hW
    exact (holds_souslinF_iff (N := ((M.extend _ hK).extend _ hH).carrier)
      (subset_genericExtension _ hH.one_mem hWK)).mp
      (hstep γ hγ K hK H hH ((holds_souslinF_iff hWK).mpr hs))
  down N N' W hsub h1 hW h := by
    obtain ⟨hlev, hne, hcl, hsplit, hext, hanti⟩ := (holds_souslinF_iff (hsub hW)).mp h
    exact (holds_souslinF_iff hW).mpr ⟨h1 ▸ hlev, hne, hcl, hsplit, h1 ▸ hext, fun A hA hAW ha ↦
      isCountableIn_of_subset_model hsub h1 hA (hanti A (hsub hA) hAW ha)⟩

/-- Souslin trees are elements of `V_κ` if `κ` is supercompact. -/
theorem IsBinarySouslinTreeIn.mem_vStageIn {M : CTM.{u}} {κ W : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hW : W ∈ M.carrier)
    (h : IsBinarySouslinTreeIn M.carrier W) : W ∈ vStageIn M.carrier κ := by
  have hκ := hSC.1
  have hω := hSC.2.1
  have hc := hSC.2.2.1.1
  have h1 := mem_vStageIn_of_mem hSC (aleph1In_mem_of_isSupercompactIn hSC)
  have h2 : zfNat.{u} 2 ∈ vStageIn M.carrier κ :=
    vStageIn_trans hκ hc.1 (mem_vStageIn_of_mem hSC hω) (zfNat_mem_omega 2)
  have hp := prod_mem_vStageIn hκ hω hc h1 h2
  refine subset_mem_vStageIn hκ hc hW (fun t ht ↦ ?_) (powersetIn_mem_vStageIn hκ hω hc hp)
  obtain ⟨α, hα, hf⟩ := h.1 t ht
  refine (mem_powersetIn ((mem_vStageIn_iff hκ hc.1).mp hp).1).mpr ⟨trans hW ht, fun p hp ↦ ?_⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα ha, hb⟩

/-- **The proper forcing axiom for posets which keep the tree `W`**: `W` is a Souslin tree, and
every proper poset which forces that `W` is a Souslin tree has filters meeting any `ℵ₁` dense
sets. -/
def ProperTreeAxiomIn (W : ZFSet.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  W ∈ N ∧ IsBinarySouslinTreeIn N W ∧ KeepingAxiomIn souslinF W N

/-- In a countable model the axiom gives filters for all proper posets in whose generic extensions
`W` is a Souslin tree. -/
theorem ProperTreeAxiomIn.hasFiltersIn {N : CTM.{u}} {W : ZFSet.{u}}
    (h : ProperTreeAxiomIn W N.carrier) (Q : ForcingPoset N.carrier) (hQ : IsProperIn N.carrier Q)
    (hk : ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (N.extend Q hH).carrier W) :
    HasFiltersIn N.carrier Q :=
  h.2.2 Q hQ ((forcesAt_iff N Q h.1).mpr fun H hH ↦
    (holds_souslinF_iff (N := (N.extend Q hH).carrier)
      (subset_genericExtension _ hH.one_mem h.1)).mpr (hk H hH))

/-- **A model of the axiom.** A countable transitive model with a supercompact cardinal `κ` and a
Souslin tree `W` has a generic extension by a proper poset with the `κ`-chain condition in which
the proper forcing axiom for posets keeping `W` holds. -/
theorem exists_properTreeAxiom (M : CTM.{u}) {κ W : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hW : W ∈ M.carrier)
    (h : IsBinarySouslinTreeIn M.carrier W) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      IsProperIn M.carrier P ∧ HasKappaCC M.carrier P κ ∧
      aleph1In (M.extend P hG).carrier = aleph1In M.carrier ∧
      ProperTreeAxiomIn W (M.extend P hG).carrier := by
  obtain ⟨P, G, hG, hP, hcc, hs, ha⟩ := isIterable_souslinF.exists_keepingAxiom M hSC
    (h.mem_vStageIn hSC hW) ((holds_souslinF_iff hW).mpr h)
  have hWG : W ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem hW
  exact ⟨P, G, hG, hP, hcc, proper_preserves_aleph1 M P hP hG, hWG,
    (holds_souslinF_iff hWG).mp hs, ha⟩

end TopologyByExample.Forcing
