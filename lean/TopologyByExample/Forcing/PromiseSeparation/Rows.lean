/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PromiseSeparation.Cut
public import TopologyByExample.Forcing.PromiseSeparation.Test
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separation in the model obtained by iterating promise forcing

The relevant part of any relation on countable ordinals and natural numbers occurs at some
bounded stage. Test it by reading one bit at each of `ω₁` distinct later coordinates. Each of
these bits can be changed while leaving all the others fixed. The stability of the family of
changes yields the separation principle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel ProperIteration CoherentNormality PartitionPromise Unpredictable
  PromiseSeparation

/-- Separation after the pure iteration of forcing with promises. -/
theorem separationPrincipleIn_promise {M : CTM.{u}} {G : Set ZFSet.{u}}
    (hc : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
      (ZFSet.mem_insert _ _)) G) : SeparationPrincipleIn (M.extend _ hG).carrier := by
  let S := promiseSpec M aleph2In_mem isOrdinal_aleph2In
  have hAll : AllPic S := (supplies_promise_isPicIn M _ _).stage
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have h1 := iter_aleph1 hAll.proper hκ hG
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hX := prod_mem hW hw
  have hx := hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In
    hW hw (hasInjectionIn_refl hW) (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  have hXX := hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In
    hX hX hx hx
  intro E hE hm
  rw [h1] at hm ⊢
  let X := ZFSet.prod W ZFSet.omega
  have hMV : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hE' : E ∩ ZFSet.prod X X ∈ (M.extend _ hG).carrier :=
    inter_mem hE (hMV (prod_mem hX hX))
  obtain ⟨α, hα, h⟩ := exists_stage_of_subset (hAll.aleph2CC hc) hG (prod_mem hX hX)
    hXX hE' fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨η, hη, hηn, hval⟩ := h _ hα fun _ h ↦ h
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  change val (upTo S hi G) η = _ at hval
  have hηn' := isName_of_subset
    (fun _ hp ↦ mem_mono hκ (isOrdinal_aleph2In.isTransitive _ hα) hp) hηn
  rw [val_upTo G hηn] at hval
  obtain ⟨A, hA, hAn, ha, K, hs, hch⟩ := exists_test (supplies_promise M _ _) hAll.proper hG hα
  refine hs.hasTestSet hW hA hAn ha (fun _ he ↦ (hch _ he).2) hη hηn' (fun e he ↦ ?_)
    ?_ (fun b hb i hi g hg j hj h ↦ ?_) hm
  · rw [← val_upTo (hc := hi) _ hηn, (hch _ he).1, val_upTo _ hηn]
  · rw [hval]
    exact fun _ h ↦ (ZFSet.mem_inter.mp h).1
  · rw [hval]
    exact ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hi⟩, ZFSet.pair_mem_prod.mpr ⟨hg, hj⟩⟩⟩

assert_standard_axioms separationPrincipleIn_promise

end TopologyByExample.Forcing.FanIteration
