/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Numbers
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# The continuum and the power of the first uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {G : Set ZFSet.{u}}

/-- In the extension all subsets of a fixed ground set inject into the old catalog. -/
theorem Iter.into_catalog (I : C.Iter f C.κ) (hc : HasCCC M.carrier I.poset)
    (hG : IsGeneric I.poset G) (hT : T ∈ M.carrier) :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier T)
      (C.catalog T) := by
  let V := (M.extend _ hG).carrier
  have hm : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hg : genericSet I.poset G ∈ V := genericSet_mem_genericExtension _ hG.toIsFilter
  let P (X a : ZFSet.{u}) := ∀ t ∈ T, t ∈ X ↔ ∃ p ∈ genericSet I.poset G, p ∈ apply a t
  have ht := hm hT
  have hp : Definable2 V P := by
    unfold P
    zfdef [apply_def (V := V), apply_internal (V := V)]
  have hex (X) (hx : X ∈ powersetIn V T) : ∃ a ∈ C.catalog T, P X a := by
    obtain ⟨hx, hs⟩ := (mem_powersetIn ht).mp hx
    obtain ⟨a, ha, rfl⟩ := I.catalog_read hc hG hT hx hs
    refine ⟨a, ha, fun t ht ↦ ?_⟩
    simp only [mem_decoded, ht, true_and, mem_genericSet hG.subset]
  obtain ⟨b, hb, hf, hh⟩ := exists_selector_of_definable (powersetIn_mem ht)
    (hm (C.catalog_mem hT)) hp hex
  refine ⟨b, hb, isInjection_of_apply_inj hf ?_⟩
  intro X hx Y hy he
  ext t
  by_cases h : t ∈ T
  · rw [hh X hx _ h, hh Y hy _ h, he]
  exact iff_of_false (fun h' ↦ h (((mem_powersetIn ht).mp hx).2 h'))
    (fun h' ↦ h (((mem_powersetIn ht).mp hy).2 h'))

/-- Size bound for the continuum by the number of old codes. -/
theorem Iter.continuum_upper (I : C.Iter f C.κ) (hκ : C.κ = aleph2In M.carrier)
    (hCH : CHIn M.carrier) (hc : HasCCC M.carrier I.poset) (hG : IsGeneric I.poset G) :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (aleph2In (M.extend _ hG).carrier) := by
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨e, he, hi⟩ := (C.countable_room hκ hCH omega_mem isCountableIn_omega).size
  rw [ccc_aleph2In_eq _ _ hc hG]
  exact hasInjectionIn_trans (powersetIn_mem omega_mem) (hm (C.catalog_mem omega_mem))
    (hm aleph2In_mem) (I.into_catalog hc hG omega_mem) ⟨e, hm he, hi⟩

/-- The size bound is attained since no small family is unbounded. -/
theorem Built.continuum (B : C.Built R Z d f C.κ)
    (hκ : C.κ = aleph2In M.carrier) (hCH : CHIn M.carrier)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hG : IsGeneric B.iter.poset G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
    (fun h ↦ B.not_bounding hκ hc hG (chIn_implies_boundingNumberEqAleph1In h)),
    B.iter.continuum_upper hκ hCH (B.iter.ccc hc) hG⟩

/-- If the ground power of the first uncountable cardinal is large, it remains
strictly larger than the continuum. -/
theorem Iter.power (I : C.Iter f C.κ)
    (hκ : C.κ = aleph2In M.carrier) (hCH : CHIn M.carrier)
    (hc : HasCCC M.carrier I.poset) (hG : IsGeneric I.poset G)
    (hp : HasInjectionIn M.carrier (alephNatIn M.carrier 3)
      (powersetIn M.carrier (aleph1In M.carrier))) :
    ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  intro he
  let V := (M.extend _ hG).carrier
  have hm : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hi : HasInjectionIn V (alephNatIn V 3) (powersetIn V (aleph1In V)) := by
    obtain ⟨e, he, hi⟩ := hp
    rw [show alephNatIn V 3 = _ from ccc_alephNatIn_eq M _ hc hG 3,
      show aleph1In V = _ from ccc_aleph1In_eq M _ hc hG]
    refine hasInjectionIn_trans (hm (alephNatIn_mem 3)) (hm (powersetIn_mem aleph1In_mem))
      (powersetIn_mem (hm aleph1In_mem)) ⟨e, hm he, hi⟩
      (hasInjectionIn_of_subset (hm (powersetIn_mem aleph1In_mem)) ?_)
    intro Y hy
    obtain ⟨hy, hs⟩ := (mem_powersetIn aleph1In_mem).mp hy
    exact (mem_powersetIn (hm aleph1In_mem)).mpr ⟨hm hy, hs⟩
  exact not_hasInjectionIn_cardSuccIn (M := V) aleph2In_mem
    (hasInjectionIn_trans (alephNatIn_mem 3) (powersetIn_mem aleph1In_mem) aleph2In_mem hi
      (hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
        aleph2In_mem he (I.continuum_upper hκ hCH hc hG)))

/-- Large power transferred through the iteration. -/
theorem Built.power (B : C.Built R Z d f C.κ)
    (hκ : C.κ = aleph2In M.carrier) (hCH : CHIn M.carrier)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hG : IsGeneric B.iter.poset G)
    (hp : HasInjectionIn M.carrier (alephNatIn M.carrier 3)
      (powersetIn M.carrier (aleph1In M.carrier))) :
    ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier :=
  B.iter.power hκ hCH (B.iter.ccc hc) hG hp

end Plan

end TopologyByExample.Forcing.CaptureIteration
