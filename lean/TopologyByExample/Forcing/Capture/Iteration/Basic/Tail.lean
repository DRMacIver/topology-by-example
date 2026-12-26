/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Factor
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Commute
import TopologyByExample.Forcing.CoherentTree.ProductChain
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

/-- The map from the quotient to its tail guides reflects compatibility, even in a
further extension. -/
theorem quotient_reflect (h : j ⊆ i) (hG : IsGeneric J.poset G) (hW : (M.extend _ hG).carrier ⊆ W) :
    ReflectsCompat ((I.quotient J hG).lift hW)
      ((C.sys.interval J.mem I.mem).lift ((subset_genericExtension _ hG.one_mem).trans hW))
      (fun p s ↦ s = restrict (guide p) (i \ j)) := by
  refine ⟨?_, ?_, ?_⟩
  · have hE := hW (subset_genericExtension _ hG.one_mem (sdiff_mem I.mem J.mem))
    zfdef [guide_def (V := W), guide_internal (V := W)]
  · exact fun _ hp ↦ ⟨_, ((I.mem_quotient J hG).mp hp).1.suffix I.mem J.mem, rfl⟩
  rintro p q _ _ hp hq rfl rfl hc
  obtain ⟨hp', hpg⟩ := (I.mem_quotient J hG).mp hp
  obtain ⟨hq', hqg⟩ := (I.mem_quotient J hG).mp hq
  have ha := (System.compat_iff (hp'.suffix I.mem J.mem) (hq'.suffix I.mem J.mem)).mp hc
  obtain ⟨s, hsp, hsq, hsg, -⟩ := I.meet_generic J h hG hp' hq' hpg hqg ha
  have hs := (I.mem_quotient J hG).mpr ⟨I.mem_iff.mp hsp.mem_left, hsg⟩
  exact ⟨s, hs, (I.quotient_le J hG).mpr ⟨hs, hp, hsp⟩, (I.quotient_le J hG).mpr
    ⟨hs, hq, hsq⟩⟩

/-- The quotient times its remaining tail is ccc in any further model in which
the pattern order starting at the earlier cut is still ccc. -/
theorem quotient_prod_ccc_lift (h : j ⊆ i) (hG : IsGeneric J.poset G)
    (hW : (M.extend _ hG).carrier ⊆ W)
    (hc : HasCCC W ((C.sys.tail J.mem).lift ((subset_genericExtension _ hG.one_mem).trans hW))) :
    HasCCC W (prodPoset ((I.quotient J hG).lift hW)
      ((C.sys.tail I.mem).lift ((subset_genericExtension _ hG.one_mem).trans hW))) := by
  have hr := reflect_join C.sys ((subset_genericExtension _ hG.one_mem).trans hW)
    (sdiff_mem I.mem J.mem) (sdiff_mem C.sys.coords I.mem) (sdiff_mem C.sys.coords J.mem)
    (interval_eq h I.sub) interval_disjoint
  exact ((I.quotient_reflect J h hG hW).prod _).ccc (hr.ccc hc)

/-- The chain condition of the quotient times its remaining tail. -/
theorem quotient_prod_ccc (h : j ⊆ i) (hG : IsGeneric J.poset G)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) :
    HasCCC (M.extend _ hG).carrier (prodPoset (I.quotient J hG)
      ((C.sys.tail I.mem).lift (subset_genericExtension _ hG.one_mem))) :=
  I.quotient_prod_ccc_lift J h hG (Set.Subset.refl _) (J.suffix_ccc hc hG _ fun _ hx ↦ hx)

/-- The chain condition of the quotient. -/
theorem quotient_ccc (h : j ⊆ i) (hG : IsGeneric J.poset G)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) :
    HasCCC (M.extend _ hG).carrier (I.quotient J hG) :=
  (ReflectsCompat.left _ _).ccc (I.quotient_prod_ccc J h hG hc)

end Plan.Iter

end TopologyByExample.Forcing.CaptureIteration
