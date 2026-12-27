/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.QSet
public import TopologyByExample.Forcing.RandomExtension.Bounding
public import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Splitting
import TopologyByExample.Forcing.RandomSouslin.StrongLimit
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Examples.ModelProfiles

/-!
# Random reals over a model of Martin's axiom

This file proves the properties of random extensions of models of Martin's axiom from which
`SplittingCompacta/RandomModels.lean` obtains two models. Add `ℵ₂` random reals to a model of
Martin's axiom for `ℵ₁` dense sets with `𝔠 = 2^ℵ₁ = ℵ₂`. The extension satisfies Souslin's
hypothesis and `𝔠 = 2^ℵ₁ = ℵ₂`. The splitting number and the covering number of the meagre ideal are
`ℵ₁`, but the bounding number and the uniformity of the meagre ideal are not. Borel's conjecture
fails, and there is no uncountable `Q`-set.

To obtain `2^ℵ₁ > 𝔠`, add `κ` random reals, where `κ` is a cardinal of cofinality `ω₁` with
`κ^ω = κ` in the ground model. Then `𝔠 = κ` in the extension, and by König's theorem `κ^ℵ₁ > κ`.
The splitting, bounding and Borel properties above, Souslin's hypothesis and the absence of
uncountable `Q`-sets remain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The values which adding `ℵ₂` or more random reals gives over every model of Martin's axiom for
`ℵ₁` dense sets. -/
structure RandomMartinProfile (N : CTM.{u}) : Prop where
  /-- The splitting number is `ℵ₁`. -/
  splitting : SplittingNumberEqAleph1In N.carrier
  /-- The bounding number is not `ℵ₁`. -/
  bounding : ¬ BoundingNumberEqAleph1In N.carrier
  /-- Every set of `ℵ₁` reals is meagre. -/
  uniformity : ¬ MeagreUniformityEqAleph1In N.carrier
  /-- The real line is a union of `ℵ₁` meagre sets. -/
  covering : MeagreCoveringEqAleph1In N.carrier
  /-- Borel's conjecture fails. -/
  borel : ¬ BorelIn N.carrier
  /-- Every `Q`-set of reals is countable. -/
  qSet : ¬ ExistsQSetIn N.carrier
  /-- There is no binary Souslin tree. -/
  souslin : ¬ ExistsBinarySouslinTreeIn N.carrier

/-- Adding at least `ℵ₂` random reals to a model of Martin's axiom for `ℵ₁` dense sets. -/
theorem randomPoset_martinProfile (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : κ.IsOrdinal) (hω : ZFSet.omega ⊆ κ) (h2 : aleph2In M.carrier ⊆ κ)
    (hMA : MartinAxiomAleph1In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    RandomMartinProfile (M.extend (randomPoset M.carrier κ hκ hω) hG) := by
  have h1 : aleph1In M.carrier ⊆ κ := fun _ h ↦
    h2 (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In h)
  have hprod := hasInjectionIn_infinite_ord_prod_omega (M := M.carrier) hκ ho hω
  have hs := randomPoset_existsSierpinskiSetIn M hκ hω h1 hprod hG
  exact ⟨existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hs,
    fun h ↦ martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
      ((randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp h),
    randomPoset_not_meagreUniformityEqAleph1In M hκ hω h2 hprod hG,
    existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hs,
    randomPoset_not_borelIn M _ _ hG (not_borelIn_of_not_meagreCoveringEqAleph1In
      (martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In hMA)),
    randomPoset_not_existsQSetIn M hκ hω h1 hG,
    randomPoset_not_existsBinarySouslinTreeIn M hκ hω hMA hG⟩

/-- Adding `κ` random reals, for a cardinal `κ` of cofinality `ω₁` with `κ^ω ≤ κ` and `2^ω ≤ κ`,
gives a model of `2^ℵ₁ > 𝔠`. -/
theorem not_power_of_short_union (M : CTM.{u}) {κ t : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hcard : IsCardinalIn M.carrier κ) (hω : ZFSet.omega ⊆ κ)
    (hF : HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega κ) κ)
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) κ) (ht : t ∈ M.carrier)
    (htf : IsFunction t) (htd : dom t = aleph1In M.carrier)
    (htc : ∀ x ∈ κ, ∃ ξ ∈ aleph1In M.carrier, ∃ θ, ZFSet.pair ξ θ ∈ t ∧ x ∈ θ)
    (hts : ∀ ξ θ, ZFSet.pair ξ θ ∈ t →
      ∃ θ' ∈ M.carrier, IsCardinalIn M.carrier θ' ∧ θ ∈ θ' ∧ θ' ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ¬ PowerAleph1EqContinuumIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier := by
  intro hp
  let P := randomPoset M.carrier κ hκ hω
  let N := (M.extend P hG).carrier
  have hccc : HasCCC M.carrier P := randomPoset_hasCCC hκ hω
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1e : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have hκN : κ ∈ N := hs hκ
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hT := powersetIn_mem hB
  have hE := funsIn_mem omega_mem hκ
  -- the poset has size `κ`
  have hP : HasInjectionIn M.carrier P.P κ := by
    have hsub : P.P ⊆ ZFSet.prod (funsIn M.carrier ZFSet.omega κ)
        (powersetIn M.carrier rndBinSeqs.{u}) := by
      change rndPosetP M.carrier κ ⊆ _
      unfold rndPosetP
      exact ZFSet.sep_subset
    exact hasInjectionIn_trans P.P_mem (prod_mem hE hT) hκ
      (hasInjectionIn_of_subset P.P_mem hsub)
      (hasInjectionIn_trans (prod_mem hE hT) (prod_mem hκ hκ) hκ
        (hasInjectionIn_prod_map hE hT hκ hκ hF (hasInjectionIn_trans hT (powersetIn_mem omega_mem)
          hκ (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs)
          hc))
        (hasInjectionIn_card_prod_self hκ hcard hω))
  -- the continuum is `κ`
  have hle : HasInjectionIn N (powersetIn N ZFSet.omega) κ :=
    b3_ch_ccc_powerset_omega_bound M P hccc hκ hω hF hP hG
  have hge : HasInjectionIn N κ (powersetIn N ZFSet.omega) :=
    randomPoset_adds_kappa_reals M hκ hω
      (hasInjectionIn_infinite_ord_prod_omega hκ hcard.1 hω) hG
  have hshort : IsShortUnionIn N (aleph1In N) κ t := by
    refine ⟨htf, h1e ▸ htd, h1e ▸ htc, fun ξ θ h ↦ ?_⟩
    obtain ⟨θ', hθ', hcθ, hθθ, hsub⟩ := hts ξ θ h
    refine ⟨fun x hx ↦ hsub (hcθ.1.isTransitive _ hθθ hx), fun hi ↦ ?_⟩
    exact (ccc_preserves_cardinals M P hccc hG hθ' hcθ).2 θ hθθ
      (hasInjectionIn_trans (hs hθ') hκN (hs (trans hθ' hθθ))
        (hasInjectionIn_of_subset (hs hθ') hsub) hi)
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hPω : powersetIn N ZFSet.omega ∈ N := powersetIn_mem omega_mem
  have hPr : ZFSet.prod (aleph1In N) ZFSet.omega ∈ N := prod_mem h1 omega_mem
  refine hshort.not_hasInjectionIn_funsIn h1 hκN (hs ht) ?_
  exact hasInjectionIn_trans (funsIn_mem h1 hκN) (funsIn_mem h1 hPω) hκN
    (hasInjectionIn_funsIn_of_codomain h1 hκN hPω hge)
    (hasInjectionIn_trans (funsIn_mem h1 hPω) (powersetIn_mem hPr) hκN
      (hasInjectionIn_funsIn_powersetIn h1 omega_mem)
      (hasInjectionIn_trans (powersetIn_mem hPr) (powersetIn_mem h1) hκN
        (hasInjectionIn_powersetIn_of_hasInjectionIn hPr h1
          (hasInjectionIn_infinite_ord_prod_omega h1 isOrdinal_aleph1In omega_subset_aleph1In))
        (hasInjectionIn_trans (powersetIn_mem h1) hPω hκN hp hle)))

end TopologyByExample.Forcing
