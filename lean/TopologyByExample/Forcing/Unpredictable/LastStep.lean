/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.Unpredictable.Joint
import all TopologyByExample.Forcing.Unpredictable.Principle
import all TopologyByExample.Forcing.Unpredictable.Joint
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen

/-!
# The unpredictability principle after the last step

The unpredictability principle passes to each larger model with the same functions on `ω₁`. In
particular it survives the collapse of the power set of `ω₁` to `ω₂`. So the models of Souslin's
hypothesis obtained from the iterations with `2^ℵ₁ = 𝔠` satisfy it as well as those with
`2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration CoherentNormality UniverseProfile Unpredictable

/-- An extension without new functions on `ω₁` keeps the unpredictability principle. -/
theorem NoNewAleph1Sequences.unpredictabilityPrincipleIn {M N : Set ZFSet.{u}}
    [TransitiveModel M] [TransitiveModel N] (h : NoNewAleph1Sequences M N)
    (hM : UnpredictabilityPrincipleIn M) : UnpredictabilityPrincipleIn N := by
  intro E hE hEs hst Q hQ
  have h1 := h.aleph1In_eq
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hWN := h.subset hW
  have hfun {f : ZFSet.{u}} (hf : f ∈ N) (hff : ZFSet.IsFunc (aleph1In M) (aleph1In M) f) :
      f ∈ M := h.mem _ hW f hf hff
  rw [h1] at hEs hst ⊢
  have hsm {Z Y : ZFSet.{u}} (hZ : Z ∈ M) (hi : HasInjectionIn M Z (aleph1In M)) (hY : Y ∈ N)
      (hYZ : Y ⊆ Z) : Y ∈ M :=
    (h.small_mem hY hZ hYZ (h1 ▸ hasInjectionIn_trans hY (h.subset hZ) hWN
      (hasInjectionIn_of_subset hY hYZ) (h.up hi))).1
  have hW1 : HasInjectionIn M (aleph1In M) (aleph1In M) := hasInjectionIn_refl hW
  have hw1 : HasInjectionIn M ZFSet.omega (aleph1In M) :=
    hasInjectionIn_of_subset hw omega_subset_aleph1In
  have hpr {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hi : HasInjectionIn M a (aleph1In M))
      (hj : HasInjectionIn M b (aleph1In M)) : HasInjectionIn M (ZFSet.prod a b) (aleph1In M) :=
    hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In ha hb hi hj
  have hWw := prod_mem hW hw
  have hWW := prod_mem hW hW
  let Q' := Q ∩ ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega)
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hQ' : Q' ∈ M := hsm (prod_mem hWw hWW) (hpr hWw hWW (hpr hW hw hW1 hw1) (hpr hW hW hW1 hW1))
    (inter_mem hQ (h.subset (prod_mem hWw hWW))) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨A, hA, hAs, hAu⟩ := hM E (hsm hW hW1 hE hEs) hEs
    (fun f hf hff ↦ hst f (h.subset hf) hff) Q' hQ'
  refine ⟨A, h.subset hA, hAs, fun r hr hrf f hf hff ↦ failsBelow_congr
    (fun e he m hm a ha i hi ↦ ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h, ?_⟩, fun h ↦
      (ZFSet.mem_inter.mp h).1⟩) hrf (hAu r (hfun hr hrf) hrf f (hfun hf hff) hff)⟩
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨he, hm⟩,
    ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩

/-- The last step from a model without Souslin trees keeps the unpredictability principle. -/
theorem LastStep.unpredictabilityPrincipleIn {W N : CTM.{u}} (h : LastStep W N)
    (hS : ¬ ExistsBinarySouslinTreeIn W.carrier) (hW : UnpredictabilityPrincipleIn W.carrier) :
    UnpredictabilityPrincipleIn N.carrier := by
  cases h with
  | refl => exact hW
  | souslinTree hS' hT hG => exact (hS ⟨_, hS', hT⟩).elim
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).unpredictabilityPrincipleIn hW

namespace Unpredictable

/-- **Joint theorems from iterations.** Let a model with the profile `v` come from an iteration
which alternates an iterand with the poset destroying Souslin trees. If the iterand is determined by
the model and has a definable involution at limit stages, then the model satisfies the
unpredictability principle. -/
theorem exists_unpredictable {v : UniverseProfile}
    {A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier)}
    (h : ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M (souslinFree (A M))
        (ZFSet.mem_insert _ _)) G) (N : CTM.{u}), IsGround M.carrier true ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ LastStep (M.extend _ hG) N ∧
        v.Holds N.carrier)
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (hd : ∀ M, IsDetermined (A M))
    {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) {c e : ZFSet.{u}}
    (hc : ∀ M : CTM.{u}, c ∈ M.carrier) (he : ∀ M : CTM.{u}, e ∈ M.carrier)
    (hi : ∀ M, Supplies (A M) (HasInvolution T c e)) :
    ∃ N : CTM.{u}, v.Holds N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hC, hN, hv⟩ := h
  obtain ⟨-, -, hS, -⟩ := souslinFree_spec hM.ch (hM.large rfl) (hA M) (hAr M) hG
  exact ⟨N, hv, hN.continuumEqAleph2In hC, hN.unpredictabilityPrincipleIn hS
    (unpredictabilityPrinciple_souslinFree hM.ch (hA M) (hd M) hT (hc M) (he M) (hi M) hG)⟩

/-- **The unpredictability principle in the Cohen models without Souslin trees**, with
`𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, and with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_cohen_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  refine exists_unpredictable (exists_cohen_noTree power) (fun M ↦ supplies_cohen_isPicIn M _ _)
    (fun M ↦ supplies_cohen_addsReal M _ _) (fun _ ↦ isDetermined_cohen _ _)
    (PureDelta0.pair_mem 0 1 2).toPureFormula (fun _ ↦ flipGraph_mem) (fun M ↦ ?_)
    fun M ↦ (cohenBounded M).supplies _ _ fun _ hN ↦ hasInvolution_cohen hN
  have := M.model
  exact singleton_mem (pair_mem (empty_mem _) (empty_mem _))

end Unpredictable

end TopologyByExample.Forcing
