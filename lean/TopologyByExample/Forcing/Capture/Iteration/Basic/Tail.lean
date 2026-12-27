/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Commute
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Chain
import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# The remaining pattern orders after forcing with a prefix

At a cut all suffix pattern orders are still ccc and add no new
countable subsets of old sets. The same compatibility argument gives
the chain condition for a quotient times the corresponding patterns
further out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {D B E F i j f : ZFSet.{u}} {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- Inclusion into an order with more coordinates reflects compatibility. -/
theorem reflect_subset (H : System V D B) (he : E ∈ V) (hf : F ∈ V) (h : E ⊆ F) :
    ReflectsCompat (H.poset he) (H.poset hf) (fun s t ↦ t = s) := by
  refine ⟨by zfdef, fun _ hs ↦ ⟨_, System.mono hf h hs, rfl⟩, ?_⟩
  rintro _ _ _ _ hs ht rfl rfl hc
  exact (System.compat_iff hs ht).mpr ((System.compat_iff (System.mono hf h hs)
    (System.mono hf h ht)).mp hc)

namespace Plan.Iter

section
variable {C : Plan V} (I : C.Iter f i)
include I

/-- The product with any part of the remaining pattern order is ccc. -/
theorem prod_suffix_ccc (hc : HasCCC V (C.sys.poset C.sys.coords))
    (he : E ∈ V) (h : E ⊆ C.κ \ i) : HasCCC V (prodPoset I.poset (C.sys.poset he)) :=
  CoherentTree.prod_hasCCC_comm (((reflect_subset C.sys he (sdiff_mem C.sys.coords I.mem) h).prod
    I.poset).ccc (CoherentTree.prod_hasCCC_comm (I.prod_tail_ccc hc)))

end

variable {C : Plan M.carrier} (I : C.Iter f i) (J : C.Iter f j)
include I

/-- The remaining pattern order is ccc in the intermediate extension. -/
theorem suffix_ccc (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hG : IsGeneric I.poset G) (he : E ∈ M.carrier) (h : E ⊆ C.κ \ i) :
    HasCCC (M.extend _ hG).carrier ((C.sys.poset he).lift (subset_genericExtension _ hG.one_mem)) :=
  fun A hA ha ↦ thinIn_of_prod_hasCCC (I.ccc hc)
    (CoherentTree.prod_hasCCC_comm (I.prod_suffix_ccc hc he h)) hG A hA ha.1 ha.2

/-- Distributivity of the remaining pattern order persists in the intermediate extension. -/
theorem suffix_noNew (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hG : IsGeneric I.poset G) (he : E ∈ M.carrier) (h : E ⊆ C.κ \ i)
    (hn : NoNewReals.NoNew (C.sys.poset he)) :
    NoNewReals.NoNew (M := M.extend _ hG)
      ((C.sys.poset he).lift (subset_genericExtension _ hG.one_mem)) := by
  have hs : E ⊆ C.κ := fun _ hx ↦ (ZFSet.mem_sdiff.mp (h hx)).1
  exact noNew_after_ccc hn ((reflect_subset C.sys he C.sys.coords hs).ccc hc)
    (CoherentTree.prod_hasCCC_comm (I.prod_suffix_ccc hc he h)) hG

end Plan.Iter

end TopologyByExample.Forcing.CaptureIteration
