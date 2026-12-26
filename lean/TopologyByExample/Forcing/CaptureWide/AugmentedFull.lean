/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWide.Preserved
public import TopologyByExample.Forcing.CaptureWide.TraceTransfer

/-!
# Trace properties in augmented generics

A closed presentation of the ordinary prefix and its disjoint suffix
lets us move the trace properties to the extension by their product.
For this comparison it suffices to move the ordinary generic over the
two closed preparations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureTraces CapturePatterns CaptureIteration CaptureIteration.Plan

variable {M N L : CTM.{u}} {C : Plan M.carrier true} {i f X : ZFSet.{u}}
  {I : C.Iter f i} {G : Set ZFSet.{u}}

/-- Transfer all the trace properties after forcing over two closed preparations. -/
theorem full_between (h : ClosedOver N M) (ht : ClosedOver N L) (hs : M.carrier ⊆ L.carrier)
    (P : ForcingPoset N.carrier) {Q : ForcingPoset M.carrier}
    (he : Q = P.lift h.fixed.sub) (hc : HasCCC M.carrier Q) (hx : X ∈ N.carrier)
    (hp : ∀ G, ∀ hg : IsGeneric Q G, Full (M.extend _ hg).carrier X)
    (hg : IsGeneric (Q.lift hs) G) : Full (L.extend _ hg).carrier X := by
  subst Q
  have hc' := down_ccc h.fixed hc
  have hg' : IsGeneric (P.lift h.fixed.sub) G := generic_ground hg
  have hx' : X ∈ (N.extend _ (generic_ground hg')).carrier :=
    subset_genericExtension _ (generic_ground hg').one_mem hx
  exact ((ht.after hc' hg).full_iff hx').mpr (((h.after hc' hg').full_iff hx').mp (hp _ hg'))

/-- Joint interpretation with the disjoint suffix keeps all trace properties. -/
theorem Preserved.augmented (h : Preserved I X) (hg : IsGeneric I.augmented G) :
    Full (M.extend _ hg).carrier X := by
  obtain ⟨H, L, hh, hl, rfl⟩ := split_generic hg
  have h₂ := second_generic hh hl hg
  obtain ⟨hl', hw⟩ := prod_generic_comm M I.poset (C.sys.tail I.mem) hh _ rfl rfl rfl h₂
  let Q : ForcingPoset (M.extend _ hl').carrier :=
    I.poset.lift (subset_genericExtension _ hl'.one_mem)
  obtain ⟨hh', he⟩ := hw Q rfl rfl rfl
  refine Full.of_eq ((joint_extension hh h₂).trans he) ?_
  obtain ⟨N, hn, hx, hp, hr, ht⟩ := h.presentation
  obtain ⟨P, he⟩ := I.poset.exists_lift_of_mem hn.fixed.sub hp hr
  exact full_between hn (ht _ hl') (subset_genericExtension _ hl'.one_mem)
    P he h.ccc hx h.full hh'

end TopologyByExample.Forcing.CaptureWide
