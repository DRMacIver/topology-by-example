/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Numbers
import TopologyByExample.Forcing.Capture.Iteration.Basic.Size
import TopologyByExample.Forcing.Preservation.Continuum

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
variable {f p B T X Y Z d e t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {G : Set ZFSet.{u}}

/-- Both kinds of capture iteration have at most `ℵ₂` conditions at the full length.
The ccc then bounds the continuum in the extension. -/
theorem Iter.continuum_upper {wide : Bool} {C : Plan M.carrier wide} (I : C.Iter f C.κ)
    (hκ : C.κ = aleph2In M.carrier) (hCH : CHIn M.carrier) (hc : HasCCC M.carrier I.poset)
    (hG : IsGeneric I.poset G) :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (aleph2In (M.extend _ hG).carrier) := by
  apply continuum_le_aleph2_of_ccc hCH hc _ hG
  change HasInjectionIn _ (C.pool C.κ) _
  rw [hκ]
  exact C.size_full hCH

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
